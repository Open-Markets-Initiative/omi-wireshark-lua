-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nyse NyseOptions CommonClient Pillar 2.6 Protocol
local omi_nyse_nyseoptions_commonclient_pillar_v2_6 = Proto("Omi.Nyse.NyseOptions.CommonClient.Pillar.v2.6", "Nyse NyseOptions CommonClient Pillar 2.6")

-- Protocol table
local nyse_nyseoptions_commonclient_pillar_v2_6 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nyse NyseOptions CommonClient Pillar 2.6 Fields
omi_nyse_nyseoptions_commonclient_pillar_v2_6.fields.delivery_flag = ProtoField.new("Delivery Flag", "nyse.nyseoptions.commonclient.pillar.v2.6.deliveryflag", ftypes.UINT8, nil, nil, nil, "A flag that indicates whether this is an original, retransmitted, or ‘replayed’ message")
omi_nyse_nyseoptions_commonclient_pillar_v2_6.fields.message_size = ProtoField.new("Message Size", "nyse.nyseoptions.commonclient.pillar.v2.6.messagesize", ftypes.UINT16, nil, nil, nil, "The size of this message in bytes")
omi_nyse_nyseoptions_commonclient_pillar_v2_6.fields.message_type = ProtoField.new("Message Type", "nyse.nyseoptions.commonclient.pillar.v2.6.messagetype", ftypes.UINT16, nil, nil, nil, "The type of this message")
omi_nyse_nyseoptions_commonclient_pillar_v2_6.fields.nanoseconds = ProtoField.new("Nanoseconds", "nyse.nyseoptions.commonclient.pillar.v2.6.nanoseconds", ftypes.UINT32, nil, nil, nil, "The nanosecond offset from the Send Time")
omi_nyse_nyseoptions_commonclient_pillar_v2_6.fields.number_msgs = ProtoField.new("Number Msgs", "nyse.nyseoptions.commonclient.pillar.v2.6.numbermsgs", ftypes.UINT8, nil, nil, nil, "The number of messages in this packet")
omi_nyse_nyseoptions_commonclient_pillar_v2_6.fields.payload = ProtoField.new("Payload", "nyse.nyseoptions.commonclient.pillar.v2.6.payload", ftypes.BYTES, nil, nil, nil, "Raw message bytes")
omi_nyse_nyseoptions_commonclient_pillar_v2_6.fields.pkt_size = ProtoField.new("Pkt Size", "nyse.nyseoptions.commonclient.pillar.v2.6.pktsize", ftypes.UINT16, nil, nil, nil, "The size of the packet in bytes, including this 16 byte packet header")
omi_nyse_nyseoptions_commonclient_pillar_v2_6.fields.seconds_utc = ProtoField.new("Seconds", "nyse.nyseoptions.commonclient.pillar.v2.6.seconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Seconds since Jan 1, 1970 00:00:00 UTC")
omi_nyse_nyseoptions_commonclient_pillar_v2_6.fields.seconds = ProtoField.new("Seconds", "nyse.nyseoptions.commonclient.pillar.v2.6.seconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Seconds since Jan 1, 1970 00:00:00 UTC")
omi_nyse_nyseoptions_commonclient_pillar_v2_6.fields.send_time_utc = ProtoField.new("Send Time", "nyse.nyseoptions.commonclient.pillar.v2.6.sendtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time when this packet was published to the multicast channel")
omi_nyse_nyseoptions_commonclient_pillar_v2_6.fields.send_time = ProtoField.new("Send Time", "nyse.nyseoptions.commonclient.pillar.v2.6.sendtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time when this packet was published to the multicast channel")
omi_nyse_nyseoptions_commonclient_pillar_v2_6.fields.seq_num = ProtoField.new("Seq Num", "nyse.nyseoptions.commonclient.pillar.v2.6.seqnum", ftypes.UINT32, nil, nil, nil, "The message sequence number of the first message in this packet")

-- Nyse NyseOptions CommonClient Pillar 2.6 Framing
omi_nyse_nyseoptions_commonclient_pillar_v2_6.fields.message = ProtoField.new("Message", "nyse.nyseoptions.commonclient.pillar.v2.6.message", ftypes.STRING, nil, nil, nil, "Pillar message")
omi_nyse_nyseoptions_commonclient_pillar_v2_6.fields.message_header = ProtoField.new("Message Header", "nyse.nyseoptions.commonclient.pillar.v2.6.messageheader", ftypes.STRING, nil, nil, nil, "Pillar message header")
omi_nyse_nyseoptions_commonclient_pillar_v2_6.fields.packet = ProtoField.new("Packet", "nyse.nyseoptions.commonclient.pillar.v2.6.packet", ftypes.STRING, nil, nil, nil, "Pillar common client udp packet")
omi_nyse_nyseoptions_commonclient_pillar_v2_6.fields.packet_header = ProtoField.new("Packet Header", "nyse.nyseoptions.commonclient.pillar.v2.6.packetheader", ftypes.STRING, nil, nil, nil, "Pillar common client udp packet header")

-- Nyse NyseOptions CommonClient 2.6 Session Messages
omi_nyse_nyseoptions_commonclient_pillar_v2_6.fields.heartbeat = ProtoField.new("Heartbeat", "nyse.nyseoptions.commonclient.pillar.v2.6.heartbeat", ftypes.BYTES, nil, nil, nil, "Pillar heartbeat, a packet header with no messages behind it")

-- Nyse NyseOptions CommonClient Pillar 2.6 Generated Fields
omi_nyse_nyseoptions_commonclient_pillar_v2_6.fields.message_index = ProtoField.new("Message Index", "nyse.nyseoptions.commonclient.pillar.v2.6.messageindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Nyse NyseOptions CommonClient Pillar 2.6 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nyse_nyseoptions_commonclient_pillar_v2_6.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Nyse NyseOptions CommonClient Pillar 2.6 Element Dissection Options
show.structs = true
show.headers = true
show.indexes = true

-- Register Nyse NyseOptions CommonClient Pillar 2.6 Show Options
omi_nyse_nyseoptions_commonclient_pillar_v2_6.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nyse_nyseoptions_commonclient_pillar_v2_6.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nyse_nyseoptions_commonclient_pillar_v2_6.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_nyse_nyseoptions_commonclient_pillar_v2_6.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nyse_nyseoptions_commonclient_pillar_v2_6.prefs_changed()

  -- Check if preferences have changed
  if show.headers ~= omi_nyse_nyseoptions_commonclient_pillar_v2_6.prefs.show_headers then
    show.headers = omi_nyse_nyseoptions_commonclient_pillar_v2_6.prefs.show_headers
  end
  if show.structs ~= omi_nyse_nyseoptions_commonclient_pillar_v2_6.prefs.show_structs then
    show.structs = omi_nyse_nyseoptions_commonclient_pillar_v2_6.prefs.show_structs
  end
  if show.indexes ~= omi_nyse_nyseoptions_commonclient_pillar_v2_6.prefs.show_indexes then
    show.indexes = omi_nyse_nyseoptions_commonclient_pillar_v2_6.prefs.show_indexes
  end
  if nyse_nyseoptions_commonclient_pillar_v2_6.timestamp_format ~= omi_nyse_nyseoptions_commonclient_pillar_v2_6.prefs.timestamp_format then
    nyse_nyseoptions_commonclient_pillar_v2_6.timestamp_format = omi_nyse_nyseoptions_commonclient_pillar_v2_6.prefs.timestamp_format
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
-- Nyse NyseOptions CommonClient Pillar 2.6 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Delivery Flag: A flag that indicates whether this is an original, retransmitted, or ‘replayed’
-- message

nyse_nyseoptions_commonclient_pillar_v2_6.delivery_flag = {}

-- Size: Delivery Flag
nyse_nyseoptions_commonclient_pillar_v2_6.delivery_flag.size = 1

-- Parse: Delivery Flag
nyse_nyseoptions_commonclient_pillar_v2_6.delivery_flag.parse = TvbRange.uint

-- Display: Delivery Flag
nyse_nyseoptions_commonclient_pillar_v2_6.delivery_flag.labels = {
  [1] = "Delivery Flag: Heartbeat (1)",
  [10] = "Delivery Flag: Pillar Failover (10)",
  [11] = "Delivery Flag: Original Message (11)",
  [12] = "Delivery Flag: Sequence Number Reset Message (12)",
  [13] = "Delivery Flag: One Retransmission Packet (13)",
  [15] = "Delivery Flag: Retransmission Sequence Message (15)",
  [17] = "Delivery Flag: One Refresh Packet (17)",
  [18] = "Delivery Flag: Refresh Sequence Start (18)",
  [19] = "Delivery Flag: Refresh Sequence Message (19)",
  [20] = "Delivery Flag: Refresh Sequence End (20)",
  [21] = "Delivery Flag: Message Unavailable (21)",
}

nyse_nyseoptions_commonclient_pillar_v2_6.delivery_flag.display = function(value)
  return nyse_nyseoptions_commonclient_pillar_v2_6.delivery_flag.labels[value] or "Delivery Flag: Unknown("..value..")"
end

-- Dissect: Delivery Flag
nyse_nyseoptions_commonclient_pillar_v2_6.delivery_flag.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseoptions_commonclient_pillar_v2_6.delivery_flag.size
  local range = buffer(offset, length)
  local value = nyse_nyseoptions_commonclient_pillar_v2_6.delivery_flag.parse(range)
  local display = nyse_nyseoptions_commonclient_pillar_v2_6.delivery_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseoptions_commonclient_pillar_v2_6.fields.delivery_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Size: The size of this message in bytes

nyse_nyseoptions_commonclient_pillar_v2_6.message_size = {}

-- Size: Message Size
nyse_nyseoptions_commonclient_pillar_v2_6.message_size.size = 2

-- Parse: Message Size
nyse_nyseoptions_commonclient_pillar_v2_6.message_size.parse = TvbRange.le_uint

-- Display: Message Size
nyse_nyseoptions_commonclient_pillar_v2_6.message_size.display = function(value)
  return "Message Size: "..value
end

-- Dissect: Message Size
nyse_nyseoptions_commonclient_pillar_v2_6.message_size.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseoptions_commonclient_pillar_v2_6.message_size.size
  local range = buffer(offset, length)
  local value = nyse_nyseoptions_commonclient_pillar_v2_6.message_size.parse(range)
  local display = nyse_nyseoptions_commonclient_pillar_v2_6.message_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseoptions_commonclient_pillar_v2_6.fields.message_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: The type of this message

nyse_nyseoptions_commonclient_pillar_v2_6.message_type = {}

-- Size: Message Type
nyse_nyseoptions_commonclient_pillar_v2_6.message_type.size = 2

-- Parse: Message Type
nyse_nyseoptions_commonclient_pillar_v2_6.message_type.parse = TvbRange.le_uint

-- Display: Message Type
nyse_nyseoptions_commonclient_pillar_v2_6.message_type.display = function(value)
  return "Message Type: "..value
end

-- Dissect: Message Type
nyse_nyseoptions_commonclient_pillar_v2_6.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseoptions_commonclient_pillar_v2_6.message_type.size
  local range = buffer(offset, length)
  local value = nyse_nyseoptions_commonclient_pillar_v2_6.message_type.parse(range)
  local display = nyse_nyseoptions_commonclient_pillar_v2_6.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseoptions_commonclient_pillar_v2_6.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nanoseconds: The nanosecond offset from the Send Time

nyse_nyseoptions_commonclient_pillar_v2_6.nanoseconds = {}

-- Size: Nanoseconds
nyse_nyseoptions_commonclient_pillar_v2_6.nanoseconds.size = 4

-- Parse: Nanoseconds
nyse_nyseoptions_commonclient_pillar_v2_6.nanoseconds.parse = TvbRange.le_uint

-- Display: Nanoseconds
nyse_nyseoptions_commonclient_pillar_v2_6.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
nyse_nyseoptions_commonclient_pillar_v2_6.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseoptions_commonclient_pillar_v2_6.nanoseconds.size
  local range = buffer(offset, length)
  local value = nyse_nyseoptions_commonclient_pillar_v2_6.nanoseconds.parse(range)
  local display = nyse_nyseoptions_commonclient_pillar_v2_6.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseoptions_commonclient_pillar_v2_6.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Msgs: The number of messages in this packet

nyse_nyseoptions_commonclient_pillar_v2_6.number_msgs = {}

-- Size: Number Msgs
nyse_nyseoptions_commonclient_pillar_v2_6.number_msgs.size = 1

-- Parse: Number Msgs
nyse_nyseoptions_commonclient_pillar_v2_6.number_msgs.parse = TvbRange.uint

-- Display: Number Msgs
nyse_nyseoptions_commonclient_pillar_v2_6.number_msgs.display = function(value)
  return "Number Msgs: "..value
end

-- Dissect: Number Msgs
nyse_nyseoptions_commonclient_pillar_v2_6.number_msgs.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseoptions_commonclient_pillar_v2_6.number_msgs.size
  local range = buffer(offset, length)
  local value = nyse_nyseoptions_commonclient_pillar_v2_6.number_msgs.parse(range)
  local display = nyse_nyseoptions_commonclient_pillar_v2_6.number_msgs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseoptions_commonclient_pillar_v2_6.fields.number_msgs, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Payload: Raw message bytes

nyse_nyseoptions_commonclient_pillar_v2_6.payload = {}

-- Display: Payload
nyse_nyseoptions_commonclient_pillar_v2_6.payload.display = function(value)
  return "Payload: "..value
end

-- Dissect runtime sized field: Payload
nyse_nyseoptions_commonclient_pillar_v2_6.payload.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = nyse_nyseoptions_commonclient_pillar_v2_6.payload.display(value, packet, parent, size)

  tree.add(parent, omi_nyse_nyseoptions_commonclient_pillar_v2_6.fields.payload, range, range:raw(), display)

  return offset + size, value
end

-- ***********************************************************************
-- Pkt Size: The size of the packet in bytes, including this 16 byte packet header

nyse_nyseoptions_commonclient_pillar_v2_6.pkt_size = {}

-- Size: Pkt Size
nyse_nyseoptions_commonclient_pillar_v2_6.pkt_size.size = 2

-- Parse: Pkt Size
nyse_nyseoptions_commonclient_pillar_v2_6.pkt_size.parse = TvbRange.le_uint

-- Display: Pkt Size
nyse_nyseoptions_commonclient_pillar_v2_6.pkt_size.display = function(value)
  return "Pkt Size: "..value
end

-- Dissect: Pkt Size
nyse_nyseoptions_commonclient_pillar_v2_6.pkt_size.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseoptions_commonclient_pillar_v2_6.pkt_size.size
  local range = buffer(offset, length)
  local value = nyse_nyseoptions_commonclient_pillar_v2_6.pkt_size.parse(range)
  local display = nyse_nyseoptions_commonclient_pillar_v2_6.pkt_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseoptions_commonclient_pillar_v2_6.fields.pkt_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Seconds: Seconds since Jan 1, 1970 00:00:00 UTC

nyse_nyseoptions_commonclient_pillar_v2_6.seconds = {}

-- Size: Seconds
nyse_nyseoptions_commonclient_pillar_v2_6.seconds.size = 4

-- Parse: Seconds
nyse_nyseoptions_commonclient_pillar_v2_6.seconds.parse = TvbRange.le_uint

-- Dissect: Seconds
nyse_nyseoptions_commonclient_pillar_v2_6.seconds.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseoptions_commonclient_pillar_v2_6.seconds.size
  local range = buffer(offset, length)
  local value = nyse_nyseoptions_commonclient_pillar_v2_6.seconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nyse_nyseoptions_commonclient_pillar_v2_6.fields.seconds
  if nyse_nyseoptions_commonclient_pillar_v2_6.timestamp_format == 3 then field = omi_nyse_nyseoptions_commonclient_pillar_v2_6.fields.seconds_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Seq Num: The message sequence number of the first message in this packet

nyse_nyseoptions_commonclient_pillar_v2_6.seq_num = {}

-- Size: Seq Num
nyse_nyseoptions_commonclient_pillar_v2_6.seq_num.size = 4

-- Parse: Seq Num
nyse_nyseoptions_commonclient_pillar_v2_6.seq_num.parse = TvbRange.le_uint

-- Display: Seq Num
nyse_nyseoptions_commonclient_pillar_v2_6.seq_num.display = function(value)
  return "Seq Num: "..value
end

-- Dissect: Seq Num
nyse_nyseoptions_commonclient_pillar_v2_6.seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseoptions_commonclient_pillar_v2_6.seq_num.size
  local range = buffer(offset, length)
  local value = nyse_nyseoptions_commonclient_pillar_v2_6.seq_num.parse(range)
  local display = nyse_nyseoptions_commonclient_pillar_v2_6.seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseoptions_commonclient_pillar_v2_6.fields.seq_num, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nyse NyseOptions CommonClient Pillar 2.6
-----------------------------------------------------------------------

-- ***********************************************************************
-- Message Header: Pillar message header

nyse_nyseoptions_commonclient_pillar_v2_6.message_header = {}

-- Size: Message Header
nyse_nyseoptions_commonclient_pillar_v2_6.message_header.size =
  nyse_nyseoptions_commonclient_pillar_v2_6.message_size.size + 
  nyse_nyseoptions_commonclient_pillar_v2_6.message_type.size

-- Display: Message Header
nyse_nyseoptions_commonclient_pillar_v2_6.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nyse_nyseoptions_commonclient_pillar_v2_6.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Size: 2 Byte Unsigned Fixed Width Integer
  index, message_size = nyse_nyseoptions_commonclient_pillar_v2_6.message_size.dissect(buffer, index, packet, parent)

  -- Message Type: 2 Byte Unsigned Fixed Width Integer
  index, message_type = nyse_nyseoptions_commonclient_pillar_v2_6.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nyse_nyseoptions_commonclient_pillar_v2_6.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseoptions_commonclient_pillar_v2_6.fields.message_header, buffer(offset, 0))
    local index = nyse_nyseoptions_commonclient_pillar_v2_6.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseoptions_commonclient_pillar_v2_6.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseoptions_commonclient_pillar_v2_6.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Pillar message

nyse_nyseoptions_commonclient_pillar_v2_6.message = {}

-- Read runtime size of: Message
nyse_nyseoptions_commonclient_pillar_v2_6.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Size
  local message_size = buffer(offset, 2):le_uint()

  return message_size
end

-- Display: Message
nyse_nyseoptions_commonclient_pillar_v2_6.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nyse_nyseoptions_commonclient_pillar_v2_6.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nyse_nyseoptions_commonclient_pillar_v2_6.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = nyse_nyseoptions_commonclient_pillar_v2_6.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Size
  local message_size = buffer(index - 4, 2):le_uint()

  -- Runtime Size Of: Payload
  local size_of_payload = message_size - 4

  -- Payload: 0 Byte
  index, payload = nyse_nyseoptions_commonclient_pillar_v2_6.payload.dissect(buffer, index, packet, parent, size_of_payload)

  return index
end

-- Dissect: Message
nyse_nyseoptions_commonclient_pillar_v2_6.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = nyse_nyseoptions_commonclient_pillar_v2_6.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nyse_nyseoptions_commonclient_pillar_v2_6.fields.message, buffer(offset, 0))
    local current = nyse_nyseoptions_commonclient_pillar_v2_6.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = nyse_nyseoptions_commonclient_pillar_v2_6.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nyseoptions_commonclient_pillar_v2_6.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- Heartbeat: Pillar heartbeat, a packet header with no messages behind it

nyse_nyseoptions_commonclient_pillar_v2_6.heartbeat = {}

-- Display: Heartbeat
nyse_nyseoptions_commonclient_pillar_v2_6.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
nyse_nyseoptions_commonclient_pillar_v2_6.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nyse_nyseoptions_commonclient_pillar_v2_6.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

nyse_nyseoptions_commonclient_pillar_v2_6.messages = {}

-- Dispatch: Messages
nyse_nyseoptions_commonclient_pillar_v2_6.messages.dispatch = {
  [1] = nyse_nyseoptions_commonclient_pillar_v2_6.heartbeat.dissect,
}

-- Dissect: Messages
nyse_nyseoptions_commonclient_pillar_v2_6.messages.dissect = function(buffer, offset, packet, parent, delivery_flag)
  local dissect = nyse_nyseoptions_commonclient_pillar_v2_6.messages.dispatch[delivery_flag]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, number_msgs do

    -- Dependency element: Message Size
    local message_size = buffer(offset, 2):le_uint()

    -- Message: Struct of 2 fields
    offset = nyse_nyseoptions_commonclient_pillar_v2_6.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Send Time: The time when this packet was published to the multicast channel

nyse_nyseoptions_commonclient_pillar_v2_6.send_time = {}

-- Size: Send Time
nyse_nyseoptions_commonclient_pillar_v2_6.send_time.size =
  nyse_nyseoptions_commonclient_pillar_v2_6.seconds.size + 
  nyse_nyseoptions_commonclient_pillar_v2_6.nanoseconds.size

-- Display: Send Time
nyse_nyseoptions_commonclient_pillar_v2_6.send_time.display = function(packet, parent, value)
  -- Check null value
  if value == nil then
    return "No Value"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = nyse_nyseoptions_commonclient_pillar_v2_6.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Send Time
nyse_nyseoptions_commonclient_pillar_v2_6.send_time.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: 4 Byte Unsigned Fixed Width Integer
  index, seconds = nyse_nyseoptions_commonclient_pillar_v2_6.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Binary
  index, nanoseconds = nyse_nyseoptions_commonclient_pillar_v2_6.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local send_time = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, send_time
end

-- Dissect: Send Time
nyse_nyseoptions_commonclient_pillar_v2_6.send_time.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):le_uint()
    local nanoseconds = buffer(offset + 4, 4):le_uint()
    local length = nyse_nyseoptions_commonclient_pillar_v2_6.send_time.size
    -- The preference picks the field declared in its time base
    local field = omi_nyse_nyseoptions_commonclient_pillar_v2_6.fields.send_time_utc
    if nyse_nyseoptions_commonclient_pillar_v2_6.timestamp_format == 2 then field = omi_nyse_nyseoptions_commonclient_pillar_v2_6.fields.send_time end
    parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    local index = nyse_nyseoptions_commonclient_pillar_v2_6.send_time.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseoptions_commonclient_pillar_v2_6.send_time.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet Header: Pillar common client udp packet header

nyse_nyseoptions_commonclient_pillar_v2_6.packet_header = {}

-- Size: Packet Header
nyse_nyseoptions_commonclient_pillar_v2_6.packet_header.size =
  nyse_nyseoptions_commonclient_pillar_v2_6.pkt_size.size + 
  nyse_nyseoptions_commonclient_pillar_v2_6.delivery_flag.size + 
  nyse_nyseoptions_commonclient_pillar_v2_6.number_msgs.size + 
  nyse_nyseoptions_commonclient_pillar_v2_6.seq_num.size + 
  nyse_nyseoptions_commonclient_pillar_v2_6.send_time.size

-- Display: Packet Header
nyse_nyseoptions_commonclient_pillar_v2_6.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nyse_nyseoptions_commonclient_pillar_v2_6.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Pkt Size: 2 Byte Unsigned Fixed Width Integer
  index, pkt_size = nyse_nyseoptions_commonclient_pillar_v2_6.pkt_size.dissect(buffer, index, packet, parent)

  -- Delivery Flag: 1 Byte Unsigned Fixed Width Integer Enum with 11 values
  index, delivery_flag = nyse_nyseoptions_commonclient_pillar_v2_6.delivery_flag.dissect(buffer, index, packet, parent)

  -- Number Msgs: 1 Byte Unsigned Fixed Width Integer
  index, number_msgs = nyse_nyseoptions_commonclient_pillar_v2_6.number_msgs.dissect(buffer, index, packet, parent)

  -- Seq Num: 4 Byte Unsigned Fixed Width Integer
  index, seq_num = nyse_nyseoptions_commonclient_pillar_v2_6.seq_num.dissect(buffer, index, packet, parent)

  -- Send Time: Struct of 2 fields
  index, send_time = nyse_nyseoptions_commonclient_pillar_v2_6.send_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Packet Header
nyse_nyseoptions_commonclient_pillar_v2_6.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseoptions_commonclient_pillar_v2_6.fields.packet_header, buffer(offset, 0))
    local index = nyse_nyseoptions_commonclient_pillar_v2_6.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseoptions_commonclient_pillar_v2_6.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseoptions_commonclient_pillar_v2_6.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Pillar common client udp packet

nyse_nyseoptions_commonclient_pillar_v2_6.packet = {}

-- Verify required size of Udp packet
nyse_nyseoptions_commonclient_pillar_v2_6.packet.requiredsize = function(buffer)
  return buffer:len() >= nyse_nyseoptions_commonclient_pillar_v2_6.packet_header.size
end

-- Dissect Packet
nyse_nyseoptions_commonclient_pillar_v2_6.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 5 fields
  index, packet_header = nyse_nyseoptions_commonclient_pillar_v2_6.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Delivery Flag
  local delivery_flag = buffer(index - 14, 1):uint()

  -- Messages: Runtime Type with 2 branches
  index = nyse_nyseoptions_commonclient_pillar_v2_6.messages.dissect(buffer, index, packet, parent, delivery_flag)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nyse_nyseoptions_commonclient_pillar_v2_6.init()
end

-- Dissector for Nyse NyseOptions CommonClient Pillar 2.6
function omi_nyse_nyseoptions_commonclient_pillar_v2_6.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nyse_nyseoptions_commonclient_pillar_v2_6.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nyse_nyseoptions_commonclient_pillar_v2_6, buffer(), omi_nyse_nyseoptions_commonclient_pillar_v2_6.description, "("..buffer:len().." Bytes)")
  return nyse_nyseoptions_commonclient_pillar_v2_6.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nyse NyseOptions CommonClient Pillar 2.6 (Udp)
local function omi_nyse_nyseoptions_commonclient_pillar_v2_6_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nyse_nyseoptions_commonclient_pillar_v2_6.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nyse_nyseoptions_commonclient_pillar_v2_6
  omi_nyse_nyseoptions_commonclient_pillar_v2_6.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Nyse NyseOptions CommonClient Pillar 2.6
omi_nyse_nyseoptions_commonclient_pillar_v2_6:register_heuristic("udp", omi_nyse_nyseoptions_commonclient_pillar_v2_6_udp_heuristic)

-- Register Nyse NyseOptions CommonClient Pillar 2.6 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nyse_nyseoptions_commonclient_pillar_v2_6)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: New York Stock Exchange
--   Version: 2.6
--   Date: Wednesday, August 3, 2022
--   Specification: Pillar_Options_Common_Client_Specification.pdf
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
