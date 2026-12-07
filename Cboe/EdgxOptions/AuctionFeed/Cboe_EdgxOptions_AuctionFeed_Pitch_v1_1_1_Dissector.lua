-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Cboe EdgxOptions AuctionFeed Pitch 1.1.1 Protocol
local omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1 = Proto("Omi.Cboe.EdgxOptions.AuctionFeed.Pitch.v1.1.1", "Cboe EdgxOptions AuctionFeed Pitch 1.1.1")

-- Protocol table
local cboe_edgxoptions_auctionfeed_pitch_v1_1_1 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Cboe EdgxOptions AuctionFeed Pitch 1.1.1 Fields
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.auction_end_offset = ProtoField.new("Auction End Offset", "cboe.edgxoptions.auctionfeed.pitch.v1.1.1.auctionendoffset", ftypes.UINT32, nil, nil, nil, "Nanosecond offset from last timestamp")
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.auction_id = ProtoField.new("Auction Id", "cboe.edgxoptions.auctionfeed.pitch.v1.1.1.auctionid", ftypes.UINT64, nil, nil, nil, "Day specific identifier assigned to this auction.")
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.auction_type = ProtoField.new("Auction Type", "cboe.edgxoptions.auctionfeed.pitch.v1.1.1.auctiontype", ftypes.STRING)
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.contracts = ProtoField.new("Contracts", "cboe.edgxoptions.auctionfeed.pitch.v1.1.1.contracts", ftypes.UINT32, nil, nil, nil, "Number of contracts available in the auction.")
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.customer_indicator = ProtoField.new("Customer Indicator", "cboe.edgxoptions.auctionfeed.pitch.v1.1.1.customerindicator", ftypes.STRING)
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.execution_id = ProtoField.new("Execution Id", "cboe.edgxoptions.auctionfeed.pitch.v1.1.1.executionid", ftypes.UINT64, nil, nil, nil, "Day specific identifier assigned to this execution")
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.feed_symbol = ProtoField.new("Feed Symbol", "cboe.edgxoptions.auctionfeed.pitch.v1.1.1.feedsymbol", ftypes.STRING, nil, nil, nil, "Symbol right padded with spaces")
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.length = ProtoField.new("Length", "cboe.edgxoptions.auctionfeed.pitch.v1.1.1.length", ftypes.UINT16, nil, nil, nil, "Length of entire block of messages. Includes this header and Message Count messages to follow")
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.message_count = ProtoField.new("Message Count", "cboe.edgxoptions.auctionfeed.pitch.v1.1.1.messagecount", ftypes.UINT8, nil, nil, nil, "Number of messages to follow this header")
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.message_length = ProtoField.new("Message Length", "cboe.edgxoptions.auctionfeed.pitch.v1.1.1.messagelength", ftypes.UINT8, nil, nil, nil, "Current Pitch message length")
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.message_type = ProtoField.new("Message Type", "cboe.edgxoptions.auctionfeed.pitch.v1.1.1.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.osi_symbol = ProtoField.new("Osi Symbol", "cboe.edgxoptions.auctionfeed.pitch.v1.1.1.osisymbol", ftypes.STRING)
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.participant_id = ProtoField.new("Participant Id", "cboe.edgxoptions.auctionfeed.pitch.v1.1.1.participantid", ftypes.STRING, nil, nil, nil, "Executing Broker (optional) of firm attributed to this quote")
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.price = ProtoField.new("Price", "cboe.edgxoptions.auctionfeed.pitch.v1.1.1.price", ftypes.DOUBLE, nil, nil, nil, "This will reflect the NBBO price of the opposite side of the auction at the time of entry.")
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.sequence = ProtoField.new("Sequence", "cboe.edgxoptions.auctionfeed.pitch.v1.1.1.sequence", ftypes.UINT32, nil, nil, nil, "Sequence Number of the first message to follow this header")
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.side = ProtoField.new("Side", "cboe.edgxoptions.auctionfeed.pitch.v1.1.1.side", ftypes.STRING)
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.symbol = ProtoField.new("Symbol", "cboe.edgxoptions.auctionfeed.pitch.v1.1.1.symbol", ftypes.STRING, nil, nil, nil, "Symbol right padded with spaces.")
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.symbol_condition = ProtoField.new("Symbol Condition", "cboe.edgxoptions.auctionfeed.pitch.v1.1.1.symbolcondition", ftypes.STRING)
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.time = ProtoField.new("Time", "cboe.edgxoptions.auctionfeed.pitch.v1.1.1.time", ftypes.UINT32, nil, nil, nil, "Number of whole seconds from midnight Eastern Time")
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.time_offset = ProtoField.new("Time Offset", "cboe.edgxoptions.auctionfeed.pitch.v1.1.1.timeoffset", ftypes.UINT32, nil, nil, nil, "Nanosecond offset from last unit timestamp")
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.unit = ProtoField.new("Unit", "cboe.edgxoptions.auctionfeed.pitch.v1.1.1.unit", ftypes.UINT8, nil, nil, nil, "Unit that applies to messages included in this header")

-- Cboe EdgxOptions AuctionFeed Pitch 1.1.1 Framing
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.message = ProtoField.new("Message", "cboe.edgxoptions.auctionfeed.pitch.v1.1.1.message", ftypes.STRING)
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.message_header = ProtoField.new("Message Header", "cboe.edgxoptions.auctionfeed.pitch.v1.1.1.messageheader", ftypes.STRING)
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.packet = ProtoField.new("Packet", "cboe.edgxoptions.auctionfeed.pitch.v1.1.1.packet", ftypes.STRING, nil, nil, nil, "Pitch Udp Packet")
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.packet_header = ProtoField.new("Packet Header", "cboe.edgxoptions.auctionfeed.pitch.v1.1.1.packetheader", ftypes.STRING)

-- Cboe EdgxOptions AuctionFeed 1.1.1 Application Messages
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.auction_cancel_message = ProtoField.new("Auction Cancel Message", "cboe.edgxoptions.auctionfeed.pitch.v1.1.1.auctioncancelmessage", ftypes.STRING, nil, nil, nil, "Auction Cancel messages are used to disseminate the cancellation of an earlier Auction Notification message as a result of a user cancelation of the original order, a user modification request to change the price or increase the original order quantity, or a fading of the NBBO.")
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.auction_notification_message = ProtoField.new("Auction Notification Message", "cboe.edgxoptions.auctionfeed.pitch.v1.1.1.auctionnotificationmessage", ftypes.STRING, nil, nil, nil, "Auction Notification messages are used to disseminate order details of an auction. Auctions will be available for a defined period of time known as the exposure period.")
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.auction_trade_message = ProtoField.new("Auction Trade Message", "cboe.edgxoptions.auctionfeed.pitch.v1.1.1.auctiontrademessage", ftypes.STRING, nil, nil, nil, "Auction Cancel messages are used to disseminate the cancellation of an earlier Auction Notification message as a result of a user cancelation of the original order, a user modification request to change the price or increase the original order quantity, or a fading of the NBBO.")
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.end_of_session_message = ProtoField.new("End Of Session Message", "cboe.edgxoptions.auctionfeed.pitch.v1.1.1.endofsessionmessage", ftypes.STRING, nil, nil, nil, "The Width Update message is used to communicate opening quote width multiplier. This message will be sent at the beginning of the day for all underlyings and in the event that the exchange decides to change the quote width multiplier on a per underlying basis.")
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.symbol_mapping_message = ProtoField.new("Symbol Mapping Message", "cboe.edgxoptions.auctionfeed.pitch.v1.1.1.symbolmappingmessage", ftypes.STRING, nil, nil, nil, "A symbol mapping message is used to map the 6 character multicast feed symbol field to an OSI symbol.")
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.time_message = ProtoField.new("Time Message", "cboe.edgxoptions.auctionfeed.pitch.v1.1.1.timemessage", ftypes.STRING, nil, nil, nil, "A Time message is sent whenever the source time for a unit passes over a second boundary.")
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.unit_clear_message = ProtoField.new("Unit Clear Message", "cboe.edgxoptions.auctionfeed.pitch.v1.1.1.unitclearmessage", ftypes.STRING, nil, nil, nil, "The Unit Clear message instructs feed recipients to clear all orders for the Cboe book in the unit specified in the Sequenced Unit Header. This message will be sent at startup each day.")

-- Cboe EdgxOptions AuctionFeed Pitch 1.1.1 Generated Fields
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.message_index = ProtoField.new("Message Index", "cboe.edgxoptions.auctionfeed.pitch.v1.1.1.messageindex", ftypes.UINT16)
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "cboe.edgxoptions.auctionfeed.pitch.v1.1.1.messagesequencenumber", ftypes.UINT64)
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.auction_end_time = ProtoField.new("Auction End Time", "cboe.edgxoptions.auctionfeed.pitch.v1.1.1.auctionendtime", ftypes.UINT64)
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.timestamp = ProtoField.new("Timestamp", "cboe.edgxoptions.auctionfeed.pitch.v1.1.1.timestamp", ftypes.UINT64)

-----------------------------------------------------------------------
-- Cboe EdgxOptions AuctionFeed Pitch 1.1.1 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Cboe EdgxOptions AuctionFeed Pitch 1.1.1 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.indexes = true
show.sequences = true

-- Register Cboe EdgxOptions AuctionFeed Pitch 1.1.1 Show Options
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.prefs.show_application_messages then
    show.application_messages = omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.prefs.show_application_messages
  end
  if show.headers ~= omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.prefs.show_headers then
    show.headers = omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.prefs.show_headers
  end
  if show.structs ~= omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.prefs.show_structs then
    show.structs = omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.prefs.show_structs
  end
  if show.indexes ~= omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.prefs.show_indexes then
    show.indexes = omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.prefs.show_indexes
  end
  if show.sequences ~= omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.prefs.show_sequences then
    show.sequences = omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.prefs.show_sequences
  end
  if cboe_edgxoptions_auctionfeed_pitch_v1_1_1.timestamp_format ~= omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.prefs.timestamp_format then
    cboe_edgxoptions_auctionfeed_pitch_v1_1_1.timestamp_format = omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.prefs.timestamp_format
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
-- Protocol Conversation State
-----------------------------------------------------------------------

-- State, keyed by src/dst tuple
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.conversation = {}
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.conversation.data = function(packet)
  local key = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.conversation.key(packet)
  local data = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.conversation.flows[key]
  if data == nil then
    data = { time = { last = nil, frames = {} } }
    cboe_edgxoptions_auctionfeed_pitch_v1_1_1.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.conversation.current = nil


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
-- Cboe EdgxOptions AuctionFeed Pitch 1.1.1 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Auction End Offset: Nanosecond offset from last timestamp

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_end_offset = {}

-- Size: Auction End Offset
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_end_offset.size = 4

-- Parse: Auction End Offset
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_end_offset.parse = TvbRange.le_uint

-- Display: Auction End Offset
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_end_offset.display = function(value)
  return "Auction End Offset: "..value
end

-- Dissect: Auction End Offset
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_end_offset.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_end_offset.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_end_offset.parse(range)
  local display = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_end_offset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.auction_end_offset, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Id: Day specific identifier assigned to this auction.

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_id = {}

-- Size: Auction Id
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_id.size = 8

-- Parse: Auction Id
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_id.parse = TvbRange.le_uint64

-- Display: Auction Id
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_id.display = function(value)
  return "Auction Id: "..value
end

-- Dissect: Auction Id
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_id.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_id.parse(range)
  local display = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.auction_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Type

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_type = {}

-- Size: Auction Type
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_type.size = 1

-- Parse: Auction Type
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_type.parse = TvbRange.string

-- Display: Auction Type
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_type.labels = {
  ["B"] = "Auction Type: Bats Auction Mechanism (B)",
  ["T"] = "Auction Type: Step Up Mechanism (T)",
}

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_type.display = function(value)
  return cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_type.labels[value] or "Auction Type: Unknown("..value..")"
end

-- Dissect: Auction Type
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_type.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_type.parse(range)
  local display = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.auction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contracts: Number of contracts available in the auction.

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.contracts = {}

-- Size: Contracts
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.contracts.size = 4

-- Parse: Contracts
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.contracts.parse = TvbRange.le_uint

-- Display: Contracts
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.contracts.display = function(value)
  return "Contracts: "..value
end

-- Dissect: Contracts
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.contracts.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.contracts.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.contracts.parse(range)
  local display = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.contracts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.contracts, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Customer Indicator

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.customer_indicator = {}

-- Size: Customer Indicator
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.customer_indicator.size = 1

-- Parse: Customer Indicator
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.customer_indicator.parse = TvbRange.string

-- Display: Customer Indicator
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.customer_indicator.labels = {
  ["N"] = "Customer Indicator: Non Customer (N)",
  ["C"] = "Customer Indicator: Customer (C)",
}

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.customer_indicator.display = function(value)
  return cboe_edgxoptions_auctionfeed_pitch_v1_1_1.customer_indicator.labels[value] or "Customer Indicator: Unknown("..value..")"
end

-- Dissect: Customer Indicator
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.customer_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.customer_indicator.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.customer_indicator.parse(range)
  local display = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.customer_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.customer_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution Id: Day specific identifier assigned to this execution

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.execution_id = {}

-- Size: Execution Id
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.execution_id.size = 8

-- Parse: Execution Id
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.execution_id.parse = TvbRange.le_uint64

-- Display: Execution Id
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.execution_id.display = function(value)
  return "Execution Id: "..value
end

-- Dissect: Execution Id
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.execution_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.execution_id.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.execution_id.parse(range)
  local display = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.execution_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.execution_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Feed Symbol: Symbol right padded with spaces

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.feed_symbol = {}

-- Size: Feed Symbol
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.feed_symbol.size = 6

-- Display: Feed Symbol
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.feed_symbol.display = function(value)
  return "Feed Symbol: "..value
end

-- Dissect: Feed Symbol
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.feed_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.feed_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.feed_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.feed_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Length: Length of entire block of messages. Includes this header and Message Count messages to
-- follow

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.length = {}

-- Size: Length
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.length.size = 2

-- Parse: Length
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.length.parse = TvbRange.le_uint

-- Display: Length
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.length.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.length.parse(range)
  local display = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message_count = {}

-- Size: Message Count
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message_count.size = 1

-- Parse: Message Count
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message_count.parse = TvbRange.uint

-- Display: Message Count
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message_count.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message_count.parse(range)
  local display = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Current Pitch message length

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message_length = {}

-- Size: Message Length
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message_length.size = 1

-- Parse: Message Length
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message_length.parse = TvbRange.uint

-- Display: Message Length
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message_length.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message_length.parse(range)
  local display = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message_type = {}

-- Size: Message Type
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message_type.size = 1

-- Parse: Message Type
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message_type.parse = TvbRange.uint

-- Display: Message Type
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message_type.display = function(value)
  if value == 0x20 then
    return "Message Type: Time Message (0x20)"
  end
  if value == 0x97 then
    return "Message Type: Unit Clear Message (0x97)"
  end
  if value == 0xAD then
    return "Message Type: Auction Notification Message (0xAD)"
  end
  if value == 0xAE then
    return "Message Type: Auction Cancel Message (0xAE)"
  end
  if value == 0xAF then
    return "Message Type: Auction Trade Message (0xAF)"
  end
  if value == 0x2E then
    return "Message Type: Symbol Mapping Message (0x2E)"
  end
  if value == 0x2D then
    return "Message Type: End Of Session Message (0x2D)"
  end

  return "Message Type: Unknown("..string.format("0x%02X", value)..")"
end

-- Dissect: Message Type
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message_type.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message_type.parse(range)
  local display = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Osi Symbol

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.osi_symbol = {}

-- Size: Osi Symbol
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.osi_symbol.size = 21

-- Display: Osi Symbol
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.osi_symbol.display = function(value)
  return "Osi Symbol: "..value
end

-- Dissect: Osi Symbol
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.osi_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.osi_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.osi_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.osi_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Id: Executing Broker (optional) of firm attributed to this quote

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.participant_id = {}

-- Size: Participant Id
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.participant_id.size = 4

-- Display: Participant Id
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.participant_id.display = function(value)
  return "Participant Id: "..value
end

-- Dissect: Participant Id
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.participant_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.participant_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: This will reflect the NBBO price of the opposite side of the auction at the time of entry.

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.price = {}

-- Size: Price
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.price.size = 8

-- Parse: Price
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.price.parse = TvbRange.le_uint64

-- Display: Price
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Price
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.price.size
  local range = buffer(offset, length)
  local raw = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.price.parse(range)
  local value = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.price.translate(raw)
  local display = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence: Sequence Number of the first message to follow this header

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.sequence = {}

-- Size: Sequence
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.sequence.size = 4

-- Parse: Sequence
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.sequence.parse = TvbRange.le_uint

-- Display: Sequence
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.sequence.display = function(value)
  return "Sequence: "..value
end

-- Dissect: Sequence
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.sequence.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.sequence.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.sequence.parse(range)
  local display = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.side = {}

-- Size: Side
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.side.size = 1

-- Parse: Side
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.side.parse = TvbRange.string

-- Display: Side
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.side.labels = {
  ["B"] = "Side: Buy (B)",
  ["S"] = "Side: Sell (S)",
}

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.side.display = function(value)
  return cboe_edgxoptions_auctionfeed_pitch_v1_1_1.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.side.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.side.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.side.parse(range)
  local display = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Symbol right padded with spaces.

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.symbol = {}

-- Size: Symbol
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.symbol.size = 6

-- Display: Symbol
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Condition

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.symbol_condition = {}

-- Size: Symbol Condition
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.symbol_condition.size = 1

-- Parse: Symbol Condition
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.symbol_condition.parse = TvbRange.string

-- Display: Symbol Condition
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.symbol_condition.display = function(value)
  return "Symbol Condition: "..value
end

-- Dissect: Symbol Condition
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.symbol_condition.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.symbol_condition.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.symbol_condition.parse(range)
  local display = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.symbol_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.symbol_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time: Number of whole seconds from midnight Eastern Time

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time = {}

-- Size: Time
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time.size = 4

-- Parse: Time
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time.parse = TvbRange.le_uint

-- Store: Time
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time.current = nil

-- Generated: Time
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time.generated = function(value, range, packet, parent)
  local display = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time.display(value)
  local time = tree.add(parent, omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.time, range, value, display)
  tree.set_generated(time)
end

-- Display: Time
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time.display = function(value)
  return "Time: "..value
end

-- Dissect: Time
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time.parse(range)
  local display = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time Offset: Nanosecond offset from last unit timestamp

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time_offset = {}

-- Size: Time Offset
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time_offset.size = 4

-- Parse: Time Offset
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time_offset.parse = TvbRange.le_uint

-- Display: Time Offset
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time_offset.display = function(value)
  return "Time Offset: "..value
end

-- Dissect: Time Offset
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time_offset.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time_offset.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time_offset.parse(range)
  local display = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time_offset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.time_offset, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unit: Unit that applies to messages included in this header

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.unit = {}

-- Size: Unit
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.unit.size = 1

-- Parse: Unit
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.unit.parse = TvbRange.uint

-- Display: Unit
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.unit.display = function(value)
  return "Unit: "..value
end

-- Dissect: Unit
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.unit.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.unit.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.unit.parse(range)
  local display = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.unit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction End Time

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_end_time = {}

-- Translate: Auction End Time
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_end_time.translate = function(auction_end_offset, stored_time)
  return UInt64.new(stored_time) * 1000000000 + auction_end_offset
end

-- Display: Auction End Time
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_end_time.display = function(auction_end_offset, stored_time, packet)
  -- Raw display mode
  if cboe_edgxoptions_auctionfeed_pitch_v1_1_1.timestamp_format == 0 then
    return "Auction End Time: "..(stored_time * 1000000000 + auction_end_offset)
  end

  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_time + math.floor(auction_end_offset / 1000000000)
  local fraction = auction_end_offset % 1000000000

  -- Full datetime mode (the day the frame that carried it settled on)
  if cboe_edgxoptions_auctionfeed_pitch_v1_1_1.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      local format = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Auction End Time: "..os.date(format, settled + seconds)..string.format("%09d", fraction)
    end
  end

  -- Time of day mode
  return "Auction End Time: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", fraction)
end

-- Composite: Auction End Time
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_end_time.composite = function(buffer, offset, stored_time, packet, parent)
  local length = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_end_offset.size
  local range = buffer(offset, length)
  local auction_end_offset = range:le_uint()
  local value = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_end_time.translate(auction_end_offset, stored_time)
  local display = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_end_time.display(auction_end_offset, stored_time, packet)
  parent = tree.add(parent, omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.auction_end_time, range, value, display)

  cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time.generated(stored_time, range, packet, parent)

  display = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_end_offset.display(auction_end_offset)
  tree.add(parent, omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.auction_end_offset, range, auction_end_offset, display)

  return offset + length, value
end

-- Dissect: Auction End Time
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_end_time.dissect = function(buffer, offset, packet, parent)
  if cboe_edgxoptions_auctionfeed_pitch_v1_1_1.timestamp_format ~= 0 then
    local stored_time = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time.current

    if stored_time ~= nil then
      return cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_end_time.composite(buffer, offset, stored_time, packet, parent)
    end
  end

  return cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_end_offset.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Timestamp

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.timestamp = {}

-- Translate: Timestamp
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.timestamp.translate = function(time_offset, stored_time)
  return UInt64.new(stored_time) * 1000000000 + time_offset
end

-- Display: Timestamp
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.timestamp.display = function(time_offset, stored_time, packet)
  -- Raw display mode
  if cboe_edgxoptions_auctionfeed_pitch_v1_1_1.timestamp_format == 0 then
    return "Timestamp: "..(stored_time * 1000000000 + time_offset)
  end

  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_time + math.floor(time_offset / 1000000000)
  local fraction = time_offset % 1000000000

  -- Full datetime mode (the day the frame that carried it settled on)
  if cboe_edgxoptions_auctionfeed_pitch_v1_1_1.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      local format = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", fraction)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.timestamp.composite = function(buffer, offset, stored_time, packet, parent)
  local length = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time_offset.size
  local range = buffer(offset, length)
  local time_offset = range:le_uint()
  local value = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.timestamp.translate(time_offset, stored_time)
  local display = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.timestamp.display(time_offset, stored_time, packet)
  parent = tree.add(parent, omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.timestamp, range, value, display)

  cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time.generated(stored_time, range, packet, parent)

  display = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time_offset.display(time_offset)
  tree.add(parent, omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.time_offset, range, time_offset, display)

  return offset + length, value
end

-- Dissect: Timestamp
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.timestamp.dissect = function(buffer, offset, packet, parent)
  if cboe_edgxoptions_auctionfeed_pitch_v1_1_1.timestamp_format ~= 0 then
    local stored_time = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time.current

    if stored_time ~= nil then
      return cboe_edgxoptions_auctionfeed_pitch_v1_1_1.timestamp.composite(buffer, offset, stored_time, packet, parent)
    end
  end

  return cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time_offset.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Cboe EdgxOptions AuctionFeed Pitch 1.1.1
-----------------------------------------------------------------------

-- ***********************************************************************
-- End Of Session Message: The Width Update message is used to communicate opening quote width
-- multiplier. This message will be sent at the beginning of the day for all underlyings and in the
-- event that the exchange decides to change the quote width multiplier on a per underlying basis.

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.end_of_session_message = {}

-- Size: End Of Session Message
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.end_of_session_message.size =
  cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time_offset.size

-- Display: End Of Session Message
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.end_of_session_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Session Message
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.end_of_session_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Session Message
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.end_of_session_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.end_of_session_message, buffer(offset, 0))
    local index = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.end_of_session_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.end_of_session_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_auctionfeed_pitch_v1_1_1.end_of_session_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Symbol Mapping Message: A symbol mapping message is used to map the 6 character multicast feed
-- symbol field to an OSI symbol.

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.symbol_mapping_message = {}

-- Size: Symbol Mapping Message
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.symbol_mapping_message.size =
  cboe_edgxoptions_auctionfeed_pitch_v1_1_1.feed_symbol.size + 
  cboe_edgxoptions_auctionfeed_pitch_v1_1_1.osi_symbol.size + 
  cboe_edgxoptions_auctionfeed_pitch_v1_1_1.symbol_condition.size

-- Display: Symbol Mapping Message
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.symbol_mapping_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Mapping Message
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.symbol_mapping_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Feed Symbol: Printable ASCII
  index, feed_symbol = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.feed_symbol.dissect(buffer, index, packet, parent)

  -- Osi Symbol: Printable ASCII
  index, osi_symbol = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.osi_symbol.dissect(buffer, index, packet, parent)

  -- Symbol Condition: Alphanumeric
  index, symbol_condition = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.symbol_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Mapping Message
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.symbol_mapping_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.symbol_mapping_message, buffer(offset, 0))
    local index = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.symbol_mapping_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.symbol_mapping_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_auctionfeed_pitch_v1_1_1.symbol_mapping_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Trade Message: Auction Cancel messages are used to disseminate the cancellation of an
-- earlier Auction Notification message as a result of a user cancelation of the original order, a
-- user modification request to change the price or increase the original order quantity, or a
-- fading of the NBBO.

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_trade_message = {}

-- Size: Auction Trade Message
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_trade_message.size =
  cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time_offset.size + 
  cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_id.size + 
  cboe_edgxoptions_auctionfeed_pitch_v1_1_1.execution_id.size + 
  cboe_edgxoptions_auctionfeed_pitch_v1_1_1.price.size + 
  cboe_edgxoptions_auctionfeed_pitch_v1_1_1.contracts.size

-- Display: Auction Trade Message
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Trade Message
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.timestamp.dissect(buffer, index, packet, parent)

  -- Auction Id: Binary
  index, auction_id = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_id.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.execution_id.dissect(buffer, index, packet, parent)

  -- Price: Binary Long Price
  index, price = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.price.dissect(buffer, index, packet, parent)

  -- Contracts: Binary
  index, contracts = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.contracts.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Trade Message
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.auction_trade_message, buffer(offset, 0))
    local index = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Cancel Message: Auction Cancel messages are used to disseminate the cancellation of an
-- earlier Auction Notification message as a result of a user cancelation of the original order, a
-- user modification request to change the price or increase the original order quantity, or a
-- fading of the NBBO.

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_cancel_message = {}

-- Size: Auction Cancel Message
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_cancel_message.size =
  cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time_offset.size + 
  cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_id.size

-- Display: Auction Cancel Message
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Cancel Message
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.timestamp.dissect(buffer, index, packet, parent)

  -- Auction Id: Binary
  index, auction_id = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Cancel Message
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.auction_cancel_message, buffer(offset, 0))
    local index = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Notification Message: Auction Notification messages are used to disseminate order details
-- of an auction. Auctions will be available for a defined period of time known as the exposure
-- period.

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_notification_message = {}

-- Size: Auction Notification Message
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_notification_message.size =
  cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time_offset.size + 
  cboe_edgxoptions_auctionfeed_pitch_v1_1_1.symbol.size + 
  cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_id.size + 
  cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_type.size + 
  cboe_edgxoptions_auctionfeed_pitch_v1_1_1.side.size + 
  cboe_edgxoptions_auctionfeed_pitch_v1_1_1.price.size + 
  cboe_edgxoptions_auctionfeed_pitch_v1_1_1.contracts.size + 
  cboe_edgxoptions_auctionfeed_pitch_v1_1_1.customer_indicator.size + 
  cboe_edgxoptions_auctionfeed_pitch_v1_1_1.participant_id.size + 
  cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_end_offset.size

-- Display: Auction Notification Message
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Notification Message
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.symbol.dissect(buffer, index, packet, parent)

  -- Auction Id: Binary
  index, auction_id = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_id.dissect(buffer, index, packet, parent)

  -- Auction Type: Alphanumeric
  index, auction_type = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_type.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.side.dissect(buffer, index, packet, parent)

  -- Price: Binary Long Price
  index, price = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.price.dissect(buffer, index, packet, parent)

  -- Contracts: Binary
  index, contracts = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.contracts.dissect(buffer, index, packet, parent)

  -- Customer Indicator: Alphanumeric
  index, customer_indicator = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.customer_indicator.dissect(buffer, index, packet, parent)

  -- Participant Id: Alphanumeric
  index, participant_id = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.participant_id.dissect(buffer, index, packet, parent)

  -- Auction End Offset: Binary
  index, auction_end_offset = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_end_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Notification Message
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.auction_notification_message, buffer(offset, 0))
    local index = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_notification_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Unit Clear Message: The Unit Clear message instructs feed recipients to clear all orders for the
-- Cboe book in the unit specified in the Sequenced Unit Header. This message will be sent at
-- startup each day.

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.unit_clear_message = {}

-- Size: Unit Clear Message
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.unit_clear_message.size =
  cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time_offset.size

-- Display: Unit Clear Message
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.unit_clear_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unit Clear Message
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.unit_clear_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Unit Clear Message
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.unit_clear_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.unit_clear_message, buffer(offset, 0))
    local index = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.unit_clear_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.unit_clear_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_auctionfeed_pitch_v1_1_1.unit_clear_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Time Message: A Time message is sent whenever the source time for a unit passes over a second
-- boundary.

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time_message = {}

-- Size: Time Message
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time_message.size =
  cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time.size

-- Display: Time Message
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Time Message
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: Binary
  index, time = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time.dissect(buffer, index, packet, parent)

  -- Store Time Value
  cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time.current = time

  if not packet.visited then
    cboe_edgxoptions_auctionfeed_pitch_v1_1_1.conversation.current.time.last = time
  end

  return index
end

-- Dissect: Time Message
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.time_message, buffer(offset, 0))
    local index = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.payload = {}

-- Dissect: Payload
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.payload.dissect = function(buffer, offset, packet, parent, message_type)
  -- Dissect Time Message
  if message_type == 0x20 then
    return cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Unit Clear Message
  if message_type == 0x97 then
    return cboe_edgxoptions_auctionfeed_pitch_v1_1_1.unit_clear_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Notification Message
  if message_type == 0xAD then
    return cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_notification_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Cancel Message
  if message_type == 0xAE then
    return cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_cancel_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Trade Message
  if message_type == 0xAF then
    return cboe_edgxoptions_auctionfeed_pitch_v1_1_1.auction_trade_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Symbol Mapping Message
  if message_type == 0x2E then
    return cboe_edgxoptions_auctionfeed_pitch_v1_1_1.symbol_mapping_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect End Of Session Message
  if message_type == 0x2D then
    return cboe_edgxoptions_auctionfeed_pitch_v1_1_1.end_of_session_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message_header = {}

-- Size: Message Header
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message_header.size =
  cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message_length.size + 
  cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message_type.size

-- Display: Message Header
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 1 Byte Unsigned Fixed Width Integer
  index, message_length = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 7 values
  index, message_type = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.message_header, buffer(offset, 0))
    local index = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message = {}

-- Read runtime size of: Message
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 1):uint()

  return message_length
end

-- Display: Message
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and cboe_edgxoptions_auctionfeed_pitch_v1_1_1.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.message_sequence_number, UInt64.new(cboe_edgxoptions_auctionfeed_pitch_v1_1_1.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):uint()

  -- Payload: Runtime Type with 7 branches
  index = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.message, buffer(offset, 0))
    local current = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- Heartbeat: Cboe Pitch heartbeat packet

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.heartbeat = {}

-- Display: Heartbeat
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.messages = {}

-- Dispatch: Messages
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.messages.dispatch = {
  [0] = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.heartbeat.dissect,
}

-- Dissect: Messages
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.messages.dispatch[message_count]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(offset, 1):uint()

    -- Message: Struct of 2 fields
    offset = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.packet_header = {}

-- Size: Packet Header
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.packet_header.size =
  cboe_edgxoptions_auctionfeed_pitch_v1_1_1.length.size + 
  cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message_count.size + 
  cboe_edgxoptions_auctionfeed_pitch_v1_1_1.unit.size + 
  cboe_edgxoptions_auctionfeed_pitch_v1_1_1.sequence.size

-- Display: Packet Header
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Length: 2 Byte Unsigned Fixed Width Integer
  index, length = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.length.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.message_count.dissect(buffer, index, packet, parent)

  -- Unit: 1 Byte Unsigned Fixed Width Integer
  index, unit = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.unit.dissect(buffer, index, packet, parent)

  -- Sequence: 4 Byte Unsigned Fixed Width Integer
  index, sequence = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.sequence.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  cboe_edgxoptions_auctionfeed_pitch_v1_1_1.packet_sequence = sequence

  return index
end

-- Dissect: Packet Header
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.fields.packet_header, buffer(offset, 0))
    local index = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_auctionfeed_pitch_v1_1_1.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Pitch Udp Packet

cboe_edgxoptions_auctionfeed_pitch_v1_1_1.packet = {}

-- Verify required size of Udp packet
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.packet.requiredsize = function(buffer)
  return buffer:len() >= cboe_edgxoptions_auctionfeed_pitch_v1_1_1.packet_header.size
end

-- Dissect Packet
cboe_edgxoptions_auctionfeed_pitch_v1_1_1.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.conversation.data(packet)
  if not packet.visited then
    data.time.frames[packet.number] = data.time.last
  end
  cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time.current = data.time.frames[packet.number]
  cboe_edgxoptions_auctionfeed_pitch_v1_1_1.conversation.current = data

  local index = 0

  -- Packet Header: Struct of 4 fields
  index, packet_header = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 6, 1):uint()

  -- Messages: Runtime Type with 2 branches
  index = cboe_edgxoptions_auctionfeed_pitch_v1_1_1.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.init()
  cboe_edgxoptions_auctionfeed_pitch_v1_1_1.time.current = nil
  cboe_edgxoptions_auctionfeed_pitch_v1_1_1.conversation.current = nil
  cboe_edgxoptions_auctionfeed_pitch_v1_1_1.conversation.flows = {}
end

-- Dissector for Cboe EdgxOptions AuctionFeed Pitch 1.1.1
function omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1, buffer(), omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.description, "("..buffer:len().." Bytes)")
  return cboe_edgxoptions_auctionfeed_pitch_v1_1_1.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Cboe EdgxOptions AuctionFeed Pitch 1.1.1 (Udp)
local function omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cboe_edgxoptions_auctionfeed_pitch_v1_1_1.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1
  omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Cboe EdgxOptions AuctionFeed Pitch 1.1.1
omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1:register_heuristic("udp", omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1_udp_heuristic)

-- Register Cboe EdgxOptions AuctionFeed Pitch 1.1.1 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_cboe_edgxoptions_auctionfeed_pitch_v1_1_1)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Chicago Board Options Exchange
--   Version: 1.1.1
--   Date: Thursday, December 6, 2018
--   Specification: US Options Auction Feed Specification v1.1.1.pdf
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
