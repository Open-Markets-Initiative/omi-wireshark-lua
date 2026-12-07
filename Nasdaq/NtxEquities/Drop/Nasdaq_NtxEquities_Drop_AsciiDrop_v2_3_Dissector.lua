-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nasdaq NtxEquities Drop AsciiDrop 2.3 Protocol
local omi_nasdaq_ntxequities_drop_asciidrop_v2_3 = Proto("Omi.Nasdaq.NtxEquities.Drop.AsciiDrop.v2.3", "Nasdaq NtxEquities Drop AsciiDrop 2.3")

-- Protocol table
local nasdaq_ntxequities_drop_asciidrop_v2_3 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nasdaq NtxEquities Drop AsciiDrop 2.3 Fields
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.accepted_sequence_number = ProtoField.new("Accepted Sequence Number", "nasdaq.ntxequities.drop.asciidrop.v2.3.acceptedsequencenumber", ftypes.UINT64, nil, nil, nil, "The sequence number in ASCII of the next Sequenced Message to be sent. Left padded with spaces.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.accepted_session = ProtoField.new("Accepted Session", "nasdaq.ntxequities.drop.asciidrop.v2.3.acceptedsession", ftypes.STRING, nil, nil, nil, "The session ID of the session that is now logged into. Left padded with spaces.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.bbo_weighting_indicator = ProtoField.new("Bbo Weighting Indicator", "nasdaq.ntxequities.drop.asciidrop.v2.3.bboweightingindicator", ftypes.STRING, nil, nil, nil, "BBO weighting indicator.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.buy_sell = ProtoField.new("Buy Sell", "nasdaq.ntxequities.drop.asciidrop.v2.3.buysell", ftypes.STRING, nil, nil, nil, "The side of the trade executed.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.capacity = ProtoField.new("Capacity", "nasdaq.ntxequities.drop.asciidrop.v2.3.capacity", ftypes.STRING, nil, nil, nil, "The capacity as specified by the order entry firm.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.clearing_code = ProtoField.new("Clearing Code", "nasdaq.ntxequities.drop.asciidrop.v2.3.clearingcode", ftypes.STRING, nil, nil, nil, "The clearing path this trade will take.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.client_packet_type = ProtoField.new("Client Packet Type", "nasdaq.ntxequities.drop.asciidrop.v2.3.clientpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.comma = ProtoField.new("Comma", "nasdaq.ntxequities.drop.asciidrop.v2.3.comma", ftypes.STRING, nil, nil, nil, "Field separator")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.display = ProtoField.new("Display", "nasdaq.ntxequities.drop.asciidrop.v2.3.display", ftypes.STRING, nil, nil, nil, "Accepted order display indicator.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.firm = ProtoField.new("Firm", "nasdaq.ntxequities.drop.asciidrop.v2.3.firm", ftypes.STRING, nil, nil, nil, "The order entry firm.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.iso_flag = ProtoField.new("Iso Flag", "nasdaq.ntxequities.drop.asciidrop.v2.3.isoflag", ftypes.STRING, nil, nil, nil, "Intermarket sweep order flag.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.liquidity_code = ProtoField.new("Liquidity Code", "nasdaq.ntxequities.drop.asciidrop.v2.3.liquiditycode", ftypes.STRING, nil, nil, nil, "For execution messages, the liquidity code value.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.match_number = ProtoField.new("Match Number", "nasdaq.ntxequities.drop.asciidrop.v2.3.matchnumber", ftypes.UINT64, nil, nil, nil, "The match number assigned by Nasdaq to this trade. Each match consists of an execution between a buy order and a sell order.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.message_type = ProtoField.new("Message Type", "nasdaq.ntxequities.drop.asciidrop.v2.3.messagetype", ftypes.STRING, nil, nil, nil, "The event the line reports")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.minimum_quantity = ProtoField.new("Minimum Quantity", "nasdaq.ntxequities.drop.asciidrop.v2.3.minimumquantity", ftypes.UINT24, nil, nil, nil, "Minimum executable quantity.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.password = ProtoField.new("Password", "nasdaq.ntxequities.drop.asciidrop.v2.3.password", ftypes.STRING, nil, nil, nil, "Login password")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.price = ProtoField.new("Price", "nasdaq.ntxequities.drop.asciidrop.v2.3.price", ftypes.DOUBLE, nil, nil, nil, "For a new order accepted, the limit price of the order; for an execution, the execution price; for a cancel, the limit price of the open order.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.reference = ProtoField.new("Reference", "nasdaq.ntxequities.drop.asciidrop.v2.3.reference", ftypes.UINT64, nil, nil, nil, "The order unique reference number assigned by Nasdaq to this order.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.reject_reason_code = ProtoField.new("Reject Reason Code", "nasdaq.ntxequities.drop.asciidrop.v2.3.rejectreasoncode", ftypes.STRING, nil, nil, nil, "Login Reject Codes")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.replaced_token = ProtoField.new("Replaced Token", "nasdaq.ntxequities.drop.asciidrop.v2.3.replacedtoken", ftypes.STRING, nil, nil, nil, "The free form Token field as specified by the order entry firm when the order was entered. Only used on a replaced message.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "nasdaq.ntxequities.drop.asciidrop.v2.3.requestedsequencenumber", ftypes.UINT64, nil, nil, nil, "Specifies the next sequence number in ASCII the client wants to receive upon connection, or 0 to start receiving the most recently generated message.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.requested_session = ProtoField.new("Requested Session", "nasdaq.ntxequities.drop.asciidrop.v2.3.requestedsession", ftypes.STRING, nil, nil, nil, "Specifies the session the client would like to log into, or all blanks to log into the currently active session.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "nasdaq.ntxequities.drop.asciidrop.v2.3.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Sequenced Data Packets act as an envelope to carry the actual sequenced data messages that are transferred from the server to the client. Each Sequenced Data Packet carries one message from the higher-lever protocol.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.server_packet_type = ProtoField.new("Server Packet Type", "nasdaq.ntxequities.drop.asciidrop.v2.3.serverpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.shares = ProtoField.new("Shares", "nasdaq.ntxequities.drop.asciidrop.v2.3.shares", ftypes.UINT24, nil, nil, nil, "For a new order accept, the total number of shares entered; for a cancel, the incremental number of shares canceled; for an execution, the incremental number of shares executed in this trade; for a broken execution, the number of shares in the previously transmitted execution.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.soup_lf = ProtoField.new("Soup Lf", "nasdaq.ntxequities.drop.asciidrop.v2.3.souplf", ftypes.UINT8, nil, nil, nil, "Terminating line feed character")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.source = ProtoField.new("Source", "nasdaq.ntxequities.drop.asciidrop.v2.3.source", ftypes.STRING, nil, nil, nil, "The source of the order. Typically the account of the OUCH port used to enter the order, but can also have the special value \"$PHON \" for orders received via the phone desk.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.stock = ProtoField.new("Stock", "nasdaq.ntxequities.drop.asciidrop.v2.3.stock", ftypes.STRING, nil, nil, nil, "The stock symbol.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.text = ProtoField.new("Text", "nasdaq.ntxequities.drop.asciidrop.v2.3.text", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.time_in_force = ProtoField.new("Time In Force", "nasdaq.ntxequities.drop.asciidrop.v2.3.timeinforce", ftypes.UINT64, nil, nil, nil, "On messages other than executions and breaks the Match field carries the order's Time in Force (TIF).")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.time_stamp = ProtoField.new("Time Stamp", "nasdaq.ntxequities.drop.asciidrop.v2.3.timestamp", ftypes.STRING, nil, nil, nil, "The time the event occurred, seconds past midnight Eastern with a written decimal point and three decimals (milliseconds)")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.token = ProtoField.new("Token", "nasdaq.ntxequities.drop.asciidrop.v2.3.token", ftypes.STRING, nil, nil, nil, "The free form Token field as specified by the order entry firm when the order was entered.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.unsequenced_message = ProtoField.new("Unsequenced Message", "nasdaq.ntxequities.drop.asciidrop.v2.3.unsequencedmessage", ftypes.BYTES, nil, nil, nil, "Raw unsequenced message bytes")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.user = ProtoField.new("User", "nasdaq.ntxequities.drop.asciidrop.v2.3.user", ftypes.STRING, nil, nil, nil, "The free form User field as specified by the order entry firm when the order was entered.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.username = ProtoField.new("Username", "nasdaq.ntxequities.drop.asciidrop.v2.3.username", ftypes.STRING, nil, nil, nil, "Session username")

-- Nasdaq NtxEquities Drop AsciiDrop 2.3 Framing
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.client_frame = ProtoField.new("Client Frame", "nasdaq.ntxequities.drop.asciidrop.v2.3.clientframe", ftypes.STRING, nil, nil, nil, "One SoupTcp packet sent by the client, closed by a line feed")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.client_packet = ProtoField.new("Client Packet", "nasdaq.ntxequities.drop.asciidrop.v2.3.clientpacket", ftypes.STRING, nil, nil, nil, "SoupTcp Packet")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.client_packet_header = ProtoField.new("Client Packet Header", "nasdaq.ntxequities.drop.asciidrop.v2.3.clientpacketheader", ftypes.STRING, nil, nil, nil, "SoupTcp Packet Header sent by the client")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.sequenced_message_header = ProtoField.new("Sequenced Message Header", "nasdaq.ntxequities.drop.asciidrop.v2.3.sequencedmessageheader", ftypes.STRING, nil, nil, nil, "Time Stamp and Type opening every Drop message line")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.server_frame = ProtoField.new("Server Frame", "nasdaq.ntxequities.drop.asciidrop.v2.3.serverframe", ftypes.STRING, nil, nil, nil, "One SoupTcp packet sent by the server, closed by a line feed")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.server_packet = ProtoField.new("Server Packet", "nasdaq.ntxequities.drop.asciidrop.v2.3.serverpacket", ftypes.STRING, nil, nil, nil, "SoupTcp Packet")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.server_packet_header = ProtoField.new("Server Packet Header", "nasdaq.ntxequities.drop.asciidrop.v2.3.serverpacketheader", ftypes.STRING, nil, nil, nil, "SoupTcp Packet Header sent by the server")

-- Nasdaq NtxEquities Drop 2.3 Session Messages
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.debug_packet = ProtoField.new("Debug Packet", "nasdaq.ntxequities.drop.asciidrop.v2.3.debugpacket", ftypes.STRING, nil, nil, nil, "Debug packets are intended to provide human readable text that may aid in debugging problems.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.login_accepted_packet = ProtoField.new("Login Accepted Packet", "nasdaq.ntxequities.drop.asciidrop.v2.3.loginacceptedpacket", ftypes.STRING, nil, nil, nil, "The SoupTcp server sends a Login Accepted Packet in response to receiving a valid Login Request from the client.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.login_rejected_packet = ProtoField.new("Login Rejected Packet", "nasdaq.ntxequities.drop.asciidrop.v2.3.loginrejectedpacket", ftypes.STRING, nil, nil, nil, "The SoupTcp server sends this packet in response to an invalid Login Request Packet from the client.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.login_request_packet = ProtoField.new("Login Request Packet", "nasdaq.ntxequities.drop.asciidrop.v2.3.loginrequestpacket", ftypes.STRING, nil, nil, nil, "The SoupTcp client must send a Login Request Packet immediately upon establishing a new TCP/IP socket connection to the server.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "nasdaq.ntxequities.drop.asciidrop.v2.3.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Unsequenced Data Packets act as an envelope to carry the actual data messages that are transferred from the client to the server. These messages are not sequenced and may be lost in the event of a socket failure.")

-- Nasdaq NtxEquities Drop 2.3 Application Messages
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.existing_order_canceled_message = ProtoField.new("Existing Order Canceled Message", "nasdaq.ntxequities.drop.asciidrop.v2.3.existingordercanceledmessage", ftypes.STRING, nil, nil, nil, "Existing order canceled.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.existing_order_executed_message = ProtoField.new("Existing Order Executed Message", "nasdaq.ntxequities.drop.asciidrop.v2.3.existingorderexecutedmessage", ftypes.STRING, nil, nil, nil, "Existing order executed.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.existing_order_modified_message = ProtoField.new("Existing Order Modified Message", "nasdaq.ntxequities.drop.asciidrop.v2.3.existingordermodifiedmessage", ftypes.STRING, nil, nil, nil, "Existing order modified.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.existing_order_replaced_message = ProtoField.new("Existing Order Replaced Message", "nasdaq.ntxequities.drop.asciidrop.v2.3.existingorderreplacedmessage", ftypes.STRING, nil, nil, nil, "Existing order replaced.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.new_order_accepted_message = ProtoField.new("New Order Accepted Message", "nasdaq.ntxequities.drop.asciidrop.v2.3.neworderacceptedmessage", ftypes.STRING, nil, nil, nil, "New order accepted.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.previous_execution_broken_message = ProtoField.new("Previous Execution Broken Message", "nasdaq.ntxequities.drop.asciidrop.v2.3.previousexecutionbrokenmessage", ftypes.STRING, nil, nil, nil, "Previous execution broken.")

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nasdaq_ntxequities_drop_asciidrop_v2_3.experts.not_a_number = ProtoExpert.new("nasdaq.ntxequities.drop.asciidrop.v2.3.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.experts.undecoded = ProtoExpert.new("nasdaq.ntxequities.drop.asciidrop.v2.3.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.experts.trailing_bytes = ProtoExpert.new("nasdaq.ntxequities.drop.asciidrop.v2.3.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Nasdaq NtxEquities Drop AsciiDrop 2.3 Formatting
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

-- Nasdaq NtxEquities Drop AsciiDrop 2.3 Element Dissection Options
show.structs = true
show.headers = true
show.session_messages = true
show.application_messages = true
show.padding = false

-- Register Nasdaq NtxEquities Drop AsciiDrop 2.3 Show Options
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nasdaq_ntxequities_drop_asciidrop_v2_3.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")

-- Handle changed preferences
function omi_nasdaq_ntxequities_drop_asciidrop_v2_3.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nasdaq_ntxequities_drop_asciidrop_v2_3.prefs.show_application_messages then
    show.application_messages = omi_nasdaq_ntxequities_drop_asciidrop_v2_3.prefs.show_application_messages
  end
  if show.headers ~= omi_nasdaq_ntxequities_drop_asciidrop_v2_3.prefs.show_headers then
    show.headers = omi_nasdaq_ntxequities_drop_asciidrop_v2_3.prefs.show_headers
  end
  if show.padding ~= omi_nasdaq_ntxequities_drop_asciidrop_v2_3.prefs.show_padding then
    show.padding = omi_nasdaq_ntxequities_drop_asciidrop_v2_3.prefs.show_padding
  end
  if show.session_messages ~= omi_nasdaq_ntxequities_drop_asciidrop_v2_3.prefs.show_session_messages then
    show.session_messages = omi_nasdaq_ntxequities_drop_asciidrop_v2_3.prefs.show_session_messages
  end
  if show.structs ~= omi_nasdaq_ntxequities_drop_asciidrop_v2_3.prefs.show_structs then
    show.structs = omi_nasdaq_ntxequities_drop_asciidrop_v2_3.prefs.show_structs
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

-- trim leading spaces
trim_left_spaces = function(str)
  local start = 1

  while start <= str:len() and str:byte(start) == 0x20 do
    start = start + 1
  end

  return str:sub(start)
end

-- trim leading zeros
trim_left_zeros = function(str)
  local start = 1

  while start < str:len() and str:byte(start) == 0x30 do
    start = start + 1
  end

  return str:sub(start)
end

-- the number a decimal writing its own point spells
format_decimal_text = function(str)
  local text = trim_left_spaces(str)

  if text == "" then
    return nil
  end

  local sign = ""
  local first = text:sub(1, 1)

  if first == "-" or first == "+" then
    sign = first
    text = text:sub(2)
  end

  text = trim_left_zeros(text)

  if text:sub(1, 1) == "." then
    text = "0"..text
  end

  return sign..text
end

-- ascii digits as an unsigned 64 bit value, nil when the run is no number
ascii_to_uint64 = function(str)
  -- UInt64.new reads a leading zero as octal, so "0045296" would read as 298
  local significant = str:match("^%s*0*(%d+)%s*$")

  if significant == nil then
    return nil
  end

  local value = UInt64.new(significant)

  -- UInt64.new stops at its maximum rather than failing, so a wider run is read back
  if #significant > 19 and tostring(value) ~= significant then
    return nil
  end

  return value
end


-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Nasdaq NtxEquities Drop AsciiDrop 2.3 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Accepted Sequence Number: The sequence number in ASCII of the next Sequenced Message to be sent.
-- Left padded with spaces.

nasdaq_ntxequities_drop_asciidrop_v2_3.accepted_sequence_number = {}

-- Size: Accepted Sequence Number
nasdaq_ntxequities_drop_asciidrop_v2_3.accepted_sequence_number.size = 20

-- Display: Accepted Sequence Number
nasdaq_ntxequities_drop_asciidrop_v2_3.accepted_sequence_number.display = function(value)
  return "Accepted Sequence Number: "..value
end

-- Dissect: Accepted Sequence Number
nasdaq_ntxequities_drop_asciidrop_v2_3.accepted_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_3.accepted_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_ntxequities_drop_asciidrop_v2_3.experts.not_a_number, "Accepted Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_ntxequities_drop_asciidrop_v2_3.accepted_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.accepted_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Accepted Session: The session ID of the session that is now logged into. Left padded with spaces.

nasdaq_ntxequities_drop_asciidrop_v2_3.accepted_session = {}

-- Size: Accepted Session
nasdaq_ntxequities_drop_asciidrop_v2_3.accepted_session.size = 10

-- Display: Accepted Session
nasdaq_ntxequities_drop_asciidrop_v2_3.accepted_session.display = function(value)
  return "Accepted Session: "..value
end

-- Dissect: Accepted Session
nasdaq_ntxequities_drop_asciidrop_v2_3.accepted_session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_3.accepted_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_ntxequities_drop_asciidrop_v2_3.accepted_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.accepted_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bbo Weighting Indicator: BBO weighting indicator.

nasdaq_ntxequities_drop_asciidrop_v2_3.bbo_weighting_indicator = {}

-- Size: Bbo Weighting Indicator
nasdaq_ntxequities_drop_asciidrop_v2_3.bbo_weighting_indicator.size = 1

-- Parse: Bbo Weighting Indicator
nasdaq_ntxequities_drop_asciidrop_v2_3.bbo_weighting_indicator.parse = TvbRange.string

-- Display: Bbo Weighting Indicator
nasdaq_ntxequities_drop_asciidrop_v2_3.bbo_weighting_indicator.labels = {
  ["0"] = "Bbo Weighting Indicator: Zero To Point Two Percent (0)",
  ["1"] = "Bbo Weighting Indicator: Point Two To One Percent (1)",
  ["2"] = "Bbo Weighting Indicator: One To Two Percent (2)",
  ["3"] = "Bbo Weighting Indicator: Greater Than Two Percent (3)",
}

nasdaq_ntxequities_drop_asciidrop_v2_3.bbo_weighting_indicator.display = function(value)
  return nasdaq_ntxequities_drop_asciidrop_v2_3.bbo_weighting_indicator.labels[value] or "Bbo Weighting Indicator: Unknown("..value..")"
end

-- Dissect: Bbo Weighting Indicator
nasdaq_ntxequities_drop_asciidrop_v2_3.bbo_weighting_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_3.bbo_weighting_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_drop_asciidrop_v2_3.bbo_weighting_indicator.parse(range)
  local display = nasdaq_ntxequities_drop_asciidrop_v2_3.bbo_weighting_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.bbo_weighting_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Sell: The side of the trade executed.

nasdaq_ntxequities_drop_asciidrop_v2_3.buy_sell = {}

-- Size: Buy Sell
nasdaq_ntxequities_drop_asciidrop_v2_3.buy_sell.size = 1

-- Parse: Buy Sell
nasdaq_ntxequities_drop_asciidrop_v2_3.buy_sell.parse = TvbRange.string

-- Display: Buy Sell
nasdaq_ntxequities_drop_asciidrop_v2_3.buy_sell.labels = {
  ["B"] = "Buy Sell: Bought (B)",
  ["S"] = "Buy Sell: Sold (S)",
  ["T"] = "Buy Sell: Sold Short (T)",
  ["E"] = "Buy Sell: Sold Short Exempt (E)",
}

nasdaq_ntxequities_drop_asciidrop_v2_3.buy_sell.display = function(value)
  return nasdaq_ntxequities_drop_asciidrop_v2_3.buy_sell.labels[value] or "Buy Sell: Unknown("..value..")"
end

-- Dissect: Buy Sell
nasdaq_ntxequities_drop_asciidrop_v2_3.buy_sell.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_3.buy_sell.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_drop_asciidrop_v2_3.buy_sell.parse(range)
  local display = nasdaq_ntxequities_drop_asciidrop_v2_3.buy_sell.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.buy_sell, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Capacity: The capacity as specified by the order entry firm.

nasdaq_ntxequities_drop_asciidrop_v2_3.capacity = {}

-- Size: Capacity
nasdaq_ntxequities_drop_asciidrop_v2_3.capacity.size = 1

-- Parse: Capacity
nasdaq_ntxequities_drop_asciidrop_v2_3.capacity.parse = TvbRange.string

-- Display: Capacity
nasdaq_ntxequities_drop_asciidrop_v2_3.capacity.labels = {
  ["A"] = "Capacity: Agency (A)",
  ["P"] = "Capacity: Principal (P)",
  ["R"] = "Capacity: Riskless (R)",
}

nasdaq_ntxequities_drop_asciidrop_v2_3.capacity.display = function(value)
  return nasdaq_ntxequities_drop_asciidrop_v2_3.capacity.labels[value] or "Capacity: Unknown("..value..")"
end

-- Dissect: Capacity
nasdaq_ntxequities_drop_asciidrop_v2_3.capacity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_3.capacity.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_drop_asciidrop_v2_3.capacity.parse(range)
  local display = nasdaq_ntxequities_drop_asciidrop_v2_3.capacity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.capacity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Clearing Code: The clearing path this trade will take.

nasdaq_ntxequities_drop_asciidrop_v2_3.clearing_code = {}

-- Size: Clearing Code
nasdaq_ntxequities_drop_asciidrop_v2_3.clearing_code.size = 1

-- Parse: Clearing Code
nasdaq_ntxequities_drop_asciidrop_v2_3.clearing_code.parse = TvbRange.string

-- Display: Clearing Code
nasdaq_ntxequities_drop_asciidrop_v2_3.clearing_code.labels = {
  ["Q"] = "Clearing Code: Qsr (Q)",
}

nasdaq_ntxequities_drop_asciidrop_v2_3.clearing_code.display = function(value)
  return nasdaq_ntxequities_drop_asciidrop_v2_3.clearing_code.labels[value] or "Clearing Code: Unknown("..value..")"
end

-- Dissect: Clearing Code
nasdaq_ntxequities_drop_asciidrop_v2_3.clearing_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_3.clearing_code.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_drop_asciidrop_v2_3.clearing_code.parse(range)
  local display = nasdaq_ntxequities_drop_asciidrop_v2_3.clearing_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.clearing_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Packet Type: Code identifying this packet type

nasdaq_ntxequities_drop_asciidrop_v2_3.client_packet_type = {}

-- Size: Client Packet Type
nasdaq_ntxequities_drop_asciidrop_v2_3.client_packet_type.size = 1

-- Parse: Client Packet Type
nasdaq_ntxequities_drop_asciidrop_v2_3.client_packet_type.parse = TvbRange.string

-- Display: Client Packet Type
nasdaq_ntxequities_drop_asciidrop_v2_3.client_packet_type.labels = {
  ["+"] = "Client Packet Type: Debug Packet (+)",
  ["L"] = "Client Packet Type: Login Request Packet (L)",
  ["U"] = "Client Packet Type: Unsequenced Data Packet (U)",
  ["R"] = "Client Packet Type: Client Heartbeat Packet (R)",
  ["O"] = "Client Packet Type: Logout Request Packet (O)",
}

nasdaq_ntxequities_drop_asciidrop_v2_3.client_packet_type.display = function(value)
  return nasdaq_ntxequities_drop_asciidrop_v2_3.client_packet_type.labels[value] or "Client Packet Type: Unknown("..value..")"
end

-- Dissect: Client Packet Type
nasdaq_ntxequities_drop_asciidrop_v2_3.client_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_3.client_packet_type.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_drop_asciidrop_v2_3.client_packet_type.parse(range)
  local display = nasdaq_ntxequities_drop_asciidrop_v2_3.client_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.client_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Comma: Field separator

nasdaq_ntxequities_drop_asciidrop_v2_3.comma = {}

-- Size: Comma
nasdaq_ntxequities_drop_asciidrop_v2_3.comma.size = 1

-- Parse: Comma
nasdaq_ntxequities_drop_asciidrop_v2_3.comma.parse = TvbRange.string

-- Display: Comma
nasdaq_ntxequities_drop_asciidrop_v2_3.comma.display = function(value)
  return "Comma: "..value
end

-- Dissect: Comma
nasdaq_ntxequities_drop_asciidrop_v2_3.comma.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_3.comma.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_drop_asciidrop_v2_3.comma.parse(range)
  local display = nasdaq_ntxequities_drop_asciidrop_v2_3.comma.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.comma, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Display: Accepted order display indicator.

nasdaq_ntxequities_drop_asciidrop_v2_3.display = {}

-- Size: Display
nasdaq_ntxequities_drop_asciidrop_v2_3.display.size = 1

-- Parse: Display
nasdaq_ntxequities_drop_asciidrop_v2_3.display.parse = TvbRange.string

-- Display: Display
nasdaq_ntxequities_drop_asciidrop_v2_3.display.display = function(value)
  return "Display: "..value
end

-- Dissect: Display
nasdaq_ntxequities_drop_asciidrop_v2_3.display.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_3.display.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_drop_asciidrop_v2_3.display.parse(range)
  local display = nasdaq_ntxequities_drop_asciidrop_v2_3.display.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.display, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Firm: The order entry firm.

nasdaq_ntxequities_drop_asciidrop_v2_3.firm = {}

-- Size: Firm
nasdaq_ntxequities_drop_asciidrop_v2_3.firm.size = 4

-- Display: Firm
nasdaq_ntxequities_drop_asciidrop_v2_3.firm.display = function(value)
  return "Firm: "..value
end

-- Dissect: Firm
nasdaq_ntxequities_drop_asciidrop_v2_3.firm.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_3.firm.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxequities_drop_asciidrop_v2_3.firm.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.firm, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Iso Flag: Intermarket sweep order flag.

nasdaq_ntxequities_drop_asciidrop_v2_3.iso_flag = {}

-- Size: Iso Flag
nasdaq_ntxequities_drop_asciidrop_v2_3.iso_flag.size = 1

-- Parse: Iso Flag
nasdaq_ntxequities_drop_asciidrop_v2_3.iso_flag.parse = TvbRange.string

-- Display: Iso Flag
nasdaq_ntxequities_drop_asciidrop_v2_3.iso_flag.labels = {
  ["Y"] = "Iso Flag: Eligible (Y)",
  ["N"] = "Iso Flag: Not Eligible (N)",
}

nasdaq_ntxequities_drop_asciidrop_v2_3.iso_flag.display = function(value)
  return nasdaq_ntxequities_drop_asciidrop_v2_3.iso_flag.labels[value] or "Iso Flag: Unknown("..value..")"
end

-- Dissect: Iso Flag
nasdaq_ntxequities_drop_asciidrop_v2_3.iso_flag.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_3.iso_flag.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_drop_asciidrop_v2_3.iso_flag.parse(range)
  local display = nasdaq_ntxequities_drop_asciidrop_v2_3.iso_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.iso_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Liquidity Code: For execution messages, the liquidity code value.

nasdaq_ntxequities_drop_asciidrop_v2_3.liquidity_code = {}

-- Size: Liquidity Code
nasdaq_ntxequities_drop_asciidrop_v2_3.liquidity_code.size = 1

-- Parse: Liquidity Code
nasdaq_ntxequities_drop_asciidrop_v2_3.liquidity_code.parse = TvbRange.string

-- Display: Liquidity Code
nasdaq_ntxequities_drop_asciidrop_v2_3.liquidity_code.labels = {
  ["A"] = "Liquidity Code: Added Liquidity (A)",
  ["R"] = "Liquidity Code: Reduced Liquidity (R)",
  ["J"] = "Liquidity Code: Non Displayed And Added Liquidity (J)",
  ["X"] = "Liquidity Code: Routed (X)",
  ["D"] = "Liquidity Code: Dot Routed (D)",
  ["F"] = "Liquidity Code: Opening Trade On Nyse (F)",
  ["G"] = "Liquidity Code: On Close Order On Nyse (G)",
  ["Y"] = "Liquidity Code: Re Routed By Nyse (Y)",
  ["S"] = "Liquidity Code: Odd Lot Executions On Nyse (S)",
  ["U"] = "Liquidity Code: Added Liquidity On Nyse (U)",
  ["E"] = "Liquidity Code: Nyse Other (E)",
  ["P"] = "Liquidity Code: Routed To Psx (P)",
  ["T"] = "Liquidity Code: Opening Trade On Arca (T)",
  ["Z"] = "Liquidity Code: On Close Order On Arca (Z)",
  ["Q"] = "Liquidity Code: Routed To Nasdaq (Q)",
  ["m"] = "Liquidity Code: Removed Liquidity At A Midpoint (m)",
  ["k"] = "Liquidity Code: Added Liquidity Via A Midpoint Order (k)",
  ["j"] = "Liquidity Code: Rpi Retail Price Improving Order Provides Liquidity (j)",
  ["r"] = "Liquidity Code: Rmo Retail Order Removes Rpi Liquidity (r)",
  ["t"] = "Liquidity Code: Rmo Retail Order Removes Price Improving Non Displayed Liquidity Other Than Rpi Liquidity (t)",
  ["q"] = "Liquidity Code: Rmo Retail Order Removes Non Rpi Midpoint Liquidity (q)",
  ["7"] = "Liquidity Code: Displayed Liquidity Adding Order Improves The Nbbo (7)",
  ["8"] = "Liquidity Code: Displayed Liquidity Adding Order Sets The Ntxbbo While Joining The Nbbo (8)",
  ["p"] = "Liquidity Code: Removed Price Improving Non Displayed Liquidity (p)",
  ["N"] = "Liquidity Code: Passive Midpoint Execution (N)",
}

nasdaq_ntxequities_drop_asciidrop_v2_3.liquidity_code.display = function(value)
  return nasdaq_ntxequities_drop_asciidrop_v2_3.liquidity_code.labels[value] or "Liquidity Code: Unknown("..value..")"
end

-- Dissect: Liquidity Code
nasdaq_ntxequities_drop_asciidrop_v2_3.liquidity_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_3.liquidity_code.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_drop_asciidrop_v2_3.liquidity_code.parse(range)
  local display = nasdaq_ntxequities_drop_asciidrop_v2_3.liquidity_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.liquidity_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Number: The match number assigned by Nasdaq to this trade. Each match consists of an
-- execution between a buy order and a sell order.

nasdaq_ntxequities_drop_asciidrop_v2_3.match_number = {}

-- Size: Match Number
nasdaq_ntxequities_drop_asciidrop_v2_3.match_number.size = 12

-- Display: Match Number
nasdaq_ntxequities_drop_asciidrop_v2_3.match_number.display = function(value)
  return "Match Number: "..value
end

-- Dissect: Match Number
nasdaq_ntxequities_drop_asciidrop_v2_3.match_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_3.match_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.match_number, range, value, "Match Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.match_number, range, value, "Match Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_ntxequities_drop_asciidrop_v2_3.experts.not_a_number, "Match Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_ntxequities_drop_asciidrop_v2_3.match_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.match_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: The event the line reports

nasdaq_ntxequities_drop_asciidrop_v2_3.message_type = {}

-- Size: Message Type
nasdaq_ntxequities_drop_asciidrop_v2_3.message_type.size = 1

-- Parse: Message Type
nasdaq_ntxequities_drop_asciidrop_v2_3.message_type.parse = TvbRange.string

-- Display: Message Type
nasdaq_ntxequities_drop_asciidrop_v2_3.message_type.labels = {
  ["A"] = "Message Type: New Order Accepted Message (A)",
  ["E"] = "Message Type: Existing Order Executed Message (E)",
  ["X"] = "Message Type: Existing Order Canceled Message (X)",
  ["B"] = "Message Type: Previous Execution Broken Message (B)",
  ["U"] = "Message Type: Existing Order Replaced Message (U)",
  ["M"] = "Message Type: Existing Order Modified Message (M)",
}

nasdaq_ntxequities_drop_asciidrop_v2_3.message_type.display = function(value)
  return nasdaq_ntxequities_drop_asciidrop_v2_3.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nasdaq_ntxequities_drop_asciidrop_v2_3.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_3.message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_drop_asciidrop_v2_3.message_type.parse(range)
  local display = nasdaq_ntxequities_drop_asciidrop_v2_3.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Minimum Quantity: Minimum executable quantity.

nasdaq_ntxequities_drop_asciidrop_v2_3.minimum_quantity = {}

-- Size: Minimum Quantity
nasdaq_ntxequities_drop_asciidrop_v2_3.minimum_quantity.size = 6

-- Display: Minimum Quantity
nasdaq_ntxequities_drop_asciidrop_v2_3.minimum_quantity.display = function(value)
  return "Minimum Quantity: "..value
end

-- Dissect: Minimum Quantity
nasdaq_ntxequities_drop_asciidrop_v2_3.minimum_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_3.minimum_quantity.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.minimum_quantity, range, value, "Minimum Quantity: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.minimum_quantity, range, value, "Minimum Quantity: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_ntxequities_drop_asciidrop_v2_3.experts.not_a_number, "Minimum Quantity is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_ntxequities_drop_asciidrop_v2_3.minimum_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.minimum_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: Login password

nasdaq_ntxequities_drop_asciidrop_v2_3.password = {}

-- Size: Password
nasdaq_ntxequities_drop_asciidrop_v2_3.password.size = 10

-- Display: Password
nasdaq_ntxequities_drop_asciidrop_v2_3.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
nasdaq_ntxequities_drop_asciidrop_v2_3.password.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_3.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxequities_drop_asciidrop_v2_3.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: For a new order accepted, the limit price of the order; for an execution, the execution
-- price; for a cancel, the limit price of the open order.

nasdaq_ntxequities_drop_asciidrop_v2_3.price = {}

-- Size: Price
nasdaq_ntxequities_drop_asciidrop_v2_3.price.size = 11

-- Display: Price
nasdaq_ntxequities_drop_asciidrop_v2_3.price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, nasdaq_ntxequities_drop_asciidrop_v2_3.price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Price: No Value"
  end

  return "Price: "..text
end

-- Dissect: Price
nasdaq_ntxequities_drop_asciidrop_v2_3.price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_3.price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.price, range, value, "Price: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_ntxequities_drop_asciidrop_v2_3.experts.not_a_number, "Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_ntxequities_drop_asciidrop_v2_3.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference: The order unique reference number assigned by Nasdaq to this order.

nasdaq_ntxequities_drop_asciidrop_v2_3.reference = {}

-- Size: Reference
nasdaq_ntxequities_drop_asciidrop_v2_3.reference.size = 12

-- Display: Reference
nasdaq_ntxequities_drop_asciidrop_v2_3.reference.display = function(value)
  return "Reference: "..value
end

-- Dissect: Reference
nasdaq_ntxequities_drop_asciidrop_v2_3.reference.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_3.reference.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.reference, range, value, "Reference: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.reference, range, value, "Reference: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_ntxequities_drop_asciidrop_v2_3.experts.not_a_number, "Reference is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_ntxequities_drop_asciidrop_v2_3.reference.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.reference, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Reason Code: Login Reject Codes

nasdaq_ntxequities_drop_asciidrop_v2_3.reject_reason_code = {}

-- Size: Reject Reason Code
nasdaq_ntxequities_drop_asciidrop_v2_3.reject_reason_code.size = 1

-- Parse: Reject Reason Code
nasdaq_ntxequities_drop_asciidrop_v2_3.reject_reason_code.parse = TvbRange.string

-- Display: Reject Reason Code
nasdaq_ntxequities_drop_asciidrop_v2_3.reject_reason_code.display = function(value)
  return "Reject Reason Code: "..value
end

-- Dissect: Reject Reason Code
nasdaq_ntxequities_drop_asciidrop_v2_3.reject_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_3.reject_reason_code.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_drop_asciidrop_v2_3.reject_reason_code.parse(range)
  local display = nasdaq_ntxequities_drop_asciidrop_v2_3.reject_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.reject_reason_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Replaced Token: The free form Token field as specified by the order entry firm when the order was
-- entered. Only used on a replaced message.

nasdaq_ntxequities_drop_asciidrop_v2_3.replaced_token = {}

-- Size: Replaced Token
nasdaq_ntxequities_drop_asciidrop_v2_3.replaced_token.size = 10

-- Display: Replaced Token
nasdaq_ntxequities_drop_asciidrop_v2_3.replaced_token.display = function(value)
  return "Replaced Token: "..value
end

-- Dissect: Replaced Token
nasdaq_ntxequities_drop_asciidrop_v2_3.replaced_token.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_3.replaced_token.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxequities_drop_asciidrop_v2_3.replaced_token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.replaced_token, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Sequence Number: Specifies the next sequence number in ASCII the client wants to
-- receive upon connection, or 0 to start receiving the most recently generated message.

nasdaq_ntxequities_drop_asciidrop_v2_3.requested_sequence_number = {}

-- Size: Requested Sequence Number
nasdaq_ntxequities_drop_asciidrop_v2_3.requested_sequence_number.size = 20

-- Display: Requested Sequence Number
nasdaq_ntxequities_drop_asciidrop_v2_3.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
nasdaq_ntxequities_drop_asciidrop_v2_3.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_3.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.requested_sequence_number, range, value, "Requested Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.requested_sequence_number, range, value, "Requested Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_ntxequities_drop_asciidrop_v2_3.experts.not_a_number, "Requested Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_ntxequities_drop_asciidrop_v2_3.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Session: Specifies the session the client would like to log into, or all blanks to log
-- into the currently active session.

nasdaq_ntxequities_drop_asciidrop_v2_3.requested_session = {}

-- Size: Requested Session
nasdaq_ntxequities_drop_asciidrop_v2_3.requested_session.size = 10

-- Display: Requested Session
nasdaq_ntxequities_drop_asciidrop_v2_3.requested_session.display = function(value)
  return "Requested Session: "..value
end

-- Dissect: Requested Session
nasdaq_ntxequities_drop_asciidrop_v2_3.requested_session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_3.requested_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_ntxequities_drop_asciidrop_v2_3.requested_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.requested_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Server Packet Type: Code identifying this packet type

nasdaq_ntxequities_drop_asciidrop_v2_3.server_packet_type = {}

-- Size: Server Packet Type
nasdaq_ntxequities_drop_asciidrop_v2_3.server_packet_type.size = 1

-- Parse: Server Packet Type
nasdaq_ntxequities_drop_asciidrop_v2_3.server_packet_type.parse = TvbRange.string

-- Display: Server Packet Type
nasdaq_ntxequities_drop_asciidrop_v2_3.server_packet_type.labels = {
  ["+"] = "Server Packet Type: Debug Packet (+)",
  ["A"] = "Server Packet Type: Login Accepted Packet (A)",
  ["J"] = "Server Packet Type: Login Rejected Packet (J)",
  ["S"] = "Server Packet Type: Sequenced Data Packet (S)",
  ["H"] = "Server Packet Type: Server Heartbeat Packet (H)",
}

nasdaq_ntxequities_drop_asciidrop_v2_3.server_packet_type.display = function(value)
  return nasdaq_ntxequities_drop_asciidrop_v2_3.server_packet_type.labels[value] or "Server Packet Type: Unknown("..value..")"
end

-- Dissect: Server Packet Type
nasdaq_ntxequities_drop_asciidrop_v2_3.server_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_3.server_packet_type.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_drop_asciidrop_v2_3.server_packet_type.parse(range)
  local display = nasdaq_ntxequities_drop_asciidrop_v2_3.server_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.server_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Shares: For a new order accept, the total number of shares entered; for a cancel, the incremental
-- number of shares canceled; for an execution, the incremental number of shares executed in this
-- trade; for a broken execution, the number of shares in the previously transmitted execution.

nasdaq_ntxequities_drop_asciidrop_v2_3.shares = {}

-- Size: Shares
nasdaq_ntxequities_drop_asciidrop_v2_3.shares.size = 6

-- Display: Shares
nasdaq_ntxequities_drop_asciidrop_v2_3.shares.display = function(value)
  return "Shares: "..value
end

-- Dissect: Shares
nasdaq_ntxequities_drop_asciidrop_v2_3.shares.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_3.shares.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.shares, range, value, "Shares: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.shares, range, value, "Shares: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_ntxequities_drop_asciidrop_v2_3.experts.not_a_number, "Shares is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_ntxequities_drop_asciidrop_v2_3.shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Soup Lf: Terminating line feed character

nasdaq_ntxequities_drop_asciidrop_v2_3.soup_lf = {}

-- Size: Soup Lf
nasdaq_ntxequities_drop_asciidrop_v2_3.soup_lf.size = 1

-- Parse: Soup Lf
nasdaq_ntxequities_drop_asciidrop_v2_3.soup_lf.parse = TvbRange.uint

-- Display: Soup Lf
nasdaq_ntxequities_drop_asciidrop_v2_3.soup_lf.display = function(value)
  if value == 10 then
    return "Soup Lf: Line Feed (10)"
  end

  return "Soup Lf: Unknown("..value..")"
end

-- Dissect: Soup Lf
nasdaq_ntxequities_drop_asciidrop_v2_3.soup_lf.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_3.soup_lf.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_drop_asciidrop_v2_3.soup_lf.parse(range)
  local display = nasdaq_ntxequities_drop_asciidrop_v2_3.soup_lf.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.soup_lf, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Source: The source of the order. Typically the account of the OUCH port used to enter the order,
-- but can also have the special value "$PHON " for orders received via the phone desk.

nasdaq_ntxequities_drop_asciidrop_v2_3.source = {}

-- Size: Source
nasdaq_ntxequities_drop_asciidrop_v2_3.source.size = 6

-- Display: Source
nasdaq_ntxequities_drop_asciidrop_v2_3.source.display = function(value)
  return "Source: "..value
end

-- Dissect: Source
nasdaq_ntxequities_drop_asciidrop_v2_3.source.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_3.source.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxequities_drop_asciidrop_v2_3.source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.source, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stock: The stock symbol.

nasdaq_ntxequities_drop_asciidrop_v2_3.stock = {}

-- Size: Stock
nasdaq_ntxequities_drop_asciidrop_v2_3.stock.size = 8

-- Display: Stock
nasdaq_ntxequities_drop_asciidrop_v2_3.stock.display = function(value)
  return "Stock: "..value
end

-- Dissect: Stock
nasdaq_ntxequities_drop_asciidrop_v2_3.stock.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_3.stock.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxequities_drop_asciidrop_v2_3.stock.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.stock, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Text: Free form human readable text

nasdaq_ntxequities_drop_asciidrop_v2_3.text = {}

-- Display: Text
nasdaq_ntxequities_drop_asciidrop_v2_3.text.display = function(value)
  return "Text: "..value
end

-- Dissect runtime sized field: Text
nasdaq_ntxequities_drop_asciidrop_v2_3.text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = nasdaq_ntxequities_drop_asciidrop_v2_3.text.display(value, packet, parent, size)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.text, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Time In Force: On messages other than executions and breaks the Match field carries the order's
-- Time in Force (TIF).

nasdaq_ntxequities_drop_asciidrop_v2_3.time_in_force = {}

-- Size: Time In Force
nasdaq_ntxequities_drop_asciidrop_v2_3.time_in_force.size = 12

-- Display: Time In Force
nasdaq_ntxequities_drop_asciidrop_v2_3.time_in_force.display = function(value)
  return "Time In Force: "..value
end

-- Dissect: Time In Force
nasdaq_ntxequities_drop_asciidrop_v2_3.time_in_force.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_3.time_in_force.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.time_in_force, range, value, "Time In Force: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.time_in_force, range, value, "Time In Force: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_ntxequities_drop_asciidrop_v2_3.experts.not_a_number, "Time In Force is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_ntxequities_drop_asciidrop_v2_3.time_in_force.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.time_in_force, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time Stamp: The time the event occurred, seconds past midnight Eastern with a written decimal
-- point and three decimals (milliseconds)

nasdaq_ntxequities_drop_asciidrop_v2_3.time_stamp = {}

-- Size: Time Stamp
nasdaq_ntxequities_drop_asciidrop_v2_3.time_stamp.size = 9

-- Display: Time Stamp
nasdaq_ntxequities_drop_asciidrop_v2_3.time_stamp.display = function(value)
  return "Time Stamp: "..value
end

-- Dissect: Time Stamp
nasdaq_ntxequities_drop_asciidrop_v2_3.time_stamp.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_3.time_stamp.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_ntxequities_drop_asciidrop_v2_3.time_stamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.time_stamp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Token: The free form Token field as specified by the order entry firm when the order was entered.

nasdaq_ntxequities_drop_asciidrop_v2_3.token = {}

-- Size: Token
nasdaq_ntxequities_drop_asciidrop_v2_3.token.size = 10

-- Display: Token
nasdaq_ntxequities_drop_asciidrop_v2_3.token.display = function(value)
  return "Token: "..value
end

-- Dissect: Token
nasdaq_ntxequities_drop_asciidrop_v2_3.token.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_3.token.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxequities_drop_asciidrop_v2_3.token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.token, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unsequenced Message: Raw unsequenced message bytes

nasdaq_ntxequities_drop_asciidrop_v2_3.unsequenced_message = {}

-- Display: Unsequenced Message
nasdaq_ntxequities_drop_asciidrop_v2_3.unsequenced_message.display = function(value)
  return "Unsequenced Message: "..value
end

-- Dissect runtime sized field: Unsequenced Message
nasdaq_ntxequities_drop_asciidrop_v2_3.unsequenced_message.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = nasdaq_ntxequities_drop_asciidrop_v2_3.unsequenced_message.display(value, packet, parent, size)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.unsequenced_message, range, range:raw(), display)

  return offset + size, value
end

-- ***********************************************************************
-- User: The free form User field as specified by the order entry firm when the order was entered.

nasdaq_ntxequities_drop_asciidrop_v2_3.user = {}

-- Size: User
nasdaq_ntxequities_drop_asciidrop_v2_3.user.size = 4

-- Display: User
nasdaq_ntxequities_drop_asciidrop_v2_3.user.display = function(value)
  return "User: "..value
end

-- Dissect: User
nasdaq_ntxequities_drop_asciidrop_v2_3.user.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_3.user.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxequities_drop_asciidrop_v2_3.user.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.user, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: Session username

nasdaq_ntxequities_drop_asciidrop_v2_3.username = {}

-- Size: Username
nasdaq_ntxequities_drop_asciidrop_v2_3.username.size = 6

-- Display: Username
nasdaq_ntxequities_drop_asciidrop_v2_3.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
nasdaq_ntxequities_drop_asciidrop_v2_3.username.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_3.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxequities_drop_asciidrop_v2_3.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.username, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nasdaq NtxEquities Drop AsciiDrop 2.3
-----------------------------------------------------------------------

-- ***********************************************************************
-- Existing Order Modified Message: Existing order modified.

nasdaq_ntxequities_drop_asciidrop_v2_3.existing_order_modified_message = {}

-- Size: Existing Order Modified Message
nasdaq_ntxequities_drop_asciidrop_v2_3.existing_order_modified_message.size =
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.source.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.user.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.token.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.replaced_token.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.buy_sell.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.shares.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.stock.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.price.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.firm.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.reference.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.time_in_force.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.capacity.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.liquidity_code.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.clearing_code.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.iso_flag.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.display.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.bbo_weighting_indicator.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.minimum_quantity.size

-- Display: Existing Order Modified Message
nasdaq_ntxequities_drop_asciidrop_v2_3.existing_order_modified_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Existing Order Modified Message
nasdaq_ntxequities_drop_asciidrop_v2_3.existing_order_modified_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Separator 1: 1 byte separator, stepped over
  index = index + 1

  -- Source: Alphanumeric
  index, source = nasdaq_ntxequities_drop_asciidrop_v2_3.source.dissect(buffer, index, packet, parent)

  -- Separator 2: 1 byte separator, stepped over
  index = index + 1

  -- User: Alphanumeric
  index, user = nasdaq_ntxequities_drop_asciidrop_v2_3.user.dissect(buffer, index, packet, parent)

  -- Separator 3: 1 byte separator, stepped over
  index = index + 1

  -- Token: Alphanumeric
  index, token = nasdaq_ntxequities_drop_asciidrop_v2_3.token.dissect(buffer, index, packet, parent)

  -- Separator 4: 1 byte separator, stepped over
  index = index + 1

  -- Replaced Token: Alphanumeric
  index, replaced_token = nasdaq_ntxequities_drop_asciidrop_v2_3.replaced_token.dissect(buffer, index, packet, parent)

  -- Separator 5: 1 byte separator, stepped over
  index = index + 1

  -- Buy Sell: Alpha
  index, buy_sell = nasdaq_ntxequities_drop_asciidrop_v2_3.buy_sell.dissect(buffer, index, packet, parent)

  -- Separator 6: 1 byte separator, stepped over
  index = index + 1

  -- Shares: Numeric
  index, shares = nasdaq_ntxequities_drop_asciidrop_v2_3.shares.dissect(buffer, index, packet, parent)

  -- Separator 7: 1 byte separator, stepped over
  index = index + 1

  -- Stock: Alpha
  index, stock = nasdaq_ntxequities_drop_asciidrop_v2_3.stock.dissect(buffer, index, packet, parent)

  -- Separator 8: 1 byte separator, stepped over
  index = index + 1

  -- Price: Numeric
  index, price = nasdaq_ntxequities_drop_asciidrop_v2_3.price.dissect(buffer, index, packet, parent)

  -- Separator 9: 1 byte separator, stepped over
  index = index + 1

  -- Firm: Alpha
  index, firm = nasdaq_ntxequities_drop_asciidrop_v2_3.firm.dissect(buffer, index, packet, parent)

  -- Separator 10: 1 byte separator, stepped over
  index = index + 1

  -- Reference: Numeric
  index, reference = nasdaq_ntxequities_drop_asciidrop_v2_3.reference.dissect(buffer, index, packet, parent)

  -- Separator 11: 1 byte separator, stepped over
  index = index + 1

  -- Time In Force: Numeric
  index, time_in_force = nasdaq_ntxequities_drop_asciidrop_v2_3.time_in_force.dissect(buffer, index, packet, parent)

  -- Separator 12: 1 byte separator, stepped over
  index = index + 1

  -- Capacity: Alpha
  index, capacity = nasdaq_ntxequities_drop_asciidrop_v2_3.capacity.dissect(buffer, index, packet, parent)

  -- Separator 13: 1 byte separator, stepped over
  index = index + 1

  -- Liquidity Code: Alpha
  index, liquidity_code = nasdaq_ntxequities_drop_asciidrop_v2_3.liquidity_code.dissect(buffer, index, packet, parent)

  -- Separator 14: 1 byte separator, stepped over
  index = index + 1

  -- Clearing Code: Alpha
  index, clearing_code = nasdaq_ntxequities_drop_asciidrop_v2_3.clearing_code.dissect(buffer, index, packet, parent)

  -- Separator 15: 1 byte separator, stepped over
  index = index + 1

  -- Iso Flag: Alpha
  index, iso_flag = nasdaq_ntxequities_drop_asciidrop_v2_3.iso_flag.dissect(buffer, index, packet, parent)

  -- Separator 16: 1 byte separator, stepped over
  index = index + 1

  -- Display: Alpha
  index, display = nasdaq_ntxequities_drop_asciidrop_v2_3.display.dissect(buffer, index, packet, parent)

  -- Separator 17: 1 byte separator, stepped over
  index = index + 1

  -- Bbo Weighting Indicator: Numeric
  index, bbo_weighting_indicator = nasdaq_ntxequities_drop_asciidrop_v2_3.bbo_weighting_indicator.dissect(buffer, index, packet, parent)

  -- Separator 18: 1 byte separator, stepped over
  index = index + 1

  -- Minimum Quantity: Numeric
  index, minimum_quantity = nasdaq_ntxequities_drop_asciidrop_v2_3.minimum_quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Existing Order Modified Message
nasdaq_ntxequities_drop_asciidrop_v2_3.existing_order_modified_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.existing_order_modified_message, buffer(offset, 0))
    local index = nasdaq_ntxequities_drop_asciidrop_v2_3.existing_order_modified_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxequities_drop_asciidrop_v2_3.existing_order_modified_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxequities_drop_asciidrop_v2_3.existing_order_modified_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Existing Order Replaced Message: Existing order replaced.

nasdaq_ntxequities_drop_asciidrop_v2_3.existing_order_replaced_message = {}

-- Size: Existing Order Replaced Message
nasdaq_ntxequities_drop_asciidrop_v2_3.existing_order_replaced_message.size =
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.source.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.user.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.token.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.replaced_token.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.buy_sell.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.shares.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.stock.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.price.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.firm.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.reference.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.time_in_force.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.capacity.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.liquidity_code.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.clearing_code.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.iso_flag.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.display.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.bbo_weighting_indicator.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.minimum_quantity.size

-- Display: Existing Order Replaced Message
nasdaq_ntxequities_drop_asciidrop_v2_3.existing_order_replaced_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Existing Order Replaced Message
nasdaq_ntxequities_drop_asciidrop_v2_3.existing_order_replaced_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Separator 1: 1 byte separator, stepped over
  index = index + 1

  -- Source: Alphanumeric
  index, source = nasdaq_ntxequities_drop_asciidrop_v2_3.source.dissect(buffer, index, packet, parent)

  -- Separator 2: 1 byte separator, stepped over
  index = index + 1

  -- User: Alphanumeric
  index, user = nasdaq_ntxequities_drop_asciidrop_v2_3.user.dissect(buffer, index, packet, parent)

  -- Separator 3: 1 byte separator, stepped over
  index = index + 1

  -- Token: Alphanumeric
  index, token = nasdaq_ntxequities_drop_asciidrop_v2_3.token.dissect(buffer, index, packet, parent)

  -- Separator 4: 1 byte separator, stepped over
  index = index + 1

  -- Replaced Token: Alphanumeric
  index, replaced_token = nasdaq_ntxequities_drop_asciidrop_v2_3.replaced_token.dissect(buffer, index, packet, parent)

  -- Separator 5: 1 byte separator, stepped over
  index = index + 1

  -- Buy Sell: Alpha
  index, buy_sell = nasdaq_ntxequities_drop_asciidrop_v2_3.buy_sell.dissect(buffer, index, packet, parent)

  -- Separator 6: 1 byte separator, stepped over
  index = index + 1

  -- Shares: Numeric
  index, shares = nasdaq_ntxequities_drop_asciidrop_v2_3.shares.dissect(buffer, index, packet, parent)

  -- Separator 7: 1 byte separator, stepped over
  index = index + 1

  -- Stock: Alpha
  index, stock = nasdaq_ntxequities_drop_asciidrop_v2_3.stock.dissect(buffer, index, packet, parent)

  -- Separator 8: 1 byte separator, stepped over
  index = index + 1

  -- Price: Numeric
  index, price = nasdaq_ntxequities_drop_asciidrop_v2_3.price.dissect(buffer, index, packet, parent)

  -- Separator 9: 1 byte separator, stepped over
  index = index + 1

  -- Firm: Alpha
  index, firm = nasdaq_ntxequities_drop_asciidrop_v2_3.firm.dissect(buffer, index, packet, parent)

  -- Separator 10: 1 byte separator, stepped over
  index = index + 1

  -- Reference: Numeric
  index, reference = nasdaq_ntxequities_drop_asciidrop_v2_3.reference.dissect(buffer, index, packet, parent)

  -- Separator 11: 1 byte separator, stepped over
  index = index + 1

  -- Time In Force: Numeric
  index, time_in_force = nasdaq_ntxequities_drop_asciidrop_v2_3.time_in_force.dissect(buffer, index, packet, parent)

  -- Separator 12: 1 byte separator, stepped over
  index = index + 1

  -- Capacity: Alpha
  index, capacity = nasdaq_ntxequities_drop_asciidrop_v2_3.capacity.dissect(buffer, index, packet, parent)

  -- Separator 13: 1 byte separator, stepped over
  index = index + 1

  -- Liquidity Code: Alpha
  index, liquidity_code = nasdaq_ntxequities_drop_asciidrop_v2_3.liquidity_code.dissect(buffer, index, packet, parent)

  -- Separator 14: 1 byte separator, stepped over
  index = index + 1

  -- Clearing Code: Alpha
  index, clearing_code = nasdaq_ntxequities_drop_asciidrop_v2_3.clearing_code.dissect(buffer, index, packet, parent)

  -- Separator 15: 1 byte separator, stepped over
  index = index + 1

  -- Iso Flag: Alpha
  index, iso_flag = nasdaq_ntxequities_drop_asciidrop_v2_3.iso_flag.dissect(buffer, index, packet, parent)

  -- Separator 16: 1 byte separator, stepped over
  index = index + 1

  -- Display: Alpha
  index, display = nasdaq_ntxequities_drop_asciidrop_v2_3.display.dissect(buffer, index, packet, parent)

  -- Separator 17: 1 byte separator, stepped over
  index = index + 1

  -- Bbo Weighting Indicator: Numeric
  index, bbo_weighting_indicator = nasdaq_ntxequities_drop_asciidrop_v2_3.bbo_weighting_indicator.dissect(buffer, index, packet, parent)

  -- Separator 18: 1 byte separator, stepped over
  index = index + 1

  -- Minimum Quantity: Numeric
  index, minimum_quantity = nasdaq_ntxequities_drop_asciidrop_v2_3.minimum_quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Existing Order Replaced Message
nasdaq_ntxequities_drop_asciidrop_v2_3.existing_order_replaced_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.existing_order_replaced_message, buffer(offset, 0))
    local index = nasdaq_ntxequities_drop_asciidrop_v2_3.existing_order_replaced_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxequities_drop_asciidrop_v2_3.existing_order_replaced_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxequities_drop_asciidrop_v2_3.existing_order_replaced_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Previous Execution Broken Message: Previous execution broken.

nasdaq_ntxequities_drop_asciidrop_v2_3.previous_execution_broken_message = {}

-- Size: Previous Execution Broken Message
nasdaq_ntxequities_drop_asciidrop_v2_3.previous_execution_broken_message.size =
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.source.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.user.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.token.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.replaced_token.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.buy_sell.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.shares.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.stock.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.price.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.firm.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.reference.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.match_number.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.capacity.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.liquidity_code.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.clearing_code.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.iso_flag.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.display.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.bbo_weighting_indicator.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.minimum_quantity.size

-- Display: Previous Execution Broken Message
nasdaq_ntxequities_drop_asciidrop_v2_3.previous_execution_broken_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Previous Execution Broken Message
nasdaq_ntxequities_drop_asciidrop_v2_3.previous_execution_broken_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Separator 1: 1 byte separator, stepped over
  index = index + 1

  -- Source: Alphanumeric
  index, source = nasdaq_ntxequities_drop_asciidrop_v2_3.source.dissect(buffer, index, packet, parent)

  -- Separator 2: 1 byte separator, stepped over
  index = index + 1

  -- User: Alphanumeric
  index, user = nasdaq_ntxequities_drop_asciidrop_v2_3.user.dissect(buffer, index, packet, parent)

  -- Separator 3: 1 byte separator, stepped over
  index = index + 1

  -- Token: Alphanumeric
  index, token = nasdaq_ntxequities_drop_asciidrop_v2_3.token.dissect(buffer, index, packet, parent)

  -- Separator 4: 1 byte separator, stepped over
  index = index + 1

  -- Replaced Token: Alphanumeric
  index, replaced_token = nasdaq_ntxequities_drop_asciidrop_v2_3.replaced_token.dissect(buffer, index, packet, parent)

  -- Separator 5: 1 byte separator, stepped over
  index = index + 1

  -- Buy Sell: Alpha
  index, buy_sell = nasdaq_ntxequities_drop_asciidrop_v2_3.buy_sell.dissect(buffer, index, packet, parent)

  -- Separator 6: 1 byte separator, stepped over
  index = index + 1

  -- Shares: Numeric
  index, shares = nasdaq_ntxequities_drop_asciidrop_v2_3.shares.dissect(buffer, index, packet, parent)

  -- Separator 7: 1 byte separator, stepped over
  index = index + 1

  -- Stock: Alpha
  index, stock = nasdaq_ntxequities_drop_asciidrop_v2_3.stock.dissect(buffer, index, packet, parent)

  -- Separator 8: 1 byte separator, stepped over
  index = index + 1

  -- Price: Numeric
  index, price = nasdaq_ntxequities_drop_asciidrop_v2_3.price.dissect(buffer, index, packet, parent)

  -- Separator 9: 1 byte separator, stepped over
  index = index + 1

  -- Firm: Alpha
  index, firm = nasdaq_ntxequities_drop_asciidrop_v2_3.firm.dissect(buffer, index, packet, parent)

  -- Separator 10: 1 byte separator, stepped over
  index = index + 1

  -- Reference: Numeric
  index, reference = nasdaq_ntxequities_drop_asciidrop_v2_3.reference.dissect(buffer, index, packet, parent)

  -- Separator 11: 1 byte separator, stepped over
  index = index + 1

  -- Match Number: Numeric
  index, match_number = nasdaq_ntxequities_drop_asciidrop_v2_3.match_number.dissect(buffer, index, packet, parent)

  -- Separator 12: 1 byte separator, stepped over
  index = index + 1

  -- Capacity: Alpha
  index, capacity = nasdaq_ntxequities_drop_asciidrop_v2_3.capacity.dissect(buffer, index, packet, parent)

  -- Separator 13: 1 byte separator, stepped over
  index = index + 1

  -- Liquidity Code: Alpha
  index, liquidity_code = nasdaq_ntxequities_drop_asciidrop_v2_3.liquidity_code.dissect(buffer, index, packet, parent)

  -- Separator 14: 1 byte separator, stepped over
  index = index + 1

  -- Clearing Code: Alpha
  index, clearing_code = nasdaq_ntxequities_drop_asciidrop_v2_3.clearing_code.dissect(buffer, index, packet, parent)

  -- Separator 15: 1 byte separator, stepped over
  index = index + 1

  -- Iso Flag: Alpha
  index, iso_flag = nasdaq_ntxequities_drop_asciidrop_v2_3.iso_flag.dissect(buffer, index, packet, parent)

  -- Separator 16: 1 byte separator, stepped over
  index = index + 1

  -- Display: Alpha
  index, display = nasdaq_ntxequities_drop_asciidrop_v2_3.display.dissect(buffer, index, packet, parent)

  -- Separator 17: 1 byte separator, stepped over
  index = index + 1

  -- Bbo Weighting Indicator: Numeric
  index, bbo_weighting_indicator = nasdaq_ntxequities_drop_asciidrop_v2_3.bbo_weighting_indicator.dissect(buffer, index, packet, parent)

  -- Separator 18: 1 byte separator, stepped over
  index = index + 1

  -- Minimum Quantity: Numeric
  index, minimum_quantity = nasdaq_ntxequities_drop_asciidrop_v2_3.minimum_quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Previous Execution Broken Message
nasdaq_ntxequities_drop_asciidrop_v2_3.previous_execution_broken_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.previous_execution_broken_message, buffer(offset, 0))
    local index = nasdaq_ntxequities_drop_asciidrop_v2_3.previous_execution_broken_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxequities_drop_asciidrop_v2_3.previous_execution_broken_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxequities_drop_asciidrop_v2_3.previous_execution_broken_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Existing Order Canceled Message: Existing order canceled.

nasdaq_ntxequities_drop_asciidrop_v2_3.existing_order_canceled_message = {}

-- Size: Existing Order Canceled Message
nasdaq_ntxequities_drop_asciidrop_v2_3.existing_order_canceled_message.size =
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.source.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.user.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.token.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.replaced_token.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.buy_sell.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.shares.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.stock.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.price.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.firm.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.reference.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.time_in_force.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.capacity.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.liquidity_code.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.clearing_code.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.iso_flag.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.display.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.bbo_weighting_indicator.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.minimum_quantity.size

-- Display: Existing Order Canceled Message
nasdaq_ntxequities_drop_asciidrop_v2_3.existing_order_canceled_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Existing Order Canceled Message
nasdaq_ntxequities_drop_asciidrop_v2_3.existing_order_canceled_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Separator 1: 1 byte separator, stepped over
  index = index + 1

  -- Source: Alphanumeric
  index, source = nasdaq_ntxequities_drop_asciidrop_v2_3.source.dissect(buffer, index, packet, parent)

  -- Separator 2: 1 byte separator, stepped over
  index = index + 1

  -- User: Alphanumeric
  index, user = nasdaq_ntxequities_drop_asciidrop_v2_3.user.dissect(buffer, index, packet, parent)

  -- Separator 3: 1 byte separator, stepped over
  index = index + 1

  -- Token: Alphanumeric
  index, token = nasdaq_ntxequities_drop_asciidrop_v2_3.token.dissect(buffer, index, packet, parent)

  -- Separator 4: 1 byte separator, stepped over
  index = index + 1

  -- Replaced Token: Alphanumeric
  index, replaced_token = nasdaq_ntxequities_drop_asciidrop_v2_3.replaced_token.dissect(buffer, index, packet, parent)

  -- Separator 5: 1 byte separator, stepped over
  index = index + 1

  -- Buy Sell: Alpha
  index, buy_sell = nasdaq_ntxequities_drop_asciidrop_v2_3.buy_sell.dissect(buffer, index, packet, parent)

  -- Separator 6: 1 byte separator, stepped over
  index = index + 1

  -- Shares: Numeric
  index, shares = nasdaq_ntxequities_drop_asciidrop_v2_3.shares.dissect(buffer, index, packet, parent)

  -- Separator 7: 1 byte separator, stepped over
  index = index + 1

  -- Stock: Alpha
  index, stock = nasdaq_ntxequities_drop_asciidrop_v2_3.stock.dissect(buffer, index, packet, parent)

  -- Separator 8: 1 byte separator, stepped over
  index = index + 1

  -- Price: Numeric
  index, price = nasdaq_ntxequities_drop_asciidrop_v2_3.price.dissect(buffer, index, packet, parent)

  -- Separator 9: 1 byte separator, stepped over
  index = index + 1

  -- Firm: Alpha
  index, firm = nasdaq_ntxequities_drop_asciidrop_v2_3.firm.dissect(buffer, index, packet, parent)

  -- Separator 10: 1 byte separator, stepped over
  index = index + 1

  -- Reference: Numeric
  index, reference = nasdaq_ntxequities_drop_asciidrop_v2_3.reference.dissect(buffer, index, packet, parent)

  -- Separator 11: 1 byte separator, stepped over
  index = index + 1

  -- Time In Force: Numeric
  index, time_in_force = nasdaq_ntxequities_drop_asciidrop_v2_3.time_in_force.dissect(buffer, index, packet, parent)

  -- Separator 12: 1 byte separator, stepped over
  index = index + 1

  -- Capacity: Alpha
  index, capacity = nasdaq_ntxequities_drop_asciidrop_v2_3.capacity.dissect(buffer, index, packet, parent)

  -- Separator 13: 1 byte separator, stepped over
  index = index + 1

  -- Liquidity Code: Alpha
  index, liquidity_code = nasdaq_ntxequities_drop_asciidrop_v2_3.liquidity_code.dissect(buffer, index, packet, parent)

  -- Separator 14: 1 byte separator, stepped over
  index = index + 1

  -- Clearing Code: Alpha
  index, clearing_code = nasdaq_ntxequities_drop_asciidrop_v2_3.clearing_code.dissect(buffer, index, packet, parent)

  -- Separator 15: 1 byte separator, stepped over
  index = index + 1

  -- Iso Flag: Alpha
  index, iso_flag = nasdaq_ntxequities_drop_asciidrop_v2_3.iso_flag.dissect(buffer, index, packet, parent)

  -- Separator 16: 1 byte separator, stepped over
  index = index + 1

  -- Display: Alpha
  index, display = nasdaq_ntxequities_drop_asciidrop_v2_3.display.dissect(buffer, index, packet, parent)

  -- Separator 17: 1 byte separator, stepped over
  index = index + 1

  -- Bbo Weighting Indicator: Numeric
  index, bbo_weighting_indicator = nasdaq_ntxequities_drop_asciidrop_v2_3.bbo_weighting_indicator.dissect(buffer, index, packet, parent)

  -- Separator 18: 1 byte separator, stepped over
  index = index + 1

  -- Minimum Quantity: Numeric
  index, minimum_quantity = nasdaq_ntxequities_drop_asciidrop_v2_3.minimum_quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Existing Order Canceled Message
nasdaq_ntxequities_drop_asciidrop_v2_3.existing_order_canceled_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.existing_order_canceled_message, buffer(offset, 0))
    local index = nasdaq_ntxequities_drop_asciidrop_v2_3.existing_order_canceled_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxequities_drop_asciidrop_v2_3.existing_order_canceled_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxequities_drop_asciidrop_v2_3.existing_order_canceled_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Existing Order Executed Message: Existing order executed.

nasdaq_ntxequities_drop_asciidrop_v2_3.existing_order_executed_message = {}

-- Size: Existing Order Executed Message
nasdaq_ntxequities_drop_asciidrop_v2_3.existing_order_executed_message.size =
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.source.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.user.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.token.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.replaced_token.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.buy_sell.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.shares.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.stock.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.price.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.firm.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.reference.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.match_number.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.capacity.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.liquidity_code.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.clearing_code.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.iso_flag.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.display.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.bbo_weighting_indicator.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.minimum_quantity.size

-- Display: Existing Order Executed Message
nasdaq_ntxequities_drop_asciidrop_v2_3.existing_order_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Existing Order Executed Message
nasdaq_ntxequities_drop_asciidrop_v2_3.existing_order_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Separator 1: 1 byte separator, stepped over
  index = index + 1

  -- Source: Alphanumeric
  index, source = nasdaq_ntxequities_drop_asciidrop_v2_3.source.dissect(buffer, index, packet, parent)

  -- Separator 2: 1 byte separator, stepped over
  index = index + 1

  -- User: Alphanumeric
  index, user = nasdaq_ntxequities_drop_asciidrop_v2_3.user.dissect(buffer, index, packet, parent)

  -- Separator 3: 1 byte separator, stepped over
  index = index + 1

  -- Token: Alphanumeric
  index, token = nasdaq_ntxequities_drop_asciidrop_v2_3.token.dissect(buffer, index, packet, parent)

  -- Separator 4: 1 byte separator, stepped over
  index = index + 1

  -- Replaced Token: Alphanumeric
  index, replaced_token = nasdaq_ntxequities_drop_asciidrop_v2_3.replaced_token.dissect(buffer, index, packet, parent)

  -- Separator 5: 1 byte separator, stepped over
  index = index + 1

  -- Buy Sell: Alpha
  index, buy_sell = nasdaq_ntxequities_drop_asciidrop_v2_3.buy_sell.dissect(buffer, index, packet, parent)

  -- Separator 6: 1 byte separator, stepped over
  index = index + 1

  -- Shares: Numeric
  index, shares = nasdaq_ntxequities_drop_asciidrop_v2_3.shares.dissect(buffer, index, packet, parent)

  -- Separator 7: 1 byte separator, stepped over
  index = index + 1

  -- Stock: Alpha
  index, stock = nasdaq_ntxequities_drop_asciidrop_v2_3.stock.dissect(buffer, index, packet, parent)

  -- Separator 8: 1 byte separator, stepped over
  index = index + 1

  -- Price: Numeric
  index, price = nasdaq_ntxequities_drop_asciidrop_v2_3.price.dissect(buffer, index, packet, parent)

  -- Separator 9: 1 byte separator, stepped over
  index = index + 1

  -- Firm: Alpha
  index, firm = nasdaq_ntxequities_drop_asciidrop_v2_3.firm.dissect(buffer, index, packet, parent)

  -- Separator 10: 1 byte separator, stepped over
  index = index + 1

  -- Reference: Numeric
  index, reference = nasdaq_ntxequities_drop_asciidrop_v2_3.reference.dissect(buffer, index, packet, parent)

  -- Separator 11: 1 byte separator, stepped over
  index = index + 1

  -- Match Number: Numeric
  index, match_number = nasdaq_ntxequities_drop_asciidrop_v2_3.match_number.dissect(buffer, index, packet, parent)

  -- Separator 12: 1 byte separator, stepped over
  index = index + 1

  -- Capacity: Alpha
  index, capacity = nasdaq_ntxequities_drop_asciidrop_v2_3.capacity.dissect(buffer, index, packet, parent)

  -- Separator 13: 1 byte separator, stepped over
  index = index + 1

  -- Liquidity Code: Alpha
  index, liquidity_code = nasdaq_ntxequities_drop_asciidrop_v2_3.liquidity_code.dissect(buffer, index, packet, parent)

  -- Separator 14: 1 byte separator, stepped over
  index = index + 1

  -- Clearing Code: Alpha
  index, clearing_code = nasdaq_ntxequities_drop_asciidrop_v2_3.clearing_code.dissect(buffer, index, packet, parent)

  -- Separator 15: 1 byte separator, stepped over
  index = index + 1

  -- Iso Flag: Alpha
  index, iso_flag = nasdaq_ntxequities_drop_asciidrop_v2_3.iso_flag.dissect(buffer, index, packet, parent)

  -- Separator 16: 1 byte separator, stepped over
  index = index + 1

  -- Display: Alpha
  index, display = nasdaq_ntxequities_drop_asciidrop_v2_3.display.dissect(buffer, index, packet, parent)

  -- Separator 17: 1 byte separator, stepped over
  index = index + 1

  -- Bbo Weighting Indicator: Numeric
  index, bbo_weighting_indicator = nasdaq_ntxequities_drop_asciidrop_v2_3.bbo_weighting_indicator.dissect(buffer, index, packet, parent)

  -- Separator 18: 1 byte separator, stepped over
  index = index + 1

  -- Minimum Quantity: Numeric
  index, minimum_quantity = nasdaq_ntxequities_drop_asciidrop_v2_3.minimum_quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Existing Order Executed Message
nasdaq_ntxequities_drop_asciidrop_v2_3.existing_order_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.existing_order_executed_message, buffer(offset, 0))
    local index = nasdaq_ntxequities_drop_asciidrop_v2_3.existing_order_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxequities_drop_asciidrop_v2_3.existing_order_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxequities_drop_asciidrop_v2_3.existing_order_executed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- New Order Accepted Message: New order accepted.

nasdaq_ntxequities_drop_asciidrop_v2_3.new_order_accepted_message = {}

-- Size: New Order Accepted Message
nasdaq_ntxequities_drop_asciidrop_v2_3.new_order_accepted_message.size =
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.source.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.user.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.token.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.replaced_token.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.buy_sell.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.shares.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.stock.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.price.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.firm.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.reference.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.time_in_force.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.capacity.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.liquidity_code.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.clearing_code.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.iso_flag.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.display.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.bbo_weighting_indicator.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.minimum_quantity.size

-- Display: New Order Accepted Message
nasdaq_ntxequities_drop_asciidrop_v2_3.new_order_accepted_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Accepted Message
nasdaq_ntxequities_drop_asciidrop_v2_3.new_order_accepted_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Separator 1: 1 byte separator, stepped over
  index = index + 1

  -- Source: Alphanumeric
  index, source = nasdaq_ntxequities_drop_asciidrop_v2_3.source.dissect(buffer, index, packet, parent)

  -- Separator 2: 1 byte separator, stepped over
  index = index + 1

  -- User: Alphanumeric
  index, user = nasdaq_ntxequities_drop_asciidrop_v2_3.user.dissect(buffer, index, packet, parent)

  -- Separator 3: 1 byte separator, stepped over
  index = index + 1

  -- Token: Alphanumeric
  index, token = nasdaq_ntxequities_drop_asciidrop_v2_3.token.dissect(buffer, index, packet, parent)

  -- Separator 4: 1 byte separator, stepped over
  index = index + 1

  -- Replaced Token: Alphanumeric
  index, replaced_token = nasdaq_ntxequities_drop_asciidrop_v2_3.replaced_token.dissect(buffer, index, packet, parent)

  -- Separator 5: 1 byte separator, stepped over
  index = index + 1

  -- Buy Sell: Alpha
  index, buy_sell = nasdaq_ntxequities_drop_asciidrop_v2_3.buy_sell.dissect(buffer, index, packet, parent)

  -- Separator 6: 1 byte separator, stepped over
  index = index + 1

  -- Shares: Numeric
  index, shares = nasdaq_ntxequities_drop_asciidrop_v2_3.shares.dissect(buffer, index, packet, parent)

  -- Separator 7: 1 byte separator, stepped over
  index = index + 1

  -- Stock: Alpha
  index, stock = nasdaq_ntxequities_drop_asciidrop_v2_3.stock.dissect(buffer, index, packet, parent)

  -- Separator 8: 1 byte separator, stepped over
  index = index + 1

  -- Price: Numeric
  index, price = nasdaq_ntxequities_drop_asciidrop_v2_3.price.dissect(buffer, index, packet, parent)

  -- Separator 9: 1 byte separator, stepped over
  index = index + 1

  -- Firm: Alpha
  index, firm = nasdaq_ntxequities_drop_asciidrop_v2_3.firm.dissect(buffer, index, packet, parent)

  -- Separator 10: 1 byte separator, stepped over
  index = index + 1

  -- Reference: Numeric
  index, reference = nasdaq_ntxequities_drop_asciidrop_v2_3.reference.dissect(buffer, index, packet, parent)

  -- Separator 11: 1 byte separator, stepped over
  index = index + 1

  -- Time In Force: Numeric
  index, time_in_force = nasdaq_ntxequities_drop_asciidrop_v2_3.time_in_force.dissect(buffer, index, packet, parent)

  -- Separator 12: 1 byte separator, stepped over
  index = index + 1

  -- Capacity: Alpha
  index, capacity = nasdaq_ntxequities_drop_asciidrop_v2_3.capacity.dissect(buffer, index, packet, parent)

  -- Separator 13: 1 byte separator, stepped over
  index = index + 1

  -- Liquidity Code: Alpha
  index, liquidity_code = nasdaq_ntxequities_drop_asciidrop_v2_3.liquidity_code.dissect(buffer, index, packet, parent)

  -- Separator 14: 1 byte separator, stepped over
  index = index + 1

  -- Clearing Code: Alpha
  index, clearing_code = nasdaq_ntxequities_drop_asciidrop_v2_3.clearing_code.dissect(buffer, index, packet, parent)

  -- Separator 15: 1 byte separator, stepped over
  index = index + 1

  -- Iso Flag: Alpha
  index, iso_flag = nasdaq_ntxequities_drop_asciidrop_v2_3.iso_flag.dissect(buffer, index, packet, parent)

  -- Separator 16: 1 byte separator, stepped over
  index = index + 1

  -- Display: Alpha
  index, display = nasdaq_ntxequities_drop_asciidrop_v2_3.display.dissect(buffer, index, packet, parent)

  -- Separator 17: 1 byte separator, stepped over
  index = index + 1

  -- Bbo Weighting Indicator: Numeric
  index, bbo_weighting_indicator = nasdaq_ntxequities_drop_asciidrop_v2_3.bbo_weighting_indicator.dissect(buffer, index, packet, parent)

  -- Separator 18: 1 byte separator, stepped over
  index = index + 1

  -- Minimum Quantity: Numeric
  index, minimum_quantity = nasdaq_ntxequities_drop_asciidrop_v2_3.minimum_quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Order Accepted Message
nasdaq_ntxequities_drop_asciidrop_v2_3.new_order_accepted_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.new_order_accepted_message, buffer(offset, 0))
    local index = nasdaq_ntxequities_drop_asciidrop_v2_3.new_order_accepted_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxequities_drop_asciidrop_v2_3.new_order_accepted_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxequities_drop_asciidrop_v2_3.new_order_accepted_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequenced Message: Branch

nasdaq_ntxequities_drop_asciidrop_v2_3.sequenced_message = {}

-- Dispatch: Sequenced Message
nasdaq_ntxequities_drop_asciidrop_v2_3.sequenced_message.dispatch = {
  ["A"] = nasdaq_ntxequities_drop_asciidrop_v2_3.new_order_accepted_message.dissect,
  ["E"] = nasdaq_ntxequities_drop_asciidrop_v2_3.existing_order_executed_message.dissect,
  ["X"] = nasdaq_ntxequities_drop_asciidrop_v2_3.existing_order_canceled_message.dissect,
  ["B"] = nasdaq_ntxequities_drop_asciidrop_v2_3.previous_execution_broken_message.dissect,
  ["U"] = nasdaq_ntxequities_drop_asciidrop_v2_3.existing_order_replaced_message.dissect,
  ["M"] = nasdaq_ntxequities_drop_asciidrop_v2_3.existing_order_modified_message.dissect,
}

-- Dissect: Sequenced Message
nasdaq_ntxequities_drop_asciidrop_v2_3.sequenced_message.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nasdaq_ntxequities_drop_asciidrop_v2_3.sequenced_message.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Sequenced Message Header: Time Stamp and Type opening every Drop message line

nasdaq_ntxequities_drop_asciidrop_v2_3.sequenced_message_header = {}

-- Size: Sequenced Message Header
nasdaq_ntxequities_drop_asciidrop_v2_3.sequenced_message_header.size =
  nasdaq_ntxequities_drop_asciidrop_v2_3.time_stamp.size + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.comma.size + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.message_type.size

-- Display: Sequenced Message Header
nasdaq_ntxequities_drop_asciidrop_v2_3.sequenced_message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Message Header
nasdaq_ntxequities_drop_asciidrop_v2_3.sequenced_message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Stamp: 9 Byte Ascii String
  index, time_stamp = nasdaq_ntxequities_drop_asciidrop_v2_3.time_stamp.dissect(buffer, index, packet, parent)

  -- Comma: 1 Byte Ascii String
  index, comma = nasdaq_ntxequities_drop_asciidrop_v2_3.comma.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 6 values
  index, message_type = nasdaq_ntxequities_drop_asciidrop_v2_3.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequenced Message Header
nasdaq_ntxequities_drop_asciidrop_v2_3.sequenced_message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.sequenced_message_header, buffer(offset, 0))
    local index = nasdaq_ntxequities_drop_asciidrop_v2_3.sequenced_message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxequities_drop_asciidrop_v2_3.sequenced_message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxequities_drop_asciidrop_v2_3.sequenced_message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequenced Data Packet: The Sequenced Data Packets act as an envelope to carry the actual
-- sequenced data messages that are transferred from the server to the client. Each Sequenced Data
-- Packet carries one message from the higher-lever protocol.

nasdaq_ntxequities_drop_asciidrop_v2_3.sequenced_data_packet = {}

-- Calculate size of: Sequenced Data Packet
nasdaq_ntxequities_drop_asciidrop_v2_3.sequenced_data_packet.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_ntxequities_drop_asciidrop_v2_3.sequenced_message_header.size

  -- Calculate runtime size of Sequenced Message field
  local sequenced_message_offset = offset + index
  local sequenced_message_type = buffer(sequenced_message_offset - 1, 1):string()
  index = index + nasdaq_ntxequities_drop_asciidrop_v2_3.sequenced_message.size(buffer, sequenced_message_offset, sequenced_message_type)

  return index
end

-- Display: Sequenced Data Packet
nasdaq_ntxequities_drop_asciidrop_v2_3.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
nasdaq_ntxequities_drop_asciidrop_v2_3.sequenced_data_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequenced Message Header: Struct of 3 fields
  index, sequenced_message_header = nasdaq_ntxequities_drop_asciidrop_v2_3.sequenced_message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Sequenced Message: Runtime Type with 6 branches
  index = nasdaq_ntxequities_drop_asciidrop_v2_3.sequenced_message.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Sequenced Data Packet
nasdaq_ntxequities_drop_asciidrop_v2_3.sequenced_data_packet.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.sequenced_data_packet, buffer(offset, 0))
    local index = nasdaq_ntxequities_drop_asciidrop_v2_3.sequenced_data_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxequities_drop_asciidrop_v2_3.sequenced_data_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxequities_drop_asciidrop_v2_3.sequenced_data_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Rejected Packet: The SoupTcp server sends this packet in response to an invalid Login
-- Request Packet from the client.

nasdaq_ntxequities_drop_asciidrop_v2_3.login_rejected_packet = {}

-- Size: Login Rejected Packet
nasdaq_ntxequities_drop_asciidrop_v2_3.login_rejected_packet.size =
  nasdaq_ntxequities_drop_asciidrop_v2_3.reject_reason_code.size

-- Display: Login Rejected Packet
nasdaq_ntxequities_drop_asciidrop_v2_3.login_rejected_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Rejected Packet
nasdaq_ntxequities_drop_asciidrop_v2_3.login_rejected_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reject Reason Code: 1 Byte Ascii String
  index, reject_reason_code = nasdaq_ntxequities_drop_asciidrop_v2_3.reject_reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Rejected Packet
nasdaq_ntxequities_drop_asciidrop_v2_3.login_rejected_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.login_rejected_packet, buffer(offset, 0))
    local index = nasdaq_ntxequities_drop_asciidrop_v2_3.login_rejected_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxequities_drop_asciidrop_v2_3.login_rejected_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxequities_drop_asciidrop_v2_3.login_rejected_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Accepted Packet: The SoupTcp server sends a Login Accepted Packet in response to receiving
-- a valid Login Request from the client.

nasdaq_ntxequities_drop_asciidrop_v2_3.login_accepted_packet = {}

-- Size: Login Accepted Packet
nasdaq_ntxequities_drop_asciidrop_v2_3.login_accepted_packet.size =
  nasdaq_ntxequities_drop_asciidrop_v2_3.accepted_session.size + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.accepted_sequence_number.size

-- Display: Login Accepted Packet
nasdaq_ntxequities_drop_asciidrop_v2_3.login_accepted_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Accepted Packet
nasdaq_ntxequities_drop_asciidrop_v2_3.login_accepted_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Accepted Session: 10 Byte Ascii String
  index, accepted_session = nasdaq_ntxequities_drop_asciidrop_v2_3.accepted_session.dissect(buffer, index, packet, parent)

  -- Accepted Sequence Number: 20 Byte Ascii String
  index, accepted_sequence_number = nasdaq_ntxequities_drop_asciidrop_v2_3.accepted_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Accepted Packet
nasdaq_ntxequities_drop_asciidrop_v2_3.login_accepted_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.login_accepted_packet, buffer(offset, 0))
    local index = nasdaq_ntxequities_drop_asciidrop_v2_3.login_accepted_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxequities_drop_asciidrop_v2_3.login_accepted_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxequities_drop_asciidrop_v2_3.login_accepted_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Debug Packet: Debug packets are intended to provide human readable text that may aid in debugging
-- problems.

nasdaq_ntxequities_drop_asciidrop_v2_3.debug_packet = {}

-- Calculate size of: Debug Packet
nasdaq_ntxequities_drop_asciidrop_v2_3.debug_packet.size = function(buffer, offset)
  local index = 0

  -- Remaining size of: Text
  index = index + ((buffer:len() - (offset + index)) - 1)

  return index
end

-- Display: Debug Packet
nasdaq_ntxequities_drop_asciidrop_v2_3.debug_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Debug Packet
nasdaq_ntxequities_drop_asciidrop_v2_3.debug_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Runtime Size Of: Text
  local size_of_text = buffer:len() - index - 1

  -- Text: 0 Byte Ascii String
  index, text = nasdaq_ntxequities_drop_asciidrop_v2_3.text.dissect(buffer, index, packet, parent, size_of_text)

  return index
end

-- Dissect: Debug Packet
nasdaq_ntxequities_drop_asciidrop_v2_3.debug_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.debug_packet, buffer(offset, 0))
    local index = nasdaq_ntxequities_drop_asciidrop_v2_3.debug_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxequities_drop_asciidrop_v2_3.debug_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxequities_drop_asciidrop_v2_3.debug_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Payload: Branch

nasdaq_ntxequities_drop_asciidrop_v2_3.server_payload = {}

-- Dispatch: Server Payload
nasdaq_ntxequities_drop_asciidrop_v2_3.server_payload.dispatch = {
  ["+"] = nasdaq_ntxequities_drop_asciidrop_v2_3.debug_packet.dissect,
  ["A"] = nasdaq_ntxequities_drop_asciidrop_v2_3.login_accepted_packet.dissect,
  ["J"] = nasdaq_ntxequities_drop_asciidrop_v2_3.login_rejected_packet.dissect,
  ["S"] = nasdaq_ntxequities_drop_asciidrop_v2_3.sequenced_data_packet.dissect,
}

-- Dissect: Server Payload
nasdaq_ntxequities_drop_asciidrop_v2_3.server_payload.dissect = function(buffer, offset, packet, parent, server_packet_type)
  local dissect = nasdaq_ntxequities_drop_asciidrop_v2_3.server_payload.dispatch[server_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Server Packet Header: SoupTcp Packet Header sent by the server

nasdaq_ntxequities_drop_asciidrop_v2_3.server_packet_header = {}

-- Size: Server Packet Header
nasdaq_ntxequities_drop_asciidrop_v2_3.server_packet_header.size =
  nasdaq_ntxequities_drop_asciidrop_v2_3.server_packet_type.size

-- Display: Server Packet Header
nasdaq_ntxequities_drop_asciidrop_v2_3.server_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Packet Header
nasdaq_ntxequities_drop_asciidrop_v2_3.server_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Server Packet Type: 1 Byte Ascii String Enum with 5 values
  index, server_packet_type = nasdaq_ntxequities_drop_asciidrop_v2_3.server_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Packet Header
nasdaq_ntxequities_drop_asciidrop_v2_3.server_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.server_packet_header, buffer(offset, 0))
    local index = nasdaq_ntxequities_drop_asciidrop_v2_3.server_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxequities_drop_asciidrop_v2_3.server_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxequities_drop_asciidrop_v2_3.server_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Frame: One SoupTcp packet sent by the server, closed by a line feed

nasdaq_ntxequities_drop_asciidrop_v2_3.server_frame = {}

-- Display: Server Frame
nasdaq_ntxequities_drop_asciidrop_v2_3.server_frame.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Frame
nasdaq_ntxequities_drop_asciidrop_v2_3.server_frame.fields = function(buffer, offset, packet, parent, size_of_server_frame)
  local index = offset

  -- Server Packet Header: Struct of 1 fields
  index, server_packet_header = nasdaq_ntxequities_drop_asciidrop_v2_3.server_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Server Packet Type
  local server_packet_type = buffer(index - 1, 1):string()

  -- Server Payload: Runtime Type with 4 branches
  index = nasdaq_ntxequities_drop_asciidrop_v2_3.server_payload.dissect(buffer, index, packet, parent, server_packet_type)

  -- Soup Lf: 1 Byte Unsigned Fixed Width Integer Static
  index, soup_lf = nasdaq_ntxequities_drop_asciidrop_v2_3.soup_lf.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Frame
nasdaq_ntxequities_drop_asciidrop_v2_3.server_frame.dissect = function(buffer, offset, packet, parent, size_of_server_frame)
  local index = offset + size_of_server_frame

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.server_frame, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_ntxequities_drop_asciidrop_v2_3.server_frame.fields, bounded, offset, packet, parent, size_of_server_frame)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.experts.undecoded, "Server Frame does not decode within its "..size_of_server_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_ntxequities_drop_asciidrop_v2_3.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Frame reads "..(failure - offset).." of its "..size_of_server_frame.." bytes")
    end
    tree.set_len(parent, size_of_server_frame)
    local display = nasdaq_ntxequities_drop_asciidrop_v2_3.server_frame.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_ntxequities_drop_asciidrop_v2_3.server_frame.fields, bounded, offset, packet, parent, size_of_server_frame)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.experts.undecoded, "Server Frame does not decode within its "..size_of_server_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_ntxequities_drop_asciidrop_v2_3.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Frame reads "..(failure - offset).." of its "..size_of_server_frame.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Server Frame
local server_frame_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- A message runs to the first terminator byte: scan for it
  local terminator = 10
  local current = 0
  while current < remaining and buffer(index + current, 1):uint() ~= terminator do
    current = current + 1
  end

  -- The terminator is not in the bytes available yet: ask for one more segment
  if current >= remaining then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- The message includes the terminator byte it ends on
  current = current + 1

  return remaining, current
end

-- ***********************************************************************
-- Server Packet: SoupTcp Packet

nasdaq_ntxequities_drop_asciidrop_v2_3.server_packet = {}

-- Verify required size of Tcp packet
nasdaq_ntxequities_drop_asciidrop_v2_3.server_packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_ntxequities_drop_asciidrop_v2_3.server_packet_header.size
end

-- Dissect Server Packet
nasdaq_ntxequities_drop_asciidrop_v2_3.server_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Server Frame
  local end_of_payload = buffer:len()

  -- Server Frame: Struct of 3 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_server_frame = server_frame_bytes_remaining(buffer, index, end_of_payload)

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_server_frame):tvb()
      index = nasdaq_ntxequities_drop_asciidrop_v2_3.server_frame.dissect(frame, index, packet, parent, size_of_server_frame)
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
-- Unsequenced Data Packet: The Unsequenced Data Packets act as an envelope to carry the actual data
-- messages that are transferred from the client to the server. These messages are not sequenced and
-- may be lost in the event of a socket failure.

nasdaq_ntxequities_drop_asciidrop_v2_3.unsequenced_data_packet = {}

-- Calculate size of: Unsequenced Data Packet
nasdaq_ntxequities_drop_asciidrop_v2_3.unsequenced_data_packet.size = function(buffer, offset)
  local index = 0

  -- Remaining size of: Unsequenced Message
  index = index + ((buffer:len() - (offset + index)) - 1)

  return index
end

-- Display: Unsequenced Data Packet
nasdaq_ntxequities_drop_asciidrop_v2_3.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
nasdaq_ntxequities_drop_asciidrop_v2_3.unsequenced_data_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Runtime Size Of: Unsequenced Message
  local size_of_unsequenced_message = buffer:len() - index - 1

  -- Unsequenced Message: 0 Byte
  index, unsequenced_message = nasdaq_ntxequities_drop_asciidrop_v2_3.unsequenced_message.dissect(buffer, index, packet, parent, size_of_unsequenced_message)

  return index
end

-- Dissect: Unsequenced Data Packet
nasdaq_ntxequities_drop_asciidrop_v2_3.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.unsequenced_data_packet, buffer(offset, 0))
    local index = nasdaq_ntxequities_drop_asciidrop_v2_3.unsequenced_data_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxequities_drop_asciidrop_v2_3.unsequenced_data_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxequities_drop_asciidrop_v2_3.unsequenced_data_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Request Packet: The SoupTcp client must send a Login Request Packet immediately upon
-- establishing a new TCP/IP socket connection to the server.

nasdaq_ntxequities_drop_asciidrop_v2_3.login_request_packet = {}

-- Size: Login Request Packet
nasdaq_ntxequities_drop_asciidrop_v2_3.login_request_packet.size =
  nasdaq_ntxequities_drop_asciidrop_v2_3.username.size + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.password.size + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.requested_session.size + 
  nasdaq_ntxequities_drop_asciidrop_v2_3.requested_sequence_number.size

-- Display: Login Request Packet
nasdaq_ntxequities_drop_asciidrop_v2_3.login_request_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Packet
nasdaq_ntxequities_drop_asciidrop_v2_3.login_request_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: 6 Byte Ascii String
  index, username = nasdaq_ntxequities_drop_asciidrop_v2_3.username.dissect(buffer, index, packet, parent)

  -- Password: 10 Byte Ascii String
  index, password = nasdaq_ntxequities_drop_asciidrop_v2_3.password.dissect(buffer, index, packet, parent)

  -- Requested Session: 10 Byte Ascii String
  index, requested_session = nasdaq_ntxequities_drop_asciidrop_v2_3.requested_session.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 20 Byte Ascii String
  index, requested_sequence_number = nasdaq_ntxequities_drop_asciidrop_v2_3.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Packet
nasdaq_ntxequities_drop_asciidrop_v2_3.login_request_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.login_request_packet, buffer(offset, 0))
    local index = nasdaq_ntxequities_drop_asciidrop_v2_3.login_request_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxequities_drop_asciidrop_v2_3.login_request_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxequities_drop_asciidrop_v2_3.login_request_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Payload: Branch

nasdaq_ntxequities_drop_asciidrop_v2_3.client_payload = {}

-- Dispatch: Client Payload
nasdaq_ntxequities_drop_asciidrop_v2_3.client_payload.dispatch = {
  ["+"] = nasdaq_ntxequities_drop_asciidrop_v2_3.debug_packet.dissect,
  ["L"] = nasdaq_ntxequities_drop_asciidrop_v2_3.login_request_packet.dissect,
  ["U"] = nasdaq_ntxequities_drop_asciidrop_v2_3.unsequenced_data_packet.dissect,
}

-- Dissect: Client Payload
nasdaq_ntxequities_drop_asciidrop_v2_3.client_payload.dissect = function(buffer, offset, packet, parent, client_packet_type)
  local dissect = nasdaq_ntxequities_drop_asciidrop_v2_3.client_payload.dispatch[client_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Client Packet Header: SoupTcp Packet Header sent by the client

nasdaq_ntxequities_drop_asciidrop_v2_3.client_packet_header = {}

-- Size: Client Packet Header
nasdaq_ntxequities_drop_asciidrop_v2_3.client_packet_header.size =
  nasdaq_ntxequities_drop_asciidrop_v2_3.client_packet_type.size

-- Display: Client Packet Header
nasdaq_ntxequities_drop_asciidrop_v2_3.client_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Packet Header
nasdaq_ntxequities_drop_asciidrop_v2_3.client_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Packet Type: 1 Byte Ascii String Enum with 5 values
  index, client_packet_type = nasdaq_ntxequities_drop_asciidrop_v2_3.client_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Packet Header
nasdaq_ntxequities_drop_asciidrop_v2_3.client_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.client_packet_header, buffer(offset, 0))
    local index = nasdaq_ntxequities_drop_asciidrop_v2_3.client_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxequities_drop_asciidrop_v2_3.client_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxequities_drop_asciidrop_v2_3.client_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Frame: One SoupTcp packet sent by the client, closed by a line feed

nasdaq_ntxequities_drop_asciidrop_v2_3.client_frame = {}

-- Display: Client Frame
nasdaq_ntxequities_drop_asciidrop_v2_3.client_frame.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Frame
nasdaq_ntxequities_drop_asciidrop_v2_3.client_frame.fields = function(buffer, offset, packet, parent, size_of_client_frame)
  local index = offset

  -- Client Packet Header: Struct of 1 fields
  index, client_packet_header = nasdaq_ntxequities_drop_asciidrop_v2_3.client_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Client Packet Type
  local client_packet_type = buffer(index - 1, 1):string()

  -- Client Payload: Runtime Type with 3 branches
  index = nasdaq_ntxequities_drop_asciidrop_v2_3.client_payload.dissect(buffer, index, packet, parent, client_packet_type)

  -- Soup Lf: 1 Byte Unsigned Fixed Width Integer Static
  index, soup_lf = nasdaq_ntxequities_drop_asciidrop_v2_3.soup_lf.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Frame
nasdaq_ntxequities_drop_asciidrop_v2_3.client_frame.dissect = function(buffer, offset, packet, parent, size_of_client_frame)
  local index = offset + size_of_client_frame

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.fields.client_frame, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_ntxequities_drop_asciidrop_v2_3.client_frame.fields, bounded, offset, packet, parent, size_of_client_frame)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.experts.undecoded, "Client Frame does not decode within its "..size_of_client_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_ntxequities_drop_asciidrop_v2_3.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Frame reads "..(failure - offset).." of its "..size_of_client_frame.." bytes")
    end
    tree.set_len(parent, size_of_client_frame)
    local display = nasdaq_ntxequities_drop_asciidrop_v2_3.client_frame.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_ntxequities_drop_asciidrop_v2_3.client_frame.fields, bounded, offset, packet, parent, size_of_client_frame)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3.experts.undecoded, "Client Frame does not decode within its "..size_of_client_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_ntxequities_drop_asciidrop_v2_3.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Frame reads "..(failure - offset).." of its "..size_of_client_frame.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Client Frame
local client_frame_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- A message runs to the first terminator byte: scan for it
  local terminator = 10
  local current = 0
  while current < remaining and buffer(index + current, 1):uint() ~= terminator do
    current = current + 1
  end

  -- The terminator is not in the bytes available yet: ask for one more segment
  if current >= remaining then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- The message includes the terminator byte it ends on
  current = current + 1

  return remaining, current
end

-- ***********************************************************************
-- Client Packet: SoupTcp Packet

nasdaq_ntxequities_drop_asciidrop_v2_3.client_packet = {}

-- Verify required size of Tcp packet
nasdaq_ntxequities_drop_asciidrop_v2_3.client_packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_ntxequities_drop_asciidrop_v2_3.client_packet_header.size
end

-- Dissect Client Packet
nasdaq_ntxequities_drop_asciidrop_v2_3.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Frame
  local end_of_payload = buffer:len()

  -- Client Frame: Struct of 3 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_client_frame = client_frame_bytes_remaining(buffer, index, end_of_payload)

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_client_frame):tvb()
      index = nasdaq_ntxequities_drop_asciidrop_v2_3.client_frame.dissect(frame, index, packet, parent, size_of_client_frame)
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
function omi_nasdaq_ntxequities_drop_asciidrop_v2_3.init()
end

-- Connection roles for Nasdaq NtxEquities Drop AsciiDrop 2.3: Client is the initiator, Server is the acceptor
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
nasdaq_ntxequities_drop_asciidrop_v2_3.role = function(packet, buffer)
  if omi_nasdaq_ntxequities_drop_asciidrop_v2_3.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_nasdaq_ntxequities_drop_asciidrop_v2_3.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_nasdaq_ntxequities_drop_asciidrop_v2_3.prefs.acceptor_port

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
    if buffer ~= nil and not nasdaq_ntxequities_drop_asciidrop_v2_3.client_packet.fingerprint(buffer) and nasdaq_ntxequities_drop_asciidrop_v2_3.server_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_nasdaq_ntxequities_drop_asciidrop_v2_3.prefs.swap_sides then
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
nasdaq_ntxequities_drop_asciidrop_v2_3.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Nasdaq NtxEquities Drop AsciiDrop 2.3
function omi_nasdaq_ntxequities_drop_asciidrop_v2_3.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nasdaq_ntxequities_drop_asciidrop_v2_3.name

  local role = nasdaq_ntxequities_drop_asciidrop_v2_3.role(packet, buffer)

  if role == "initiator" then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3, buffer(), omi_nasdaq_ntxequities_drop_asciidrop_v2_3.description, "("..buffer:len().." Bytes)")
    return nasdaq_ntxequities_drop_asciidrop_v2_3.client_packet.dissect(buffer, packet, protocol)
  end

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_3, buffer(), omi_nasdaq_ntxequities_drop_asciidrop_v2_3.description, "("..buffer:len().." Bytes)")
  return nasdaq_ntxequities_drop_asciidrop_v2_3.server_packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
nasdaq_ntxequities_drop_asciidrop_v2_3.client_packet.fingerprint = function(buffer)
  if buffer:len() < 1 then
    return false
  end

  local client_packet_type = buffer(0, 1):string()

  -- Debug Packet
  if client_packet_type == "+" then
    return true
  end

  -- Login Request Packet
  if client_packet_type == "L" then
    return true
  end

  -- Unsequenced Data Packet
  if client_packet_type == "U" then
    return true
  end

  return false
end

-- Fingerprint of Server Packet: would its message dispatch accept this frame?
nasdaq_ntxequities_drop_asciidrop_v2_3.server_packet.fingerprint = function(buffer)
  if buffer:len() < 1 then
    return false
  end

  local server_packet_type = buffer(0, 1):string()

  -- Debug Packet
  if server_packet_type == "+" then
    return true
  end

  -- Login Accepted Packet
  if server_packet_type == "A" then
    return true
  end

  -- Login Rejected Packet
  if server_packet_type == "J" then
    return true
  end

  -- Sequenced Data Packet: carries the application messages, which tell this protocol from others sharing the session framing
  if server_packet_type == "S" then
    if buffer:len() < 12 then
      return false
    end

    local message_type = buffer(11, 1):string()

    -- New Order Accepted Message
    if message_type == "A" then
      return true
    end

    -- Existing Order Executed Message
    if message_type == "E" then
      return true
    end

    -- Existing Order Canceled Message
    if message_type == "X" then
      return true
    end

    -- Previous Execution Broken Message
    if message_type == "B" then
      return true
    end

    -- Existing Order Replaced Message
    if message_type == "U" then
      return true
    end

    -- Existing Order Modified Message
    if message_type == "M" then
      return true
    end

    return false
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nasdaq NtxEquities Drop AsciiDrop 2.3 (Tcp)
local function omi_nasdaq_ntxequities_drop_asciidrop_v2_3_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_ntxequities_drop_asciidrop_v2_3.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not nasdaq_ntxequities_drop_asciidrop_v2_3.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_ntxequities_drop_asciidrop_v2_3
  omi_nasdaq_ntxequities_drop_asciidrop_v2_3.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq NtxEquities Drop AsciiDrop 2.3 (Tcp)
local function omi_nasdaq_ntxequities_drop_asciidrop_v2_3_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_ntxequities_drop_asciidrop_v2_3.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not nasdaq_ntxequities_drop_asciidrop_v2_3.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_ntxequities_drop_asciidrop_v2_3
  omi_nasdaq_ntxequities_drop_asciidrop_v2_3.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq NtxEquities Drop AsciiDrop 2.3 (Tcp): apply the heuristic of the sender's connection role
local function omi_nasdaq_ntxequities_drop_asciidrop_v2_3_tcp_heuristic(buffer, packet, parent)
  local role = nasdaq_ntxequities_drop_asciidrop_v2_3.role(packet)
  local initiator = omi_nasdaq_ntxequities_drop_asciidrop_v2_3_tcp_initiator_heuristic
  local acceptor = omi_nasdaq_ntxequities_drop_asciidrop_v2_3_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  nasdaq_ntxequities_drop_asciidrop_v2_3.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  nasdaq_ntxequities_drop_asciidrop_v2_3.swap(packet)

  return false
end

-- Register Heuristics for Nasdaq NtxEquities Drop AsciiDrop 2.3
omi_nasdaq_ntxequities_drop_asciidrop_v2_3:register_heuristic("tcp", omi_nasdaq_ntxequities_drop_asciidrop_v2_3_tcp_heuristic)

-- Register Nasdaq NtxEquities Drop AsciiDrop 2.3 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_nasdaq_ntxequities_drop_asciidrop_v2_3)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
--   Version: 2.3
--   Date: Monday, April 23, 2018
--   Specification: NQBXDROP2.3.pdf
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
