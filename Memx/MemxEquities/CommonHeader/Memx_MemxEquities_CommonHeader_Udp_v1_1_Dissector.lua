-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Memx MemxEquities CommonHeader Udp 1.1 Protocol
local omi_memx_memxequities_commonheader_udp_v1_1 = Proto("Omi.Memx.MemxEquities.CommonHeader.Udp.v1.1", "Memx MemxEquities CommonHeader Udp 1.1")

-- Protocol table
local memx_memxequities_commonheader_udp_v1_1 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Memx MemxEquities CommonHeader Udp 1.1 Fields
omi_memx_memxequities_commonheader_udp_v1_1.fields.header_length = ProtoField.new("Header Length", "memx.memxequities.commonheader.udp.v1.1.headerlength", ftypes.UINT8, nil, nil, nil, "Total bytes in this header")
omi_memx_memxequities_commonheader_udp_v1_1.fields.message = ProtoField.new("Message", "memx.memxequities.commonheader.udp.v1.1.message", ftypes.STRING, nil, nil, nil, "Message List Element")
omi_memx_memxequities_commonheader_udp_v1_1.fields.message_count = ProtoField.new("Message Count", "memx.memxequities.commonheader.udp.v1.1.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages in this packet")
omi_memx_memxequities_commonheader_udp_v1_1.fields.message_length = ProtoField.new("Message Length", "memx.memxequities.commonheader.udp.v1.1.messagelength", ftypes.UINT16, nil, nil, nil, "Number of bytes in the following message")
omi_memx_memxequities_commonheader_udp_v1_1.fields.message_type = ProtoField.new("Message Type", "memx.memxequities.commonheader.udp.v1.1.messagetype", ftypes.UINT8)
omi_memx_memxequities_commonheader_udp_v1_1.fields.sbe_message = ProtoField.new("Sbe Message", "memx.memxequities.commonheader.udp.v1.1.sbemessage", ftypes.BYTES, nil, nil, nil, "The wrapped protocol's sbe message, read as the bytes remaining in the frame")
omi_memx_memxequities_commonheader_udp_v1_1.fields.sequence_number = ProtoField.new("Sequence Number", "memx.memxequities.commonheader.udp.v1.1.sequencenumber", ftypes.UINT64)
omi_memx_memxequities_commonheader_udp_v1_1.fields.sequenced_message = ProtoField.new("Sequenced Message", "memx.memxequities.commonheader.udp.v1.1.sequencedmessage", ftypes.STRING)
omi_memx_memxequities_commonheader_udp_v1_1.fields.session_id = ProtoField.new("Session Id", "memx.memxequities.commonheader.udp.v1.1.sessionid", ftypes.UINT64, nil, nil, nil, "Session identifier")

-- Memx MemxEquities CommonHeader Udp 1.1 Framing
omi_memx_memxequities_commonheader_udp_v1_1.fields.common_header = ProtoField.new("Common Header", "memx.memxequities.commonheader.udp.v1.1.commonheader", ftypes.STRING)
omi_memx_memxequities_commonheader_udp_v1_1.fields.packet = ProtoField.new("Packet", "memx.memxequities.commonheader.udp.v1.1.packet", ftypes.STRING, nil, nil, nil, "Datagram")

-- Memx MemxEquities CommonHeader 1.1 Session Messages
omi_memx_memxequities_commonheader_udp_v1_1.fields.heartbeat = ProtoField.new("Heartbeat", "memx.memxequities.commonheader.udp.v1.1.heartbeat", ftypes.BYTES, nil, nil, nil, "The session is active; no data follows the header")
omi_memx_memxequities_commonheader_udp_v1_1.fields.session_shutdown = ProtoField.new("Session Shutdown", "memx.memxequities.commonheader.udp.v1.1.sessionshutdown", ftypes.BYTES, nil, nil, nil, "No further sequenced messages will be sent for this session")

-- Memx MemxEquities CommonHeader Udp 1.1 Generated Fields
omi_memx_memxequities_commonheader_udp_v1_1.fields.message_index = ProtoField.new("Message Index", "memx.memxequities.commonheader.udp.v1.1.messageindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_memx_memxequities_commonheader_udp_v1_1.experts.undecoded = ProtoExpert.new("memx.memxequities.commonheader.udp.v1.1.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_memx_memxequities_commonheader_udp_v1_1.experts.trailing_bytes = ProtoExpert.new("memx.memxequities.commonheader.udp.v1.1.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Memx MemxEquities CommonHeader Udp 1.1 Element Dissection Options
show.headers = true
show.structs = true
show.indexes = true

-- Register Memx MemxEquities CommonHeader Udp 1.1 Show Options
omi_memx_memxequities_commonheader_udp_v1_1.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_memx_memxequities_commonheader_udp_v1_1.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_memx_memxequities_commonheader_udp_v1_1.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

-- Handle changed preferences
function omi_memx_memxequities_commonheader_udp_v1_1.prefs_changed()

  -- Check if preferences have changed
  if show.headers ~= omi_memx_memxequities_commonheader_udp_v1_1.prefs.show_headers then
    show.headers = omi_memx_memxequities_commonheader_udp_v1_1.prefs.show_headers
  end
  if show.structs ~= omi_memx_memxequities_commonheader_udp_v1_1.prefs.show_structs then
    show.structs = omi_memx_memxequities_commonheader_udp_v1_1.prefs.show_structs
  end
  if show.indexes ~= omi_memx_memxequities_commonheader_udp_v1_1.prefs.show_indexes then
    show.indexes = omi_memx_memxequities_commonheader_udp_v1_1.prefs.show_indexes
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
-- Memx MemxEquities CommonHeader Udp 1.1 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Header Length: Total bytes in this header

memx_memxequities_commonheader_udp_v1_1.header_length = {}

-- Size: Header Length
memx_memxequities_commonheader_udp_v1_1.header_length.size = 1

-- Parse: Header Length
memx_memxequities_commonheader_udp_v1_1.header_length.parse = TvbRange.uint

-- Display: Header Length
memx_memxequities_commonheader_udp_v1_1.header_length.display = function(value)
  return "Header Length: "..value
end

-- Dissect: Header Length
memx_memxequities_commonheader_udp_v1_1.header_length.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_commonheader_udp_v1_1.header_length.size
  local range = buffer(offset, length)
  local value = memx_memxequities_commonheader_udp_v1_1.header_length.parse(range)
  local display = memx_memxequities_commonheader_udp_v1_1.header_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_commonheader_udp_v1_1.fields.header_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages in this packet

memx_memxequities_commonheader_udp_v1_1.message_count = {}

-- Size: Message Count
memx_memxequities_commonheader_udp_v1_1.message_count.size = 2

-- Parse: Message Count
memx_memxequities_commonheader_udp_v1_1.message_count.parse = TvbRange.uint

-- Display: Message Count
memx_memxequities_commonheader_udp_v1_1.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
memx_memxequities_commonheader_udp_v1_1.message_count.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_commonheader_udp_v1_1.message_count.size
  local range = buffer(offset, length)
  local value = memx_memxequities_commonheader_udp_v1_1.message_count.parse(range)
  local display = memx_memxequities_commonheader_udp_v1_1.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_commonheader_udp_v1_1.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Number of bytes in the following message

memx_memxequities_commonheader_udp_v1_1.message_length = {}

-- Size: Message Length
memx_memxequities_commonheader_udp_v1_1.message_length.size = 2

-- Parse: Message Length
memx_memxequities_commonheader_udp_v1_1.message_length.parse = TvbRange.uint

-- Display: Message Length
memx_memxequities_commonheader_udp_v1_1.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
memx_memxequities_commonheader_udp_v1_1.message_length.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_commonheader_udp_v1_1.message_length.size
  local range = buffer(offset, length)
  local value = memx_memxequities_commonheader_udp_v1_1.message_length.parse(range)
  local display = memx_memxequities_commonheader_udp_v1_1.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_commonheader_udp_v1_1.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type

memx_memxequities_commonheader_udp_v1_1.message_type = {}

-- Size: Message Type
memx_memxequities_commonheader_udp_v1_1.message_type.size = 1

-- Parse: Message Type
memx_memxequities_commonheader_udp_v1_1.message_type.parse = TvbRange.uint

-- Display: Message Type
memx_memxequities_commonheader_udp_v1_1.message_type.labels = {
  [0] = "Message Type: Heartbeat Message (0)",
  [1] = "Message Type: Session Shutdown Message (1)",
  [2] = "Message Type: Sequenced Message (2)",
}

memx_memxequities_commonheader_udp_v1_1.message_type.display = function(value)
  return memx_memxequities_commonheader_udp_v1_1.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
memx_memxequities_commonheader_udp_v1_1.message_type.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_commonheader_udp_v1_1.message_type.size
  local range = buffer(offset, length)
  local value = memx_memxequities_commonheader_udp_v1_1.message_type.parse(range)
  local display = memx_memxequities_commonheader_udp_v1_1.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_commonheader_udp_v1_1.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sbe Message: The wrapped protocol's sbe message, read as the bytes remaining in the frame

memx_memxequities_commonheader_udp_v1_1.sbe_message = {}

-- Display: Sbe Message
memx_memxequities_commonheader_udp_v1_1.sbe_message.display = function(value)
  return "Sbe Message: "..value
end

-- Dissect runtime sized field: Sbe Message
memx_memxequities_commonheader_udp_v1_1.sbe_message.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = memx_memxequities_commonheader_udp_v1_1.sbe_message.display(value, packet, parent, size)

  tree.add(parent, omi_memx_memxequities_commonheader_udp_v1_1.fields.sbe_message, range, range:raw(), display)

  return offset + size, value
end

-- ***********************************************************************
-- Sequence Number

memx_memxequities_commonheader_udp_v1_1.sequence_number = {}

-- Size: Sequence Number
memx_memxequities_commonheader_udp_v1_1.sequence_number.size = 8

-- Parse: Sequence Number
memx_memxequities_commonheader_udp_v1_1.sequence_number.parse = TvbRange.uint64

-- Display: Sequence Number
memx_memxequities_commonheader_udp_v1_1.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
memx_memxequities_commonheader_udp_v1_1.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_commonheader_udp_v1_1.sequence_number.size
  local range = buffer(offset, length)
  local value = memx_memxequities_commonheader_udp_v1_1.sequence_number.parse(range)
  local display = memx_memxequities_commonheader_udp_v1_1.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_commonheader_udp_v1_1.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Id: Session identifier

memx_memxequities_commonheader_udp_v1_1.session_id = {}

-- Size: Session Id
memx_memxequities_commonheader_udp_v1_1.session_id.size = 8

-- Parse: Session Id
memx_memxequities_commonheader_udp_v1_1.session_id.parse = TvbRange.uint64

-- Display: Session Id
memx_memxequities_commonheader_udp_v1_1.session_id.display = function(value)
  return "Session Id: "..value
end

-- Dissect: Session Id
memx_memxequities_commonheader_udp_v1_1.session_id.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_commonheader_udp_v1_1.session_id.size
  local range = buffer(offset, length)
  local value = memx_memxequities_commonheader_udp_v1_1.session_id.parse(range)
  local display = memx_memxequities_commonheader_udp_v1_1.session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_commonheader_udp_v1_1.fields.session_id, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Memx MemxEquities CommonHeader Udp 1.1
-----------------------------------------------------------------------

-- ***********************************************************************
-- Message: Message List Element

memx_memxequities_commonheader_udp_v1_1.message = {}

-- Display: Message
memx_memxequities_commonheader_udp_v1_1.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
memx_memxequities_commonheader_udp_v1_1.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_memx_memxequities_commonheader_udp_v1_1.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = memx_memxequities_commonheader_udp_v1_1.message_length.dissect(buffer, index, packet, parent)

  -- Runtime Size Of: Sbe Message
  local size_of_sbe_message = offset + size_of_message - index

  -- Sbe Message: 0 Byte
  index, sbe_message = memx_memxequities_commonheader_udp_v1_1.sbe_message.dissect(buffer, index, packet, parent, size_of_sbe_message)

  return index
end

-- Dissect: Message
memx_memxequities_commonheader_udp_v1_1.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_memx_memxequities_commonheader_udp_v1_1.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(memx_memxequities_commonheader_udp_v1_1.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_memx_memxequities_commonheader_udp_v1_1.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_memx_memxequities_commonheader_udp_v1_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = memx_memxequities_commonheader_udp_v1_1.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(memx_memxequities_commonheader_udp_v1_1.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_memx_memxequities_commonheader_udp_v1_1.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_memx_memxequities_commonheader_udp_v1_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Sequenced Message

memx_memxequities_commonheader_udp_v1_1.sequenced_message = {}

-- Calculate size of: Sequenced Message
memx_memxequities_commonheader_udp_v1_1.sequenced_message.size = function(buffer, offset)
  local index = 0

  index = index + memx_memxequities_commonheader_udp_v1_1.message_count.size

  -- Parse runtime size of: Message
  local message_length = buffer(offset + index - 0, 2):uint()
  index = index + message_length + 2

  return index
end

-- Display: Sequenced Message
memx_memxequities_commonheader_udp_v1_1.sequenced_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Message
memx_memxequities_commonheader_udp_v1_1.sequenced_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = memx_memxequities_commonheader_udp_v1_1.message_count.dissect(buffer, index, packet, parent)

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(index, 2):uint()

    -- Runtime Size Of: Message
    local size_of_message = message_length + 2

    -- Message: Struct of 2 fields
    index, message = memx_memxequities_commonheader_udp_v1_1.message.dissect(buffer, index, packet, parent, size_of_message, message_index)
  end

  return index
end

-- Dissect: Sequenced Message
memx_memxequities_commonheader_udp_v1_1.sequenced_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_commonheader_udp_v1_1.fields.sequenced_message, buffer(offset, 0))
    local index = memx_memxequities_commonheader_udp_v1_1.sequenced_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_commonheader_udp_v1_1.sequenced_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_commonheader_udp_v1_1.sequenced_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Session Shutdown: No further sequenced messages will be sent for this session

memx_memxequities_commonheader_udp_v1_1.session_shutdown = {}

-- Display: Session Shutdown
memx_memxequities_commonheader_udp_v1_1.session_shutdown.display = function(packet, parent, length)
  return "Session Shutdown"
end


-- Dissect: Session Shutdown
memx_memxequities_commonheader_udp_v1_1.session_shutdown.dissect = function(buffer, offset, packet, parent)
  local display = memx_memxequities_commonheader_udp_v1_1.session_shutdown.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Heartbeat: The session is active; no data follows the header

memx_memxequities_commonheader_udp_v1_1.heartbeat = {}

-- Display: Heartbeat
memx_memxequities_commonheader_udp_v1_1.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
memx_memxequities_commonheader_udp_v1_1.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = memx_memxequities_commonheader_udp_v1_1.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Sequenced Messages: Branch

memx_memxequities_commonheader_udp_v1_1.sequenced_messages = {}

-- Dispatch: Sequenced Messages
memx_memxequities_commonheader_udp_v1_1.sequenced_messages.dispatch = {
  [0] = memx_memxequities_commonheader_udp_v1_1.heartbeat.dissect,
  [1] = memx_memxequities_commonheader_udp_v1_1.session_shutdown.dissect,
  [2] = memx_memxequities_commonheader_udp_v1_1.sequenced_message.dissect,
}

-- Dissect: Sequenced Messages
memx_memxequities_commonheader_udp_v1_1.sequenced_messages.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = memx_memxequities_commonheader_udp_v1_1.sequenced_messages.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Common Header

memx_memxequities_commonheader_udp_v1_1.common_header = {}

-- Size: Common Header
memx_memxequities_commonheader_udp_v1_1.common_header.size =
  memx_memxequities_commonheader_udp_v1_1.message_type.size + 
  memx_memxequities_commonheader_udp_v1_1.header_length.size + 
  memx_memxequities_commonheader_udp_v1_1.session_id.size + 
  memx_memxequities_commonheader_udp_v1_1.sequence_number.size

-- Display: Common Header
memx_memxequities_commonheader_udp_v1_1.common_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Common Header
memx_memxequities_commonheader_udp_v1_1.common_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 3 values
  index, message_type = memx_memxequities_commonheader_udp_v1_1.message_type.dissect(buffer, index, packet, parent)

  -- Header Length: 1 Byte Unsigned Fixed Width Integer
  index, header_length = memx_memxequities_commonheader_udp_v1_1.header_length.dissect(buffer, index, packet, parent)

  -- Session Id: 8 Byte Unsigned Fixed Width Integer
  index, session_id = memx_memxequities_commonheader_udp_v1_1.session_id.dissect(buffer, index, packet, parent)

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = memx_memxequities_commonheader_udp_v1_1.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Common Header
memx_memxequities_commonheader_udp_v1_1.common_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_commonheader_udp_v1_1.fields.common_header, buffer(offset, 0))
    local index = memx_memxequities_commonheader_udp_v1_1.common_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_commonheader_udp_v1_1.common_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_commonheader_udp_v1_1.common_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Datagram

memx_memxequities_commonheader_udp_v1_1.packet = {}

-- Verify required size of Udp packet
memx_memxequities_commonheader_udp_v1_1.packet.requiredsize = function(buffer)
  return buffer:len() >= memx_memxequities_commonheader_udp_v1_1.common_header.size
end

-- Dissect Packet
memx_memxequities_commonheader_udp_v1_1.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Common Header: Struct of 4 fields
  index, common_header = memx_memxequities_commonheader_udp_v1_1.common_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 18, 1):uint()

  -- Sequenced Messages: Runtime Type with 3 branches
  index = memx_memxequities_commonheader_udp_v1_1.sequenced_messages.dissect(buffer, index, packet, parent, message_type)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_memx_memxequities_commonheader_udp_v1_1.init()
end

-- Dissector for Memx MemxEquities CommonHeader Udp 1.1
function omi_memx_memxequities_commonheader_udp_v1_1.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_memx_memxequities_commonheader_udp_v1_1.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_memx_memxequities_commonheader_udp_v1_1, buffer(), omi_memx_memxequities_commonheader_udp_v1_1.description, "("..buffer:len().." Bytes)")
  return memx_memxequities_commonheader_udp_v1_1.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
memx_memxequities_commonheader_udp_v1_1.packet.fingerprint = function(buffer)
  if buffer:len() < 1 then
    return false
  end

  local message_type = buffer(0, 1):uint()

  -- Heartbeat
  if message_type == 0 then
    return true
  end

  -- Session Shutdown
  if message_type == 1 then
    return true
  end

  -- Sequenced Message
  if message_type == 2 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Memx MemxEquities CommonHeader Udp 1.1 (Udp)
local function omi_memx_memxequities_commonheader_udp_v1_1_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not memx_memxequities_commonheader_udp_v1_1.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not memx_memxequities_commonheader_udp_v1_1.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_memx_memxequities_commonheader_udp_v1_1
  omi_memx_memxequities_commonheader_udp_v1_1.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Memx MemxEquities CommonHeader Udp 1.1
omi_memx_memxequities_commonheader_udp_v1_1:register_heuristic("udp", omi_memx_memxequities_commonheader_udp_v1_1_udp_heuristic)

-- Register Memx MemxEquities CommonHeader Udp 1.1 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_memx_memxequities_commonheader_udp_v1_1)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: The Members Exchange
--   Version: 1.1
--   Date: Thursday, October 23, 2025
--   Specification: MEMX-UDP-v1_1.pdf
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
