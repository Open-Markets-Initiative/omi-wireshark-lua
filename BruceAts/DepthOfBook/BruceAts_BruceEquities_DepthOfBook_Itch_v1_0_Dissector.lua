-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- BruceAts BruceEquities DepthOfBook Itch 1.0 Protocol
local omi_bruceats_bruceequities_depthofbook_itch_v1_0 = Proto("Omi.BruceAts.BruceEquities.DepthOfBook.Itch.v1.0", "BruceAts BruceEquities DepthOfBook Itch 1.0")

-- Protocol table
local bruceats_bruceequities_depthofbook_itch_v1_0 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- BruceAts BruceEquities DepthOfBook Itch 1.0 Fields
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.authenticity = ProtoField.new("Authenticity", "bruceats.bruceequities.depthofbook.itch.v1.0.authenticity", ftypes.STRING, nil, nil, nil, "Flags whether an issue is treated by Bruce ATS as a live/production symbol or a test symbol")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.buy_sell_indicator = ProtoField.new("Buy Sell Indicator", "bruceats.bruceequities.depthofbook.itch.v1.0.buysellindicator", ftypes.STRING, nil, nil, nil, "The type of order being added.")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.cancelled_shares = ProtoField.new("Cancelled Shares", "bruceats.bruceequities.depthofbook.itch.v1.0.cancelledshares", ftypes.UINT32, nil, nil, nil, "The number of shares being removed from the order")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.event_code = ProtoField.new("Event Code", "bruceats.bruceequities.depthofbook.itch.v1.0.eventcode", ftypes.STRING, nil, nil, nil, "Denotes the type of event for which the message is being generated.")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.executed_shares = ProtoField.new("Executed Shares", "bruceats.bruceequities.depthofbook.itch.v1.0.executedshares", ftypes.UINT32, nil, nil, nil, "The number of shares executed")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.market_category = ProtoField.new("Market Category", "bruceats.bruceequities.depthofbook.itch.v1.0.marketcategory", ftypes.STRING, nil, nil, nil, "Indicates Listing market or listing market tier for the issue")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.match_number = ProtoField.new("Match Number", "bruceats.bruceequities.depthofbook.itch.v1.0.matchnumber", ftypes.UINT64, nil, nil, nil, "The Bruce generated day unique Match Number of this execution. The Match Number is also referenced in the Trade Break Message")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.message_count = ProtoField.new("Message Count", "bruceats.bruceequities.depthofbook.itch.v1.0.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages to follow this header")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.message_length = ProtoField.new("Message Length", "bruceats.bruceequities.depthofbook.itch.v1.0.messagelength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.message_type = ProtoField.new("Message Type", "bruceats.bruceequities.depthofbook.itch.v1.0.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.new_match_number = ProtoField.new("New Match Number", "bruceats.bruceequities.depthofbook.itch.v1.0.newmatchnumber", ftypes.UINT64, nil, nil, nil, "The Bruce match number assigned to the adjusted execution")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.new_order_reference_number = ProtoField.new("New Order Reference Number", "bruceats.bruceequities.depthofbook.itch.v1.0.neworderreferencenumber", ftypes.UINT64, nil, nil, nil, "The new reference number for this order at time of replacement. Please note that Bruce will use this new order reference number for all subsequent updates.")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.order_reference_number = ProtoField.new("Order Reference Number", "bruceats.bruceequities.depthofbook.itch.v1.0.orderreferencenumber", ftypes.UINT64, nil, nil, nil, "The unique reference number assigned to the new order at the time of receipt.")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.original_order_reference_number = ProtoField.new("Original Order Reference Number", "bruceats.bruceequities.depthofbook.itch.v1.0.originalorderreferencenumber", ftypes.UINT64, nil, nil, nil, "The original order reference number of the order being replaced")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.price = ProtoField.new("Price", "bruceats.bruceequities.depthofbook.itch.v1.0.price", ftypes.DOUBLE, nil, nil, nil, "The display price of the new order")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.reg_sho_action = ProtoField.new("Reg Sho Action", "bruceats.bruceequities.depthofbook.itch.v1.0.regshoaction", ftypes.STRING, nil, nil, nil, "Denotes the Reg SHO Short Sale Price Test Restriction status for the issue at the time of the message dissemination.")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.round_lot_size = ProtoField.new("Round Lot Size", "bruceats.bruceequities.depthofbook.itch.v1.0.roundlotsize", ftypes.UINT32, nil, nil, nil, "Denotes the number of shares that represent a round lot for the issue")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.sequence_number = ProtoField.new("Sequence Number", "bruceats.bruceequities.depthofbook.itch.v1.0.sequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the first message to follow this header")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.session = ProtoField.new("Session", "bruceats.bruceequities.depthofbook.itch.v1.0.session", ftypes.STRING, nil, nil, nil, "Identity of the multicast session")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.shares = ProtoField.new("Shares", "bruceats.bruceequities.depthofbook.itch.v1.0.shares", ftypes.UINT32, nil, nil, nil, "The total number of shares associated with the order being added to the book.")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.stock = ProtoField.new("Stock", "bruceats.bruceequities.depthofbook.itch.v1.0.stock", ftypes.STRING, nil, nil, nil, "Denotes the security symbol for the issue in the execution system.")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.stock_locate = ProtoField.new("Stock Locate", "bruceats.bruceequities.depthofbook.itch.v1.0.stocklocate", ftypes.UINT16, nil, nil, nil, "Always 0")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.timestamp_utc = ProtoField.new("Timestamp", "bruceats.bruceequities.depthofbook.itch.v1.0.timestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time stamp")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.timestamp = ProtoField.new("Timestamp", "bruceats.bruceequities.depthofbook.itch.v1.0.timestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time stamp")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.trading_state = ProtoField.new("Trading State", "bruceats.bruceequities.depthofbook.itch.v1.0.tradingstate", ftypes.STRING, nil, nil, nil, "Indicates the current trading state for the stock.")

-- BruceAts BruceEquities DepthOfBook Itch 1.0 Framing
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.message = ProtoField.new("Message", "bruceats.bruceequities.depthofbook.itch.v1.0.message", ftypes.STRING, nil, nil, nil, "Mold Udp64 Message")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.message_header = ProtoField.new("Message Header", "bruceats.bruceequities.depthofbook.itch.v1.0.messageheader", ftypes.STRING, nil, nil, nil, "Mold Udp 64 Message Header")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.packet = ProtoField.new("Packet", "bruceats.bruceequities.depthofbook.itch.v1.0.packet", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.packet_header = ProtoField.new("Packet Header", "bruceats.bruceequities.depthofbook.itch.v1.0.packetheader", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet Header")

-- BruceAts BruceEquities DepthOfBook 1.0 Application Messages
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.add_order_message = ProtoField.new("Add Order Message", "bruceats.bruceequities.depthofbook.itch.v1.0.addordermessage", ftypes.STRING, nil, nil, nil, "This message will be generated for orders accepted by the Bruce ATS system and added to the book.")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.order_cancel_message = ProtoField.new("Order Cancel Message", "bruceats.bruceequities.depthofbook.itch.v1.0.ordercancelmessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever an order on the book is modified as a result of a partial cancellation.")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.order_delete_message = ProtoField.new("Order Delete Message", "bruceats.bruceequities.depthofbook.itch.v1.0.orderdeletemessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever an order on the book is being cancelled.")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.order_executed_message = ProtoField.new("Order Executed Message", "bruceats.bruceequities.depthofbook.itch.v1.0.orderexecutedmessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever an order on the book is executed in whole or in part.")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.order_replace_message = ProtoField.new("Order Replace Message", "bruceats.bruceequities.depthofbook.itch.v1.0.orderreplacemessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever an order on the book has been cancel-replaced.")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.reg_sho_short_sale_price_test_restricted_indicator_message = ProtoField.new("Reg Sho Short Sale Price Test Restricted Indicator Message", "bruceats.bruceequities.depthofbook.itch.v1.0.regshoshortsalepricetestrestrictedindicatormessage", ftypes.STRING, nil, nil, nil, "For all exchange-listed issues, Bruce relays the Reg SHO Short Sale Price Test Restricted Indicator message when it receives an update from the primary listing exchange.")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.stock_directory_message = ProtoField.new("Stock Directory Message", "bruceats.bruceequities.depthofbook.itch.v1.0.stockdirectorymessage", ftypes.STRING, nil, nil, nil, "At the start of each trading day, Bruce disseminates stock directory messages for all active symbols in its trading system.")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.stock_trading_action_message = ProtoField.new("Stock Trading Action Message", "bruceats.bruceequities.depthofbook.itch.v1.0.stocktradingactionmessage", ftypes.STRING, nil, nil, nil, "Bruce uses this administrative message to indicate the current trading status of a security to the trading community.")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.system_event_message = ProtoField.new("System Event Message", "bruceats.bruceequities.depthofbook.itch.v1.0.systemeventmessage", ftypes.STRING, nil, nil, nil, "The System Event message is used to communicate key market or data feed handler events.")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.trade_break_message = ProtoField.new("Trade Break Message", "bruceats.bruceequities.depthofbook.itch.v1.0.tradebreakmessage", ftypes.STRING, nil, nil, nil, "The Broken Trade Message is sent whenever an execution on the Bruce ATS is broken.")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.trade_correction_message = ProtoField.new("Trade Correction Message", "bruceats.bruceequities.depthofbook.itch.v1.0.tradecorrectionmessage", ftypes.STRING, nil, nil, nil, "In the rare case that an adjustment to previously communicated trade / order execution, the Trade Correction Message will be used to communicate the required updates.")

-- BruceAts BruceEquities DepthOfBook 1.0 Session Messages
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.end_of_session = ProtoField.new("End Of Session", "bruceats.bruceequities.depthofbook.itch.v1.0.endofsession", ftypes.BYTES, nil, nil, nil, "Mold Udp64 end of session")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.heartbeat = ProtoField.new("Heartbeat", "bruceats.bruceequities.depthofbook.itch.v1.0.heartbeat", ftypes.BYTES, nil, nil, nil, "Mold Udp64 heartbeat")

-- BruceAts BruceEquities DepthOfBook Itch 1.0 Generated Fields
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.message_index = ProtoField.new("Message Index", "bruceats.bruceequities.depthofbook.itch.v1.0.messageindex", ftypes.UINT16)
omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "bruceats.bruceequities.depthofbook.itch.v1.0.messagesequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- BruceAts BruceEquities DepthOfBook Itch 1.0 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
bruceats_bruceequities_depthofbook_itch_v1_0.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- BruceAts BruceEquities DepthOfBook Itch 1.0 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.indexes = true
show.sequences = true

-- Register BruceAts BruceEquities DepthOfBook Itch 1.0 Show Options
omi_bruceats_bruceequities_depthofbook_itch_v1_0.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_bruceats_bruceequities_depthofbook_itch_v1_0.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_bruceats_bruceequities_depthofbook_itch_v1_0.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_bruceats_bruceequities_depthofbook_itch_v1_0.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_bruceats_bruceequities_depthofbook_itch_v1_0.prefs.show_application_messages then
    show.application_messages = omi_bruceats_bruceequities_depthofbook_itch_v1_0.prefs.show_application_messages
  end
  if show.headers ~= omi_bruceats_bruceequities_depthofbook_itch_v1_0.prefs.show_headers then
    show.headers = omi_bruceats_bruceequities_depthofbook_itch_v1_0.prefs.show_headers
  end
  if show.structs ~= omi_bruceats_bruceequities_depthofbook_itch_v1_0.prefs.show_structs then
    show.structs = omi_bruceats_bruceequities_depthofbook_itch_v1_0.prefs.show_structs
  end
  if show.indexes ~= omi_bruceats_bruceequities_depthofbook_itch_v1_0.prefs.show_indexes then
    show.indexes = omi_bruceats_bruceequities_depthofbook_itch_v1_0.prefs.show_indexes
  end
  if show.sequences ~= omi_bruceats_bruceequities_depthofbook_itch_v1_0.prefs.show_sequences then
    show.sequences = omi_bruceats_bruceequities_depthofbook_itch_v1_0.prefs.show_sequences
  end
  if bruceats_bruceequities_depthofbook_itch_v1_0.timestamp_format ~= omi_bruceats_bruceequities_depthofbook_itch_v1_0.prefs.timestamp_format then
    bruceats_bruceequities_depthofbook_itch_v1_0.timestamp_format = omi_bruceats_bruceequities_depthofbook_itch_v1_0.prefs.timestamp_format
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
-- BruceAts BruceEquities DepthOfBook Itch 1.0 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Authenticity: Flags whether an issue is treated by Bruce ATS as a live/production symbol or a
-- test symbol

bruceats_bruceequities_depthofbook_itch_v1_0.authenticity = {}

-- Size: Authenticity
bruceats_bruceequities_depthofbook_itch_v1_0.authenticity.size = 1

-- Parse: Authenticity
bruceats_bruceequities_depthofbook_itch_v1_0.authenticity.parse = TvbRange.string

-- Display: Authenticity
bruceats_bruceequities_depthofbook_itch_v1_0.authenticity.labels = {
  ["P"] = "Authenticity: Live Production (P)",
  ["T"] = "Authenticity: Test (T)",
}

bruceats_bruceequities_depthofbook_itch_v1_0.authenticity.display = function(value)
  return bruceats_bruceequities_depthofbook_itch_v1_0.authenticity.labels[value] or "Authenticity: Unknown("..value..")"
end

-- Dissect: Authenticity
bruceats_bruceequities_depthofbook_itch_v1_0.authenticity.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_depthofbook_itch_v1_0.authenticity.size
  local range = buffer(offset, length)
  local value = bruceats_bruceequities_depthofbook_itch_v1_0.authenticity.parse(range)
  local display = bruceats_bruceequities_depthofbook_itch_v1_0.authenticity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.authenticity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Sell Indicator: The type of order being added.

bruceats_bruceequities_depthofbook_itch_v1_0.buy_sell_indicator = {}

-- Size: Buy Sell Indicator
bruceats_bruceequities_depthofbook_itch_v1_0.buy_sell_indicator.size = 1

-- Parse: Buy Sell Indicator
bruceats_bruceequities_depthofbook_itch_v1_0.buy_sell_indicator.parse = TvbRange.string

-- Display: Buy Sell Indicator
bruceats_bruceequities_depthofbook_itch_v1_0.buy_sell_indicator.labels = {
  ["B"] = "Buy Sell Indicator: Buy (B)",
  ["S"] = "Buy Sell Indicator: Sell (S)",
}

bruceats_bruceequities_depthofbook_itch_v1_0.buy_sell_indicator.display = function(value)
  return bruceats_bruceequities_depthofbook_itch_v1_0.buy_sell_indicator.labels[value] or "Buy Sell Indicator: Unknown("..value..")"
end

-- Dissect: Buy Sell Indicator
bruceats_bruceequities_depthofbook_itch_v1_0.buy_sell_indicator.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_depthofbook_itch_v1_0.buy_sell_indicator.size
  local range = buffer(offset, length)
  local value = bruceats_bruceequities_depthofbook_itch_v1_0.buy_sell_indicator.parse(range)
  local display = bruceats_bruceequities_depthofbook_itch_v1_0.buy_sell_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.buy_sell_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cancelled Shares: The number of shares being removed from the order

bruceats_bruceequities_depthofbook_itch_v1_0.cancelled_shares = {}

-- Size: Cancelled Shares
bruceats_bruceequities_depthofbook_itch_v1_0.cancelled_shares.size = 4

-- Parse: Cancelled Shares
bruceats_bruceequities_depthofbook_itch_v1_0.cancelled_shares.parse = TvbRange.uint

-- Display: Cancelled Shares
bruceats_bruceequities_depthofbook_itch_v1_0.cancelled_shares.display = function(value)
  return "Cancelled Shares: "..value
end

-- Dissect: Cancelled Shares
bruceats_bruceequities_depthofbook_itch_v1_0.cancelled_shares.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_depthofbook_itch_v1_0.cancelled_shares.size
  local range = buffer(offset, length)
  local value = bruceats_bruceequities_depthofbook_itch_v1_0.cancelled_shares.parse(range)
  local display = bruceats_bruceequities_depthofbook_itch_v1_0.cancelled_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.cancelled_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Code: Denotes the type of event for which the message is being generated.

bruceats_bruceequities_depthofbook_itch_v1_0.event_code = {}

-- Size: Event Code
bruceats_bruceequities_depthofbook_itch_v1_0.event_code.size = 1

-- Parse: Event Code
bruceats_bruceequities_depthofbook_itch_v1_0.event_code.parse = TvbRange.string

-- Display: Event Code
bruceats_bruceequities_depthofbook_itch_v1_0.event_code.labels = {
  ["O"] = "Event Code: Start Of Transmission (O)",
  ["S"] = "Event Code: Start Of System Hours (S)",
  ["Q"] = "Event Code: Start Of Market Hours (Q)",
  ["M"] = "Event Code: End Of Market Hours (M)",
  ["E"] = "Event Code: End Of System Hours (E)",
  ["C"] = "Event Code: End Of Transmissions (C)",
}

bruceats_bruceequities_depthofbook_itch_v1_0.event_code.display = function(value)
  return bruceats_bruceequities_depthofbook_itch_v1_0.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
bruceats_bruceequities_depthofbook_itch_v1_0.event_code.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_depthofbook_itch_v1_0.event_code.size
  local range = buffer(offset, length)
  local value = bruceats_bruceequities_depthofbook_itch_v1_0.event_code.parse(range)
  local display = bruceats_bruceequities_depthofbook_itch_v1_0.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Executed Shares: The number of shares executed

bruceats_bruceequities_depthofbook_itch_v1_0.executed_shares = {}

-- Size: Executed Shares
bruceats_bruceequities_depthofbook_itch_v1_0.executed_shares.size = 4

-- Parse: Executed Shares
bruceats_bruceequities_depthofbook_itch_v1_0.executed_shares.parse = TvbRange.uint

-- Display: Executed Shares
bruceats_bruceequities_depthofbook_itch_v1_0.executed_shares.display = function(value)
  return "Executed Shares: "..value
end

-- Dissect: Executed Shares
bruceats_bruceequities_depthofbook_itch_v1_0.executed_shares.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_depthofbook_itch_v1_0.executed_shares.size
  local range = buffer(offset, length)
  local value = bruceats_bruceequities_depthofbook_itch_v1_0.executed_shares.parse(range)
  local display = bruceats_bruceequities_depthofbook_itch_v1_0.executed_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.executed_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Category: Indicates Listing market or listing market tier for the issue

bruceats_bruceequities_depthofbook_itch_v1_0.market_category = {}

-- Size: Market Category
bruceats_bruceequities_depthofbook_itch_v1_0.market_category.size = 1

-- Parse: Market Category
bruceats_bruceequities_depthofbook_itch_v1_0.market_category.parse = TvbRange.string

-- Display: Market Category
bruceats_bruceequities_depthofbook_itch_v1_0.market_category.display = function(value)
  if value == "A" then
    return "Market Category: Nyse American (A)"
  end
  if value == "N" then
    return "Market Category: Nyse (N)"
  end
  if value == "P" then
    return "Market Category: Nyse Arca (P)"
  end
  if value == "Q" then
    return "Market Category: Nasdaq (Q)"
  end
  if value == "V" then
    return "Market Category: Investors Exchange Llc (V)"
  end
  if value == "Z" then
    return "Market Category: Cboe Bzx Exchange (Z)"
  end
  if value == " " then
    return "Market Category: Not Available (<whitespace>)"
  end

  return "Market Category: Unknown("..value..")"
end

-- Dissect: Market Category
bruceats_bruceequities_depthofbook_itch_v1_0.market_category.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_depthofbook_itch_v1_0.market_category.size
  local range = buffer(offset, length)
  local value = bruceats_bruceequities_depthofbook_itch_v1_0.market_category.parse(range)
  local display = bruceats_bruceequities_depthofbook_itch_v1_0.market_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.market_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Number: The Bruce generated day unique Match Number of this execution. The Match Number is
-- also referenced in the Trade Break Message

bruceats_bruceequities_depthofbook_itch_v1_0.match_number = {}

-- Size: Match Number
bruceats_bruceequities_depthofbook_itch_v1_0.match_number.size = 8

-- Parse: Match Number
bruceats_bruceequities_depthofbook_itch_v1_0.match_number.parse = TvbRange.uint64

-- Display: Match Number
bruceats_bruceequities_depthofbook_itch_v1_0.match_number.display = function(value)
  return "Match Number: "..value
end

-- Dissect: Match Number
bruceats_bruceequities_depthofbook_itch_v1_0.match_number.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_depthofbook_itch_v1_0.match_number.size
  local range = buffer(offset, length)
  local value = bruceats_bruceequities_depthofbook_itch_v1_0.match_number.parse(range)
  local display = bruceats_bruceequities_depthofbook_itch_v1_0.match_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.match_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

bruceats_bruceequities_depthofbook_itch_v1_0.message_count = {}

-- Size: Message Count
bruceats_bruceequities_depthofbook_itch_v1_0.message_count.size = 2

-- Parse: Message Count
bruceats_bruceequities_depthofbook_itch_v1_0.message_count.parse = TvbRange.uint

-- Display: Message Count
bruceats_bruceequities_depthofbook_itch_v1_0.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
bruceats_bruceequities_depthofbook_itch_v1_0.message_count.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_depthofbook_itch_v1_0.message_count.size
  local range = buffer(offset, length)
  local value = bruceats_bruceequities_depthofbook_itch_v1_0.message_count.parse(range)
  local display = bruceats_bruceequities_depthofbook_itch_v1_0.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of data message not including this field

bruceats_bruceequities_depthofbook_itch_v1_0.message_length = {}

-- Size: Message Length
bruceats_bruceequities_depthofbook_itch_v1_0.message_length.size = 2

-- Parse: Message Length
bruceats_bruceequities_depthofbook_itch_v1_0.message_length.parse = TvbRange.uint

-- Display: Message Length
bruceats_bruceequities_depthofbook_itch_v1_0.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
bruceats_bruceequities_depthofbook_itch_v1_0.message_length.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_depthofbook_itch_v1_0.message_length.size
  local range = buffer(offset, length)
  local value = bruceats_bruceequities_depthofbook_itch_v1_0.message_length.parse(range)
  local display = bruceats_bruceequities_depthofbook_itch_v1_0.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

bruceats_bruceequities_depthofbook_itch_v1_0.message_type = {}

-- Size: Message Type
bruceats_bruceequities_depthofbook_itch_v1_0.message_type.size = 1

-- Parse: Message Type
bruceats_bruceequities_depthofbook_itch_v1_0.message_type.parse = TvbRange.string

-- Display: Message Type
bruceats_bruceequities_depthofbook_itch_v1_0.message_type.labels = {
  ["S"] = "Message Type: System Event Message (S)",
  ["R"] = "Message Type: Stock Directory Message (R)",
  ["H"] = "Message Type: Stock Trading Action Message (H)",
  ["Y"] = "Message Type: Reg Sho Short Sale Price Test Restricted Indicator Message (Y)",
  ["A"] = "Message Type: Add Order Message (A)",
  ["E"] = "Message Type: Order Executed Message (E)",
  ["X"] = "Message Type: Order Cancel Message (X)",
  ["D"] = "Message Type: Order Delete Message (D)",
  ["U"] = "Message Type: Order Replace Message (U)",
  ["C"] = "Message Type: Trade Correction Message (C)",
  ["B"] = "Message Type: Trade Break Message (B)",
}

bruceats_bruceequities_depthofbook_itch_v1_0.message_type.display = function(value)
  return bruceats_bruceequities_depthofbook_itch_v1_0.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
bruceats_bruceequities_depthofbook_itch_v1_0.message_type.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_depthofbook_itch_v1_0.message_type.size
  local range = buffer(offset, length)
  local value = bruceats_bruceequities_depthofbook_itch_v1_0.message_type.parse(range)
  local display = bruceats_bruceequities_depthofbook_itch_v1_0.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Match Number: The Bruce match number assigned to the adjusted execution

bruceats_bruceequities_depthofbook_itch_v1_0.new_match_number = {}

-- Size: New Match Number
bruceats_bruceequities_depthofbook_itch_v1_0.new_match_number.size = 8

-- Parse: New Match Number
bruceats_bruceequities_depthofbook_itch_v1_0.new_match_number.parse = TvbRange.uint64

-- Display: New Match Number
bruceats_bruceequities_depthofbook_itch_v1_0.new_match_number.display = function(value)
  return "New Match Number: "..value
end

-- Dissect: New Match Number
bruceats_bruceequities_depthofbook_itch_v1_0.new_match_number.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_depthofbook_itch_v1_0.new_match_number.size
  local range = buffer(offset, length)
  local value = bruceats_bruceequities_depthofbook_itch_v1_0.new_match_number.parse(range)
  local display = bruceats_bruceequities_depthofbook_itch_v1_0.new_match_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.new_match_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Order Reference Number: The new reference number for this order at time of replacement.
-- Please note that Bruce will use this new order reference number for all subsequent updates.

bruceats_bruceequities_depthofbook_itch_v1_0.new_order_reference_number = {}

-- Size: New Order Reference Number
bruceats_bruceequities_depthofbook_itch_v1_0.new_order_reference_number.size = 8

-- Parse: New Order Reference Number
bruceats_bruceequities_depthofbook_itch_v1_0.new_order_reference_number.parse = TvbRange.uint64

-- Display: New Order Reference Number
bruceats_bruceequities_depthofbook_itch_v1_0.new_order_reference_number.display = function(value)
  return "New Order Reference Number: "..value
end

-- Dissect: New Order Reference Number
bruceats_bruceequities_depthofbook_itch_v1_0.new_order_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_depthofbook_itch_v1_0.new_order_reference_number.size
  local range = buffer(offset, length)
  local value = bruceats_bruceequities_depthofbook_itch_v1_0.new_order_reference_number.parse(range)
  local display = bruceats_bruceequities_depthofbook_itch_v1_0.new_order_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.new_order_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Reference Number: The unique reference number assigned to the new order at the time of
-- receipt.

bruceats_bruceequities_depthofbook_itch_v1_0.order_reference_number = {}

-- Size: Order Reference Number
bruceats_bruceequities_depthofbook_itch_v1_0.order_reference_number.size = 8

-- Parse: Order Reference Number
bruceats_bruceequities_depthofbook_itch_v1_0.order_reference_number.parse = TvbRange.uint64

-- Display: Order Reference Number
bruceats_bruceequities_depthofbook_itch_v1_0.order_reference_number.display = function(value)
  return "Order Reference Number: "..value
end

-- Dissect: Order Reference Number
bruceats_bruceequities_depthofbook_itch_v1_0.order_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_depthofbook_itch_v1_0.order_reference_number.size
  local range = buffer(offset, length)
  local value = bruceats_bruceequities_depthofbook_itch_v1_0.order_reference_number.parse(range)
  local display = bruceats_bruceequities_depthofbook_itch_v1_0.order_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.order_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Order Reference Number: The original order reference number of the order being replaced

bruceats_bruceequities_depthofbook_itch_v1_0.original_order_reference_number = {}

-- Size: Original Order Reference Number
bruceats_bruceequities_depthofbook_itch_v1_0.original_order_reference_number.size = 8

-- Parse: Original Order Reference Number
bruceats_bruceequities_depthofbook_itch_v1_0.original_order_reference_number.parse = TvbRange.uint64

-- Display: Original Order Reference Number
bruceats_bruceequities_depthofbook_itch_v1_0.original_order_reference_number.display = function(value)
  return "Original Order Reference Number: "..value
end

-- Dissect: Original Order Reference Number
bruceats_bruceequities_depthofbook_itch_v1_0.original_order_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_depthofbook_itch_v1_0.original_order_reference_number.size
  local range = buffer(offset, length)
  local value = bruceats_bruceequities_depthofbook_itch_v1_0.original_order_reference_number.parse(range)
  local display = bruceats_bruceequities_depthofbook_itch_v1_0.original_order_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.original_order_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: The display price of the new order

bruceats_bruceequities_depthofbook_itch_v1_0.price = {}

-- Size: Price
bruceats_bruceequities_depthofbook_itch_v1_0.price.size = 8

-- Parse: Price
bruceats_bruceequities_depthofbook_itch_v1_0.price.parse = TvbRange.uint64

-- Display: Price
bruceats_bruceequities_depthofbook_itch_v1_0.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
bruceats_bruceequities_depthofbook_itch_v1_0.price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Price
bruceats_bruceequities_depthofbook_itch_v1_0.price.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_depthofbook_itch_v1_0.price.size
  local range = buffer(offset, length)
  local raw = bruceats_bruceequities_depthofbook_itch_v1_0.price.parse(range)
  local value = bruceats_bruceequities_depthofbook_itch_v1_0.price.translate(raw)
  local display = bruceats_bruceequities_depthofbook_itch_v1_0.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reg Sho Action: Denotes the Reg SHO Short Sale Price Test Restriction status for the issue at the
-- time of the message dissemination.

bruceats_bruceequities_depthofbook_itch_v1_0.reg_sho_action = {}

-- Size: Reg Sho Action
bruceats_bruceequities_depthofbook_itch_v1_0.reg_sho_action.size = 1

-- Parse: Reg Sho Action
bruceats_bruceequities_depthofbook_itch_v1_0.reg_sho_action.parse = TvbRange.string

-- Display: Reg Sho Action
bruceats_bruceequities_depthofbook_itch_v1_0.reg_sho_action.labels = {
  ["0"] = "Reg Sho Action: No Price Test In Place (0)",
  ["1"] = "Reg Sho Action: Reg Sho Restriction In Effect (1)",
  ["2"] = "Reg Sho Action: Reg Sho Restriction Remains In Effect (2)",
}

bruceats_bruceequities_depthofbook_itch_v1_0.reg_sho_action.display = function(value)
  return bruceats_bruceequities_depthofbook_itch_v1_0.reg_sho_action.labels[value] or "Reg Sho Action: Unknown("..value..")"
end

-- Dissect: Reg Sho Action
bruceats_bruceequities_depthofbook_itch_v1_0.reg_sho_action.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_depthofbook_itch_v1_0.reg_sho_action.size
  local range = buffer(offset, length)
  local value = bruceats_bruceequities_depthofbook_itch_v1_0.reg_sho_action.parse(range)
  local display = bruceats_bruceequities_depthofbook_itch_v1_0.reg_sho_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.reg_sho_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Size: Denotes the number of shares that represent a round lot for the issue

bruceats_bruceequities_depthofbook_itch_v1_0.round_lot_size = {}

-- Size: Round Lot Size
bruceats_bruceequities_depthofbook_itch_v1_0.round_lot_size.size = 4

-- Parse: Round Lot Size
bruceats_bruceequities_depthofbook_itch_v1_0.round_lot_size.parse = TvbRange.uint

-- Display: Round Lot Size
bruceats_bruceequities_depthofbook_itch_v1_0.round_lot_size.display = function(value)
  return "Round Lot Size: "..value
end

-- Dissect: Round Lot Size
bruceats_bruceequities_depthofbook_itch_v1_0.round_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_depthofbook_itch_v1_0.round_lot_size.size
  local range = buffer(offset, length)
  local value = bruceats_bruceequities_depthofbook_itch_v1_0.round_lot_size.parse(range)
  local display = bruceats_bruceequities_depthofbook_itch_v1_0.round_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.round_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of the first message to follow this header

bruceats_bruceequities_depthofbook_itch_v1_0.sequence_number = {}

-- Size: Sequence Number
bruceats_bruceequities_depthofbook_itch_v1_0.sequence_number.size = 8

-- Parse: Sequence Number
bruceats_bruceequities_depthofbook_itch_v1_0.sequence_number.parse = TvbRange.uint64

-- Display: Sequence Number
bruceats_bruceequities_depthofbook_itch_v1_0.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
bruceats_bruceequities_depthofbook_itch_v1_0.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_depthofbook_itch_v1_0.sequence_number.size
  local range = buffer(offset, length)
  local value = bruceats_bruceequities_depthofbook_itch_v1_0.sequence_number.parse(range)
  local display = bruceats_bruceequities_depthofbook_itch_v1_0.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session: Identity of the multicast session

bruceats_bruceequities_depthofbook_itch_v1_0.session = {}

-- Size: Session
bruceats_bruceequities_depthofbook_itch_v1_0.session.size = 10

-- Display: Session
bruceats_bruceequities_depthofbook_itch_v1_0.session.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Session: No Value"
  end

  return "Session: "..value
end

-- Dissect: Session
bruceats_bruceequities_depthofbook_itch_v1_0.session.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_depthofbook_itch_v1_0.session.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = bruceats_bruceequities_depthofbook_itch_v1_0.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Shares: The total number of shares associated with the order being added to the book.

bruceats_bruceequities_depthofbook_itch_v1_0.shares = {}

-- Size: Shares
bruceats_bruceequities_depthofbook_itch_v1_0.shares.size = 4

-- Parse: Shares
bruceats_bruceequities_depthofbook_itch_v1_0.shares.parse = TvbRange.uint

-- Display: Shares
bruceats_bruceequities_depthofbook_itch_v1_0.shares.display = function(value)
  return "Shares: "..value
end

-- Dissect: Shares
bruceats_bruceequities_depthofbook_itch_v1_0.shares.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_depthofbook_itch_v1_0.shares.size
  local range = buffer(offset, length)
  local value = bruceats_bruceequities_depthofbook_itch_v1_0.shares.parse(range)
  local display = bruceats_bruceequities_depthofbook_itch_v1_0.shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stock: Denotes the security symbol for the issue in the execution system.

bruceats_bruceequities_depthofbook_itch_v1_0.stock = {}

-- Size: Stock
bruceats_bruceequities_depthofbook_itch_v1_0.stock.size = 8

-- Display: Stock
bruceats_bruceequities_depthofbook_itch_v1_0.stock.display = function(value)
  return "Stock: "..value
end

-- Dissect: Stock
bruceats_bruceequities_depthofbook_itch_v1_0.stock.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_depthofbook_itch_v1_0.stock.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = bruceats_bruceequities_depthofbook_itch_v1_0.stock.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.stock, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stock Locate: Always 0

bruceats_bruceequities_depthofbook_itch_v1_0.stock_locate = {}

-- Size: Stock Locate
bruceats_bruceequities_depthofbook_itch_v1_0.stock_locate.size = 2

-- Parse: Stock Locate
bruceats_bruceequities_depthofbook_itch_v1_0.stock_locate.parse = TvbRange.uint

-- Display: Stock Locate
bruceats_bruceequities_depthofbook_itch_v1_0.stock_locate.display = function(value)
  return "Stock Locate: "..value
end

-- Dissect: Stock Locate
bruceats_bruceequities_depthofbook_itch_v1_0.stock_locate.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_depthofbook_itch_v1_0.stock_locate.size
  local range = buffer(offset, length)
  local value = bruceats_bruceequities_depthofbook_itch_v1_0.stock_locate.parse(range)
  local display = bruceats_bruceequities_depthofbook_itch_v1_0.stock_locate.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.stock_locate, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp

bruceats_bruceequities_depthofbook_itch_v1_0.timestamp = {}

-- Size: Timestamp
bruceats_bruceequities_depthofbook_itch_v1_0.timestamp.size = 8

-- Parse: Timestamp
bruceats_bruceequities_depthofbook_itch_v1_0.timestamp.parse = TvbRange.uint64

-- Dissect: Timestamp
bruceats_bruceequities_depthofbook_itch_v1_0.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_depthofbook_itch_v1_0.timestamp.size
  local range = buffer(offset, length)
  local value = bruceats_bruceequities_depthofbook_itch_v1_0.timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.timestamp
  if bruceats_bruceequities_depthofbook_itch_v1_0.timestamp_format == 3 then field = omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Trading State: Indicates the current trading state for the stock.

bruceats_bruceequities_depthofbook_itch_v1_0.trading_state = {}

-- Size: Trading State
bruceats_bruceequities_depthofbook_itch_v1_0.trading_state.size = 1

-- Parse: Trading State
bruceats_bruceequities_depthofbook_itch_v1_0.trading_state.parse = TvbRange.string

-- Display: Trading State
bruceats_bruceequities_depthofbook_itch_v1_0.trading_state.labels = {
  ["H"] = "Trading State: Halted (H)",
  ["T"] = "Trading State: Trading (T)",
}

bruceats_bruceequities_depthofbook_itch_v1_0.trading_state.display = function(value)
  return bruceats_bruceequities_depthofbook_itch_v1_0.trading_state.labels[value] or "Trading State: Unknown("..value..")"
end

-- Dissect: Trading State
bruceats_bruceequities_depthofbook_itch_v1_0.trading_state.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_depthofbook_itch_v1_0.trading_state.size
  local range = buffer(offset, length)
  local value = bruceats_bruceequities_depthofbook_itch_v1_0.trading_state.parse(range)
  local display = bruceats_bruceequities_depthofbook_itch_v1_0.trading_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.trading_state, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect BruceAts BruceEquities DepthOfBook Itch 1.0
-----------------------------------------------------------------------

-- ***********************************************************************
-- Trade Break Message: The Broken Trade Message is sent whenever an execution on the Bruce ATS is
-- broken.

bruceats_bruceequities_depthofbook_itch_v1_0.trade_break_message = {}

-- Size: Trade Break Message
bruceats_bruceequities_depthofbook_itch_v1_0.trade_break_message.size =
  bruceats_bruceequities_depthofbook_itch_v1_0.stock_locate.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.timestamp.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.match_number.size

-- Display: Trade Break Message
bruceats_bruceequities_depthofbook_itch_v1_0.trade_break_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Break Message
bruceats_bruceequities_depthofbook_itch_v1_0.trade_break_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock Locate: Integer
  index, stock_locate = bruceats_bruceequities_depthofbook_itch_v1_0.stock_locate.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = bruceats_bruceequities_depthofbook_itch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = bruceats_bruceequities_depthofbook_itch_v1_0.match_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Break Message
bruceats_bruceequities_depthofbook_itch_v1_0.trade_break_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.trade_break_message, buffer(offset, 0))
    local index = bruceats_bruceequities_depthofbook_itch_v1_0.trade_break_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bruceats_bruceequities_depthofbook_itch_v1_0.trade_break_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bruceats_bruceequities_depthofbook_itch_v1_0.trade_break_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Correction Message: In the rare case that an adjustment to previously communicated trade /
-- order execution, the Trade Correction Message will be used to communicate the required updates.

bruceats_bruceequities_depthofbook_itch_v1_0.trade_correction_message = {}

-- Size: Trade Correction Message
bruceats_bruceequities_depthofbook_itch_v1_0.trade_correction_message.size =
  bruceats_bruceequities_depthofbook_itch_v1_0.stock_locate.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.timestamp.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.match_number.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.new_match_number.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.shares.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.price.size

-- Display: Trade Correction Message
bruceats_bruceequities_depthofbook_itch_v1_0.trade_correction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Correction Message
bruceats_bruceequities_depthofbook_itch_v1_0.trade_correction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock Locate: Integer
  index, stock_locate = bruceats_bruceequities_depthofbook_itch_v1_0.stock_locate.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = bruceats_bruceequities_depthofbook_itch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = bruceats_bruceequities_depthofbook_itch_v1_0.match_number.dissect(buffer, index, packet, parent)

  -- New Match Number: Integer
  index, new_match_number = bruceats_bruceequities_depthofbook_itch_v1_0.new_match_number.dissect(buffer, index, packet, parent)

  -- Shares: Integer
  index, shares = bruceats_bruceequities_depthofbook_itch_v1_0.shares.dissect(buffer, index, packet, parent)

  -- Price: Price (4)
  index, price = bruceats_bruceequities_depthofbook_itch_v1_0.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Correction Message
bruceats_bruceequities_depthofbook_itch_v1_0.trade_correction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.trade_correction_message, buffer(offset, 0))
    local index = bruceats_bruceequities_depthofbook_itch_v1_0.trade_correction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bruceats_bruceequities_depthofbook_itch_v1_0.trade_correction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bruceats_bruceequities_depthofbook_itch_v1_0.trade_correction_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Replace Message: This message is sent whenever an order on the book has been
-- cancel-replaced.

bruceats_bruceequities_depthofbook_itch_v1_0.order_replace_message = {}

-- Size: Order Replace Message
bruceats_bruceequities_depthofbook_itch_v1_0.order_replace_message.size =
  bruceats_bruceequities_depthofbook_itch_v1_0.stock_locate.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.timestamp.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.original_order_reference_number.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.new_order_reference_number.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.shares.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.price.size

-- Display: Order Replace Message
bruceats_bruceequities_depthofbook_itch_v1_0.order_replace_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Replace Message
bruceats_bruceequities_depthofbook_itch_v1_0.order_replace_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock Locate: Integer
  index, stock_locate = bruceats_bruceequities_depthofbook_itch_v1_0.stock_locate.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = bruceats_bruceequities_depthofbook_itch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Original Order Reference Number: Integer
  index, original_order_reference_number = bruceats_bruceequities_depthofbook_itch_v1_0.original_order_reference_number.dissect(buffer, index, packet, parent)

  -- New Order Reference Number: Integer
  index, new_order_reference_number = bruceats_bruceequities_depthofbook_itch_v1_0.new_order_reference_number.dissect(buffer, index, packet, parent)

  -- Shares: Integer
  index, shares = bruceats_bruceequities_depthofbook_itch_v1_0.shares.dissect(buffer, index, packet, parent)

  -- Price: Price (4)
  index, price = bruceats_bruceequities_depthofbook_itch_v1_0.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Replace Message
bruceats_bruceequities_depthofbook_itch_v1_0.order_replace_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.order_replace_message, buffer(offset, 0))
    local index = bruceats_bruceequities_depthofbook_itch_v1_0.order_replace_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bruceats_bruceequities_depthofbook_itch_v1_0.order_replace_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bruceats_bruceequities_depthofbook_itch_v1_0.order_replace_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Delete Message: This message is sent whenever an order on the book is being cancelled.

bruceats_bruceequities_depthofbook_itch_v1_0.order_delete_message = {}

-- Size: Order Delete Message
bruceats_bruceequities_depthofbook_itch_v1_0.order_delete_message.size =
  bruceats_bruceequities_depthofbook_itch_v1_0.stock_locate.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.timestamp.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.order_reference_number.size

-- Display: Order Delete Message
bruceats_bruceequities_depthofbook_itch_v1_0.order_delete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Delete Message
bruceats_bruceequities_depthofbook_itch_v1_0.order_delete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock Locate: Integer
  index, stock_locate = bruceats_bruceequities_depthofbook_itch_v1_0.stock_locate.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = bruceats_bruceequities_depthofbook_itch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Integer
  index, order_reference_number = bruceats_bruceequities_depthofbook_itch_v1_0.order_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Delete Message
bruceats_bruceequities_depthofbook_itch_v1_0.order_delete_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.order_delete_message, buffer(offset, 0))
    local index = bruceats_bruceequities_depthofbook_itch_v1_0.order_delete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bruceats_bruceequities_depthofbook_itch_v1_0.order_delete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bruceats_bruceequities_depthofbook_itch_v1_0.order_delete_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Cancel Message: This message is sent whenever an order on the book is modified as a result
-- of a partial cancellation.

bruceats_bruceequities_depthofbook_itch_v1_0.order_cancel_message = {}

-- Size: Order Cancel Message
bruceats_bruceequities_depthofbook_itch_v1_0.order_cancel_message.size =
  bruceats_bruceequities_depthofbook_itch_v1_0.stock_locate.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.timestamp.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.order_reference_number.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.cancelled_shares.size

-- Display: Order Cancel Message
bruceats_bruceequities_depthofbook_itch_v1_0.order_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancel Message
bruceats_bruceequities_depthofbook_itch_v1_0.order_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock Locate: Integer
  index, stock_locate = bruceats_bruceequities_depthofbook_itch_v1_0.stock_locate.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = bruceats_bruceequities_depthofbook_itch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Integer
  index, order_reference_number = bruceats_bruceequities_depthofbook_itch_v1_0.order_reference_number.dissect(buffer, index, packet, parent)

  -- Cancelled Shares: Integer
  index, cancelled_shares = bruceats_bruceequities_depthofbook_itch_v1_0.cancelled_shares.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancel Message
bruceats_bruceequities_depthofbook_itch_v1_0.order_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.order_cancel_message, buffer(offset, 0))
    local index = bruceats_bruceequities_depthofbook_itch_v1_0.order_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bruceats_bruceequities_depthofbook_itch_v1_0.order_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bruceats_bruceequities_depthofbook_itch_v1_0.order_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed Message: This message is sent whenever an order on the book is executed in whole
-- or in part.

bruceats_bruceequities_depthofbook_itch_v1_0.order_executed_message = {}

-- Size: Order Executed Message
bruceats_bruceequities_depthofbook_itch_v1_0.order_executed_message.size =
  bruceats_bruceequities_depthofbook_itch_v1_0.stock_locate.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.timestamp.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.order_reference_number.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.executed_shares.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.match_number.size

-- Display: Order Executed Message
bruceats_bruceequities_depthofbook_itch_v1_0.order_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed Message
bruceats_bruceequities_depthofbook_itch_v1_0.order_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock Locate: Integer
  index, stock_locate = bruceats_bruceequities_depthofbook_itch_v1_0.stock_locate.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = bruceats_bruceequities_depthofbook_itch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Integer
  index, order_reference_number = bruceats_bruceequities_depthofbook_itch_v1_0.order_reference_number.dissect(buffer, index, packet, parent)

  -- Executed Shares: Integer
  index, executed_shares = bruceats_bruceequities_depthofbook_itch_v1_0.executed_shares.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = bruceats_bruceequities_depthofbook_itch_v1_0.match_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed Message
bruceats_bruceequities_depthofbook_itch_v1_0.order_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.order_executed_message, buffer(offset, 0))
    local index = bruceats_bruceequities_depthofbook_itch_v1_0.order_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bruceats_bruceequities_depthofbook_itch_v1_0.order_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bruceats_bruceequities_depthofbook_itch_v1_0.order_executed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Message: This message will be generated for orders accepted by the Bruce ATS system and
-- added to the book.

bruceats_bruceequities_depthofbook_itch_v1_0.add_order_message = {}

-- Size: Add Order Message
bruceats_bruceequities_depthofbook_itch_v1_0.add_order_message.size =
  bruceats_bruceequities_depthofbook_itch_v1_0.stock_locate.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.timestamp.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.order_reference_number.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.buy_sell_indicator.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.shares.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.stock.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.price.size

-- Display: Add Order Message
bruceats_bruceequities_depthofbook_itch_v1_0.add_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Message
bruceats_bruceequities_depthofbook_itch_v1_0.add_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock Locate: Integer
  index, stock_locate = bruceats_bruceequities_depthofbook_itch_v1_0.stock_locate.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = bruceats_bruceequities_depthofbook_itch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Integer
  index, order_reference_number = bruceats_bruceequities_depthofbook_itch_v1_0.order_reference_number.dissect(buffer, index, packet, parent)

  -- Buy Sell Indicator: Alphanumeric
  index, buy_sell_indicator = bruceats_bruceequities_depthofbook_itch_v1_0.buy_sell_indicator.dissect(buffer, index, packet, parent)

  -- Shares: Integer
  index, shares = bruceats_bruceequities_depthofbook_itch_v1_0.shares.dissect(buffer, index, packet, parent)

  -- Stock: Alphanumeric
  index, stock = bruceats_bruceequities_depthofbook_itch_v1_0.stock.dissect(buffer, index, packet, parent)

  -- Price: Price (4)
  index, price = bruceats_bruceequities_depthofbook_itch_v1_0.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Message
bruceats_bruceequities_depthofbook_itch_v1_0.add_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.add_order_message, buffer(offset, 0))
    local index = bruceats_bruceequities_depthofbook_itch_v1_0.add_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bruceats_bruceequities_depthofbook_itch_v1_0.add_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bruceats_bruceequities_depthofbook_itch_v1_0.add_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reg Sho Short Sale Price Test Restricted Indicator Message: For all exchange-listed issues, Bruce
-- relays the Reg SHO Short Sale Price Test Restricted Indicator message when it receives an update
-- from the primary listing exchange.

bruceats_bruceequities_depthofbook_itch_v1_0.reg_sho_short_sale_price_test_restricted_indicator_message = {}

-- Size: Reg Sho Short Sale Price Test Restricted Indicator Message
bruceats_bruceequities_depthofbook_itch_v1_0.reg_sho_short_sale_price_test_restricted_indicator_message.size =
  bruceats_bruceequities_depthofbook_itch_v1_0.stock_locate.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.timestamp.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.stock.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.reg_sho_action.size

-- Display: Reg Sho Short Sale Price Test Restricted Indicator Message
bruceats_bruceequities_depthofbook_itch_v1_0.reg_sho_short_sale_price_test_restricted_indicator_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reg Sho Short Sale Price Test Restricted Indicator Message
bruceats_bruceequities_depthofbook_itch_v1_0.reg_sho_short_sale_price_test_restricted_indicator_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock Locate: Integer
  index, stock_locate = bruceats_bruceequities_depthofbook_itch_v1_0.stock_locate.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = bruceats_bruceequities_depthofbook_itch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Stock: Alphanumeric
  index, stock = bruceats_bruceequities_depthofbook_itch_v1_0.stock.dissect(buffer, index, packet, parent)

  -- Reg Sho Action: Alphanumeric
  index, reg_sho_action = bruceats_bruceequities_depthofbook_itch_v1_0.reg_sho_action.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reg Sho Short Sale Price Test Restricted Indicator Message
bruceats_bruceequities_depthofbook_itch_v1_0.reg_sho_short_sale_price_test_restricted_indicator_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.reg_sho_short_sale_price_test_restricted_indicator_message, buffer(offset, 0))
    local index = bruceats_bruceequities_depthofbook_itch_v1_0.reg_sho_short_sale_price_test_restricted_indicator_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bruceats_bruceequities_depthofbook_itch_v1_0.reg_sho_short_sale_price_test_restricted_indicator_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bruceats_bruceequities_depthofbook_itch_v1_0.reg_sho_short_sale_price_test_restricted_indicator_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Stock Trading Action Message: Bruce uses this administrative message to indicate the current
-- trading status of a security to the trading community.

bruceats_bruceequities_depthofbook_itch_v1_0.stock_trading_action_message = {}

-- Size: Stock Trading Action Message
bruceats_bruceequities_depthofbook_itch_v1_0.stock_trading_action_message.size =
  bruceats_bruceequities_depthofbook_itch_v1_0.stock_locate.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.timestamp.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.stock.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.trading_state.size

-- Display: Stock Trading Action Message
bruceats_bruceequities_depthofbook_itch_v1_0.stock_trading_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stock Trading Action Message
bruceats_bruceequities_depthofbook_itch_v1_0.stock_trading_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock Locate: Integer
  index, stock_locate = bruceats_bruceequities_depthofbook_itch_v1_0.stock_locate.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = bruceats_bruceequities_depthofbook_itch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Stock: Alphanumeric
  index, stock = bruceats_bruceequities_depthofbook_itch_v1_0.stock.dissect(buffer, index, packet, parent)

  -- Trading State: Alphanumeric
  index, trading_state = bruceats_bruceequities_depthofbook_itch_v1_0.trading_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stock Trading Action Message
bruceats_bruceequities_depthofbook_itch_v1_0.stock_trading_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.stock_trading_action_message, buffer(offset, 0))
    local index = bruceats_bruceequities_depthofbook_itch_v1_0.stock_trading_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bruceats_bruceequities_depthofbook_itch_v1_0.stock_trading_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bruceats_bruceequities_depthofbook_itch_v1_0.stock_trading_action_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Stock Directory Message: At the start of each trading day, Bruce disseminates stock directory
-- messages for all active symbols in its trading system.

bruceats_bruceequities_depthofbook_itch_v1_0.stock_directory_message = {}

-- Size: Stock Directory Message
bruceats_bruceequities_depthofbook_itch_v1_0.stock_directory_message.size =
  bruceats_bruceequities_depthofbook_itch_v1_0.stock_locate.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.timestamp.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.stock.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.market_category.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.round_lot_size.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.authenticity.size

-- Display: Stock Directory Message
bruceats_bruceequities_depthofbook_itch_v1_0.stock_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stock Directory Message
bruceats_bruceequities_depthofbook_itch_v1_0.stock_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock Locate: Integer
  index, stock_locate = bruceats_bruceequities_depthofbook_itch_v1_0.stock_locate.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = bruceats_bruceequities_depthofbook_itch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Stock: Alphanumeric
  index, stock = bruceats_bruceequities_depthofbook_itch_v1_0.stock.dissect(buffer, index, packet, parent)

  -- Market Category: Alphanumeric
  index, market_category = bruceats_bruceequities_depthofbook_itch_v1_0.market_category.dissect(buffer, index, packet, parent)

  -- Round Lot Size: Integer
  index, round_lot_size = bruceats_bruceequities_depthofbook_itch_v1_0.round_lot_size.dissect(buffer, index, packet, parent)

  -- Authenticity: Alphanumeric
  index, authenticity = bruceats_bruceequities_depthofbook_itch_v1_0.authenticity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stock Directory Message
bruceats_bruceequities_depthofbook_itch_v1_0.stock_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.stock_directory_message, buffer(offset, 0))
    local index = bruceats_bruceequities_depthofbook_itch_v1_0.stock_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bruceats_bruceequities_depthofbook_itch_v1_0.stock_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bruceats_bruceequities_depthofbook_itch_v1_0.stock_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: The System Event message is used to communicate key market or data feed
-- handler events.

bruceats_bruceequities_depthofbook_itch_v1_0.system_event_message = {}

-- Size: System Event Message
bruceats_bruceequities_depthofbook_itch_v1_0.system_event_message.size =
  bruceats_bruceequities_depthofbook_itch_v1_0.stock_locate.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.timestamp.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.event_code.size

-- Display: System Event Message
bruceats_bruceequities_depthofbook_itch_v1_0.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
bruceats_bruceequities_depthofbook_itch_v1_0.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock Locate: Integer
  index, stock_locate = bruceats_bruceequities_depthofbook_itch_v1_0.stock_locate.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = bruceats_bruceequities_depthofbook_itch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Event Code: Alphanumeric
  index, event_code = bruceats_bruceequities_depthofbook_itch_v1_0.event_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
bruceats_bruceequities_depthofbook_itch_v1_0.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.system_event_message, buffer(offset, 0))
    local index = bruceats_bruceequities_depthofbook_itch_v1_0.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bruceats_bruceequities_depthofbook_itch_v1_0.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bruceats_bruceequities_depthofbook_itch_v1_0.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

bruceats_bruceequities_depthofbook_itch_v1_0.payload = {}

-- Dispatch: Payload
bruceats_bruceequities_depthofbook_itch_v1_0.payload.dispatch = {
  ["S"] = bruceats_bruceequities_depthofbook_itch_v1_0.system_event_message.dissect,
  ["R"] = bruceats_bruceequities_depthofbook_itch_v1_0.stock_directory_message.dissect,
  ["H"] = bruceats_bruceequities_depthofbook_itch_v1_0.stock_trading_action_message.dissect,
  ["Y"] = bruceats_bruceequities_depthofbook_itch_v1_0.reg_sho_short_sale_price_test_restricted_indicator_message.dissect,
  ["A"] = bruceats_bruceequities_depthofbook_itch_v1_0.add_order_message.dissect,
  ["E"] = bruceats_bruceequities_depthofbook_itch_v1_0.order_executed_message.dissect,
  ["X"] = bruceats_bruceequities_depthofbook_itch_v1_0.order_cancel_message.dissect,
  ["D"] = bruceats_bruceequities_depthofbook_itch_v1_0.order_delete_message.dissect,
  ["U"] = bruceats_bruceequities_depthofbook_itch_v1_0.order_replace_message.dissect,
  ["C"] = bruceats_bruceequities_depthofbook_itch_v1_0.trade_correction_message.dissect,
  ["B"] = bruceats_bruceequities_depthofbook_itch_v1_0.trade_break_message.dissect,
}

-- Dissect: Payload
bruceats_bruceequities_depthofbook_itch_v1_0.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = bruceats_bruceequities_depthofbook_itch_v1_0.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Mold Udp 64 Message Header

bruceats_bruceequities_depthofbook_itch_v1_0.message_header = {}

-- Size: Message Header
bruceats_bruceequities_depthofbook_itch_v1_0.message_header.size =
  bruceats_bruceequities_depthofbook_itch_v1_0.message_length.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.message_type.size

-- Display: Message Header
bruceats_bruceequities_depthofbook_itch_v1_0.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
bruceats_bruceequities_depthofbook_itch_v1_0.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = bruceats_bruceequities_depthofbook_itch_v1_0.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 11 values
  index, message_type = bruceats_bruceequities_depthofbook_itch_v1_0.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
bruceats_bruceequities_depthofbook_itch_v1_0.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.message_header, buffer(offset, 0))
    local index = bruceats_bruceequities_depthofbook_itch_v1_0.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bruceats_bruceequities_depthofbook_itch_v1_0.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bruceats_bruceequities_depthofbook_itch_v1_0.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Mold Udp64 Message

bruceats_bruceequities_depthofbook_itch_v1_0.message = {}

-- Read runtime size of: Message
bruceats_bruceequities_depthofbook_itch_v1_0.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 2):uint()

  return message_length + 2
end

-- Display: Message
bruceats_bruceequities_depthofbook_itch_v1_0.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
bruceats_bruceequities_depthofbook_itch_v1_0.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and bruceats_bruceequities_depthofbook_itch_v1_0.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.message_sequence_number, UInt64.new(bruceats_bruceequities_depthofbook_itch_v1_0.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = bruceats_bruceequities_depthofbook_itch_v1_0.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Payload: Runtime Type with 11 branches
  index = bruceats_bruceequities_depthofbook_itch_v1_0.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
bruceats_bruceequities_depthofbook_itch_v1_0.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = bruceats_bruceequities_depthofbook_itch_v1_0.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.message, buffer(offset, 0))
    local current = bruceats_bruceequities_depthofbook_itch_v1_0.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = bruceats_bruceequities_depthofbook_itch_v1_0.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    bruceats_bruceequities_depthofbook_itch_v1_0.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- End Of Session: Mold Udp64 end of session

bruceats_bruceequities_depthofbook_itch_v1_0.end_of_session = {}

-- Display: End Of Session
bruceats_bruceequities_depthofbook_itch_v1_0.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
bruceats_bruceequities_depthofbook_itch_v1_0.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = bruceats_bruceequities_depthofbook_itch_v1_0.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Heartbeat: Mold Udp64 heartbeat

bruceats_bruceequities_depthofbook_itch_v1_0.heartbeat = {}

-- Display: Heartbeat
bruceats_bruceequities_depthofbook_itch_v1_0.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
bruceats_bruceequities_depthofbook_itch_v1_0.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = bruceats_bruceequities_depthofbook_itch_v1_0.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

bruceats_bruceequities_depthofbook_itch_v1_0.messages = {}

-- Dispatch: Messages
bruceats_bruceequities_depthofbook_itch_v1_0.messages.dispatch = {
  [0] = bruceats_bruceequities_depthofbook_itch_v1_0.heartbeat.dissect,
  [65535] = bruceats_bruceequities_depthofbook_itch_v1_0.end_of_session.dissect,
}

-- Dissect: Messages
bruceats_bruceequities_depthofbook_itch_v1_0.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = bruceats_bruceequities_depthofbook_itch_v1_0.messages.dispatch[message_count]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(offset, 2):uint()

    -- Runtime Size Of: Message
    local size_of_message = message_length + 2

    -- Message: Struct of 2 fields
    offset = bruceats_bruceequities_depthofbook_itch_v1_0.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header: Itch Mold Udp 64 Packet Header

bruceats_bruceequities_depthofbook_itch_v1_0.packet_header = {}

-- Size: Packet Header
bruceats_bruceequities_depthofbook_itch_v1_0.packet_header.size =
  bruceats_bruceequities_depthofbook_itch_v1_0.session.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.sequence_number.size + 
  bruceats_bruceequities_depthofbook_itch_v1_0.message_count.size

-- Display: Packet Header
bruceats_bruceequities_depthofbook_itch_v1_0.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
bruceats_bruceequities_depthofbook_itch_v1_0.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session: 10 Byte Ascii String
  index, session = bruceats_bruceequities_depthofbook_itch_v1_0.session.dissect(buffer, index, packet, parent)

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = bruceats_bruceequities_depthofbook_itch_v1_0.sequence_number.dissect(buffer, index, packet, parent)

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = bruceats_bruceequities_depthofbook_itch_v1_0.message_count.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  bruceats_bruceequities_depthofbook_itch_v1_0.packet_sequence = sequence_number

  return index
end

-- Dissect: Packet Header
bruceats_bruceequities_depthofbook_itch_v1_0.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0.fields.packet_header, buffer(offset, 0))
    local index = bruceats_bruceequities_depthofbook_itch_v1_0.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bruceats_bruceequities_depthofbook_itch_v1_0.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bruceats_bruceequities_depthofbook_itch_v1_0.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Itch Mold Udp 64 Packet

bruceats_bruceequities_depthofbook_itch_v1_0.packet = {}

-- Verify required size of Udp packet
bruceats_bruceequities_depthofbook_itch_v1_0.packet.requiredsize = function(buffer)
  return buffer:len() >= bruceats_bruceequities_depthofbook_itch_v1_0.packet_header.size
end

-- Dissect Packet
bruceats_bruceequities_depthofbook_itch_v1_0.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 3 fields
  index, packet_header = bruceats_bruceequities_depthofbook_itch_v1_0.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 2, 2):uint()

  -- Messages: Runtime Type with 3 branches
  index = bruceats_bruceequities_depthofbook_itch_v1_0.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_bruceats_bruceequities_depthofbook_itch_v1_0.init()
end

-- Dissector for BruceAts BruceEquities DepthOfBook Itch 1.0
function omi_bruceats_bruceequities_depthofbook_itch_v1_0.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_bruceats_bruceequities_depthofbook_itch_v1_0.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_bruceats_bruceequities_depthofbook_itch_v1_0, buffer(), omi_bruceats_bruceequities_depthofbook_itch_v1_0.description, "("..buffer:len().." Bytes)")
  return bruceats_bruceequities_depthofbook_itch_v1_0.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for BruceAts BruceEquities DepthOfBook Itch 1.0 (Udp)
local function omi_bruceats_bruceequities_depthofbook_itch_v1_0_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not bruceats_bruceequities_depthofbook_itch_v1_0.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_bruceats_bruceequities_depthofbook_itch_v1_0
  omi_bruceats_bruceequities_depthofbook_itch_v1_0.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for BruceAts BruceEquities DepthOfBook Itch 1.0
omi_bruceats_bruceequities_depthofbook_itch_v1_0:register_heuristic("udp", omi_bruceats_bruceequities_depthofbook_itch_v1_0_udp_heuristic)

-- Register BruceAts BruceEquities DepthOfBook Itch 1.0 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_bruceats_bruceequities_depthofbook_itch_v1_0)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Bruce ATS
--   Version: 1.0
--   Date: Saturday, March 1, 2025
--   Specification: Bruce Depth of Book.pdf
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
