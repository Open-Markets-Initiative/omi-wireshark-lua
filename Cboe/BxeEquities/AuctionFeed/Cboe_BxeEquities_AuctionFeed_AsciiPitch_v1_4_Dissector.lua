-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Cboe BxeEquities AuctionFeed AsciiPitch 1.4 Protocol
local omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4 = Proto("Omi.Cboe.BxeEquities.AuctionFeed.AsciiPitch.v1.4", "Cboe BxeEquities AuctionFeed AsciiPitch 1.4")

-- Protocol table
local cboe_bxeequities_auctionfeed_asciipitch_v1_4 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Cboe BxeEquities AuctionFeed AsciiPitch 1.4 Fields
omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.auction_type = ProtoField.new("Auction Type", "cboe.bxeequities.auctionfeed.asciipitch.v1.4.auctiontype", ftypes.STRING, nil, nil, nil, "O=Opening C=Closing H=Halt V=Volatility P=Periodic U=Cboe Closing Cross")
omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.debug_packet = ProtoField.new("Debug Packet", "cboe.bxeequities.auctionfeed.asciipitch.v1.4.debugpacket", ftypes.STRING, nil, nil, nil, "Debug packets are intended to provide human readable text that may aid in debugging problems.")
omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.includes_primary = ProtoField.new("Includes Primary", "cboe.bxeequities.auctionfeed.asciipitch.v1.4.includesprimary", ftypes.STRING, nil, nil, nil, "P=Includes Primary N=Excludes Primary -=Not specified")
omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.indicative_price = ProtoField.new("Indicative Price", "cboe.bxeequities.auctionfeed.asciipitch.v1.4.indicativeprice", ftypes.DOUBLE, nil, nil, nil, "Price at which the auction would match if executed now.")
omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.indicative_shares = ProtoField.new("Indicative Shares", "cboe.bxeequities.auctionfeed.asciipitch.v1.4.indicativeshares", ftypes.UINT64, nil, nil, nil, "Number of shares at the Indicative Price.")
omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.login_accepted_packet = ProtoField.new("Login Accepted Packet", "cboe.bxeequities.auctionfeed.asciipitch.v1.4.loginacceptedpacket", ftypes.STRING, nil, nil, nil, "The Soup 2.0 server sends a Login Accepted Packet in response to receiving a valid Login Request from the client.")
omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.login_rejected_packet = ProtoField.new("Login Rejected Packet", "cboe.bxeequities.auctionfeed.asciipitch.v1.4.loginrejectedpacket", ftypes.STRING, nil, nil, nil, "The Soup 2.0 server sends this packet in response to an invalid Login Request Packet from the client.")
omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.login_request_packet = ProtoField.new("Login Request Packet", "cboe.bxeequities.auctionfeed.asciipitch.v1.4.loginrequestpacket", ftypes.STRING, nil, nil, nil, "The Soup 2.0 client must send a Login Request Packet immediately upon establishing a new TCP/IP socket connection to the server.")
omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.outside_tolerance = ProtoField.new("Outside Tolerance", "cboe.bxeequities.auctionfeed.asciipitch.v1.4.outsidetolerance", ftypes.STRING, nil, nil, nil, "O=Outside tolerance I=Inside tolerance -=Not specified")
omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.packet_type = ProtoField.new("Packet Type", "cboe.bxeequities.auctionfeed.asciipitch.v1.4.packettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type")
omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.password = ProtoField.new("Password", "cboe.bxeequities.auctionfeed.asciipitch.v1.4.password", ftypes.STRING, nil, nil, nil, "Login password")
omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.price = ProtoField.new("Price", "cboe.bxeequities.auctionfeed.asciipitch.v1.4.price", ftypes.DOUBLE, nil, nil, nil, "Auction price.")
omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.reference_price = ProtoField.new("Reference Price", "cboe.bxeequities.auctionfeed.asciipitch.v1.4.referenceprice", ftypes.DOUBLE, nil, nil, nil, "Reference price used in tie-breaker situations.")
omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.reject_reason_code = ProtoField.new("Reject Reason Code", "cboe.bxeequities.auctionfeed.asciipitch.v1.4.rejectreasoncode", ftypes.STRING, nil, nil, nil, "Login Reject Codes")
omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "cboe.bxeequities.auctionfeed.asciipitch.v1.4.requestedsequencenumber", ftypes.STRING, nil, nil, nil, "Specifies the next sequence number in ASCII the client wants to receive upon connection, or 0 to start receiving the most recently generated message.")
omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.requested_session = ProtoField.new("Requested Session", "cboe.bxeequities.auctionfeed.asciipitch.v1.4.requestedsession", ftypes.STRING, nil, nil, nil, "Specifies the session the client would like to log into, or all blanks to log into the currently active session.")
omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.sequence_number = ProtoField.new("Sequence Number", "cboe.bxeequities.auctionfeed.asciipitch.v1.4.sequencenumber", ftypes.STRING, nil, nil, nil, "The sequence number in ASCII of the next Sequenced Message to be sent. Left padded with spaces.")
omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "cboe.bxeequities.auctionfeed.asciipitch.v1.4.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Sequenced Data Packets act as an envelope to carry the actual sequenced data messages that are transferred from the server to the client. Each Sequenced Data Packet carries one message from the higher-lever protocol.")
omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.sequenced_message_type = ProtoField.new("Sequenced Message Type", "cboe.bxeequities.auctionfeed.asciipitch.v1.4.sequencedmessagetype", ftypes.STRING, nil, nil, nil, "Single ASCII character identifying the sequenced message type")
omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.session = ProtoField.new("Session", "cboe.bxeequities.auctionfeed.asciipitch.v1.4.session", ftypes.STRING, nil, nil, nil, "The session ID of the session that is now logged into. Left padded with spaces.")
omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.shares = ProtoField.new("Shares", "cboe.bxeequities.auctionfeed.asciipitch.v1.4.shares", ftypes.UINT64, nil, nil, nil, "Cumulative number of shares executed during the auction.")
omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.soup_lf = ProtoField.new("Soup Lf", "cboe.bxeequities.auctionfeed.asciipitch.v1.4.souplf", ftypes.UINT8, nil, nil, nil, "Terminating line feed character")
omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.symbol = ProtoField.new("Symbol", "cboe.bxeequities.auctionfeed.asciipitch.v1.4.symbol", ftypes.STRING, nil, nil, nil, "Symbol right padded with spaces.")
omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.text = ProtoField.new("Text", "cboe.bxeequities.auctionfeed.asciipitch.v1.4.text", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.timestamp = ProtoField.new("Timestamp", "cboe.bxeequities.auctionfeed.asciipitch.v1.4.timestamp", ftypes.STRING, nil, nil, nil, "Milliseconds past midnight London time, ASCII numeric, left-padded")
omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "cboe.bxeequities.auctionfeed.asciipitch.v1.4.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Unsequenced Data Packets act as an envelope to carry the actual data messages that are transferred from the client to the server. These messages are not sequenced and may be lost in the event of a socket failure.")
omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.unsequenced_message = ProtoField.new("Unsequenced Message", "cboe.bxeequities.auctionfeed.asciipitch.v1.4.unsequencedmessage", ftypes.BYTES, nil, nil, nil, "Raw unsequenced message bytes")
omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.username = ProtoField.new("Username", "cboe.bxeequities.auctionfeed.asciipitch.v1.4.username", ftypes.STRING, nil, nil, nil, "Session username")

-- Cboe BxeEquities AuctionFeed AsciiPitch 1.4 Framing
omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.frame = ProtoField.new("Frame", "cboe.bxeequities.auctionfeed.asciipitch.v1.4.frame", ftypes.STRING, nil, nil, nil, "Soup 2.0 Lf terminated record")
omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.packet = ProtoField.new("Packet", "cboe.bxeequities.auctionfeed.asciipitch.v1.4.packet", ftypes.STRING, nil, nil, nil, "Soup 2.0 Packet")
omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.sequenced_message_header = ProtoField.new("Sequenced Message Header", "cboe.bxeequities.auctionfeed.asciipitch.v1.4.sequencedmessageheader", ftypes.STRING, nil, nil, nil, "Cboe Europe ASCII Soup sequenced message header")

-- Cboe BxeEquities AuctionFeed 1.4 Application Messages
omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.auction_summary_message = ProtoField.new("Auction Summary Message", "cboe.bxeequities.auctionfeed.asciipitch.v1.4.auctionsummarymessage", ftypes.STRING, nil, nil, nil, "Disseminates the results of an auction in a Cboe auction-eligible security.")
omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.auction_update_message = ProtoField.new("Auction Update Message", "cboe.bxeequities.auctionfeed.asciipitch.v1.4.auctionupdatemessage", ftypes.STRING, nil, nil, nil, "Disseminates indicative price and size information during auctions for Cboe auction-eligible securities.")

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.experts.not_a_number = ProtoExpert.new("cboe.bxeequities.auctionfeed.asciipitch.v1.4.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.experts.undecoded = ProtoExpert.new("cboe.bxeequities.auctionfeed.asciipitch.v1.4.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.experts.trailing_bytes = ProtoExpert.new("cboe.bxeequities.auctionfeed.asciipitch.v1.4.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Cboe BxeEquities AuctionFeed AsciiPitch 1.4 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 },
  { 5, "DateTime Europe/London", 4 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
cboe_bxeequities_auctionfeed_asciipitch_v1_4.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Cboe BxeEquities AuctionFeed AsciiPitch 1.4 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true

-- Register Cboe BxeEquities AuctionFeed AsciiPitch 1.4 Show Options
omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")

omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.prefs.show_application_messages then
    show.application_messages = omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.prefs.show_application_messages
  end
  if show.headers ~= omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.prefs.show_headers then
    show.headers = omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.prefs.show_headers
  end
  if show.structs ~= omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.prefs.show_structs then
    show.structs = omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.prefs.show_structs
  end
  if cboe_bxeequities_auctionfeed_asciipitch_v1_4.timestamp_format ~= omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.prefs.timestamp_format then
    cboe_bxeequities_auctionfeed_asciipitch_v1_4.timestamp_format = omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.prefs.timestamp_format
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

-- is every character a digit
is_digits = function(str)
  if str:len() == 0 then
    return false
  end

  for index = 1, str:len() do
    local byte = str:byte(index)

    if byte < 0x30 or byte > 0x39 then
      return false
    end
  end

  return true
end

-- the number a digit run of implied decimal places spells
format_implied_decimal_text = function(str, places)
  local digits = trim_left_spaces(str)
  local sign = ""
  local first = digits:sub(1, 1)

  if first == "-" or first == "+" then
    sign = first
    digits = digits:sub(2)
  end

  if not is_digits(digits) then
    return nil
  end

  digits = trim_left_zeros(digits)

  while digits:len() <= places do
    digits = "0"..digits
  end

  return sign..digits:sub(1, digits:len() - places).."."..digits:sub(-places)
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
-- Cboe BxeEquities AuctionFeed AsciiPitch 1.4 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Auction Type: O=Opening C=Closing H=Halt V=Volatility P=Periodic U=Cboe Closing Cross

cboe_bxeequities_auctionfeed_asciipitch_v1_4.auction_type = {}

-- Size: Auction Type
cboe_bxeequities_auctionfeed_asciipitch_v1_4.auction_type.size = 1

-- Parse: Auction Type
cboe_bxeequities_auctionfeed_asciipitch_v1_4.auction_type.parse = TvbRange.string

-- Display: Auction Type
cboe_bxeequities_auctionfeed_asciipitch_v1_4.auction_type.display = function(value)
  return "Auction Type: "..value
end

-- Dissect: Auction Type
cboe_bxeequities_auctionfeed_asciipitch_v1_4.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_bxeequities_auctionfeed_asciipitch_v1_4.auction_type.size
  local range = buffer(offset, length)
  local value = cboe_bxeequities_auctionfeed_asciipitch_v1_4.auction_type.parse(range)
  local display = cboe_bxeequities_auctionfeed_asciipitch_v1_4.auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.auction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Includes Primary: P=Includes Primary N=Excludes Primary -=Not specified

cboe_bxeequities_auctionfeed_asciipitch_v1_4.includes_primary = {}

-- Size: Includes Primary
cboe_bxeequities_auctionfeed_asciipitch_v1_4.includes_primary.size = 1

-- Parse: Includes Primary
cboe_bxeequities_auctionfeed_asciipitch_v1_4.includes_primary.parse = TvbRange.string

-- Display: Includes Primary
cboe_bxeequities_auctionfeed_asciipitch_v1_4.includes_primary.display = function(value)
  return "Includes Primary: "..value
end

-- Dissect: Includes Primary
cboe_bxeequities_auctionfeed_asciipitch_v1_4.includes_primary.dissect = function(buffer, offset, packet, parent)
  local length = cboe_bxeequities_auctionfeed_asciipitch_v1_4.includes_primary.size
  local range = buffer(offset, length)
  local value = cboe_bxeequities_auctionfeed_asciipitch_v1_4.includes_primary.parse(range)
  local display = cboe_bxeequities_auctionfeed_asciipitch_v1_4.includes_primary.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.includes_primary, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Indicative Price: Price at which the auction would match if executed now.

cboe_bxeequities_auctionfeed_asciipitch_v1_4.indicative_price = {}

-- Size: Indicative Price
cboe_bxeequities_auctionfeed_asciipitch_v1_4.indicative_price.size = 19

-- Display: Indicative Price
cboe_bxeequities_auctionfeed_asciipitch_v1_4.indicative_price.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, cboe_bxeequities_auctionfeed_asciipitch_v1_4.indicative_price.size):string(), 6)

  if text == nil then
    return "Indicative Price: "..tostring(value)
  end

  return "Indicative Price: "..text
end

-- Dissect: Indicative Price
cboe_bxeequities_auctionfeed_asciipitch_v1_4.indicative_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_bxeequities_auctionfeed_asciipitch_v1_4.indicative_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.indicative_price, range, value, "Indicative Price: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.indicative_price, range, value, "Indicative Price: Not Applicable")
    item:add_proto_expert_info(omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.experts.not_a_number, "Indicative Price is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/1000000

  local display = cboe_bxeequities_auctionfeed_asciipitch_v1_4.indicative_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.indicative_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Indicative Shares: Number of shares at the Indicative Price.

cboe_bxeequities_auctionfeed_asciipitch_v1_4.indicative_shares = {}

-- Size: Indicative Shares
cboe_bxeequities_auctionfeed_asciipitch_v1_4.indicative_shares.size = 10

-- Display: Indicative Shares
cboe_bxeequities_auctionfeed_asciipitch_v1_4.indicative_shares.display = function(value)
  return "Indicative Shares: "..value
end

-- Dissect: Indicative Shares
cboe_bxeequities_auctionfeed_asciipitch_v1_4.indicative_shares.dissect = function(buffer, offset, packet, parent)
  local length = cboe_bxeequities_auctionfeed_asciipitch_v1_4.indicative_shares.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.indicative_shares, range, value, "Indicative Shares: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.indicative_shares, range, value, "Indicative Shares: Not Applicable")
    item:add_proto_expert_info(omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.experts.not_a_number, "Indicative Shares is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = cboe_bxeequities_auctionfeed_asciipitch_v1_4.indicative_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.indicative_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Outside Tolerance: O=Outside tolerance I=Inside tolerance -=Not specified

cboe_bxeequities_auctionfeed_asciipitch_v1_4.outside_tolerance = {}

-- Size: Outside Tolerance
cboe_bxeequities_auctionfeed_asciipitch_v1_4.outside_tolerance.size = 1

-- Parse: Outside Tolerance
cboe_bxeequities_auctionfeed_asciipitch_v1_4.outside_tolerance.parse = TvbRange.string

-- Display: Outside Tolerance
cboe_bxeequities_auctionfeed_asciipitch_v1_4.outside_tolerance.display = function(value)
  return "Outside Tolerance: "..value
end

-- Dissect: Outside Tolerance
cboe_bxeequities_auctionfeed_asciipitch_v1_4.outside_tolerance.dissect = function(buffer, offset, packet, parent)
  local length = cboe_bxeequities_auctionfeed_asciipitch_v1_4.outside_tolerance.size
  local range = buffer(offset, length)
  local value = cboe_bxeequities_auctionfeed_asciipitch_v1_4.outside_tolerance.parse(range)
  local display = cboe_bxeequities_auctionfeed_asciipitch_v1_4.outside_tolerance.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.outside_tolerance, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Type: Code identifying this packet type

cboe_bxeequities_auctionfeed_asciipitch_v1_4.packet_type = {}

-- Size: Packet Type
cboe_bxeequities_auctionfeed_asciipitch_v1_4.packet_type.size = 1

-- Parse: Packet Type
cboe_bxeequities_auctionfeed_asciipitch_v1_4.packet_type.parse = TvbRange.string

-- Display: Packet Type
cboe_bxeequities_auctionfeed_asciipitch_v1_4.packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["A"] = "Packet Type: Login Accepted Packet (A)",
  ["J"] = "Packet Type: Login Rejected Packet (J)",
  ["S"] = "Packet Type: Sequenced Data Packet (S)",
  ["H"] = "Packet Type: Server Heartbeat Packet (H)",
  ["L"] = "Packet Type: Login Request Packet (L)",
  ["U"] = "Packet Type: Unsequenced Data Packet (U)",
  ["R"] = "Packet Type: Client Heartbeat Packet (R)",
  ["O"] = "Packet Type: Logout Request Packet (O)",
}

cboe_bxeequities_auctionfeed_asciipitch_v1_4.packet_type.display = function(value)
  return cboe_bxeequities_auctionfeed_asciipitch_v1_4.packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Packet Type
cboe_bxeequities_auctionfeed_asciipitch_v1_4.packet_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_bxeequities_auctionfeed_asciipitch_v1_4.packet_type.size
  local range = buffer(offset, length)
  local value = cboe_bxeequities_auctionfeed_asciipitch_v1_4.packet_type.parse(range)
  local display = cboe_bxeequities_auctionfeed_asciipitch_v1_4.packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: Login password

cboe_bxeequities_auctionfeed_asciipitch_v1_4.password = {}

-- Size: Password
cboe_bxeequities_auctionfeed_asciipitch_v1_4.password.size = 10

-- Display: Password
cboe_bxeequities_auctionfeed_asciipitch_v1_4.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
cboe_bxeequities_auctionfeed_asciipitch_v1_4.password.dissect = function(buffer, offset, packet, parent)
  local length = cboe_bxeequities_auctionfeed_asciipitch_v1_4.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_bxeequities_auctionfeed_asciipitch_v1_4.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Auction price.

cboe_bxeequities_auctionfeed_asciipitch_v1_4.price = {}

-- Size: Price
cboe_bxeequities_auctionfeed_asciipitch_v1_4.price.size = 19

-- Display: Price
cboe_bxeequities_auctionfeed_asciipitch_v1_4.price.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, cboe_bxeequities_auctionfeed_asciipitch_v1_4.price.size):string(), 6)

  if text == nil then
    return "Price: "..tostring(value)
  end

  return "Price: "..text
end

-- Dissect: Price
cboe_bxeequities_auctionfeed_asciipitch_v1_4.price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_bxeequities_auctionfeed_asciipitch_v1_4.price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.price, range, value, "Price: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.price, range, value, "Price: Not Applicable")
    item:add_proto_expert_info(omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.experts.not_a_number, "Price is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/1000000

  local display = cboe_bxeequities_auctionfeed_asciipitch_v1_4.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Price: Reference price used in tie-breaker situations.

cboe_bxeequities_auctionfeed_asciipitch_v1_4.reference_price = {}

-- Size: Reference Price
cboe_bxeequities_auctionfeed_asciipitch_v1_4.reference_price.size = 19

-- Display: Reference Price
cboe_bxeequities_auctionfeed_asciipitch_v1_4.reference_price.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, cboe_bxeequities_auctionfeed_asciipitch_v1_4.reference_price.size):string(), 6)

  if text == nil then
    return "Reference Price: "..tostring(value)
  end

  return "Reference Price: "..text
end

-- Dissect: Reference Price
cboe_bxeequities_auctionfeed_asciipitch_v1_4.reference_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_bxeequities_auctionfeed_asciipitch_v1_4.reference_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.reference_price, range, value, "Reference Price: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.reference_price, range, value, "Reference Price: Not Applicable")
    item:add_proto_expert_info(omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.experts.not_a_number, "Reference Price is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/1000000

  local display = cboe_bxeequities_auctionfeed_asciipitch_v1_4.reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Reason Code: Login Reject Codes

cboe_bxeequities_auctionfeed_asciipitch_v1_4.reject_reason_code = {}

-- Size: Reject Reason Code
cboe_bxeequities_auctionfeed_asciipitch_v1_4.reject_reason_code.size = 1

-- Parse: Reject Reason Code
cboe_bxeequities_auctionfeed_asciipitch_v1_4.reject_reason_code.parse = TvbRange.string

-- Display: Reject Reason Code
cboe_bxeequities_auctionfeed_asciipitch_v1_4.reject_reason_code.display = function(value)
  return "Reject Reason Code: "..value
end

-- Dissect: Reject Reason Code
cboe_bxeequities_auctionfeed_asciipitch_v1_4.reject_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = cboe_bxeequities_auctionfeed_asciipitch_v1_4.reject_reason_code.size
  local range = buffer(offset, length)
  local value = cboe_bxeequities_auctionfeed_asciipitch_v1_4.reject_reason_code.parse(range)
  local display = cboe_bxeequities_auctionfeed_asciipitch_v1_4.reject_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.reject_reason_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Sequence Number: Specifies the next sequence number in ASCII the client wants to
-- receive upon connection, or 0 to start receiving the most recently generated message.

cboe_bxeequities_auctionfeed_asciipitch_v1_4.requested_sequence_number = {}

-- Size: Requested Sequence Number
cboe_bxeequities_auctionfeed_asciipitch_v1_4.requested_sequence_number.size = 10

-- Display: Requested Sequence Number
cboe_bxeequities_auctionfeed_asciipitch_v1_4.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
cboe_bxeequities_auctionfeed_asciipitch_v1_4.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = cboe_bxeequities_auctionfeed_asciipitch_v1_4.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = cboe_bxeequities_auctionfeed_asciipitch_v1_4.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Session: Specifies the session the client would like to log into, or all blanks to log
-- into the currently active session.

cboe_bxeequities_auctionfeed_asciipitch_v1_4.requested_session = {}

-- Size: Requested Session
cboe_bxeequities_auctionfeed_asciipitch_v1_4.requested_session.size = 10

-- Display: Requested Session
cboe_bxeequities_auctionfeed_asciipitch_v1_4.requested_session.display = function(value)
  return "Requested Session: "..value
end

-- Dissect: Requested Session
cboe_bxeequities_auctionfeed_asciipitch_v1_4.requested_session.dissect = function(buffer, offset, packet, parent)
  local length = cboe_bxeequities_auctionfeed_asciipitch_v1_4.requested_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = cboe_bxeequities_auctionfeed_asciipitch_v1_4.requested_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.requested_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: The sequence number in ASCII of the next Sequenced Message to be sent. Left
-- padded with spaces.

cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequence_number = {}

-- Size: Sequence Number
cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequence_number.size = 10

-- Display: Sequence Number
cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequence_number.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequenced Message Type: Single ASCII character identifying the sequenced message type

cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequenced_message_type = {}

-- Size: Sequenced Message Type
cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequenced_message_type.size = 1

-- Parse: Sequenced Message Type
cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequenced_message_type.parse = TvbRange.string

-- Display: Sequenced Message Type
cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequenced_message_type.labels = {
  ["l"] = "Sequenced Message Type: Auction Update Message (l)",
  ["j"] = "Sequenced Message Type: Auction Summary Message (j)",
}

cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequenced_message_type.display = function(value)
  return cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequenced_message_type.labels[value] or "Sequenced Message Type: Unknown("..value..")"
end

-- Dissect: Sequenced Message Type
cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequenced_message_type.size
  local range = buffer(offset, length)
  local value = cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequenced_message_type.parse(range)
  local display = cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.sequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session: The session ID of the session that is now logged into. Left padded with spaces.

cboe_bxeequities_auctionfeed_asciipitch_v1_4.session = {}

-- Size: Session
cboe_bxeequities_auctionfeed_asciipitch_v1_4.session.size = 10

-- Display: Session
cboe_bxeequities_auctionfeed_asciipitch_v1_4.session.display = function(value)
  return "Session: "..value
end

-- Dissect: Session
cboe_bxeequities_auctionfeed_asciipitch_v1_4.session.dissect = function(buffer, offset, packet, parent)
  local length = cboe_bxeequities_auctionfeed_asciipitch_v1_4.session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = cboe_bxeequities_auctionfeed_asciipitch_v1_4.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Shares: Cumulative number of shares executed during the auction.

cboe_bxeequities_auctionfeed_asciipitch_v1_4.shares = {}

-- Size: Shares
cboe_bxeequities_auctionfeed_asciipitch_v1_4.shares.size = 10

-- Display: Shares
cboe_bxeequities_auctionfeed_asciipitch_v1_4.shares.display = function(value)
  return "Shares: "..value
end

-- Dissect: Shares
cboe_bxeequities_auctionfeed_asciipitch_v1_4.shares.dissect = function(buffer, offset, packet, parent)
  local length = cboe_bxeequities_auctionfeed_asciipitch_v1_4.shares.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.shares, range, value, "Shares: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.shares, range, value, "Shares: Not Applicable")
    item:add_proto_expert_info(omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.experts.not_a_number, "Shares is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = cboe_bxeequities_auctionfeed_asciipitch_v1_4.shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Soup Lf: Terminating line feed character

cboe_bxeequities_auctionfeed_asciipitch_v1_4.soup_lf = {}

-- Size: Soup Lf
cboe_bxeequities_auctionfeed_asciipitch_v1_4.soup_lf.size = 1

-- Parse: Soup Lf
cboe_bxeequities_auctionfeed_asciipitch_v1_4.soup_lf.parse = TvbRange.uint

-- Display: Soup Lf
cboe_bxeequities_auctionfeed_asciipitch_v1_4.soup_lf.display = function(value)
  if value == 10 then
    return "Soup Lf: Line Feed (10)"
  end

  return "Soup Lf: Unknown("..value..")"
end

-- Dissect: Soup Lf
cboe_bxeequities_auctionfeed_asciipitch_v1_4.soup_lf.dissect = function(buffer, offset, packet, parent)
  local length = cboe_bxeequities_auctionfeed_asciipitch_v1_4.soup_lf.size
  local range = buffer(offset, length)
  local value = cboe_bxeequities_auctionfeed_asciipitch_v1_4.soup_lf.parse(range)
  local display = cboe_bxeequities_auctionfeed_asciipitch_v1_4.soup_lf.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.soup_lf, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Symbol right padded with spaces.

cboe_bxeequities_auctionfeed_asciipitch_v1_4.symbol = {}

-- Size: Symbol
cboe_bxeequities_auctionfeed_asciipitch_v1_4.symbol.size = 8

-- Display: Symbol
cboe_bxeequities_auctionfeed_asciipitch_v1_4.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
cboe_bxeequities_auctionfeed_asciipitch_v1_4.symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_bxeequities_auctionfeed_asciipitch_v1_4.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_bxeequities_auctionfeed_asciipitch_v1_4.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Text: Free form human readable text

cboe_bxeequities_auctionfeed_asciipitch_v1_4.text = {}

-- Size: Text
cboe_bxeequities_auctionfeed_asciipitch_v1_4.text.size = 1

-- Parse: Text
cboe_bxeequities_auctionfeed_asciipitch_v1_4.text.parse = TvbRange.string

-- Display: Text
cboe_bxeequities_auctionfeed_asciipitch_v1_4.text.display = function(value)
  return "Text: "..value
end

-- Dissect: Text
cboe_bxeequities_auctionfeed_asciipitch_v1_4.text.dissect = function(buffer, offset, packet, parent)
  local length = cboe_bxeequities_auctionfeed_asciipitch_v1_4.text.size
  local range = buffer(offset, length)
  local value = cboe_bxeequities_auctionfeed_asciipitch_v1_4.text.parse(range)
  local display = cboe_bxeequities_auctionfeed_asciipitch_v1_4.text.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.text, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Milliseconds past midnight London time, ASCII numeric, left-padded

cboe_bxeequities_auctionfeed_asciipitch_v1_4.timestamp = {}

-- Size: Timestamp
cboe_bxeequities_auctionfeed_asciipitch_v1_4.timestamp.size = 8

-- Display: Timestamp
cboe_bxeequities_auctionfeed_asciipitch_v1_4.timestamp.display = function(value, buffer, offset, packet, parent)
  -- A field wide enough for a 64 bit ftype reads as a UInt64 object, a narrow one as a number
  local count = type(value) == "number" and value or tonumber(tostring(value))

  -- Digits no reader could make a number of
  if count == nil then
    return "Timestamp: "..tostring(value)
  end

  if cboe_bxeequities_auctionfeed_asciipitch_v1_4.timestamp_format == 0 then
    return "Timestamp: "..value
  end

  -- Parse milliseconds since midnight
  local seconds = math.floor(count / 1000)
  local milliseconds = count % 1000

  -- Full datetime mode (the day the frame that carried it settled on)
  if cboe_bxeequities_auctionfeed_asciipitch_v1_4.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if cboe_bxeequities_auctionfeed_asciipitch_v1_4.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Timestamp: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%03d", milliseconds).." Europe/London"
      end

      local format = cboe_bxeequities_auctionfeed_asciipitch_v1_4.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%03d", milliseconds)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%03d", milliseconds)
end

-- Dissect: Timestamp
cboe_bxeequities_auctionfeed_asciipitch_v1_4.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = cboe_bxeequities_auctionfeed_asciipitch_v1_4.timestamp.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.timestamp, range, value, "Timestamp: Not Applicable")
    item:add_proto_expert_info(omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.experts.not_a_number, "Timestamp is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = cboe_bxeequities_auctionfeed_asciipitch_v1_4.timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.timestamp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unsequenced Message: Raw unsequenced message bytes

cboe_bxeequities_auctionfeed_asciipitch_v1_4.unsequenced_message = {}

-- Display: Unsequenced Message
cboe_bxeequities_auctionfeed_asciipitch_v1_4.unsequenced_message.display = function(value)
  return "Unsequenced Message: "..value
end

-- Dissect runtime sized field: Unsequenced Message
cboe_bxeequities_auctionfeed_asciipitch_v1_4.unsequenced_message.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = cboe_bxeequities_auctionfeed_asciipitch_v1_4.unsequenced_message.display(value, packet, parent, size)

  tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.unsequenced_message, range, range:raw(), display)

  return offset + size, value
end

-- ***********************************************************************
-- Username: Session username

cboe_bxeequities_auctionfeed_asciipitch_v1_4.username = {}

-- Size: Username
cboe_bxeequities_auctionfeed_asciipitch_v1_4.username.size = 6

-- Display: Username
cboe_bxeequities_auctionfeed_asciipitch_v1_4.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
cboe_bxeequities_auctionfeed_asciipitch_v1_4.username.dissect = function(buffer, offset, packet, parent)
  local length = cboe_bxeequities_auctionfeed_asciipitch_v1_4.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_bxeequities_auctionfeed_asciipitch_v1_4.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.username, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Cboe BxeEquities AuctionFeed AsciiPitch 1.4
-----------------------------------------------------------------------

-- ***********************************************************************
-- Unsequenced Data Packet: The Unsequenced Data Packets act as an envelope to carry the actual data
-- messages that are transferred from the client to the server. These messages are not sequenced and
-- may be lost in the event of a socket failure.

cboe_bxeequities_auctionfeed_asciipitch_v1_4.unsequenced_data_packet = {}

-- Calculate size of: Unsequenced Data Packet
cboe_bxeequities_auctionfeed_asciipitch_v1_4.unsequenced_data_packet.size = function(buffer, offset)
  local index = 0

  -- Remaining size of: Unsequenced Message
  index = index + ((buffer:len() - (offset + index)) - 1)

  return index
end

-- Display: Unsequenced Data Packet
cboe_bxeequities_auctionfeed_asciipitch_v1_4.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
cboe_bxeequities_auctionfeed_asciipitch_v1_4.unsequenced_data_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Runtime Size Of: Unsequenced Message
  local size_of_unsequenced_message = buffer:len() - index - 1

  -- Unsequenced Message: 0 Byte
  index, unsequenced_message = cboe_bxeequities_auctionfeed_asciipitch_v1_4.unsequenced_message.dissect(buffer, index, packet, parent, size_of_unsequenced_message)

  return index
end

-- Dissect: Unsequenced Data Packet
cboe_bxeequities_auctionfeed_asciipitch_v1_4.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.unsequenced_data_packet, buffer(offset, 0))
    local index = cboe_bxeequities_auctionfeed_asciipitch_v1_4.unsequenced_data_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_bxeequities_auctionfeed_asciipitch_v1_4.unsequenced_data_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_bxeequities_auctionfeed_asciipitch_v1_4.unsequenced_data_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Request Packet: The Soup 2.0 client must send a Login Request Packet immediately upon
-- establishing a new TCP/IP socket connection to the server.

cboe_bxeequities_auctionfeed_asciipitch_v1_4.login_request_packet = {}

-- Size: Login Request Packet
cboe_bxeequities_auctionfeed_asciipitch_v1_4.login_request_packet.size =
  cboe_bxeequities_auctionfeed_asciipitch_v1_4.username.size + 
  cboe_bxeequities_auctionfeed_asciipitch_v1_4.password.size + 
  cboe_bxeequities_auctionfeed_asciipitch_v1_4.requested_session.size + 
  cboe_bxeequities_auctionfeed_asciipitch_v1_4.requested_sequence_number.size

-- Display: Login Request Packet
cboe_bxeequities_auctionfeed_asciipitch_v1_4.login_request_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Packet
cboe_bxeequities_auctionfeed_asciipitch_v1_4.login_request_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: 6 Byte Ascii String
  index, username = cboe_bxeequities_auctionfeed_asciipitch_v1_4.username.dissect(buffer, index, packet, parent)

  -- Password: 10 Byte Ascii String
  index, password = cboe_bxeequities_auctionfeed_asciipitch_v1_4.password.dissect(buffer, index, packet, parent)

  -- Requested Session: 10 Byte Ascii String
  index, requested_session = cboe_bxeequities_auctionfeed_asciipitch_v1_4.requested_session.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 10 Byte Ascii String
  index, requested_sequence_number = cboe_bxeequities_auctionfeed_asciipitch_v1_4.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Packet
cboe_bxeequities_auctionfeed_asciipitch_v1_4.login_request_packet.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.login_request_packet, buffer(offset, 0))
    local index = cboe_bxeequities_auctionfeed_asciipitch_v1_4.login_request_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_bxeequities_auctionfeed_asciipitch_v1_4.login_request_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_bxeequities_auctionfeed_asciipitch_v1_4.login_request_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Summary Message: Disseminates the results of an auction in a Cboe auction-eligible
-- security.

cboe_bxeequities_auctionfeed_asciipitch_v1_4.auction_summary_message = {}

-- Size: Auction Summary Message
cboe_bxeequities_auctionfeed_asciipitch_v1_4.auction_summary_message.size =
  cboe_bxeequities_auctionfeed_asciipitch_v1_4.symbol.size + 
  cboe_bxeequities_auctionfeed_asciipitch_v1_4.auction_type.size + 
  cboe_bxeequities_auctionfeed_asciipitch_v1_4.price.size + 
  cboe_bxeequities_auctionfeed_asciipitch_v1_4.shares.size

-- Display: Auction Summary Message
cboe_bxeequities_auctionfeed_asciipitch_v1_4.auction_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Summary Message
cboe_bxeequities_auctionfeed_asciipitch_v1_4.auction_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol: Alphanumeric
  index, symbol = cboe_bxeequities_auctionfeed_asciipitch_v1_4.symbol.dissect(buffer, index, packet, parent)

  -- Auction Type: Alpha
  index, auction_type = cboe_bxeequities_auctionfeed_asciipitch_v1_4.auction_type.dissect(buffer, index, packet, parent)

  -- Price: Long Price
  index, price = cboe_bxeequities_auctionfeed_asciipitch_v1_4.price.dissect(buffer, index, packet, parent)

  -- Shares: Numeric
  index, shares = cboe_bxeequities_auctionfeed_asciipitch_v1_4.shares.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Summary Message
cboe_bxeequities_auctionfeed_asciipitch_v1_4.auction_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.auction_summary_message, buffer(offset, 0))
    local index = cboe_bxeequities_auctionfeed_asciipitch_v1_4.auction_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_bxeequities_auctionfeed_asciipitch_v1_4.auction_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_bxeequities_auctionfeed_asciipitch_v1_4.auction_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Update Message: Disseminates indicative price and size information during auctions for
-- Cboe auction-eligible securities.

cboe_bxeequities_auctionfeed_asciipitch_v1_4.auction_update_message = {}

-- Size: Auction Update Message
cboe_bxeequities_auctionfeed_asciipitch_v1_4.auction_update_message.size =
  cboe_bxeequities_auctionfeed_asciipitch_v1_4.symbol.size + 
  cboe_bxeequities_auctionfeed_asciipitch_v1_4.auction_type.size + 
  cboe_bxeequities_auctionfeed_asciipitch_v1_4.reference_price.size + 
  cboe_bxeequities_auctionfeed_asciipitch_v1_4.indicative_price.size + 
  cboe_bxeequities_auctionfeed_asciipitch_v1_4.indicative_shares.size + 
  cboe_bxeequities_auctionfeed_asciipitch_v1_4.outside_tolerance.size + 
  cboe_bxeequities_auctionfeed_asciipitch_v1_4.includes_primary.size

-- Display: Auction Update Message
cboe_bxeequities_auctionfeed_asciipitch_v1_4.auction_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Update Message
cboe_bxeequities_auctionfeed_asciipitch_v1_4.auction_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol: Alphanumeric
  index, symbol = cboe_bxeequities_auctionfeed_asciipitch_v1_4.symbol.dissect(buffer, index, packet, parent)

  -- Auction Type: Alpha
  index, auction_type = cboe_bxeequities_auctionfeed_asciipitch_v1_4.auction_type.dissect(buffer, index, packet, parent)

  -- Reference Price: Long Price
  index, reference_price = cboe_bxeequities_auctionfeed_asciipitch_v1_4.reference_price.dissect(buffer, index, packet, parent)

  -- Indicative Price: Long Price
  index, indicative_price = cboe_bxeequities_auctionfeed_asciipitch_v1_4.indicative_price.dissect(buffer, index, packet, parent)

  -- Indicative Shares: Numeric
  index, indicative_shares = cboe_bxeequities_auctionfeed_asciipitch_v1_4.indicative_shares.dissect(buffer, index, packet, parent)

  -- Outside Tolerance: Alphanumeric
  index, outside_tolerance = cboe_bxeequities_auctionfeed_asciipitch_v1_4.outside_tolerance.dissect(buffer, index, packet, parent)

  -- Includes Primary: Alphanumeric
  index, includes_primary = cboe_bxeequities_auctionfeed_asciipitch_v1_4.includes_primary.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Update Message
cboe_bxeequities_auctionfeed_asciipitch_v1_4.auction_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.auction_update_message, buffer(offset, 0))
    local index = cboe_bxeequities_auctionfeed_asciipitch_v1_4.auction_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_bxeequities_auctionfeed_asciipitch_v1_4.auction_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_bxeequities_auctionfeed_asciipitch_v1_4.auction_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequenced Message: Branch

cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequenced_message = {}

-- Dispatch: Sequenced Message
cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequenced_message.dispatch = {
  ["l"] = cboe_bxeequities_auctionfeed_asciipitch_v1_4.auction_update_message.dissect,
  ["j"] = cboe_bxeequities_auctionfeed_asciipitch_v1_4.auction_summary_message.dissect,
}

-- Dissect: Sequenced Message
cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequenced_message.dissect = function(buffer, offset, packet, parent, sequenced_message_type)
  local dissect = cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequenced_message.dispatch[sequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Sequenced Message Header: Cboe Europe ASCII Soup sequenced message header

cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequenced_message_header = {}

-- Size: Sequenced Message Header
cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequenced_message_header.size =
  cboe_bxeequities_auctionfeed_asciipitch_v1_4.timestamp.size + 
  cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequenced_message_type.size

-- Display: Sequenced Message Header
cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequenced_message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Message Header
cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequenced_message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: 8 Byte Ascii String
  index, timestamp = cboe_bxeequities_auctionfeed_asciipitch_v1_4.timestamp.dissect(buffer, index, packet, parent)

  -- Sequenced Message Type: 1 Byte Ascii String Enum with 2 values
  index, sequenced_message_type = cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequenced_message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequenced Message Header
cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequenced_message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.sequenced_message_header, buffer(offset, 0))
    local index = cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequenced_message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequenced_message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequenced_message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequenced Data Packet: The Sequenced Data Packets act as an envelope to carry the actual
-- sequenced data messages that are transferred from the server to the client. Each Sequenced Data
-- Packet carries one message from the higher-lever protocol.

cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequenced_data_packet = {}

-- Calculate size of: Sequenced Data Packet
cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequenced_data_packet.size = function(buffer, offset)
  local index = 0

  index = index + cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequenced_message_header.size

  -- Calculate runtime size of Sequenced Message field
  local sequenced_message_offset = offset + index
  local sequenced_message_type = buffer(sequenced_message_offset - 1, 1):string()
  index = index + cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequenced_message.size(buffer, sequenced_message_offset, sequenced_message_type)

  return index
end

-- Display: Sequenced Data Packet
cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequenced_data_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequenced Message Header: Struct of 2 fields
  index, sequenced_message_header = cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequenced_message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Sequenced Message Type
  local sequenced_message_type = buffer(index - 1, 1):string()

  -- Sequenced Message: Runtime Type with 2 branches
  index = cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequenced_message.dissect(buffer, index, packet, parent, sequenced_message_type)

  return index
end

-- Dissect: Sequenced Data Packet
cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequenced_data_packet.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.sequenced_data_packet, buffer(offset, 0))
    local index = cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequenced_data_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequenced_data_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequenced_data_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Rejected Packet: The Soup 2.0 server sends this packet in response to an invalid Login
-- Request Packet from the client.

cboe_bxeequities_auctionfeed_asciipitch_v1_4.login_rejected_packet = {}

-- Size: Login Rejected Packet
cboe_bxeequities_auctionfeed_asciipitch_v1_4.login_rejected_packet.size =
  cboe_bxeequities_auctionfeed_asciipitch_v1_4.reject_reason_code.size

-- Display: Login Rejected Packet
cboe_bxeequities_auctionfeed_asciipitch_v1_4.login_rejected_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Rejected Packet
cboe_bxeequities_auctionfeed_asciipitch_v1_4.login_rejected_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reject Reason Code: 1 Byte Ascii String
  index, reject_reason_code = cboe_bxeequities_auctionfeed_asciipitch_v1_4.reject_reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Rejected Packet
cboe_bxeequities_auctionfeed_asciipitch_v1_4.login_rejected_packet.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.login_rejected_packet, buffer(offset, 0))
    local index = cboe_bxeequities_auctionfeed_asciipitch_v1_4.login_rejected_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_bxeequities_auctionfeed_asciipitch_v1_4.login_rejected_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_bxeequities_auctionfeed_asciipitch_v1_4.login_rejected_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Accepted Packet: The Soup 2.0 server sends a Login Accepted Packet in response to receiving
-- a valid Login Request from the client.

cboe_bxeequities_auctionfeed_asciipitch_v1_4.login_accepted_packet = {}

-- Size: Login Accepted Packet
cboe_bxeequities_auctionfeed_asciipitch_v1_4.login_accepted_packet.size =
  cboe_bxeequities_auctionfeed_asciipitch_v1_4.session.size + 
  cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequence_number.size

-- Display: Login Accepted Packet
cboe_bxeequities_auctionfeed_asciipitch_v1_4.login_accepted_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Accepted Packet
cboe_bxeequities_auctionfeed_asciipitch_v1_4.login_accepted_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session: 10 Byte Ascii String
  index, session = cboe_bxeequities_auctionfeed_asciipitch_v1_4.session.dissect(buffer, index, packet, parent)

  -- Sequence Number: 10 Byte Ascii String
  index, sequence_number = cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Accepted Packet
cboe_bxeequities_auctionfeed_asciipitch_v1_4.login_accepted_packet.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.login_accepted_packet, buffer(offset, 0))
    local index = cboe_bxeequities_auctionfeed_asciipitch_v1_4.login_accepted_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_bxeequities_auctionfeed_asciipitch_v1_4.login_accepted_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_bxeequities_auctionfeed_asciipitch_v1_4.login_accepted_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Debug Packet: Debug packets are intended to provide human readable text that may aid in debugging
-- problems.

cboe_bxeequities_auctionfeed_asciipitch_v1_4.debug_packet = {}

-- Size: Debug Packet
cboe_bxeequities_auctionfeed_asciipitch_v1_4.debug_packet.size =
  cboe_bxeequities_auctionfeed_asciipitch_v1_4.text.size

-- Display: Debug Packet
cboe_bxeequities_auctionfeed_asciipitch_v1_4.debug_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Debug Packet
cboe_bxeequities_auctionfeed_asciipitch_v1_4.debug_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Text: 1 Byte Ascii String
  index, text = cboe_bxeequities_auctionfeed_asciipitch_v1_4.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Debug Packet
cboe_bxeequities_auctionfeed_asciipitch_v1_4.debug_packet.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.debug_packet, buffer(offset, 0))
    local index = cboe_bxeequities_auctionfeed_asciipitch_v1_4.debug_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_bxeequities_auctionfeed_asciipitch_v1_4.debug_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_bxeequities_auctionfeed_asciipitch_v1_4.debug_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

cboe_bxeequities_auctionfeed_asciipitch_v1_4.payload = {}

-- Dispatch: Payload
cboe_bxeequities_auctionfeed_asciipitch_v1_4.payload.dispatch = {
  ["+"] = cboe_bxeequities_auctionfeed_asciipitch_v1_4.debug_packet.dissect,
  ["A"] = cboe_bxeequities_auctionfeed_asciipitch_v1_4.login_accepted_packet.dissect,
  ["J"] = cboe_bxeequities_auctionfeed_asciipitch_v1_4.login_rejected_packet.dissect,
  ["S"] = cboe_bxeequities_auctionfeed_asciipitch_v1_4.sequenced_data_packet.dissect,
  ["L"] = cboe_bxeequities_auctionfeed_asciipitch_v1_4.login_request_packet.dissect,
  ["U"] = cboe_bxeequities_auctionfeed_asciipitch_v1_4.unsequenced_data_packet.dissect,
}

-- Dissect: Payload
cboe_bxeequities_auctionfeed_asciipitch_v1_4.payload.dissect = function(buffer, offset, packet, parent, packet_type)
  local dissect = cboe_bxeequities_auctionfeed_asciipitch_v1_4.payload.dispatch[packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Frame: Soup 2.0 Lf terminated record

cboe_bxeequities_auctionfeed_asciipitch_v1_4.frame = {}

-- Display: Frame
cboe_bxeequities_auctionfeed_asciipitch_v1_4.frame.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Frame
cboe_bxeequities_auctionfeed_asciipitch_v1_4.frame.fields = function(buffer, offset, packet, parent, size_of_frame)
  local index = offset

  -- Packet Type: 1 Byte Ascii String Enum with 9 values
  index, packet_type = cboe_bxeequities_auctionfeed_asciipitch_v1_4.packet_type.dissect(buffer, index, packet, parent)

  -- Payload: Runtime Type with 6 branches
  index = cboe_bxeequities_auctionfeed_asciipitch_v1_4.payload.dissect(buffer, index, packet, parent, packet_type)

  -- Soup Lf: 1 Byte Unsigned Fixed Width Integer Static
  index, soup_lf = cboe_bxeequities_auctionfeed_asciipitch_v1_4.soup_lf.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Frame
cboe_bxeequities_auctionfeed_asciipitch_v1_4.frame.dissect = function(buffer, offset, packet, parent, size_of_frame)
  local index = offset + size_of_frame

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.fields.frame, buffer(offset, 0))
    local decoded, failure = pcall(cboe_bxeequities_auctionfeed_asciipitch_v1_4.frame.fields, bounded, offset, packet, parent, size_of_frame)
    if not decoded then
      undecoded(failure, parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.experts.undecoded, "Frame does not decode within its "..size_of_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Frame reads "..(failure - offset).." of its "..size_of_frame.." bytes")
    end
    tree.set_len(parent, size_of_frame)
    local display = cboe_bxeequities_auctionfeed_asciipitch_v1_4.frame.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(cboe_bxeequities_auctionfeed_asciipitch_v1_4.frame.fields, bounded, offset, packet, parent, size_of_frame)
    if not decoded then
      undecoded(failure, parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.experts.undecoded, "Frame does not decode within its "..size_of_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Frame reads "..(failure - offset).." of its "..size_of_frame.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Frame
local frame_bytes_remaining = function(buffer, index, available)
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
-- Packet: Soup 2.0 Packet

cboe_bxeequities_auctionfeed_asciipitch_v1_4.packet = {}

-- Verify required size of Tcp packet
cboe_bxeequities_auctionfeed_asciipitch_v1_4.packet.requiredsize = function(buffer)
  return buffer:len() >= cboe_bxeequities_auctionfeed_asciipitch_v1_4.packet_type.size
end

-- Dissect Packet
cboe_bxeequities_auctionfeed_asciipitch_v1_4.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Frame
  local end_of_payload = buffer:len()

  -- Frame: Struct of 3 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_frame = frame_bytes_remaining(buffer, index, end_of_payload)

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_frame):tvb()
      index = cboe_bxeequities_auctionfeed_asciipitch_v1_4.frame.dissect(frame, index, packet, parent, size_of_frame)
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
function omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.init()
end

-- Dissector for Cboe BxeEquities AuctionFeed AsciiPitch 1.4
function omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4, buffer(), omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.description, "("..buffer:len().." Bytes)")
  return cboe_bxeequities_auctionfeed_asciipitch_v1_4.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Cboe BxeEquities AuctionFeed AsciiPitch 1.4 (Tcp)
local function omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cboe_bxeequities_auctionfeed_asciipitch_v1_4.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4
  omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Cboe BxeEquities AuctionFeed AsciiPitch 1.4
omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4:register_heuristic("tcp", omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4_tcp_heuristic)

-- Register Cboe BxeEquities AuctionFeed AsciiPitch 1.4 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_cboe_bxeequities_auctionfeed_asciipitch_v1_4)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Chicago Board Options Exchange
--   Version: 1.4
--   Since: 1.0
--   Date: Thursday, February 6, 2025
--   Specification: BATS_Europe_Auction_Feed_Specification.pdf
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
