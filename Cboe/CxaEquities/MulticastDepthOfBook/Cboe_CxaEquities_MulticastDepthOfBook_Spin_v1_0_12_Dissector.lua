-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Cboe CxaEquities MulticastDepthOfBook Spin 1.0.12 Protocol
local omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12 = Proto("Omi.Cboe.CxaEquities.MulticastDepthOfBook.Spin.v1.0.12", "Cboe CxaEquities MulticastDepthOfBook Spin 1.0.12")

-- Protocol table
local cboe_cxaequities_multicastdepthofbook_spin_v1_0_12 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Cboe CxaEquities MulticastDepthOfBook Spin 1.0.12 Fields
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.auction_type = ProtoField.new("Auction Type", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.auctiontype", ftypes.STRING, nil, nil, nil, "Auction type.")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.buy_shares = ProtoField.new("Buy Shares", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.buyshares", ftypes.UINT32, nil, nil, nil, "Number of shares on buy side eligible to trade at the auction indicative price.")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.filler = ProtoField.new("Filler", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.filler", ftypes.STRING, nil, nil, nil, "Space filled.")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.indicative_price = ProtoField.new("Indicative Price", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.indicativeprice", ftypes.DOUBLE, nil, nil, nil, "Indicative Auction Price at which the continuous book would match.")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.length = ProtoField.new("Length", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.length", ftypes.UINT16, nil, nil, nil, "Length of entire block of messages. Includes this header and Message Count messages to follow")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.login_response_status = ProtoField.new("Login Response Status", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.loginresponsestatus", ftypes.STRING, nil, nil, nil, "Accepted or reason for reject.")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.market_id_code = ProtoField.new("Market Id Code", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.marketidcode", ftypes.STRING, nil, nil, nil, "Market Identifier Code (right padded with spaces).")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.message_count = ProtoField.new("Message Count", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.messagecount", ftypes.UINT8, nil, nil, nil, "Number of messages to follow this header")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.message_length = ProtoField.new("Message Length", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.messagelength", ftypes.UINT8, nil, nil, nil, "Current Pitch message length")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.message_type = ProtoField.new("Message Type", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.order_count = ProtoField.new("Order Count", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.ordercount", ftypes.UINT32, nil, nil, nil, "Number of Add Order messages which will be contained in this spin.")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.order_id = ProtoField.new("Order Id", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.orderid", ftypes.UINT64, nil, nil, nil, "Day-specific identifier assigned to this order.")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.password = ProtoField.new("Password", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.password", ftypes.STRING, nil, nil, nil, "Password supplied by CXA.")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.pid = ProtoField.new("Pid", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.pid", ftypes.STRING, nil, nil, nil, "Participant ID (right padded with spaces). Blank (spaces) if not attributed.")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.price = ProtoField.new("Price", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.price", ftypes.DOUBLE, nil, nil, nil, "The display price of the order.")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.quantity = ProtoField.new("Quantity", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.quantity", ftypes.UINT32, nil, nil, nil, "Number of shares on the book. For undisclosed orders, the number of shares is zero.")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.reserved_1 = ProtoField.new("Reserved 1", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.reserved1", ftypes.UINT8, nil, nil, nil, "Reserved (undefined).")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.sell_shares = ProtoField.new("Sell Shares", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.sellshares", ftypes.UINT32, nil, nil, nil, "Number of shares on sell side eligible to trade at the auction indicative price.")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.sequence = ProtoField.new("Sequence", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.sequence", ftypes.UINT32, nil, nil, nil, "Spin is available which is current through this sequence number.")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.session_sub_id = ProtoField.new("Session Sub Id", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.sessionsubid", ftypes.STRING, nil, nil, nil, "SessionSubId supplied by CXA.")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.side_indicator = ProtoField.new("Side Indicator", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.sideindicator", ftypes.STRING, nil, nil, nil, "Side of the order.")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.spin_response_status = ProtoField.new("Spin Response Status", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.spinresponsestatus", ftypes.STRING, nil, nil, nil, "Accepted or reason for reject.")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.symbol = ProtoField.new("Symbol", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.symbol", ftypes.STRING, nil, nil, nil, "Symbol (right padded with spaces).")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.timestamp_utc = ProtoField.new("Timestamp", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.timestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Nanoseconds since epoch.")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.timestamp = ProtoField.new("Timestamp", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.timestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Nanoseconds since epoch.")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.trading_status = ProtoField.new("Trading Status", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.tradingstatus", ftypes.STRING, nil, nil, nil, "Trading status of the session for the symbol.")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.unit = ProtoField.new("Unit", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.unit", ftypes.UINT8, nil, nil, nil, "Unit that applies to messages included in this header")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.username = ProtoField.new("Username", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.username", ftypes.STRING, nil, nil, nil, "Username supplied by CXA.")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.value = ProtoField.new("Value", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.value", ftypes.DOUBLE, nil, nil, nil, "The calculated value.")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.value_category = ProtoField.new("Value Category", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.valuecategory", ftypes.STRING, nil, nil, nil, "Category of the calculated value.")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.value_timestamp_utc = ProtoField.new("Value Timestamp", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.valuetimestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Timestamp when the calculated value was generated in nanoseconds since epoch.")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.value_timestamp = ProtoField.new("Value Timestamp", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.valuetimestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Timestamp when the calculated value was generated in nanoseconds since epoch.")

-- Cboe CxaEquities MulticastDepthOfBook Spin 1.0.12 Framing
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.message = ProtoField.new("Message", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.message", ftypes.STRING)
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.message_header = ProtoField.new("Message Header", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.messageheader", ftypes.STRING)
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.packet = ProtoField.new("Packet", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.packet", ftypes.STRING, nil, nil, nil, "Pitch Tcp Packet")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.packet_header = ProtoField.new("Packet Header", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.packetheader", ftypes.STRING)

-- Cboe CxaEquities MulticastDepthOfBook 1.0.12 Application Messages
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.add_order_message = ProtoField.new("Add Order Message", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.addordermessage", ftypes.STRING, nil, nil, nil, "Represents an open order on the CXA book. Included in a spin response to reconstruct the open order book at the spin sequence number.")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.auction_update_message = ProtoField.new("Auction Update Message", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.auctionupdatemessage", ftypes.STRING, nil, nil, nil, "Provides the latest indicative auction price and eligible shares for a symbol in an overlapping order book state. Included in a spin response so the client can populate the current auction state.")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.calculated_value_message = ProtoField.new("Calculated Value Message", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.calculatedvaluemessage", ftypes.STRING, nil, nil, nil, "Carries the latest calculated market value for a specified symbol. Included in a spin response so the client can populate the latest index, iNAV, or closing price value.")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.login_message = ProtoField.new("Login Message", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.loginmessage", ftypes.STRING, nil, nil, nil, "First message sent to the Spin Server by the client process after the connection to the Spin Server is established. Failure to login before sending any other message type will result in the connection being dropped by the Spin Server. Identical format to the GRP Login message.")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.login_response_message = ProtoField.new("Login Response Message", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.loginresponsemessage", ftypes.STRING, nil, nil, nil, "Sent by the Spin Server to the client process in response to a Login message. The Status field reflects an accepted login or the reason the session was not accepted. If login fails, the connection will be dropped after the Login Response message is sent.")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.spin_finished_message = ProtoField.new("Spin Finished Message", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.spinfinishedmessage", ftypes.STRING, nil, nil, nil, "Sent to indicate that all messages for the spin requested have been sent. A Spin Finished message is only sent if a Spin Request was not rejected. Upon receipt, any buffered multicast messages should be applied to the client's copy of the book to make it current.")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.spin_image_available_message = ProtoField.new("Spin Image Available Message", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.spinimageavailablemessage", ftypes.STRING, nil, nil, nil, "Sent once per second by the Spin Server, indicating through what sequence number a spin is available.")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.spin_request_message = ProtoField.new("Spin Request Message", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.spinrequestmessage", ftypes.STRING, nil, nil, nil, "Used by a client's process to request transmission of a spin of the unit's order book.")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.spin_response_message = ProtoField.new("Spin Response Message", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.spinresponsemessage", ftypes.STRING, nil, nil, nil, "Sent by the Spin Server in response to a client's Spin Request message indicating whether a spin will be sent.")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.trading_status_message = ProtoField.new("Trading Status Message", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.tradingstatusmessage", ftypes.STRING, nil, nil, nil, "Indicates the current trading status of a security. Included in a spin response so the client can populate trading state for each symbol.")

-- Cboe CxaEquities MulticastDepthOfBook Spin 1.0.12 Generated Fields
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.message_index = ProtoField.new("Message Index", "cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.messageindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.experts.length_too_small = ProtoExpert.new("cboe.cxaequities.multicastdepthofbook.spin.v1.0.12.lengthtoosmall", "Length too small to reach the end of its Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Cboe CxaEquities MulticastDepthOfBook Spin 1.0.12 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Cboe CxaEquities MulticastDepthOfBook Spin 1.0.12 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.indexes = true

-- Register Cboe CxaEquities MulticastDepthOfBook Spin 1.0.12 Show Options
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.prefs.show_application_messages then
    show.application_messages = omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.prefs.show_application_messages
  end
  if show.headers ~= omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.prefs.show_headers then
    show.headers = omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.prefs.show_headers
  end
  if show.structs ~= omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.prefs.show_structs then
    show.structs = omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.prefs.show_structs
  end
  if show.indexes ~= omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.prefs.show_indexes then
    show.indexes = omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.prefs.show_indexes
  end
  if cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.timestamp_format ~= omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.prefs.timestamp_format then
    cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.timestamp_format = omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.prefs.timestamp_format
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
-- Cboe CxaEquities MulticastDepthOfBook Spin 1.0.12 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Auction Type: Auction type.

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.auction_type = {}

-- Size: Auction Type
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.auction_type.size = 1

-- Parse: Auction Type
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.auction_type.parse = TvbRange.string

-- Display: Auction Type
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.auction_type.labels = {
  ["O"] = "Auction Type: Opening Intraday Auction (O)",
  ["C"] = "Auction Type: Closing Auction (C)",
  ["H"] = "Auction Type: Halt Auction Re Opening (H)",
}

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.auction_type.display = function(value)
  return cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.auction_type.labels[value] or "Auction Type: Unknown("..value..")"
end

-- Dissect: Auction Type
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.auction_type.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.auction_type.parse(range)
  local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.auction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Shares: Number of shares on buy side eligible to trade at the auction indicative price.

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.buy_shares = {}

-- Size: Buy Shares
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.buy_shares.size = 4

-- Parse: Buy Shares
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.buy_shares.parse = TvbRange.le_uint

-- Display: Buy Shares
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.buy_shares.display = function(value)
  return "Buy Shares: "..value
end

-- Dissect: Buy Shares
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.buy_shares.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.buy_shares.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.buy_shares.parse(range)
  local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.buy_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.buy_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Filler: Space filled.

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.filler = {}

-- Size: Filler
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.filler.size = 2

-- Display: Filler
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.filler.display = function(value)
  return "Filler: "..value
end

-- Dissect: Filler
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.filler.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.filler.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.filler.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.filler, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Indicative Price: Indicative Auction Price at which the continuous book would match.

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.indicative_price = {}

-- Size: Indicative Price
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.indicative_price.size = 8

-- Parse: Indicative Price
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.indicative_price.parse = TvbRange.le_uint64

-- Display: Indicative Price
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.indicative_price.display = function(value)
  return "Indicative Price: "..value
end

-- Translate: Indicative Price
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.indicative_price.translate = function(raw)
  return raw:tonumber()/10000000
end

-- Dissect: Indicative Price
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.indicative_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.indicative_price.size
  local range = buffer(offset, length)
  local raw = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.indicative_price.parse(range)
  local value = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.indicative_price.translate(raw)
  local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.indicative_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.indicative_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Length: Length of entire block of messages. Includes this header and Message Count messages to
-- follow

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.length = {}

-- Size: Length
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.length.size = 2

-- Parse: Length
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.length.parse = TvbRange.le_uint

-- Display: Length
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.length.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.length.parse(range)
  local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Login Response Status: Accepted or reason for reject.

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.login_response_status = {}

-- Size: Login Response Status
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.login_response_status.size = 1

-- Parse: Login Response Status
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.login_response_status.parse = TvbRange.string

-- Display: Login Response Status
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.login_response_status.labels = {
  ["A"] = "Login Response Status: Login Accepted (A)",
  ["N"] = "Login Response Status: Not Authorised Invalid Username Password (N)",
  ["B"] = "Login Response Status: Session In Use (B)",
  ["S"] = "Login Response Status: Invalid Session (S)",
}

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.login_response_status.display = function(value)
  return cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.login_response_status.labels[value] or "Login Response Status: Unknown("..value..")"
end

-- Dissect: Login Response Status
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.login_response_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.login_response_status.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.login_response_status.parse(range)
  local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.login_response_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.login_response_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Id Code: Market Identifier Code (right padded with spaces).

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.market_id_code = {}

-- Size: Market Id Code
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.market_id_code.size = 4

-- Display: Market Id Code
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.market_id_code.labels = {
  ["XASX"] = "Market Id Code: Asx Symbols (XASX)",
  ["CXAW"] = "Market Id Code: Cxa Warrants (CXAW)",
  ["CXAE"] = "Market Id Code: Cxa Etf (CXAE)",
  ["CXAQ"] = "Market Id Code: Cxa Qmf (CXAQ)",
  ["CXAL"] = "Market Id Code: Cxa Listed (CXAL)",
}

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.market_id_code.display = function(value)
  return cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.market_id_code.labels[value] or "Market Id Code: Unknown("..value..")"
end

-- Dissect: Market Id Code
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.market_id_code.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.market_id_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.market_id_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.market_id_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message_count = {}

-- Size: Message Count
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message_count.size = 1

-- Parse: Message Count
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message_count.parse = TvbRange.uint

-- Display: Message Count
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message_count.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message_count.parse(range)
  local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Current Pitch message length

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message_length = {}

-- Size: Message Length
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message_length.size = 1

-- Parse: Message Length
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message_length.parse = TvbRange.uint

-- Display: Message Length
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message_length.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message_length.parse(range)
  local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message_type = {}

-- Size: Message Type
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message_type.size = 1

-- Parse: Message Type
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message_type.parse = TvbRange.uint

-- Display: Message Type
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message_type.display = function(value)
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
  if value == 0x3B then
    return "Message Type: Trading Status Message (0x3B)"
  end
  if value == 0x37 then
    return "Message Type: Add Order Message (0x37)"
  end
  if value == 0xE3 then
    return "Message Type: Calculated Value Message (0xE3)"
  end
  if value == 0x59 then
    return "Message Type: Auction Update Message (0x59)"
  end

  return "Message Type: Unknown("..string.format("0x%02X", value)..")"
end

-- Dissect: Message Type
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message_type.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message_type.parse(range)
  local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Count: Number of Add Order messages which will be contained in this spin.

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.order_count = {}

-- Size: Order Count
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.order_count.size = 4

-- Parse: Order Count
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.order_count.parse = TvbRange.le_uint

-- Display: Order Count
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.order_count.display = function(value)
  return "Order Count: "..value
end

-- Dissect: Order Count
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.order_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.order_count.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.order_count.parse(range)
  local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.order_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.order_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: Day-specific identifier assigned to this order.

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.order_id = {}

-- Size: Order Id
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.order_id.size = 8

-- Parse: Order Id
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.order_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.order_id.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.order_id.parse(range)
  local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: Password supplied by CXA.

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.password = {}

-- Size: Password
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.password.size = 10

-- Display: Password
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.password.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pid: Participant ID (right padded with spaces). Blank (spaces) if not attributed.

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.pid = {}

-- Size: Pid
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.pid.size = 4

-- Display: Pid
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.pid.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Pid: No Value"
  end

  return "Pid: "..value
end

-- Dissect: Pid
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.pid.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.pid.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.pid.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Pid: No Value"
  end

  tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.pid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: The display price of the order.

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.price = {}

-- Size: Price
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.price.size = 8

-- Parse: Price
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.price.parse = TvbRange.le_uint64

-- Display: Price
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.price.translate = function(raw)
  return raw:tonumber()/10000000
end

-- Dissect: Price
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.price.size
  local range = buffer(offset, length)
  local raw = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.price.parse(range)
  local value = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.price.translate(raw)
  local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity: Number of shares on the book. For undisclosed orders, the number of shares is zero.

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.quantity = {}

-- Size: Quantity
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.quantity.size = 4

-- Parse: Quantity
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.quantity.parse = TvbRange.le_uint

-- Display: Quantity
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.quantity.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.quantity.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.quantity.parse(range)
  local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 1: Reserved (undefined).

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.reserved_1 = {}

-- Size: Reserved 1
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.reserved_1.size = 1

-- Parse: Reserved 1
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.reserved_1.parse = TvbRange.uint

-- Display: Reserved 1
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.reserved_1.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.reserved_1.parse(range)
  local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.reserved_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sell Shares: Number of shares on sell side eligible to trade at the auction indicative price.

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.sell_shares = {}

-- Size: Sell Shares
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.sell_shares.size = 4

-- Parse: Sell Shares
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.sell_shares.parse = TvbRange.le_uint

-- Display: Sell Shares
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.sell_shares.display = function(value)
  return "Sell Shares: "..value
end

-- Dissect: Sell Shares
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.sell_shares.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.sell_shares.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.sell_shares.parse(range)
  local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.sell_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.sell_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence: Spin is available which is current through this sequence number.

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.sequence = {}

-- Size: Sequence
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.sequence.size = 4

-- Parse: Sequence
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.sequence.parse = TvbRange.le_uint

-- Display: Sequence
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.sequence.display = function(value)
  return "Sequence: "..value
end

-- Dissect: Sequence
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.sequence.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.sequence.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.sequence.parse(range)
  local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Sub Id: SessionSubId supplied by CXA.

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.session_sub_id = {}

-- Size: Session Sub Id
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.session_sub_id.size = 4

-- Display: Session Sub Id
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.session_sub_id.display = function(value)
  return "Session Sub Id: "..value
end

-- Dissect: Session Sub Id
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.session_sub_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.session_sub_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.session_sub_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.session_sub_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side Indicator: Side of the order.

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.side_indicator = {}

-- Size: Side Indicator
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.side_indicator.size = 1

-- Parse: Side Indicator
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.side_indicator.parse = TvbRange.string

-- Display: Side Indicator
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.side_indicator.labels = {
  ["B"] = "Side Indicator: Buy Order (B)",
  ["S"] = "Side Indicator: Sell Order (S)",
}

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.side_indicator.display = function(value)
  return cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.side_indicator.labels[value] or "Side Indicator: Unknown("..value..")"
end

-- Dissect: Side Indicator
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.side_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.side_indicator.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.side_indicator.parse(range)
  local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.side_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.side_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Spin Response Status: Accepted or reason for reject.

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_response_status = {}

-- Size: Spin Response Status
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_response_status.size = 1

-- Parse: Spin Response Status
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_response_status.parse = TvbRange.string

-- Display: Spin Response Status
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_response_status.labels = {
  ["A"] = "Spin Response Status: Accepted (A)",
  ["O"] = "Spin Response Status: Out Of Range Sequence Requested Is Greater Than Sequence Available By The Next Spin (O)",
  ["S"] = "Spin Response Status: Spin Already In Progress Only One Spin Can Be Running At A Time (S)",
}

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_response_status.display = function(value)
  return cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_response_status.labels[value] or "Spin Response Status: Unknown("..value..")"
end

-- Dissect: Spin Response Status
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_response_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_response_status.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_response_status.parse(range)
  local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_response_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.spin_response_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Symbol (right padded with spaces).

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.symbol = {}

-- Size: Symbol
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.symbol.size = 6

-- Display: Symbol
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Nanoseconds since epoch.

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.timestamp = {}

-- Size: Timestamp
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.timestamp.size = 8

-- Parse: Timestamp
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.timestamp.parse = TvbRange.le_uint64

-- Dissect: Timestamp
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.timestamp.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.timestamp
  if cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.timestamp_format == 3 then field = omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Trading Status: Trading status of the session for the symbol.

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.trading_status = {}

-- Size: Trading Status
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.trading_status.size = 1

-- Parse: Trading Status
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.trading_status.parse = TvbRange.string

-- Display: Trading Status
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.trading_status.labels = {
  ["C"] = "Trading Status: Closed (C)",
  ["A"] = "Trading Status: Pre Market (A)",
  ["T"] = "Trading Status: Trading (T)",
  ["M"] = "Trading Status: Moc Trading (M)",
  ["P"] = "Trading Status: Post Market (P)",
  ["H"] = "Trading Status: Halted (H)",
  ["S"] = "Trading Status: Trading Suspended (S)",
  ["O"] = "Trading Status: Pre Open (O)",
  ["E"] = "Trading Status: Pre Close (E)",
}

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.trading_status.display = function(value)
  return cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.trading_status.labels[value] or "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.trading_status.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.trading_status.parse(range)
  local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unit: Unit that applies to messages included in this header

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.unit = {}

-- Size: Unit
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.unit.size = 1

-- Parse: Unit
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.unit.parse = TvbRange.uint

-- Display: Unit
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.unit.display = function(value)
  return "Unit: "..value
end

-- Dissect: Unit
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.unit.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.unit.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.unit.parse(range)
  local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.unit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: Username supplied by CXA.

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.username = {}

-- Size: Username
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.username.size = 4

-- Display: Username
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.username.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.username, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Value: The calculated value.

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.value = {}

-- Size: Value
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.value.size = 8

-- Parse: Value
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.value.parse = TvbRange.le_uint64

-- Display: Value
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.value.display = function(value)
  return "Value: "..value
end

-- Translate: Value
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.value.translate = function(raw)
  return raw:tonumber()/10000000
end

-- Dissect: Value
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.value.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.value.size
  local range = buffer(offset, length)
  local raw = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.value.parse(range)
  local value = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.value.translate(raw)
  local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Value Category: Category of the calculated value.

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.value_category = {}

-- Size: Value Category
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.value_category.size = 1

-- Parse: Value Category
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.value_category.parse = TvbRange.string

-- Display: Value Category
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.value_category.labels = {
  ["1"] = "Value Category: Closing Price (1)",
  ["2"] = "Value Category: I Nav Values Etf (2)",
  ["3"] = "Value Category: Index Values (3)",
  ["4"] = "Value Category: Eod Nav From Issuer (4)",
}

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.value_category.display = function(value)
  return cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.value_category.labels[value] or "Value Category: Unknown("..value..")"
end

-- Dissect: Value Category
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.value_category.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.value_category.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.value_category.parse(range)
  local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.value_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.value_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Value Timestamp: Timestamp when the calculated value was generated in nanoseconds since epoch.

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.value_timestamp = {}

-- Size: Value Timestamp
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.value_timestamp.size = 8

-- Parse: Value Timestamp
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.value_timestamp.parse = TvbRange.le_uint64

-- Dissect: Value Timestamp
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.value_timestamp.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.value_timestamp.size
  local range = buffer(offset, length)
  local value = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.value_timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.value_timestamp
  if cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.timestamp_format == 3 then field = omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.value_timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Cboe CxaEquities MulticastDepthOfBook Spin 1.0.12
-----------------------------------------------------------------------

-- ***********************************************************************
-- Auction Update Message: Provides the latest indicative auction price and eligible shares for a
-- symbol in an overlapping order book state. Included in a spin response so the client can populate
-- the current auction state.

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.auction_update_message = {}

-- Size: Auction Update Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.auction_update_message.size =
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.timestamp.size + 
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.symbol.size + 
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.auction_type.size + 
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.buy_shares.size + 
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.sell_shares.size + 
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.indicative_price.size + 
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.reserved_1.size

-- Display: Auction Update Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.auction_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Update Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.auction_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Binary UTC Timestamp
  index, timestamp = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.symbol.dissect(buffer, index, packet, parent)

  -- Auction Type: Alphanumeric
  index, auction_type = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.auction_type.dissect(buffer, index, packet, parent)

  -- Buy Shares: Binary
  index, buy_shares = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.buy_shares.dissect(buffer, index, packet, parent)

  -- Sell Shares: Binary
  index, sell_shares = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.sell_shares.dissect(buffer, index, packet, parent)

  -- Indicative Price: Binary Price
  index, indicative_price = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.indicative_price.dissect(buffer, index, packet, parent)

  -- Reserved 1: Binary
  index, reserved_1 = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.reserved_1.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Update Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.auction_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.auction_update_message, buffer(offset, 0))
    local index = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.auction_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.auction_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.auction_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Calculated Value Message: Carries the latest calculated market value for a specified symbol.
-- Included in a spin response so the client can populate the latest index, iNAV, or closing price
-- value.

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.calculated_value_message = {}

-- Size: Calculated Value Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.calculated_value_message.size =
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.timestamp.size + 
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.symbol.size + 
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.value_category.size + 
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.value.size + 
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.value_timestamp.size

-- Display: Calculated Value Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.calculated_value_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Calculated Value Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.calculated_value_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Binary UTC Timestamp
  index, timestamp = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.symbol.dissect(buffer, index, packet, parent)

  -- Value Category: Alphanumeric
  index, value_category = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.value_category.dissect(buffer, index, packet, parent)

  -- Value: Binary Price
  index, value = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.value.dissect(buffer, index, packet, parent)

  -- Value Timestamp: Binary UTC Timestamp
  index, value_timestamp = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.value_timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Calculated Value Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.calculated_value_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.calculated_value_message, buffer(offset, 0))
    local index = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.calculated_value_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.calculated_value_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.calculated_value_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Message: Represents an open order on the CXA book. Included in a spin response to
-- reconstruct the open order book at the spin sequence number.

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.add_order_message = {}

-- Size: Add Order Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.add_order_message.size =
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.timestamp.size + 
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.order_id.size + 
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.side_indicator.size + 
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.quantity.size + 
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.symbol.size + 
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.price.size + 
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.pid.size + 
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.reserved_1.size

-- Display: Add Order Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.add_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.add_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Binary UTC Timestamp
  index, timestamp = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity: Binary
  index, quantity = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.quantity.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.symbol.dissect(buffer, index, packet, parent)

  -- Price: Binary Price
  index, price = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.price.dissect(buffer, index, packet, parent)

  -- Pid: Alphanumeric
  index, pid = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.pid.dissect(buffer, index, packet, parent)

  -- Reserved 1: Binary
  index, reserved_1 = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.reserved_1.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.add_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.add_order_message, buffer(offset, 0))
    local index = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.add_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.add_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.add_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading Status Message: Indicates the current trading status of a security. Included in a spin
-- response so the client can populate trading state for each symbol.

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.trading_status_message = {}

-- Size: Trading Status Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.trading_status_message.size =
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.timestamp.size + 
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.symbol.size + 
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.trading_status.size + 
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.market_id_code.size + 
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.reserved_1.size

-- Display: Trading Status Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.trading_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Status Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.trading_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Binary UTC Timestamp
  index, timestamp = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.symbol.dissect(buffer, index, packet, parent)

  -- Trading Status: Alphanumeric
  index, trading_status = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.trading_status.dissect(buffer, index, packet, parent)

  -- Market Id Code: Alphanumeric
  index, market_id_code = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.market_id_code.dissect(buffer, index, packet, parent)

  -- Reserved 1: Binary
  index, reserved_1 = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.reserved_1.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading Status Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.trading_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.trading_status_message, buffer(offset, 0))
    local index = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.trading_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.trading_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.trading_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Spin Finished Message: Sent to indicate that all messages for the spin requested have been sent.
-- A Spin Finished message is only sent if a Spin Request was not rejected. Upon receipt, any
-- buffered multicast messages should be applied to the client's copy of the book to make it
-- current.

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_finished_message = {}

-- Size: Spin Finished Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_finished_message.size =
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.sequence.size

-- Display: Spin Finished Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_finished_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spin Finished Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_finished_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence: Binary
  index, sequence = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spin Finished Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_finished_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.spin_finished_message, buffer(offset, 0))
    local index = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_finished_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_finished_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_finished_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Spin Response Message: Sent by the Spin Server in response to a client's Spin Request message
-- indicating whether a spin will be sent.

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_response_message = {}

-- Size: Spin Response Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_response_message.size =
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.sequence.size + 
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.order_count.size + 
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_response_status.size

-- Display: Spin Response Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spin Response Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence: Binary
  index, sequence = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.sequence.dissect(buffer, index, packet, parent)

  -- Order Count: Binary
  index, order_count = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.order_count.dissect(buffer, index, packet, parent)

  -- Spin Response Status: Alphanumeric
  index, spin_response_status = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_response_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spin Response Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.spin_response_message, buffer(offset, 0))
    local index = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Spin Request Message: Used by a client's process to request transmission of a spin of the unit's
-- order book.

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_request_message = {}

-- Size: Spin Request Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_request_message.size =
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.sequence.size

-- Display: Spin Request Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spin Request Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence: Binary
  index, sequence = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spin Request Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.spin_request_message, buffer(offset, 0))
    local index = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Spin Image Available Message: Sent once per second by the Spin Server, indicating through what
-- sequence number a spin is available.

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_image_available_message = {}

-- Size: Spin Image Available Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_image_available_message.size =
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.sequence.size

-- Display: Spin Image Available Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_image_available_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spin Image Available Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_image_available_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence: Binary
  index, sequence = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spin Image Available Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_image_available_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.spin_image_available_message, buffer(offset, 0))
    local index = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_image_available_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_image_available_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_image_available_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Response Message: Sent by the Spin Server to the client process in response to a Login
-- message. The Status field reflects an accepted login or the reason the session was not accepted.
-- If login fails, the connection will be dropped after the Login Response message is sent.

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.login_response_message = {}

-- Size: Login Response Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.login_response_message.size =
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.login_response_status.size

-- Display: Login Response Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.login_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Response Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.login_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Login Response Status: Alphanumeric
  index, login_response_status = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.login_response_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Response Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.login_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.login_response_message, buffer(offset, 0))
    local index = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.login_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.login_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.login_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Message: First message sent to the Spin Server by the client process after the connection
-- to the Spin Server is established. Failure to login before sending any other message type will
-- result in the connection being dropped by the Spin Server. Identical format to the GRP Login
-- message.

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.login_message = {}

-- Size: Login Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.login_message.size =
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.session_sub_id.size + 
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.username.size + 
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.filler.size + 
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.password.size

-- Display: Login Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.login_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.login_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Sub Id: Alphanumeric
  index, session_sub_id = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.session_sub_id.dissect(buffer, index, packet, parent)

  -- Username: Alphanumeric
  index, username = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.username.dissect(buffer, index, packet, parent)

  -- Filler: Alphanumeric
  index, filler = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.filler.dissect(buffer, index, packet, parent)

  -- Password: Alphanumeric
  index, password = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.password.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.login_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.login_message, buffer(offset, 0))
    local index = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.login_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.login_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.login_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.payload = {}

-- Dissect: Payload
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.payload.dissect = function(buffer, offset, packet, parent, message_type)
  -- Dissect Login Message
  if message_type == 0x01 then
    return cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.login_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Login Response Message
  if message_type == 0x02 then
    return cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.login_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Spin Image Available Message
  if message_type == 0x80 then
    return cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_image_available_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Spin Request Message
  if message_type == 0x81 then
    return cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Spin Response Message
  if message_type == 0x82 then
    return cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Spin Finished Message
  if message_type == 0x83 then
    return cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.spin_finished_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trading Status Message
  if message_type == 0x3B then
    return cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.trading_status_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Add Order Message
  if message_type == 0x37 then
    return cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.add_order_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Calculated Value Message
  if message_type == 0xE3 then
    return cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.calculated_value_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Update Message
  if message_type == 0x59 then
    return cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.auction_update_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message_header = {}

-- Size: Message Header
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message_header.size =
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message_length.size + 
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message_type.size

-- Display: Message Header
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 1 Byte Unsigned Fixed Width Integer
  index, message_length = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 10 values
  index, message_type = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.message_header, buffer(offset, 0))
    local index = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message = {}

-- Read runtime size of: Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 1):uint()

  return message_length
end

-- Display: Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):uint()

  -- Payload: Runtime Type with 10 branches
  index = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.message, buffer(offset, 0))
    local current = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- Heartbeat: Cboe Pitch heartbeat packet

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.heartbeat = {}

-- Display: Heartbeat
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.messages = {}

-- Dispatch: Messages
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.messages.dispatch = {
  [0] = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.heartbeat.dissect,
}

-- Dissect: Messages
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.messages.dispatch[message_count]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(offset, 1):uint()

    -- Message: Struct of 2 fields
    offset = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.packet_header = {}

-- Size: Packet Header
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.packet_header.size =
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.length.size + 
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message_count.size + 
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.unit.size + 
  cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.sequence.size

-- Display: Packet Header
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Length: 2 Byte Unsigned Fixed Width Integer
  index, length = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.length.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.message_count.dissect(buffer, index, packet, parent)

  -- Unit: 1 Byte Unsigned Fixed Width Integer
  index, unit = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.unit.dissect(buffer, index, packet, parent)

  -- Sequence: Binary
  index, sequence = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Packet Header
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.fields.packet_header, buffer(offset, 0))
    local index = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Pitch Tcp Packet

cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.packet = {}

-- Verify required size of Tcp packet
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.packet.requiredsize = function(buffer)
  return buffer:len() >= cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.packet_header.size
end

-- Dissect Packet
cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 4 fields
  index, packet_header = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 6, 1):uint()

  -- Messages: Runtime Type with 2 branches
  index = cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.init()
end

-- Dissector for Cboe CxaEquities MulticastDepthOfBook Spin 1.0.12
function omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.name

  local length = buffer:len()
  local index = 0

  -- Dissect each message the segment carries
  while index < length do
    local remaining = length - index

    -- The message length lives in the header: wait for the header before reading it
    if remaining < cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.packet_header.size then
      packet.desegment_offset = index
      packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
      return length
    end

    local size = buffer(index, 2):le_uint()
    -- Stop where the size cannot hold what it is read from: no message after it can be found
    if size < 8 then
      parent:add_proto_expert_info(omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.experts.length_too_small, "Packet of "..size.." bytes ends inside its Packet Header")
      return length
    end

    -- A message split across segments: ask TCP for exactly the bytes still missing
    if remaining < size then
      packet.desegment_offset = index
      packet.desegment_len = size - remaining
      return length
    end

    local protocol = tree.add(parent, omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12, buffer(index, size), omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.description, "("..size.." Bytes)")
    cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.packet.dissect(buffer(index, size):tvb(), packet, protocol)
    tree.set_len(protocol, size)
    index = index + size
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Cboe CxaEquities MulticastDepthOfBook Spin 1.0.12 (Tcp)
local function omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12
  omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Cboe CxaEquities MulticastDepthOfBook Spin 1.0.12
omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12:register_heuristic("tcp", omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12_tcp_heuristic)

-- Register Cboe CxaEquities MulticastDepthOfBook Spin 1.0.12 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_cboe_cxaequities_multicastdepthofbook_spin_v1_0_12)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Chicago Board Options Exchange
--   Version: 1.0.12
--   Date: Friday, March 21, 2025
--   Specification: CXA_Multicast_PITCH_Specification.pdf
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
