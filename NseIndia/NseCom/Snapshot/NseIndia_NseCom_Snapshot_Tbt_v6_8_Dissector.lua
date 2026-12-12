-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- NseIndia NseCom Snapshot Tbt 6.8 Protocol
local omi_nseindia_nsecom_snapshot_tbt_v6_8 = Proto("Omi.NseIndia.NseCom.Snapshot.Tbt.v6.8", "NseIndia NseCom Snapshot Tbt 6.8")

-- Protocol table
local nseindia_nsecom_snapshot_tbt_v6_8 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- NseIndia NseCom Snapshot Tbt 6.8 Fields
omi_nseindia_nsecom_snapshot_tbt_v6_8.fields.last_sequence_number = ProtoField.new("Last Sequence Number", "nseindia.nsecom.snapshot.tbt.v6.8.lastsequencenumber", ftypes.UINT32, nil, nil, nil, "Last sequence number of tick received on Mtbt till which this snapshot is published. For Equity Derivative (FO) segment, this field is unsigned int [4, Uint]")
omi_nseindia_nsecom_snapshot_tbt_v6_8.fields.message_type = ProtoField.new("Message Type", "nseindia.nsecom.snapshot.tbt.v6.8.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying message type [1, Char]")
omi_nseindia_nsecom_snapshot_tbt_v6_8.fields.number_of_records = ProtoField.new("Number Of Records", "nseindia.nsecom.snapshot.tbt.v6.8.numberofrecords", ftypes.INT32, nil, nil, nil, "Number of orders in the current message [4, Int]")
omi_nseindia_nsecom_snapshot_tbt_v6_8.fields.order_id = ProtoField.new("Order Id", "nseindia.nsecom.snapshot.tbt.v6.8.orderid", ftypes.DOUBLE, nil, nil, nil, "Day Unique Order Reference Number")
omi_nseindia_nsecom_snapshot_tbt_v6_8.fields.order_type = ProtoField.new("Order Type", "nseindia.nsecom.snapshot.tbt.v6.8.ordertype", ftypes.STRING, nil, nil, nil, "Order Type Values")
omi_nseindia_nsecom_snapshot_tbt_v6_8.fields.price = ProtoField.new("Price", "nseindia.nsecom.snapshot.tbt.v6.8.price", ftypes.DOUBLE, nil, nil, nil, "Price of the order (In Paise)")
omi_nseindia_nsecom_snapshot_tbt_v6_8.fields.quantity = ProtoField.new("Quantity", "nseindia.nsecom.snapshot.tbt.v6.8.quantity", ftypes.INT32, nil, nil, nil, "Quantity of the order")
omi_nseindia_nsecom_snapshot_tbt_v6_8.fields.size = ProtoField.new("Size", "nseindia.nsecom.snapshot.tbt.v6.8.size", ftypes.INT32, nil, nil, nil, "Total size of the message, including snapshot header [4, Int]")
omi_nseindia_nsecom_snapshot_tbt_v6_8.fields.stream_id = ProtoField.new("Stream Id", "nseindia.nsecom.snapshot.tbt.v6.8.streamid", ftypes.INT16, nil, nil, nil, "Identifies a particular stream [2, Short]")
omi_nseindia_nsecom_snapshot_tbt_v6_8.fields.timestamp_utc = ProtoField.new("Timestamp", "nseindia.nsecom.snapshot.tbt.v6.8.timestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time in nanoseconds from 01-Jan-1980 00:00:00")
omi_nseindia_nsecom_snapshot_tbt_v6_8.fields.timestamp = ProtoField.new("Timestamp", "nseindia.nsecom.snapshot.tbt.v6.8.timestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time in nanoseconds from 01-Jan-1980 00:00:00")
omi_nseindia_nsecom_snapshot_tbt_v6_8.fields.token = ProtoField.new("Token", "nseindia.nsecom.snapshot.tbt.v6.8.token", ftypes.INT32, nil, nil, nil, "Unique Contract Identifier")
omi_nseindia_nsecom_snapshot_tbt_v6_8.fields.trans_code = ProtoField.new("Trans Code", "nseindia.nsecom.snapshot.tbt.v6.8.transcode", ftypes.INT16, nil, nil, nil, "Transcode of the message [2, Short]")

-- NseIndia NseCom Snapshot Tbt 6.8 Framing
omi_nseindia_nsecom_snapshot_tbt_v6_8.fields.message = ProtoField.new("Message", "nseindia.nsecom.snapshot.tbt.v6.8.message", ftypes.STRING, nil, nil, nil, "Order Book message. First field is always Message Type and must be read/interpreted first.")
omi_nseindia_nsecom_snapshot_tbt_v6_8.fields.packet = ProtoField.new("Packet", "nseindia.nsecom.snapshot.tbt.v6.8.packet", ftypes.STRING, nil, nil, nil, "Single buffer containing the Snapshot Header followed by all Order Book messages.")
omi_nseindia_nsecom_snapshot_tbt_v6_8.fields.snapshot_header = ProtoField.new("Snapshot Header", "nseindia.nsecom.snapshot.tbt.v6.8.snapshotheader", ftypes.STRING, nil, nil, nil, "Snapshot header has a size of 16 bytes")

-- NseIndia NseCom Snapshot 6.8 Application Messages
omi_nseindia_nsecom_snapshot_tbt_v6_8.fields.new_order_message = ProtoField.new("New Order Message", "nseindia.nsecom.snapshot.tbt.v6.8.newordermessage", ftypes.STRING, nil, nil, nil, "Outstanding normal order in the order book at the last snapshot refresh.")
omi_nseindia_nsecom_snapshot_tbt_v6_8.fields.new_spread_order_message = ProtoField.new("New Spread Order Message", "nseindia.nsecom.snapshot.tbt.v6.8.newspreadordermessage", ftypes.STRING, nil, nil, nil, "Outstanding spread order in the order book at the last snapshot refresh.")

-- NseIndia NseCom Snapshot Tbt 6.8 Generated Fields
omi_nseindia_nsecom_snapshot_tbt_v6_8.fields.message_index = ProtoField.new("Message Index", "nseindia.nsecom.snapshot.tbt.v6.8.messageindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nseindia_nsecom_snapshot_tbt_v6_8.experts.size_too_small = ProtoExpert.new("nseindia.nsecom.snapshot.tbt.v6.8.sizetoosmall", "Size too small to reach the end of its Snapshot Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- NseIndia NseCom Snapshot Tbt 6.8 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 },
  { 3, "DateTime Asia/Kolkata", 4 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nseindia_nsecom_snapshot_tbt_v6_8.timestamp_format = 3

-- Offset of the source's zone from utc in seconds, as the reader states it
nseindia_nsecom_snapshot_tbt_v6_8.zone_offset = 0


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- NseIndia NseCom Snapshot Tbt 6.8 Element Dissection Options
show.structs = true
show.application_messages = true
show.headers = true
show.indexes = true

-- Register NseIndia NseCom Snapshot Tbt 6.8 Show Options
omi_nseindia_nsecom_snapshot_tbt_v6_8.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nseindia_nsecom_snapshot_tbt_v6_8.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nseindia_nsecom_snapshot_tbt_v6_8.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nseindia_nsecom_snapshot_tbt_v6_8.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_nseindia_nsecom_snapshot_tbt_v6_8.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)
omi_nseindia_nsecom_snapshot_tbt_v6_8.prefs.zone_offset = Pref.string("Asia/Kolkata Utc Offset", "", "Offset of Asia/Kolkata from Utc, as +HH:MM. This protocol names that zone and not its offset: stated here, a time kept on its clock reads as an instant, and an instant reads on its clock")

-- Handle changed preferences
function omi_nseindia_nsecom_snapshot_tbt_v6_8.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nseindia_nsecom_snapshot_tbt_v6_8.prefs.show_application_messages then
    show.application_messages = omi_nseindia_nsecom_snapshot_tbt_v6_8.prefs.show_application_messages
  end
  if show.headers ~= omi_nseindia_nsecom_snapshot_tbt_v6_8.prefs.show_headers then
    show.headers = omi_nseindia_nsecom_snapshot_tbt_v6_8.prefs.show_headers
  end
  if show.structs ~= omi_nseindia_nsecom_snapshot_tbt_v6_8.prefs.show_structs then
    show.structs = omi_nseindia_nsecom_snapshot_tbt_v6_8.prefs.show_structs
  end
  if show.indexes ~= omi_nseindia_nsecom_snapshot_tbt_v6_8.prefs.show_indexes then
    show.indexes = omi_nseindia_nsecom_snapshot_tbt_v6_8.prefs.show_indexes
  end
  if nseindia_nsecom_snapshot_tbt_v6_8.timestamp_format ~= omi_nseindia_nsecom_snapshot_tbt_v6_8.prefs.timestamp_format then
    nseindia_nsecom_snapshot_tbt_v6_8.timestamp_format = omi_nseindia_nsecom_snapshot_tbt_v6_8.prefs.timestamp_format
  end
  local sign, hours, minutes = string.match(omi_nseindia_nsecom_snapshot_tbt_v6_8.prefs.zone_offset, "^%s*([+-]?)(%d%d?):?(%d?%d?)%s*$")

  nseindia_nsecom_snapshot_tbt_v6_8.zone_offset = 0

  if hours then
    nseindia_nsecom_snapshot_tbt_v6_8.zone_offset = tonumber(hours) * 3600 + (tonumber(minutes) or 0) * 60
  end

  if sign == "-" then
    nseindia_nsecom_snapshot_tbt_v6_8.zone_offset = -nseindia_nsecom_snapshot_tbt_v6_8.zone_offset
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
-- NseIndia NseCom Snapshot Tbt 6.8 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Last Sequence Number: Last sequence number of tick received on Mtbt till which this snapshot is
-- published. For Equity Derivative (FO) segment, this field is unsigned int [4, Uint]

nseindia_nsecom_snapshot_tbt_v6_8.last_sequence_number = {}

-- Size: Last Sequence Number
nseindia_nsecom_snapshot_tbt_v6_8.last_sequence_number.size = 4

-- Parse: Last Sequence Number
nseindia_nsecom_snapshot_tbt_v6_8.last_sequence_number.parse = TvbRange.le_uint

-- Display: Last Sequence Number
nseindia_nsecom_snapshot_tbt_v6_8.last_sequence_number.display = function(value)
  return "Last Sequence Number: "..value
end

-- Dissect: Last Sequence Number
nseindia_nsecom_snapshot_tbt_v6_8.last_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_snapshot_tbt_v6_8.last_sequence_number.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_snapshot_tbt_v6_8.last_sequence_number.parse(range)
  local display = nseindia_nsecom_snapshot_tbt_v6_8.last_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v6_8.fields.last_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Type: Code identifying message type [1, Char]

nseindia_nsecom_snapshot_tbt_v6_8.message_type = {}

-- Size: Message Type
nseindia_nsecom_snapshot_tbt_v6_8.message_type.size = 1

-- Parse: Message Type
nseindia_nsecom_snapshot_tbt_v6_8.message_type.parse = TvbRange.string

-- Display: Message Type
nseindia_nsecom_snapshot_tbt_v6_8.message_type.labels = {
  ["N"] = "Message Type: New Order Message (N)",
  ["G"] = "Message Type: New Spread Order Message (G)",
}

nseindia_nsecom_snapshot_tbt_v6_8.message_type.display = function(value)
  return nseindia_nsecom_snapshot_tbt_v6_8.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nseindia_nsecom_snapshot_tbt_v6_8.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_snapshot_tbt_v6_8.message_type.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_snapshot_tbt_v6_8.message_type.parse(range)
  local display = nseindia_nsecom_snapshot_tbt_v6_8.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v6_8.fields.message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Records: Number of orders in the current message [4, Int]

nseindia_nsecom_snapshot_tbt_v6_8.number_of_records = {}

-- Size: Number Of Records
nseindia_nsecom_snapshot_tbt_v6_8.number_of_records.size = 4

-- Parse: Number Of Records
nseindia_nsecom_snapshot_tbt_v6_8.number_of_records.parse = TvbRange.le_int

-- Display: Number Of Records
nseindia_nsecom_snapshot_tbt_v6_8.number_of_records.display = function(value)
  return "Number Of Records: "..value
end

-- Dissect: Number Of Records
nseindia_nsecom_snapshot_tbt_v6_8.number_of_records.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_snapshot_tbt_v6_8.number_of_records.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_snapshot_tbt_v6_8.number_of_records.parse(range)
  local display = nseindia_nsecom_snapshot_tbt_v6_8.number_of_records.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v6_8.fields.number_of_records, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Id: Day Unique Order Reference Number

nseindia_nsecom_snapshot_tbt_v6_8.order_id = {}

-- Size: Order Id
nseindia_nsecom_snapshot_tbt_v6_8.order_id.size = 8

-- Parse: Order Id
nseindia_nsecom_snapshot_tbt_v6_8.order_id.parse = TvbRange.le_float

-- Display: Order Id
nseindia_nsecom_snapshot_tbt_v6_8.order_id.display = function(value)
  return "Order Id: "..string.format("%.0f", value)
end

-- Dissect: Order Id
nseindia_nsecom_snapshot_tbt_v6_8.order_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_snapshot_tbt_v6_8.order_id.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_snapshot_tbt_v6_8.order_id.parse(range)
  local display = nseindia_nsecom_snapshot_tbt_v6_8.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v6_8.fields.order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Type: Order Type Values

nseindia_nsecom_snapshot_tbt_v6_8.order_type = {}

-- Size: Order Type
nseindia_nsecom_snapshot_tbt_v6_8.order_type.size = 1

-- Parse: Order Type
nseindia_nsecom_snapshot_tbt_v6_8.order_type.parse = TvbRange.string

-- Display: Order Type
nseindia_nsecom_snapshot_tbt_v6_8.order_type.labels = {
  ["B"] = "Order Type: Buy Order (B)",
  ["S"] = "Order Type: Sell Order (S)",
}

nseindia_nsecom_snapshot_tbt_v6_8.order_type.display = function(value)
  return nseindia_nsecom_snapshot_tbt_v6_8.order_type.labels[value] or "Order Type: Unknown("..value..")"
end

-- Dissect: Order Type
nseindia_nsecom_snapshot_tbt_v6_8.order_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_snapshot_tbt_v6_8.order_type.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_snapshot_tbt_v6_8.order_type.parse(range)
  local display = nseindia_nsecom_snapshot_tbt_v6_8.order_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v6_8.fields.order_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: Price of the order (In Paise)

nseindia_nsecom_snapshot_tbt_v6_8.price = {}

-- Size: Price
nseindia_nsecom_snapshot_tbt_v6_8.price.size = 4

-- Parse: Price
nseindia_nsecom_snapshot_tbt_v6_8.price.parse = TvbRange.le_int

-- Display: Price
nseindia_nsecom_snapshot_tbt_v6_8.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
nseindia_nsecom_snapshot_tbt_v6_8.price.translate = function(raw)
  return raw/100
end

-- Dissect: Price
nseindia_nsecom_snapshot_tbt_v6_8.price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_snapshot_tbt_v6_8.price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsecom_snapshot_tbt_v6_8.price.parse(range)
  local value = nseindia_nsecom_snapshot_tbt_v6_8.price.translate(raw)
  local display = nseindia_nsecom_snapshot_tbt_v6_8.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v6_8.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity: Quantity of the order

nseindia_nsecom_snapshot_tbt_v6_8.quantity = {}

-- Size: Quantity
nseindia_nsecom_snapshot_tbt_v6_8.quantity.size = 4

-- Parse: Quantity
nseindia_nsecom_snapshot_tbt_v6_8.quantity.parse = TvbRange.le_int

-- Display: Quantity
nseindia_nsecom_snapshot_tbt_v6_8.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
nseindia_nsecom_snapshot_tbt_v6_8.quantity.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_snapshot_tbt_v6_8.quantity.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_snapshot_tbt_v6_8.quantity.parse(range)
  local display = nseindia_nsecom_snapshot_tbt_v6_8.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v6_8.fields.quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Size: Total size of the message, including snapshot header [4, Int]

nseindia_nsecom_snapshot_tbt_v6_8.size = {}

-- Size: Size
nseindia_nsecom_snapshot_tbt_v6_8.size.size = 4

-- Parse: Size
nseindia_nsecom_snapshot_tbt_v6_8.size.parse = TvbRange.le_int

-- Display: Size
nseindia_nsecom_snapshot_tbt_v6_8.size.display = function(value)
  return "Size: "..value
end

-- Dissect: Size
nseindia_nsecom_snapshot_tbt_v6_8.size.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_snapshot_tbt_v6_8.size.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_snapshot_tbt_v6_8.size.parse(range)
  local display = nseindia_nsecom_snapshot_tbt_v6_8.size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v6_8.fields.size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stream Id: Identifies a particular stream [2, Short]

nseindia_nsecom_snapshot_tbt_v6_8.stream_id = {}

-- Size: Stream Id
nseindia_nsecom_snapshot_tbt_v6_8.stream_id.size = 2

-- Parse: Stream Id
nseindia_nsecom_snapshot_tbt_v6_8.stream_id.parse = TvbRange.le_int

-- Display: Stream Id
nseindia_nsecom_snapshot_tbt_v6_8.stream_id.display = function(value)
  return "Stream Id: "..value
end

-- Dissect: Stream Id
nseindia_nsecom_snapshot_tbt_v6_8.stream_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_snapshot_tbt_v6_8.stream_id.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_snapshot_tbt_v6_8.stream_id.parse(range)
  local display = nseindia_nsecom_snapshot_tbt_v6_8.stream_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v6_8.fields.stream_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Timestamp: Time in nanoseconds from 01-Jan-1980 00:00:00

nseindia_nsecom_snapshot_tbt_v6_8.timestamp = {}

-- Size: Timestamp
nseindia_nsecom_snapshot_tbt_v6_8.timestamp.size = 8

-- Parse: Timestamp
nseindia_nsecom_snapshot_tbt_v6_8.timestamp.parse = TvbRange.le_int64

-- Dissect: Timestamp
nseindia_nsecom_snapshot_tbt_v6_8.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_snapshot_tbt_v6_8.timestamp.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_snapshot_tbt_v6_8.timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsecom_snapshot_tbt_v6_8.fields.timestamp
  if nseindia_nsecom_snapshot_tbt_v6_8.timestamp_format == 3 then field = omi_nseindia_nsecom_snapshot_tbt_v6_8.fields.timestamp_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = (value / UInt64(1000000000)):tonumber() + 315532800
  local nanos = (value % UInt64(1000000000)):tonumber()

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsecom_snapshot_tbt_v6_8.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, nanos))
    item:set_text("Timestamp: "..os.date("!%Y-%m-%d %H:%M:%S.", seconds)..string.format("%09d", nanos).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsecom_snapshot_tbt_v6_8.zone_offset, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Token: Unique Contract Identifier

nseindia_nsecom_snapshot_tbt_v6_8.token = {}

-- Size: Token
nseindia_nsecom_snapshot_tbt_v6_8.token.size = 4

-- Parse: Token
nseindia_nsecom_snapshot_tbt_v6_8.token.parse = TvbRange.le_int

-- Display: Token
nseindia_nsecom_snapshot_tbt_v6_8.token.display = function(value)
  return "Token: "..value
end

-- Dissect: Token
nseindia_nsecom_snapshot_tbt_v6_8.token.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_snapshot_tbt_v6_8.token.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_snapshot_tbt_v6_8.token.parse(range)
  local display = nseindia_nsecom_snapshot_tbt_v6_8.token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v6_8.fields.token, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trans Code: Transcode of the message [2, Short]

nseindia_nsecom_snapshot_tbt_v6_8.trans_code = {}

-- Size: Trans Code
nseindia_nsecom_snapshot_tbt_v6_8.trans_code.size = 2

-- Parse: Trans Code
nseindia_nsecom_snapshot_tbt_v6_8.trans_code.parse = TvbRange.le_int

-- Display: Trans Code
nseindia_nsecom_snapshot_tbt_v6_8.trans_code.display = function(value)
  if value == 10501 then
    return "Trans Code: Order Book Snapshot (10501)"
  end

  return "Trans Code: Unknown("..value..")"
end

-- Dissect: Trans Code
nseindia_nsecom_snapshot_tbt_v6_8.trans_code.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_snapshot_tbt_v6_8.trans_code.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_snapshot_tbt_v6_8.trans_code.parse(range)
  local display = nseindia_nsecom_snapshot_tbt_v6_8.trans_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v6_8.fields.trans_code, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect NseIndia NseCom Snapshot Tbt 6.8
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- New Spread Order Message: Outstanding spread order in the order book at the last snapshot
-- refresh.

nseindia_nsecom_snapshot_tbt_v6_8.new_spread_order_message = {}

-- Size: New Spread Order Message
nseindia_nsecom_snapshot_tbt_v6_8.new_spread_order_message.size =
  nseindia_nsecom_snapshot_tbt_v6_8.timestamp.size + 
  nseindia_nsecom_snapshot_tbt_v6_8.order_id.size + 
  nseindia_nsecom_snapshot_tbt_v6_8.token.size + 
  nseindia_nsecom_snapshot_tbt_v6_8.order_type.size + 
  nseindia_nsecom_snapshot_tbt_v6_8.price.size + 
  nseindia_nsecom_snapshot_tbt_v6_8.quantity.size

-- Display: New Spread Order Message
nseindia_nsecom_snapshot_tbt_v6_8.new_spread_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Spread Order Message
nseindia_nsecom_snapshot_tbt_v6_8.new_spread_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: LONG
  index, timestamp = nseindia_nsecom_snapshot_tbt_v6_8.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: DOUBLE
  index, order_id = nseindia_nsecom_snapshot_tbt_v6_8.order_id.dissect(buffer, index, packet, parent)

  -- Token: INT
  index, token = nseindia_nsecom_snapshot_tbt_v6_8.token.dissect(buffer, index, packet, parent)

  -- Order Type: CHAR
  index, order_type = nseindia_nsecom_snapshot_tbt_v6_8.order_type.dissect(buffer, index, packet, parent)

  -- Price: INT
  index, price = nseindia_nsecom_snapshot_tbt_v6_8.price.dissect(buffer, index, packet, parent)

  -- Quantity: INT
  index, quantity = nseindia_nsecom_snapshot_tbt_v6_8.quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Spread Order Message
nseindia_nsecom_snapshot_tbt_v6_8.new_spread_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v6_8.fields.new_spread_order_message, buffer(offset, 0))
    local index = nseindia_nsecom_snapshot_tbt_v6_8.new_spread_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecom_snapshot_tbt_v6_8.new_spread_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecom_snapshot_tbt_v6_8.new_spread_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- New Order Message: Outstanding normal order in the order book at the last snapshot refresh.

nseindia_nsecom_snapshot_tbt_v6_8.new_order_message = {}

-- Size: New Order Message
nseindia_nsecom_snapshot_tbt_v6_8.new_order_message.size =
  nseindia_nsecom_snapshot_tbt_v6_8.timestamp.size + 
  nseindia_nsecom_snapshot_tbt_v6_8.order_id.size + 
  nseindia_nsecom_snapshot_tbt_v6_8.token.size + 
  nseindia_nsecom_snapshot_tbt_v6_8.order_type.size + 
  nseindia_nsecom_snapshot_tbt_v6_8.price.size + 
  nseindia_nsecom_snapshot_tbt_v6_8.quantity.size

-- Display: New Order Message
nseindia_nsecom_snapshot_tbt_v6_8.new_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Message
nseindia_nsecom_snapshot_tbt_v6_8.new_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: LONG
  index, timestamp = nseindia_nsecom_snapshot_tbt_v6_8.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: DOUBLE
  index, order_id = nseindia_nsecom_snapshot_tbt_v6_8.order_id.dissect(buffer, index, packet, parent)

  -- Token: INT
  index, token = nseindia_nsecom_snapshot_tbt_v6_8.token.dissect(buffer, index, packet, parent)

  -- Order Type: CHAR
  index, order_type = nseindia_nsecom_snapshot_tbt_v6_8.order_type.dissect(buffer, index, packet, parent)

  -- Price: INT
  index, price = nseindia_nsecom_snapshot_tbt_v6_8.price.dissect(buffer, index, packet, parent)

  -- Quantity: INT
  index, quantity = nseindia_nsecom_snapshot_tbt_v6_8.quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Order Message
nseindia_nsecom_snapshot_tbt_v6_8.new_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v6_8.fields.new_order_message, buffer(offset, 0))
    local index = nseindia_nsecom_snapshot_tbt_v6_8.new_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecom_snapshot_tbt_v6_8.new_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecom_snapshot_tbt_v6_8.new_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Payload: Branch

nseindia_nsecom_snapshot_tbt_v6_8.payload = {}

-- Dispatch: Payload
nseindia_nsecom_snapshot_tbt_v6_8.payload.dispatch = {
  ["N"] = nseindia_nsecom_snapshot_tbt_v6_8.new_order_message.dissect,
  ["G"] = nseindia_nsecom_snapshot_tbt_v6_8.new_spread_order_message.dissect,
}

-- Dissect: Payload
nseindia_nsecom_snapshot_tbt_v6_8.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nseindia_nsecom_snapshot_tbt_v6_8.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Message: Order Book message. First field is always Message Type and must be read/interpreted
-- first.

nseindia_nsecom_snapshot_tbt_v6_8.message = {}

-- Calculate size of: Message
nseindia_nsecom_snapshot_tbt_v6_8.message.size = function(buffer, offset)
  local index = 0

  index = index + nseindia_nsecom_snapshot_tbt_v6_8.message_type.size

  -- Calculate runtime size of Payload field
  local payload_offset = offset + index
  local payload_type = buffer(payload_offset - 1, 1):string()
  index = index + nseindia_nsecom_snapshot_tbt_v6_8.payload.size(buffer, payload_offset, payload_type)

  return index
end

-- Display: Message
nseindia_nsecom_snapshot_tbt_v6_8.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nseindia_nsecom_snapshot_tbt_v6_8.message.fields = function(buffer, offset, packet, parent, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v6_8.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Type: Char
  index, message_type = nseindia_nsecom_snapshot_tbt_v6_8.message_type.dissect(buffer, index, packet, parent)

  -- Payload: Runtime Type with 2 branches
  index = nseindia_nsecom_snapshot_tbt_v6_8.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
nseindia_nsecom_snapshot_tbt_v6_8.message.dissect = function(buffer, offset, packet, parent, message_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v6_8.fields.message, buffer(offset, 0))
    local index = nseindia_nsecom_snapshot_tbt_v6_8.message.fields(buffer, offset, packet, parent, message_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecom_snapshot_tbt_v6_8.message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecom_snapshot_tbt_v6_8.message.fields(buffer, offset, packet, parent, message_index)
  end
end

-----------------------------------------------------------------------
-- Snapshot Header: Snapshot header has a size of 16 bytes

nseindia_nsecom_snapshot_tbt_v6_8.snapshot_header = {}

-- Size: Snapshot Header
nseindia_nsecom_snapshot_tbt_v6_8.snapshot_header.size =
  nseindia_nsecom_snapshot_tbt_v6_8.trans_code.size + 
  nseindia_nsecom_snapshot_tbt_v6_8.size.size + 
  nseindia_nsecom_snapshot_tbt_v6_8.number_of_records.size + 
  nseindia_nsecom_snapshot_tbt_v6_8.last_sequence_number.size + 
  nseindia_nsecom_snapshot_tbt_v6_8.stream_id.size

-- Display: Snapshot Header
nseindia_nsecom_snapshot_tbt_v6_8.snapshot_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Header
nseindia_nsecom_snapshot_tbt_v6_8.snapshot_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trans Code: Short
  index, trans_code = nseindia_nsecom_snapshot_tbt_v6_8.trans_code.dissect(buffer, index, packet, parent)

  -- Size: Int
  index, size = nseindia_nsecom_snapshot_tbt_v6_8.size.dissect(buffer, index, packet, parent)

  -- Number Of Records: Int
  index, number_of_records = nseindia_nsecom_snapshot_tbt_v6_8.number_of_records.dissect(buffer, index, packet, parent)

  -- Last Sequence Number: Uint
  index, last_sequence_number = nseindia_nsecom_snapshot_tbt_v6_8.last_sequence_number.dissect(buffer, index, packet, parent)

  -- Stream Id: Short
  index, stream_id = nseindia_nsecom_snapshot_tbt_v6_8.stream_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Snapshot Header
nseindia_nsecom_snapshot_tbt_v6_8.snapshot_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v6_8.fields.snapshot_header, buffer(offset, 0))
    local index = nseindia_nsecom_snapshot_tbt_v6_8.snapshot_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecom_snapshot_tbt_v6_8.snapshot_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecom_snapshot_tbt_v6_8.snapshot_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Packet: Single buffer containing the Snapshot Header followed by all Order Book messages.

nseindia_nsecom_snapshot_tbt_v6_8.packet = {}

-- Verify required size of Tcp packet
nseindia_nsecom_snapshot_tbt_v6_8.packet.requiredsize = function(buffer)
  return buffer:len() >= nseindia_nsecom_snapshot_tbt_v6_8.snapshot_header.size
end

-- Dissect Packet
nseindia_nsecom_snapshot_tbt_v6_8.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Snapshot Header: Struct of 5 fields
  index, snapshot_header = nseindia_nsecom_snapshot_tbt_v6_8.snapshot_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Number Of Records
  local number_of_records = buffer(index - 10, 4):le_int()

  -- Repeating: Message
  for message_index = 1, number_of_records do
    index, message = nseindia_nsecom_snapshot_tbt_v6_8.message.dissect(buffer, index, packet, parent, message_index)
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nseindia_nsecom_snapshot_tbt_v6_8.init()
end

-- Dissector for NseIndia NseCom Snapshot Tbt 6.8
function omi_nseindia_nsecom_snapshot_tbt_v6_8.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nseindia_nsecom_snapshot_tbt_v6_8.name

  local length = buffer:len()
  local index = 0

  -- Dissect each message the segment carries
  while index < length do
    local remaining = length - index

    -- The message length lives in the header: wait for the header before reading it
    if remaining < nseindia_nsecom_snapshot_tbt_v6_8.snapshot_header.size then
      packet.desegment_offset = index
      packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
      return length
    end

    local size = buffer(index + 2, 4):le_int()
    -- Stop where the size cannot hold what it is read from: no message after it can be found
    if size < 16 then
      parent:add_proto_expert_info(omi_nseindia_nsecom_snapshot_tbt_v6_8.experts.size_too_small, "Packet of "..size.." bytes ends inside its Snapshot Header")
      return length
    end

    -- A message split across segments: ask TCP for exactly the bytes still missing
    if remaining < size then
      packet.desegment_offset = index
      packet.desegment_len = size - remaining
      return length
    end

    local protocol = tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v6_8, buffer(index, size), omi_nseindia_nsecom_snapshot_tbt_v6_8.description, "("..size.." Bytes)")
    nseindia_nsecom_snapshot_tbt_v6_8.packet.dissect(buffer(index, size):tvb(), packet, protocol)
    tree.set_len(protocol, size)
    index = index + size
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
nseindia_nsecom_snapshot_tbt_v6_8.packet.fingerprint = function(buffer)
  if buffer:len() < 17 then
    return false
  end

  local message_type = buffer(16, 1):string()

  -- New Order Message
  if message_type == "N" then
    return true
  end

  -- New Spread Order Message
  if message_type == "G" then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Verify Trans Code Field
nseindia_nsecom_snapshot_tbt_v6_8.trans_code.verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 0 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(0, 2):le_int()

  if value == 10501 then
    return true
  end

  return false
end

-- Dissector Heuristic for NseIndia NseCom Snapshot Tbt 6.8 (Tcp)
local function omi_nseindia_nsecom_snapshot_tbt_v6_8_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nseindia_nsecom_snapshot_tbt_v6_8.packet.requiredsize(buffer) then return false end

  -- Verify Trans Code
  if not nseindia_nsecom_snapshot_tbt_v6_8.trans_code.verify(buffer) then return false end

  -- Verify the frame matches this tcp packet message dispatch
  if not nseindia_nsecom_snapshot_tbt_v6_8.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nseindia_nsecom_snapshot_tbt_v6_8
  omi_nseindia_nsecom_snapshot_tbt_v6_8.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for NseIndia NseCom Snapshot Tbt 6.8
omi_nseindia_nsecom_snapshot_tbt_v6_8:register_heuristic("tcp", omi_nseindia_nsecom_snapshot_tbt_v6_8_tcp_acceptor_heuristic)

-- Register NseIndia NseCom Snapshot Tbt 6.8 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_nseindia_nsecom_snapshot_tbt_v6_8)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Stock Exchange of India Ltd
--   Version: 6.8
--   Date: Monday, December 1, 2025
--   Specification: MTBT_FO_NNF_PROTOCOL_6_8_20260401172252.pdf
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
