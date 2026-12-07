-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- 24X 24XEquities MemoirTopOfBook Sbe 1.3 Protocol
local omi_n24x_24xequities_memoirtopofbook_sbe_v1_3 = Proto("Omi.24X.24XEquities.MemoirTopOfBook.Sbe.v1.3", "24X 24XEquities MemoirTopOfBook Sbe 1.3")

-- Protocol table
local n24x_24xequities_memoirtopofbook_sbe_v1_3 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- 24X 24XEquities MemoirTopOfBook Sbe 1.3 Fields
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.as_of_sequence_number = ProtoField.new("As Of Sequence Number", "24x.24xequities.memoirtopofbook.sbe.v1.3.asofsequencenumber", ftypes.UINT64, nil, nil, nil, "AsOfSequenceNumber")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.bid_price = ProtoField.new("Bid Price", "24x.24xequities.memoirtopofbook.sbe.v1.3.bidprice", ftypes.DOUBLE, nil, nil, nil, "BidPrice")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.bid_price_short = ProtoField.new("Bid Price Short", "24x.24xequities.memoirtopofbook.sbe.v1.3.bidpriceshort", ftypes.DOUBLE, nil, nil, nil, "BidPrice")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.bid_size = ProtoField.new("Bid Size", "24x.24xequities.memoirtopofbook.sbe.v1.3.bidsize", ftypes.UINT32, nil, nil, nil, "BidSize")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.bid_size_short = ProtoField.new("Bid Size Short", "24x.24xequities.memoirtopofbook.sbe.v1.3.bidsizeshort", ftypes.UINT16, nil, nil, nil, "BidSize")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.block_length = ProtoField.new("Block Length", "24x.24xequities.memoirtopofbook.sbe.v1.3.blocklength", ftypes.UINT16, nil, nil, nil, "Memx Udp Message Type")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.header_length = ProtoField.new("Header Length", "24x.24xequities.memoirtopofbook.sbe.v1.3.headerlength", ftypes.UINT8, nil, nil, nil, "Total bytes in this header")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.is_test_symbol = ProtoField.new("Is Test Symbol", "24x.24xequities.memoirtopofbook.sbe.v1.3.istestsymbol", ftypes.UINT8, nil, nil, nil, "IsTestSymbol")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.message = ProtoField.new("Message", "24x.24xequities.memoirtopofbook.sbe.v1.3.message", ftypes.STRING, nil, nil, nil, "Memx Udp Message")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.message_count = ProtoField.new("Message Count", "24x.24xequities.memoirtopofbook.sbe.v1.3.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages in this packet")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.message_length = ProtoField.new("Message Length", "24x.24xequities.memoirtopofbook.sbe.v1.3.messagelength", ftypes.UINT16, nil, nil, nil, "Number of bytes in the following message")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.message_type = ProtoField.new("Message Type", "24x.24xequities.memoirtopofbook.sbe.v1.3.messagetype", ftypes.UINT8, nil, nil, nil, "Memx Udp Message Type")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.mpv = ProtoField.new("Mpv", "24x.24xequities.memoirtopofbook.sbe.v1.3.mpv", ftypes.DOUBLE)
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.offer_price = ProtoField.new("Offer Price", "24x.24xequities.memoirtopofbook.sbe.v1.3.offerprice", ftypes.DOUBLE, nil, nil, nil, "OfferPrice")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.offer_price_short = ProtoField.new("Offer Price Short", "24x.24xequities.memoirtopofbook.sbe.v1.3.offerpriceshort", ftypes.DOUBLE, nil, nil, nil, "OfferPrice")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.offer_size = ProtoField.new("Offer Size", "24x.24xequities.memoirtopofbook.sbe.v1.3.offersize", ftypes.UINT32, nil, nil, nil, "OfferSize")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.offer_size_short = ProtoField.new("Offer Size Short", "24x.24xequities.memoirtopofbook.sbe.v1.3.offersizeshort", ftypes.UINT16, nil, nil, nil, "OfferSize")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.round_lot = ProtoField.new("Round Lot", "24x.24xequities.memoirtopofbook.sbe.v1.3.roundlot", ftypes.UINT32, nil, nil, nil, "RoundLot")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.schema_id = ProtoField.new("Schema Id", "24x.24xequities.memoirtopofbook.sbe.v1.3.schemaid", ftypes.UINT8, nil, nil, nil, "The identifier of a message schema")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.security_id = ProtoField.new("Security Id", "24x.24xequities.memoirtopofbook.sbe.v1.3.securityid", ftypes.UINT16, nil, nil, nil, "SecurityID")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.security_trading_status = ProtoField.new("Security Trading Status", "24x.24xequities.memoirtopofbook.sbe.v1.3.securitytradingstatus", ftypes.STRING, nil, nil, nil, "SecurityTradingStatus")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.security_trading_status_reason = ProtoField.new("Security Trading Status Reason", "24x.24xequities.memoirtopofbook.sbe.v1.3.securitytradingstatusreason", ftypes.STRING, nil, nil, nil, "SecurityTradingStatusReason")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.sequence_number = ProtoField.new("Sequence Number", "24x.24xequities.memoirtopofbook.sbe.v1.3.sequencenumber", ftypes.UINT64)
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.sequenced_message = ProtoField.new("Sequenced Message", "24x.24xequities.memoirtopofbook.sbe.v1.3.sequencedmessage", ftypes.STRING, nil, nil, nil, "Memx Udp Sequenced Message")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.session_id = ProtoField.new("Session Id", "24x.24xequities.memoirtopofbook.sbe.v1.3.sessionid", ftypes.UINT64, nil, nil, nil, "session identifier")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.short_sale_restriction = ProtoField.new("Short Sale Restriction", "24x.24xequities.memoirtopofbook.sbe.v1.3.shortsalerestriction", ftypes.UINT8, nil, nil, nil, "ShortSaleRestriction")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.symbol = ProtoField.new("Symbol", "24x.24xequities.memoirtopofbook.sbe.v1.3.symbol", ftypes.STRING)
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.symbol_sfx = ProtoField.new("Symbol Sfx", "24x.24xequities.memoirtopofbook.sbe.v1.3.symbolsfx", ftypes.STRING, nil, nil, nil, "SymbolSfx")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.template_id = ProtoField.new("Template Id", "24x.24xequities.memoirtopofbook.sbe.v1.3.templateid", ftypes.UINT8, nil, nil, nil, "T8 Identifier of the message template")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.timestamp_utc = ProtoField.new("Timestamp", "24x.24xequities.memoirtopofbook.sbe.v1.3.timestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.timestamp = ProtoField.new("Timestamp", "24x.24xequities.memoirtopofbook.sbe.v1.3.timestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.trading_session = ProtoField.new("Trading Session", "24x.24xequities.memoirtopofbook.sbe.v1.3.tradingsession", ftypes.STRING, nil, nil, nil, "TradingSession")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.version = ProtoField.new("Version", "24x.24xequities.memoirtopofbook.sbe.v1.3.version", ftypes.UINT16, nil, nil, nil, "The version number of the message schema that was used to encode a message")

-- 24X 24XEquities MemoirTopOfBook Sbe 1.3 Framing
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.common_header = ProtoField.new("Common Header", "24x.24xequities.memoirtopofbook.sbe.v1.3.commonheader", ftypes.STRING, nil, nil, nil, "Memx Udp Common Header")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.packet = ProtoField.new("Packet", "24x.24xequities.memoirtopofbook.sbe.v1.3.packet", ftypes.STRING, nil, nil, nil, "Memx Udp Packet")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.sbe_header = ProtoField.new("Sbe Header", "24x.24xequities.memoirtopofbook.sbe.v1.3.sbeheader", ftypes.STRING)
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.sbe_message = ProtoField.new("Sbe Message", "24x.24xequities.memoirtopofbook.sbe.v1.3.sbemessage", ftypes.STRING)

-- 24X 24XEquities MemoirTopOfBook 1.3 Application Messages
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.best_bid_message = ProtoField.new("Best Bid Message", "24x.24xequities.memoirtopofbook.sbe.v1.3.bestbidmessage", ftypes.STRING, nil, nil, nil, "BestBidMessage")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.best_bid_offer_message = ProtoField.new("Best Bid Offer Message", "24x.24xequities.memoirtopofbook.sbe.v1.3.bestbidoffermessage", ftypes.STRING, nil, nil, nil, "BestBidOfferMessage")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.best_bid_short_message = ProtoField.new("Best Bid Short Message", "24x.24xequities.memoirtopofbook.sbe.v1.3.bestbidshortmessage", ftypes.STRING, nil, nil, nil, "BestBidShortMessage")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.best_offer_message = ProtoField.new("Best Offer Message", "24x.24xequities.memoirtopofbook.sbe.v1.3.bestoffermessage", ftypes.STRING, nil, nil, nil, "BestOfferMessage")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.best_offer_short_message = ProtoField.new("Best Offer Short Message", "24x.24xequities.memoirtopofbook.sbe.v1.3.bestoffershortmessage", ftypes.STRING, nil, nil, nil, "BestOfferShortMessage")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.clear_book_message = ProtoField.new("Clear Book Message", "24x.24xequities.memoirtopofbook.sbe.v1.3.clearbookmessage", ftypes.STRING, nil, nil, nil, "ClearBookMessage")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.instrument_directory_message = ProtoField.new("Instrument Directory Message", "24x.24xequities.memoirtopofbook.sbe.v1.3.instrumentdirectorymessage", ftypes.STRING, nil, nil, nil, "InstrumentDirectoryMessage")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.reg_sho_restriction_message = ProtoField.new("Reg Sho Restriction Message", "24x.24xequities.memoirtopofbook.sbe.v1.3.regshorestrictionmessage", ftypes.STRING, nil, nil, nil, "RegSHORestrictionMessage")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.security_trading_status_message = ProtoField.new("Security Trading Status Message", "24x.24xequities.memoirtopofbook.sbe.v1.3.securitytradingstatusmessage", ftypes.STRING, nil, nil, nil, "SecurityTradingStatusMessage")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.snapshot_complete_message = ProtoField.new("Snapshot Complete Message", "24x.24xequities.memoirtopofbook.sbe.v1.3.snapshotcompletemessage", ftypes.STRING, nil, nil, nil, "SnapshotCompleteMessage")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.trading_session_status_message = ProtoField.new("Trading Session Status Message", "24x.24xequities.memoirtopofbook.sbe.v1.3.tradingsessionstatusmessage", ftypes.STRING, nil, nil, nil, "TradingSessionStatusMessage")

-- 24X 24XEquities MemoirTopOfBook 1.3 Session Messages
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.heartbeat = ProtoField.new("Heartbeat", "24x.24xequities.memoirtopofbook.sbe.v1.3.heartbeat", ftypes.BYTES, nil, nil, nil, "Memx Udp heartbeat: the session is alive and no sequenced message follows the header")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.session_shutdown = ProtoField.new("Session Shutdown", "24x.24xequities.memoirtopofbook.sbe.v1.3.sessionshutdown", ftypes.BYTES, nil, nil, nil, "Memx Udp session shutdown: no further sequenced message will be sent for this session id")

-- 24X 24XEquities MemoirTopOfBook Sbe 1.3 Generated Fields
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.message_index = ProtoField.new("Message Index", "24x.24xequities.memoirtopofbook.sbe.v1.3.messageindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.experts.undecoded = ProtoExpert.new("24x.24xequities.memoirtopofbook.sbe.v1.3.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.experts.trailing_bytes = ProtoExpert.new("24x.24xequities.memoirtopofbook.sbe.v1.3.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)

-----------------------------------------------------------------------
-- 24X 24XEquities MemoirTopOfBook Sbe 1.3 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
n24x_24xequities_memoirtopofbook_sbe_v1_3.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- 24X 24XEquities MemoirTopOfBook Sbe 1.3 Element Dissection Options
show.application_messages = true
show.headers = true
show.structs = true
show.indexes = true

-- Register 24X 24XEquities MemoirTopOfBook Sbe 1.3 Show Options
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.prefs.show_application_messages then
    show.application_messages = omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.prefs.show_application_messages
  end
  if show.headers ~= omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.prefs.show_headers then
    show.headers = omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.prefs.show_headers
  end
  if show.structs ~= omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.prefs.show_structs then
    show.structs = omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.prefs.show_structs
  end
  if show.indexes ~= omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.prefs.show_indexes then
    show.indexes = omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.prefs.show_indexes
  end
  if n24x_24xequities_memoirtopofbook_sbe_v1_3.timestamp_format ~= omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.prefs.timestamp_format then
    n24x_24xequities_memoirtopofbook_sbe_v1_3.timestamp_format = omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.prefs.timestamp_format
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
-- 24X 24XEquities MemoirTopOfBook Sbe 1.3 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- As Of Sequence Number

n24x_24xequities_memoirtopofbook_sbe_v1_3.as_of_sequence_number = {}

-- Size: As Of Sequence Number
n24x_24xequities_memoirtopofbook_sbe_v1_3.as_of_sequence_number.size = 8

-- Parse: As Of Sequence Number
n24x_24xequities_memoirtopofbook_sbe_v1_3.as_of_sequence_number.parse = TvbRange.uint64

-- Display: As Of Sequence Number
n24x_24xequities_memoirtopofbook_sbe_v1_3.as_of_sequence_number.display = function(value)
  return "As Of Sequence Number: "..value
end

-- Dissect: As Of Sequence Number
n24x_24xequities_memoirtopofbook_sbe_v1_3.as_of_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = n24x_24xequities_memoirtopofbook_sbe_v1_3.as_of_sequence_number.size
  local range = buffer(offset, length)
  local value = n24x_24xequities_memoirtopofbook_sbe_v1_3.as_of_sequence_number.parse(range)
  local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.as_of_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.as_of_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price

n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_price = {}

-- Size: Bid Price
n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_price.size = 8

-- Parse: Bid Price
n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_price.parse = TvbRange.int64

-- Display: Bid Price
n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_price.display = function(value)
  return "Bid Price: "..value
end

-- Translate: Bid Price
n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Bid Price
n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_price.dissect = function(buffer, offset, packet, parent)
  local length = n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_price.size
  local range = buffer(offset, length)
  local raw = n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_price.parse(range)
  local value = n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_price.translate(raw)
  local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price Short: BidPrice

n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_price_short = {}

-- Size: Bid Price Short
n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_price_short.size = 2

-- Parse: Bid Price Short
n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_price_short.parse = TvbRange.int

-- Display: Bid Price Short
n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_price_short.display = function(value)
  return "Bid Price Short: "..value
end

-- Translate: Bid Price Short
n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Bid Price Short
n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_price_short.dissect = function(buffer, offset, packet, parent)
  local length = n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_price_short.size
  local range = buffer(offset, length)
  local raw = n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_price_short.parse(range)
  local value = n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_price_short.translate(raw)
  local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.bid_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size

n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_size = {}

-- Size: Bid Size
n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_size.size = 4

-- Parse: Bid Size
n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_size.parse = TvbRange.uint

-- Display: Bid Size
n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_size.display = function(value)
  return "Bid Size: "..value
end

-- Dissect: Bid Size
n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_size.dissect = function(buffer, offset, packet, parent)
  local length = n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_size.size
  local range = buffer(offset, length)
  local value = n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_size.parse(range)
  local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.bid_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size Short: BidSize

n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_size_short = {}

-- Size: Bid Size Short
n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_size_short.size = 2

-- Parse: Bid Size Short
n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_size_short.parse = TvbRange.uint

-- Display: Bid Size Short
n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_size_short.display = function(value)
  return "Bid Size Short: "..value
end

-- Dissect: Bid Size Short
n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_size_short.dissect = function(buffer, offset, packet, parent)
  local length = n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_size_short.size
  local range = buffer(offset, length)
  local value = n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_size_short.parse(range)
  local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.bid_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Length: Memx Udp Message Type

n24x_24xequities_memoirtopofbook_sbe_v1_3.block_length = {}

-- Size: Block Length
n24x_24xequities_memoirtopofbook_sbe_v1_3.block_length.size = 2

-- Parse: Block Length
n24x_24xequities_memoirtopofbook_sbe_v1_3.block_length.parse = TvbRange.uint

-- Display: Block Length
n24x_24xequities_memoirtopofbook_sbe_v1_3.block_length.display = function(value)
  return "Block Length: "..value
end

-- Dissect: Block Length
n24x_24xequities_memoirtopofbook_sbe_v1_3.block_length.dissect = function(buffer, offset, packet, parent)
  local length = n24x_24xequities_memoirtopofbook_sbe_v1_3.block_length.size
  local range = buffer(offset, length)
  local value = n24x_24xequities_memoirtopofbook_sbe_v1_3.block_length.parse(range)
  local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.block_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.block_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Header Length: Total bytes in this header

n24x_24xequities_memoirtopofbook_sbe_v1_3.header_length = {}

-- Size: Header Length
n24x_24xequities_memoirtopofbook_sbe_v1_3.header_length.size = 1

-- Parse: Header Length
n24x_24xequities_memoirtopofbook_sbe_v1_3.header_length.parse = TvbRange.uint

-- Display: Header Length
n24x_24xequities_memoirtopofbook_sbe_v1_3.header_length.display = function(value)
  return "Header Length: "..value
end

-- Dissect: Header Length
n24x_24xequities_memoirtopofbook_sbe_v1_3.header_length.dissect = function(buffer, offset, packet, parent)
  local length = n24x_24xequities_memoirtopofbook_sbe_v1_3.header_length.size
  local range = buffer(offset, length)
  local value = n24x_24xequities_memoirtopofbook_sbe_v1_3.header_length.parse(range)
  local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.header_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.header_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Is Test Symbol

n24x_24xequities_memoirtopofbook_sbe_v1_3.is_test_symbol = {}

-- Size: Is Test Symbol
n24x_24xequities_memoirtopofbook_sbe_v1_3.is_test_symbol.size = 1

-- Parse: Is Test Symbol
n24x_24xequities_memoirtopofbook_sbe_v1_3.is_test_symbol.parse = TvbRange.uint

-- Display: Is Test Symbol
n24x_24xequities_memoirtopofbook_sbe_v1_3.is_test_symbol.labels = {
  [0] = "Is Test Symbol: False (0)",
  [1] = "Is Test Symbol: True (1)",
}

n24x_24xequities_memoirtopofbook_sbe_v1_3.is_test_symbol.display = function(value)
  return n24x_24xequities_memoirtopofbook_sbe_v1_3.is_test_symbol.labels[value] or "Is Test Symbol: Unknown("..value..")"
end

-- Dissect: Is Test Symbol
n24x_24xequities_memoirtopofbook_sbe_v1_3.is_test_symbol.dissect = function(buffer, offset, packet, parent)
  local length = n24x_24xequities_memoirtopofbook_sbe_v1_3.is_test_symbol.size
  local range = buffer(offset, length)
  local value = n24x_24xequities_memoirtopofbook_sbe_v1_3.is_test_symbol.parse(range)
  local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.is_test_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.is_test_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages in this packet

n24x_24xequities_memoirtopofbook_sbe_v1_3.message_count = {}

-- Size: Message Count
n24x_24xequities_memoirtopofbook_sbe_v1_3.message_count.size = 2

-- Parse: Message Count
n24x_24xequities_memoirtopofbook_sbe_v1_3.message_count.parse = TvbRange.uint

-- Display: Message Count
n24x_24xequities_memoirtopofbook_sbe_v1_3.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
n24x_24xequities_memoirtopofbook_sbe_v1_3.message_count.dissect = function(buffer, offset, packet, parent)
  local length = n24x_24xequities_memoirtopofbook_sbe_v1_3.message_count.size
  local range = buffer(offset, length)
  local value = n24x_24xequities_memoirtopofbook_sbe_v1_3.message_count.parse(range)
  local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Number of bytes in the following message

n24x_24xequities_memoirtopofbook_sbe_v1_3.message_length = {}

-- Size: Message Length
n24x_24xequities_memoirtopofbook_sbe_v1_3.message_length.size = 2

-- Parse: Message Length
n24x_24xequities_memoirtopofbook_sbe_v1_3.message_length.parse = TvbRange.uint

-- Display: Message Length
n24x_24xequities_memoirtopofbook_sbe_v1_3.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
n24x_24xequities_memoirtopofbook_sbe_v1_3.message_length.dissect = function(buffer, offset, packet, parent)
  local length = n24x_24xequities_memoirtopofbook_sbe_v1_3.message_length.size
  local range = buffer(offset, length)
  local value = n24x_24xequities_memoirtopofbook_sbe_v1_3.message_length.parse(range)
  local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Memx Udp Message Type

n24x_24xequities_memoirtopofbook_sbe_v1_3.message_type = {}

-- Size: Message Type
n24x_24xequities_memoirtopofbook_sbe_v1_3.message_type.size = 1

-- Parse: Message Type
n24x_24xequities_memoirtopofbook_sbe_v1_3.message_type.parse = TvbRange.uint

-- Display: Message Type
n24x_24xequities_memoirtopofbook_sbe_v1_3.message_type.labels = {
  [0] = "Message Type: Heartbeat Message (0)",
  [1] = "Message Type: Session Shutdown Message (1)",
  [2] = "Message Type: Sequenced Message (2)",
}

n24x_24xequities_memoirtopofbook_sbe_v1_3.message_type.display = function(value)
  return n24x_24xequities_memoirtopofbook_sbe_v1_3.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
n24x_24xequities_memoirtopofbook_sbe_v1_3.message_type.dissect = function(buffer, offset, packet, parent)
  local length = n24x_24xequities_memoirtopofbook_sbe_v1_3.message_type.size
  local range = buffer(offset, length)
  local value = n24x_24xequities_memoirtopofbook_sbe_v1_3.message_type.parse(range)
  local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mpv

n24x_24xequities_memoirtopofbook_sbe_v1_3.mpv = {}

-- Size: Mpv
n24x_24xequities_memoirtopofbook_sbe_v1_3.mpv.size = 8

-- Parse: Mpv
n24x_24xequities_memoirtopofbook_sbe_v1_3.mpv.parse = TvbRange.int64

-- Display: Mpv
n24x_24xequities_memoirtopofbook_sbe_v1_3.mpv.display = function(value)
  return "Mpv: "..value
end

-- Translate: Mpv
n24x_24xequities_memoirtopofbook_sbe_v1_3.mpv.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Mpv
n24x_24xequities_memoirtopofbook_sbe_v1_3.mpv.dissect = function(buffer, offset, packet, parent)
  local length = n24x_24xequities_memoirtopofbook_sbe_v1_3.mpv.size
  local range = buffer(offset, length)
  local raw = n24x_24xequities_memoirtopofbook_sbe_v1_3.mpv.parse(range)
  local value = n24x_24xequities_memoirtopofbook_sbe_v1_3.mpv.translate(raw)
  local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.mpv.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.mpv, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Price

n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_price = {}

-- Size: Offer Price
n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_price.size = 8

-- Parse: Offer Price
n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_price.parse = TvbRange.int64

-- Display: Offer Price
n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_price.display = function(value)
  return "Offer Price: "..value
end

-- Translate: Offer Price
n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Offer Price
n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_price.dissect = function(buffer, offset, packet, parent)
  local length = n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_price.size
  local range = buffer(offset, length)
  local raw = n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_price.parse(range)
  local value = n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_price.translate(raw)
  local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.offer_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Price Short: OfferPrice

n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_price_short = {}

-- Size: Offer Price Short
n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_price_short.size = 2

-- Parse: Offer Price Short
n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_price_short.parse = TvbRange.int

-- Display: Offer Price Short
n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_price_short.display = function(value)
  return "Offer Price Short: "..value
end

-- Translate: Offer Price Short
n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Offer Price Short
n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_price_short.dissect = function(buffer, offset, packet, parent)
  local length = n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_price_short.size
  local range = buffer(offset, length)
  local raw = n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_price_short.parse(range)
  local value = n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_price_short.translate(raw)
  local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.offer_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Size

n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_size = {}

-- Size: Offer Size
n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_size.size = 4

-- Parse: Offer Size
n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_size.parse = TvbRange.uint

-- Display: Offer Size
n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_size.display = function(value)
  return "Offer Size: "..value
end

-- Dissect: Offer Size
n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_size.dissect = function(buffer, offset, packet, parent)
  local length = n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_size.size
  local range = buffer(offset, length)
  local value = n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_size.parse(range)
  local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.offer_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Size Short: OfferSize

n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_size_short = {}

-- Size: Offer Size Short
n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_size_short.size = 2

-- Parse: Offer Size Short
n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_size_short.parse = TvbRange.uint

-- Display: Offer Size Short
n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_size_short.display = function(value)
  return "Offer Size Short: "..value
end

-- Dissect: Offer Size Short
n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_size_short.dissect = function(buffer, offset, packet, parent)
  local length = n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_size_short.size
  local range = buffer(offset, length)
  local value = n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_size_short.parse(range)
  local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.offer_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot

n24x_24xequities_memoirtopofbook_sbe_v1_3.round_lot = {}

-- Size: Round Lot
n24x_24xequities_memoirtopofbook_sbe_v1_3.round_lot.size = 4

-- Parse: Round Lot
n24x_24xequities_memoirtopofbook_sbe_v1_3.round_lot.parse = TvbRange.uint

-- Display: Round Lot
n24x_24xequities_memoirtopofbook_sbe_v1_3.round_lot.display = function(value)
  return "Round Lot: "..value
end

-- Dissect: Round Lot
n24x_24xequities_memoirtopofbook_sbe_v1_3.round_lot.dissect = function(buffer, offset, packet, parent)
  local length = n24x_24xequities_memoirtopofbook_sbe_v1_3.round_lot.size
  local range = buffer(offset, length)
  local value = n24x_24xequities_memoirtopofbook_sbe_v1_3.round_lot.parse(range)
  local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.round_lot.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.round_lot, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Schema Id: The identifier of a message schema

n24x_24xequities_memoirtopofbook_sbe_v1_3.schema_id = {}

-- Size: Schema Id
n24x_24xequities_memoirtopofbook_sbe_v1_3.schema_id.size = 1

-- Parse: Schema Id
n24x_24xequities_memoirtopofbook_sbe_v1_3.schema_id.parse = TvbRange.uint

-- Display: Schema Id
n24x_24xequities_memoirtopofbook_sbe_v1_3.schema_id.display = function(value)
  if value == 3 then
    return "Schema Id: Com Memx Us Equities Memoir Top Sbe V1 3 (3)"
  end

  return "Schema Id: Unknown("..value..")"
end

-- Dissect: Schema Id
n24x_24xequities_memoirtopofbook_sbe_v1_3.schema_id.dissect = function(buffer, offset, packet, parent)
  local length = n24x_24xequities_memoirtopofbook_sbe_v1_3.schema_id.size
  local range = buffer(offset, length)
  local value = n24x_24xequities_memoirtopofbook_sbe_v1_3.schema_id.parse(range)
  local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.schema_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.schema_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Id

n24x_24xequities_memoirtopofbook_sbe_v1_3.security_id = {}

-- Size: Security Id
n24x_24xequities_memoirtopofbook_sbe_v1_3.security_id.size = 2

-- Parse: Security Id
n24x_24xequities_memoirtopofbook_sbe_v1_3.security_id.parse = TvbRange.uint

-- Display: Security Id
n24x_24xequities_memoirtopofbook_sbe_v1_3.security_id.display = function(value)
  return "Security Id: "..value
end

-- Dissect: Security Id
n24x_24xequities_memoirtopofbook_sbe_v1_3.security_id.dissect = function(buffer, offset, packet, parent)
  local length = n24x_24xequities_memoirtopofbook_sbe_v1_3.security_id.size
  local range = buffer(offset, length)
  local value = n24x_24xequities_memoirtopofbook_sbe_v1_3.security_id.parse(range)
  local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.security_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.security_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Trading Status

n24x_24xequities_memoirtopofbook_sbe_v1_3.security_trading_status = {}

-- Size: Security Trading Status
n24x_24xequities_memoirtopofbook_sbe_v1_3.security_trading_status.size = 1

-- Display: Security Trading Status
n24x_24xequities_memoirtopofbook_sbe_v1_3.security_trading_status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Security Trading Status: No Value"
  end

  if value == "H" then
    return "Security Trading Status: Halted (H)"
  end
  if value == "P" then
    return "Security Trading Status: Paused (P)"
  end
  if value == "Q" then
    return "Security Trading Status: Quoting (Q)"
  end
  if value == "T" then
    return "Security Trading Status: Trading (T)"
  end

  return "Security Trading Status: Unknown("..value..")"
end

-- Dissect: Security Trading Status
n24x_24xequities_memoirtopofbook_sbe_v1_3.security_trading_status.dissect = function(buffer, offset, packet, parent)
  local length = n24x_24xequities_memoirtopofbook_sbe_v1_3.security_trading_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.security_trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.security_trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Trading Status Reason

n24x_24xequities_memoirtopofbook_sbe_v1_3.security_trading_status_reason = {}

-- Size: Security Trading Status Reason
n24x_24xequities_memoirtopofbook_sbe_v1_3.security_trading_status_reason.size = 1

-- Display: Security Trading Status Reason
n24x_24xequities_memoirtopofbook_sbe_v1_3.security_trading_status_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Security Trading Status Reason: No Value"
  end

  if value == "X" then
    return "Security Trading Status Reason: None (X)"
  end
  if value == "R" then
    return "Security Trading Status Reason: Regulatory (R)"
  end
  if value == "A" then
    return "Security Trading Status Reason: Administrative (A)"
  end

  return "Security Trading Status Reason: Unknown("..value..")"
end

-- Dissect: Security Trading Status Reason
n24x_24xequities_memoirtopofbook_sbe_v1_3.security_trading_status_reason.dissect = function(buffer, offset, packet, parent)
  local length = n24x_24xequities_memoirtopofbook_sbe_v1_3.security_trading_status_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.security_trading_status_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.security_trading_status_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number

n24x_24xequities_memoirtopofbook_sbe_v1_3.sequence_number = {}

-- Size: Sequence Number
n24x_24xequities_memoirtopofbook_sbe_v1_3.sequence_number.size = 8

-- Parse: Sequence Number
n24x_24xequities_memoirtopofbook_sbe_v1_3.sequence_number.parse = TvbRange.uint64

-- Display: Sequence Number
n24x_24xequities_memoirtopofbook_sbe_v1_3.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
n24x_24xequities_memoirtopofbook_sbe_v1_3.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = n24x_24xequities_memoirtopofbook_sbe_v1_3.sequence_number.size
  local range = buffer(offset, length)
  local value = n24x_24xequities_memoirtopofbook_sbe_v1_3.sequence_number.parse(range)
  local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Id: session identifier

n24x_24xequities_memoirtopofbook_sbe_v1_3.session_id = {}

-- Size: Session Id
n24x_24xequities_memoirtopofbook_sbe_v1_3.session_id.size = 8

-- Parse: Session Id
n24x_24xequities_memoirtopofbook_sbe_v1_3.session_id.parse = TvbRange.uint64

-- Display: Session Id
n24x_24xequities_memoirtopofbook_sbe_v1_3.session_id.display = function(value)
  return "Session Id: "..value
end

-- Dissect: Session Id
n24x_24xequities_memoirtopofbook_sbe_v1_3.session_id.dissect = function(buffer, offset, packet, parent)
  local length = n24x_24xequities_memoirtopofbook_sbe_v1_3.session_id.size
  local range = buffer(offset, length)
  local value = n24x_24xequities_memoirtopofbook_sbe_v1_3.session_id.parse(range)
  local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.session_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Short Sale Restriction

n24x_24xequities_memoirtopofbook_sbe_v1_3.short_sale_restriction = {}

-- Size: Short Sale Restriction
n24x_24xequities_memoirtopofbook_sbe_v1_3.short_sale_restriction.size = 1

-- Parse: Short Sale Restriction
n24x_24xequities_memoirtopofbook_sbe_v1_3.short_sale_restriction.parse = TvbRange.uint

-- Display: Short Sale Restriction
n24x_24xequities_memoirtopofbook_sbe_v1_3.short_sale_restriction.labels = {
  [0] = "Short Sale Restriction: False (0)",
  [1] = "Short Sale Restriction: True (1)",
}

n24x_24xequities_memoirtopofbook_sbe_v1_3.short_sale_restriction.display = function(value)
  return n24x_24xequities_memoirtopofbook_sbe_v1_3.short_sale_restriction.labels[value] or "Short Sale Restriction: Unknown("..value..")"
end

-- Dissect: Short Sale Restriction
n24x_24xequities_memoirtopofbook_sbe_v1_3.short_sale_restriction.dissect = function(buffer, offset, packet, parent)
  local length = n24x_24xequities_memoirtopofbook_sbe_v1_3.short_sale_restriction.size
  local range = buffer(offset, length)
  local value = n24x_24xequities_memoirtopofbook_sbe_v1_3.short_sale_restriction.parse(range)
  local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.short_sale_restriction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.short_sale_restriction, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol

n24x_24xequities_memoirtopofbook_sbe_v1_3.symbol = {}

-- Size: Symbol
n24x_24xequities_memoirtopofbook_sbe_v1_3.symbol.size = 6

-- Display: Symbol
n24x_24xequities_memoirtopofbook_sbe_v1_3.symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol: No Value"
  end

  return "Symbol: "..value
end

-- Dissect: Symbol
n24x_24xequities_memoirtopofbook_sbe_v1_3.symbol.dissect = function(buffer, offset, packet, parent)
  local length = n24x_24xequities_memoirtopofbook_sbe_v1_3.symbol.size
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

  local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Sfx

n24x_24xequities_memoirtopofbook_sbe_v1_3.symbol_sfx = {}

-- Size: Symbol Sfx
n24x_24xequities_memoirtopofbook_sbe_v1_3.symbol_sfx.size = 6

-- Display: Symbol Sfx
n24x_24xequities_memoirtopofbook_sbe_v1_3.symbol_sfx.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol Sfx: No Value"
  end

  return "Symbol Sfx: "..value
end

-- Dissect: Symbol Sfx
n24x_24xequities_memoirtopofbook_sbe_v1_3.symbol_sfx.dissect = function(buffer, offset, packet, parent)
  local length = n24x_24xequities_memoirtopofbook_sbe_v1_3.symbol_sfx.size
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

  local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.symbol_sfx.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.symbol_sfx, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Template Id: T8 Identifier of the message template

n24x_24xequities_memoirtopofbook_sbe_v1_3.template_id = {}

-- Size: Template Id
n24x_24xequities_memoirtopofbook_sbe_v1_3.template_id.size = 1

-- Parse: Template Id
n24x_24xequities_memoirtopofbook_sbe_v1_3.template_id.parse = TvbRange.uint

-- Display: Template Id
n24x_24xequities_memoirtopofbook_sbe_v1_3.template_id.labels = {
  [1] = "Template Id: Instrument Directory Message (1)",
  [2] = "Template Id: Reg Sho Restriction Message (2)",
  [3] = "Template Id: Security Trading Status Message (3)",
  [4] = "Template Id: Snapshot Complete Message (4)",
  [5] = "Template Id: Trading Session Status Message (5)",
  [10] = "Template Id: Best Bid Offer Message (10)",
  [11] = "Template Id: Best Bid Message (11)",
  [12] = "Template Id: Best Offer Message (12)",
  [13] = "Template Id: Best Bid Short Message (13)",
  [14] = "Template Id: Best Offer Short Message (14)",
  [15] = "Template Id: Clear Book Message (15)",
}

n24x_24xequities_memoirtopofbook_sbe_v1_3.template_id.display = function(value)
  return n24x_24xequities_memoirtopofbook_sbe_v1_3.template_id.labels[value] or "Template Id: Unknown("..value..")"
end

-- Dissect: Template Id
n24x_24xequities_memoirtopofbook_sbe_v1_3.template_id.dissect = function(buffer, offset, packet, parent)
  local length = n24x_24xequities_memoirtopofbook_sbe_v1_3.template_id.size
  local range = buffer(offset, length)
  local value = n24x_24xequities_memoirtopofbook_sbe_v1_3.template_id.parse(range)
  local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.template_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.template_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp

n24x_24xequities_memoirtopofbook_sbe_v1_3.timestamp = {}

-- Size: Timestamp
n24x_24xequities_memoirtopofbook_sbe_v1_3.timestamp.size = 8

-- Parse: Timestamp
n24x_24xequities_memoirtopofbook_sbe_v1_3.timestamp.parse = TvbRange.uint64

-- Dissect: Timestamp
n24x_24xequities_memoirtopofbook_sbe_v1_3.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = n24x_24xequities_memoirtopofbook_sbe_v1_3.timestamp.size
  local range = buffer(offset, length)
  local value = n24x_24xequities_memoirtopofbook_sbe_v1_3.timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.timestamp
  if n24x_24xequities_memoirtopofbook_sbe_v1_3.timestamp_format == 3 then field = omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Trading Session

n24x_24xequities_memoirtopofbook_sbe_v1_3.trading_session = {}

-- Size: Trading Session
n24x_24xequities_memoirtopofbook_sbe_v1_3.trading_session.size = 1

-- Display: Trading Session
n24x_24xequities_memoirtopofbook_sbe_v1_3.trading_session.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trading Session: No Value"
  end

  if value == "1" then
    return "Trading Session: Opening (1)"
  end
  if value == "2" then
    return "Trading Session: Trading (2)"
  end
  if value == "3" then
    return "Trading Session: Post Trading (3)"
  end
  if value == "4" then
    return "Trading Session: Closed (4)"
  end

  return "Trading Session: Unknown("..value..")"
end

-- Dissect: Trading Session
n24x_24xequities_memoirtopofbook_sbe_v1_3.trading_session.dissect = function(buffer, offset, packet, parent)
  local length = n24x_24xequities_memoirtopofbook_sbe_v1_3.trading_session.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.trading_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.trading_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: The version number of the message schema that was used to encode a message

n24x_24xequities_memoirtopofbook_sbe_v1_3.version = {}

-- Size: Version
n24x_24xequities_memoirtopofbook_sbe_v1_3.version.size = 2

-- Parse: Version
n24x_24xequities_memoirtopofbook_sbe_v1_3.version.parse = TvbRange.uint

-- Display: Version
n24x_24xequities_memoirtopofbook_sbe_v1_3.version.display = function(value)
  if value == 259 then
    return "Version: 259"
  end

  return "Version: Unknown("..value..")"
end

-- Dissect: Version
n24x_24xequities_memoirtopofbook_sbe_v1_3.version.dissect = function(buffer, offset, packet, parent)
  local length = n24x_24xequities_memoirtopofbook_sbe_v1_3.version.size
  local range = buffer(offset, length)
  local value = n24x_24xequities_memoirtopofbook_sbe_v1_3.version.parse(range)
  local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.version, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect 24X 24XEquities MemoirTopOfBook Sbe 1.3
-----------------------------------------------------------------------

-- ***********************************************************************
-- Clear Book Message

n24x_24xequities_memoirtopofbook_sbe_v1_3.clear_book_message = {}

-- Size: Clear Book Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.clear_book_message.size =
  n24x_24xequities_memoirtopofbook_sbe_v1_3.timestamp.size + 
  n24x_24xequities_memoirtopofbook_sbe_v1_3.security_id.size

-- Display: Clear Book Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.clear_book_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Clear Book Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.clear_book_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = n24x_24xequities_memoirtopofbook_sbe_v1_3.timestamp.dissect(buffer, index, packet, parent)

  -- Security Id: uint16
  index, security_id = n24x_24xequities_memoirtopofbook_sbe_v1_3.security_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Clear Book Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.clear_book_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.clear_book_message, buffer(offset, 0))
    local index = n24x_24xequities_memoirtopofbook_sbe_v1_3.clear_book_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.clear_book_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return n24x_24xequities_memoirtopofbook_sbe_v1_3.clear_book_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Best Offer Short Message

n24x_24xequities_memoirtopofbook_sbe_v1_3.best_offer_short_message = {}

-- Size: Best Offer Short Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.best_offer_short_message.size =
  n24x_24xequities_memoirtopofbook_sbe_v1_3.timestamp.size + 
  n24x_24xequities_memoirtopofbook_sbe_v1_3.security_id.size + 
  n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_size_short.size + 
  n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_price_short.size

-- Display: Best Offer Short Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.best_offer_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Best Offer Short Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.best_offer_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = n24x_24xequities_memoirtopofbook_sbe_v1_3.timestamp.dissect(buffer, index, packet, parent)

  -- Security Id: uint16
  index, security_id = n24x_24xequities_memoirtopofbook_sbe_v1_3.security_id.dissect(buffer, index, packet, parent)

  -- Offer Size Short: uint16
  index, offer_size_short = n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_size_short.dissect(buffer, index, packet, parent)

  -- Offer Price Short: ShortPrice
  index, offer_price_short = n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_price_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Best Offer Short Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.best_offer_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.best_offer_short_message, buffer(offset, 0))
    local index = n24x_24xequities_memoirtopofbook_sbe_v1_3.best_offer_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.best_offer_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return n24x_24xequities_memoirtopofbook_sbe_v1_3.best_offer_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Best Bid Short Message

n24x_24xequities_memoirtopofbook_sbe_v1_3.best_bid_short_message = {}

-- Size: Best Bid Short Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.best_bid_short_message.size =
  n24x_24xequities_memoirtopofbook_sbe_v1_3.timestamp.size + 
  n24x_24xequities_memoirtopofbook_sbe_v1_3.security_id.size + 
  n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_size_short.size + 
  n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_price_short.size

-- Display: Best Bid Short Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.best_bid_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Best Bid Short Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.best_bid_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = n24x_24xequities_memoirtopofbook_sbe_v1_3.timestamp.dissect(buffer, index, packet, parent)

  -- Security Id: uint16
  index, security_id = n24x_24xequities_memoirtopofbook_sbe_v1_3.security_id.dissect(buffer, index, packet, parent)

  -- Bid Size Short: uint16
  index, bid_size_short = n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_size_short.dissect(buffer, index, packet, parent)

  -- Bid Price Short: ShortPrice
  index, bid_price_short = n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_price_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Best Bid Short Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.best_bid_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.best_bid_short_message, buffer(offset, 0))
    local index = n24x_24xequities_memoirtopofbook_sbe_v1_3.best_bid_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.best_bid_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return n24x_24xequities_memoirtopofbook_sbe_v1_3.best_bid_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Best Offer Message

n24x_24xequities_memoirtopofbook_sbe_v1_3.best_offer_message = {}

-- Size: Best Offer Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.best_offer_message.size =
  n24x_24xequities_memoirtopofbook_sbe_v1_3.timestamp.size + 
  n24x_24xequities_memoirtopofbook_sbe_v1_3.security_id.size + 
  n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_size.size + 
  n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_price.size

-- Display: Best Offer Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.best_offer_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Best Offer Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.best_offer_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = n24x_24xequities_memoirtopofbook_sbe_v1_3.timestamp.dissect(buffer, index, packet, parent)

  -- Security Id: uint16
  index, security_id = n24x_24xequities_memoirtopofbook_sbe_v1_3.security_id.dissect(buffer, index, packet, parent)

  -- Offer Size: uint32
  index, offer_size = n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_size.dissect(buffer, index, packet, parent)

  -- Offer Price: Price
  index, offer_price = n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Best Offer Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.best_offer_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.best_offer_message, buffer(offset, 0))
    local index = n24x_24xequities_memoirtopofbook_sbe_v1_3.best_offer_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.best_offer_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return n24x_24xequities_memoirtopofbook_sbe_v1_3.best_offer_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Best Bid Message

n24x_24xequities_memoirtopofbook_sbe_v1_3.best_bid_message = {}

-- Size: Best Bid Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.best_bid_message.size =
  n24x_24xequities_memoirtopofbook_sbe_v1_3.timestamp.size + 
  n24x_24xequities_memoirtopofbook_sbe_v1_3.security_id.size + 
  n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_size.size + 
  n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_price.size

-- Display: Best Bid Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.best_bid_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Best Bid Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.best_bid_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = n24x_24xequities_memoirtopofbook_sbe_v1_3.timestamp.dissect(buffer, index, packet, parent)

  -- Security Id: uint16
  index, security_id = n24x_24xequities_memoirtopofbook_sbe_v1_3.security_id.dissect(buffer, index, packet, parent)

  -- Bid Size: uint32
  index, bid_size = n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_size.dissect(buffer, index, packet, parent)

  -- Bid Price: Price
  index, bid_price = n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Best Bid Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.best_bid_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.best_bid_message, buffer(offset, 0))
    local index = n24x_24xequities_memoirtopofbook_sbe_v1_3.best_bid_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.best_bid_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return n24x_24xequities_memoirtopofbook_sbe_v1_3.best_bid_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Best Bid Offer Message

n24x_24xequities_memoirtopofbook_sbe_v1_3.best_bid_offer_message = {}

-- Size: Best Bid Offer Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.best_bid_offer_message.size =
  n24x_24xequities_memoirtopofbook_sbe_v1_3.timestamp.size + 
  n24x_24xequities_memoirtopofbook_sbe_v1_3.security_id.size + 
  n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_size.size + 
  n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_price.size + 
  n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_size.size + 
  n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_price.size

-- Display: Best Bid Offer Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.best_bid_offer_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Best Bid Offer Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.best_bid_offer_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = n24x_24xequities_memoirtopofbook_sbe_v1_3.timestamp.dissect(buffer, index, packet, parent)

  -- Security Id: uint16
  index, security_id = n24x_24xequities_memoirtopofbook_sbe_v1_3.security_id.dissect(buffer, index, packet, parent)

  -- Bid Size: uint32
  index, bid_size = n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_size.dissect(buffer, index, packet, parent)

  -- Bid Price: Price
  index, bid_price = n24x_24xequities_memoirtopofbook_sbe_v1_3.bid_price.dissect(buffer, index, packet, parent)

  -- Offer Size: uint32
  index, offer_size = n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_size.dissect(buffer, index, packet, parent)

  -- Offer Price: Price
  index, offer_price = n24x_24xequities_memoirtopofbook_sbe_v1_3.offer_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Best Bid Offer Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.best_bid_offer_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.best_bid_offer_message, buffer(offset, 0))
    local index = n24x_24xequities_memoirtopofbook_sbe_v1_3.best_bid_offer_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.best_bid_offer_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return n24x_24xequities_memoirtopofbook_sbe_v1_3.best_bid_offer_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading Session Status Message

n24x_24xequities_memoirtopofbook_sbe_v1_3.trading_session_status_message = {}

-- Size: Trading Session Status Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.trading_session_status_message.size =
  n24x_24xequities_memoirtopofbook_sbe_v1_3.timestamp.size + 
  n24x_24xequities_memoirtopofbook_sbe_v1_3.trading_session.size

-- Display: Trading Session Status Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.trading_session_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Session Status Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.trading_session_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = n24x_24xequities_memoirtopofbook_sbe_v1_3.timestamp.dissect(buffer, index, packet, parent)

  -- Trading Session: TradingSessionType
  index, trading_session = n24x_24xequities_memoirtopofbook_sbe_v1_3.trading_session.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading Session Status Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.trading_session_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.trading_session_status_message, buffer(offset, 0))
    local index = n24x_24xequities_memoirtopofbook_sbe_v1_3.trading_session_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.trading_session_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return n24x_24xequities_memoirtopofbook_sbe_v1_3.trading_session_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Snapshot Complete Message

n24x_24xequities_memoirtopofbook_sbe_v1_3.snapshot_complete_message = {}

-- Size: Snapshot Complete Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.snapshot_complete_message.size =
  n24x_24xequities_memoirtopofbook_sbe_v1_3.timestamp.size + 
  n24x_24xequities_memoirtopofbook_sbe_v1_3.as_of_sequence_number.size

-- Display: Snapshot Complete Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.snapshot_complete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Complete Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.snapshot_complete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = n24x_24xequities_memoirtopofbook_sbe_v1_3.timestamp.dissect(buffer, index, packet, parent)

  -- As Of Sequence Number: uint64
  index, as_of_sequence_number = n24x_24xequities_memoirtopofbook_sbe_v1_3.as_of_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Snapshot Complete Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.snapshot_complete_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.snapshot_complete_message, buffer(offset, 0))
    local index = n24x_24xequities_memoirtopofbook_sbe_v1_3.snapshot_complete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.snapshot_complete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return n24x_24xequities_memoirtopofbook_sbe_v1_3.snapshot_complete_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Trading Status Message

n24x_24xequities_memoirtopofbook_sbe_v1_3.security_trading_status_message = {}

-- Size: Security Trading Status Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.security_trading_status_message.size =
  n24x_24xequities_memoirtopofbook_sbe_v1_3.timestamp.size + 
  n24x_24xequities_memoirtopofbook_sbe_v1_3.security_id.size + 
  n24x_24xequities_memoirtopofbook_sbe_v1_3.security_trading_status.size + 
  n24x_24xequities_memoirtopofbook_sbe_v1_3.security_trading_status_reason.size

-- Display: Security Trading Status Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.security_trading_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Trading Status Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.security_trading_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = n24x_24xequities_memoirtopofbook_sbe_v1_3.timestamp.dissect(buffer, index, packet, parent)

  -- Security Id: uint16
  index, security_id = n24x_24xequities_memoirtopofbook_sbe_v1_3.security_id.dissect(buffer, index, packet, parent)

  -- Security Trading Status: SecurityTradingStatusType
  index, security_trading_status = n24x_24xequities_memoirtopofbook_sbe_v1_3.security_trading_status.dissect(buffer, index, packet, parent)

  -- Security Trading Status Reason: SecurityTradingStatusReasonType
  index, security_trading_status_reason = n24x_24xequities_memoirtopofbook_sbe_v1_3.security_trading_status_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Trading Status Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.security_trading_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.security_trading_status_message, buffer(offset, 0))
    local index = n24x_24xequities_memoirtopofbook_sbe_v1_3.security_trading_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.security_trading_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return n24x_24xequities_memoirtopofbook_sbe_v1_3.security_trading_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reg Sho Restriction Message

n24x_24xequities_memoirtopofbook_sbe_v1_3.reg_sho_restriction_message = {}

-- Size: Reg Sho Restriction Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.reg_sho_restriction_message.size =
  n24x_24xequities_memoirtopofbook_sbe_v1_3.timestamp.size + 
  n24x_24xequities_memoirtopofbook_sbe_v1_3.security_id.size + 
  n24x_24xequities_memoirtopofbook_sbe_v1_3.short_sale_restriction.size

-- Display: Reg Sho Restriction Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.reg_sho_restriction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reg Sho Restriction Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.reg_sho_restriction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = n24x_24xequities_memoirtopofbook_sbe_v1_3.timestamp.dissect(buffer, index, packet, parent)

  -- Security Id: uint16
  index, security_id = n24x_24xequities_memoirtopofbook_sbe_v1_3.security_id.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction: BooleanType
  index, short_sale_restriction = n24x_24xequities_memoirtopofbook_sbe_v1_3.short_sale_restriction.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reg Sho Restriction Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.reg_sho_restriction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.reg_sho_restriction_message, buffer(offset, 0))
    local index = n24x_24xequities_memoirtopofbook_sbe_v1_3.reg_sho_restriction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.reg_sho_restriction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return n24x_24xequities_memoirtopofbook_sbe_v1_3.reg_sho_restriction_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument Directory Message

n24x_24xequities_memoirtopofbook_sbe_v1_3.instrument_directory_message = {}

-- Size: Instrument Directory Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.instrument_directory_message.size =
  n24x_24xequities_memoirtopofbook_sbe_v1_3.timestamp.size + 
  n24x_24xequities_memoirtopofbook_sbe_v1_3.security_id.size + 
  n24x_24xequities_memoirtopofbook_sbe_v1_3.symbol.size + 
  n24x_24xequities_memoirtopofbook_sbe_v1_3.symbol_sfx.size + 
  n24x_24xequities_memoirtopofbook_sbe_v1_3.round_lot.size + 
  n24x_24xequities_memoirtopofbook_sbe_v1_3.is_test_symbol.size + 
  n24x_24xequities_memoirtopofbook_sbe_v1_3.mpv.size

-- Display: Instrument Directory Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.instrument_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Directory Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.instrument_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = n24x_24xequities_memoirtopofbook_sbe_v1_3.timestamp.dissect(buffer, index, packet, parent)

  -- Security Id: uint16
  index, security_id = n24x_24xequities_memoirtopofbook_sbe_v1_3.security_id.dissect(buffer, index, packet, parent)

  -- Symbol: InstrumentDirectorySymbol
  index, symbol = n24x_24xequities_memoirtopofbook_sbe_v1_3.symbol.dissect(buffer, index, packet, parent)

  -- Symbol Sfx: InstrumentDirectorySymbolSfx
  index, symbol_sfx = n24x_24xequities_memoirtopofbook_sbe_v1_3.symbol_sfx.dissect(buffer, index, packet, parent)

  -- Round Lot: uint32
  index, round_lot = n24x_24xequities_memoirtopofbook_sbe_v1_3.round_lot.dissect(buffer, index, packet, parent)

  -- Is Test Symbol: BooleanType
  index, is_test_symbol = n24x_24xequities_memoirtopofbook_sbe_v1_3.is_test_symbol.dissect(buffer, index, packet, parent)

  -- Mpv: Price
  index, mpv = n24x_24xequities_memoirtopofbook_sbe_v1_3.mpv.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Directory Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.instrument_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.instrument_directory_message, buffer(offset, 0))
    local index = n24x_24xequities_memoirtopofbook_sbe_v1_3.instrument_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.instrument_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return n24x_24xequities_memoirtopofbook_sbe_v1_3.instrument_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

n24x_24xequities_memoirtopofbook_sbe_v1_3.payload = {}

-- Dispatch: Payload
n24x_24xequities_memoirtopofbook_sbe_v1_3.payload.dispatch = {
  [1] = n24x_24xequities_memoirtopofbook_sbe_v1_3.instrument_directory_message.dissect,
  [2] = n24x_24xequities_memoirtopofbook_sbe_v1_3.reg_sho_restriction_message.dissect,
  [3] = n24x_24xequities_memoirtopofbook_sbe_v1_3.security_trading_status_message.dissect,
  [4] = n24x_24xequities_memoirtopofbook_sbe_v1_3.snapshot_complete_message.dissect,
  [5] = n24x_24xequities_memoirtopofbook_sbe_v1_3.trading_session_status_message.dissect,
  [10] = n24x_24xequities_memoirtopofbook_sbe_v1_3.best_bid_offer_message.dissect,
  [11] = n24x_24xequities_memoirtopofbook_sbe_v1_3.best_bid_message.dissect,
  [12] = n24x_24xequities_memoirtopofbook_sbe_v1_3.best_offer_message.dissect,
  [13] = n24x_24xequities_memoirtopofbook_sbe_v1_3.best_bid_short_message.dissect,
  [14] = n24x_24xequities_memoirtopofbook_sbe_v1_3.best_offer_short_message.dissect,
  [15] = n24x_24xequities_memoirtopofbook_sbe_v1_3.clear_book_message.dissect,
}

-- Dissect: Payload
n24x_24xequities_memoirtopofbook_sbe_v1_3.payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = n24x_24xequities_memoirtopofbook_sbe_v1_3.payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Sbe Header

n24x_24xequities_memoirtopofbook_sbe_v1_3.sbe_header = {}

-- Size: Sbe Header
n24x_24xequities_memoirtopofbook_sbe_v1_3.sbe_header.size =
  n24x_24xequities_memoirtopofbook_sbe_v1_3.block_length.size + 
  n24x_24xequities_memoirtopofbook_sbe_v1_3.template_id.size + 
  n24x_24xequities_memoirtopofbook_sbe_v1_3.schema_id.size + 
  n24x_24xequities_memoirtopofbook_sbe_v1_3.version.size

-- Display: Sbe Header
n24x_24xequities_memoirtopofbook_sbe_v1_3.sbe_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sbe Header
n24x_24xequities_memoirtopofbook_sbe_v1_3.sbe_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length: 2 Byte Unsigned Fixed Width Integer
  index, block_length = n24x_24xequities_memoirtopofbook_sbe_v1_3.block_length.dissect(buffer, index, packet, parent)

  -- Template Id: 1 Byte Unsigned Fixed Width Integer Enum with 11 values
  index, template_id = n24x_24xequities_memoirtopofbook_sbe_v1_3.template_id.dissect(buffer, index, packet, parent)

  -- Schema Id: 1 Byte Unsigned Fixed Width Integer Static
  index, schema_id = n24x_24xequities_memoirtopofbook_sbe_v1_3.schema_id.dissect(buffer, index, packet, parent)

  -- Version: 2 Byte Unsigned Fixed Width Integer Static
  index, version = n24x_24xequities_memoirtopofbook_sbe_v1_3.version.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sbe Header
n24x_24xequities_memoirtopofbook_sbe_v1_3.sbe_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.sbe_header, buffer(offset, 0))
    local index = n24x_24xequities_memoirtopofbook_sbe_v1_3.sbe_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.sbe_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return n24x_24xequities_memoirtopofbook_sbe_v1_3.sbe_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sbe Message

n24x_24xequities_memoirtopofbook_sbe_v1_3.sbe_message = {}

-- Display: Sbe Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.sbe_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sbe Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.sbe_message.fields = function(buffer, offset, packet, parent, size_of_sbe_message)
  local index = offset

  -- Sbe Header: Struct of 4 fields
  index, sbe_header = n24x_24xequities_memoirtopofbook_sbe_v1_3.sbe_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Template Id
  local template_id = buffer(index - 4, 1):uint()

  -- Payload: Runtime Type with 11 branches
  index = n24x_24xequities_memoirtopofbook_sbe_v1_3.payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Sbe Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.sbe_message.dissect = function(buffer, offset, packet, parent, size_of_sbe_message)
  local index = offset + size_of_sbe_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.sbe_message, buffer(offset, 0))
    local decoded, failure = pcall(n24x_24xequities_memoirtopofbook_sbe_v1_3.sbe_message.fields, bounded, offset, packet, parent, size_of_sbe_message)
    if not decoded then
      undecoded(failure, parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.experts.undecoded, "Sbe Message does not decode within its "..size_of_sbe_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Sbe Message reads "..(failure - offset).." of its "..size_of_sbe_message.." bytes")
    end
    tree.set_len(parent, size_of_sbe_message)
    local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.sbe_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(n24x_24xequities_memoirtopofbook_sbe_v1_3.sbe_message.fields, bounded, offset, packet, parent, size_of_sbe_message)
    if not decoded then
      undecoded(failure, parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.experts.undecoded, "Sbe Message does not decode within its "..size_of_sbe_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Sbe Message reads "..(failure - offset).." of its "..size_of_sbe_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Message: Memx Udp Message

n24x_24xequities_memoirtopofbook_sbe_v1_3.message = {}

-- Display: Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = n24x_24xequities_memoirtopofbook_sbe_v1_3.message_length.dissect(buffer, index, packet, parent)

  -- Dependency element: Block Length
  local block_length = buffer(index, 2):uint()

  -- Runtime Size Of: Sbe Message
  local size_of_sbe_message = block_length + 6

  -- Sbe Message: Struct of 2 fields
  index, sbe_message = n24x_24xequities_memoirtopofbook_sbe_v1_3.sbe_message.dissect(buffer, index, packet, parent, size_of_sbe_message)

  return index
end

-- Dissect: Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(n24x_24xequities_memoirtopofbook_sbe_v1_3.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(n24x_24xequities_memoirtopofbook_sbe_v1_3.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Sequenced Message: Memx Udp Sequenced Message

n24x_24xequities_memoirtopofbook_sbe_v1_3.sequenced_message = {}

-- Calculate size of: Sequenced Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.sequenced_message.size = function(buffer, offset)
  local index = 0

  index = index + n24x_24xequities_memoirtopofbook_sbe_v1_3.message_count.size

  -- Parse runtime size of: Message
  local message_length = buffer(offset + index - 0, 2):uint()
  index = index + message_length + 2

  return index
end

-- Display: Sequenced Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.sequenced_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.sequenced_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = n24x_24xequities_memoirtopofbook_sbe_v1_3.message_count.dissect(buffer, index, packet, parent)

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(index, 2):uint()

    -- Runtime Size Of: Message
    local size_of_message = message_length + 2

    -- Message: Struct of 2 fields
    index, message = n24x_24xequities_memoirtopofbook_sbe_v1_3.message.dissect(buffer, index, packet, parent, size_of_message, message_index)
  end

  return index
end

-- Dissect: Sequenced Message
n24x_24xequities_memoirtopofbook_sbe_v1_3.sequenced_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.sequenced_message, buffer(offset, 0))
    local index = n24x_24xequities_memoirtopofbook_sbe_v1_3.sequenced_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.sequenced_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return n24x_24xequities_memoirtopofbook_sbe_v1_3.sequenced_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Session Shutdown: Memx Udp session shutdown: no further sequenced message will be sent for this
-- session id

n24x_24xequities_memoirtopofbook_sbe_v1_3.session_shutdown = {}

-- Display: Session Shutdown
n24x_24xequities_memoirtopofbook_sbe_v1_3.session_shutdown.display = function(packet, parent, length)
  return "Session Shutdown"
end


-- Dissect: Session Shutdown
n24x_24xequities_memoirtopofbook_sbe_v1_3.session_shutdown.dissect = function(buffer, offset, packet, parent)
  local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.session_shutdown.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Heartbeat: Memx Udp heartbeat: the session is alive and no sequenced message follows the header

n24x_24xequities_memoirtopofbook_sbe_v1_3.heartbeat = {}

-- Display: Heartbeat
n24x_24xequities_memoirtopofbook_sbe_v1_3.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
n24x_24xequities_memoirtopofbook_sbe_v1_3.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Sequenced Messages: Branch

n24x_24xequities_memoirtopofbook_sbe_v1_3.sequenced_messages = {}

-- Dispatch: Sequenced Messages
n24x_24xequities_memoirtopofbook_sbe_v1_3.sequenced_messages.dispatch = {
  [0] = n24x_24xequities_memoirtopofbook_sbe_v1_3.heartbeat.dissect,
  [1] = n24x_24xequities_memoirtopofbook_sbe_v1_3.session_shutdown.dissect,
  [2] = n24x_24xequities_memoirtopofbook_sbe_v1_3.sequenced_message.dissect,
}

-- Dissect: Sequenced Messages
n24x_24xequities_memoirtopofbook_sbe_v1_3.sequenced_messages.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = n24x_24xequities_memoirtopofbook_sbe_v1_3.sequenced_messages.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Common Header: Memx Udp Common Header

n24x_24xequities_memoirtopofbook_sbe_v1_3.common_header = {}

-- Size: Common Header
n24x_24xequities_memoirtopofbook_sbe_v1_3.common_header.size =
  n24x_24xequities_memoirtopofbook_sbe_v1_3.message_type.size + 
  n24x_24xequities_memoirtopofbook_sbe_v1_3.header_length.size + 
  n24x_24xequities_memoirtopofbook_sbe_v1_3.session_id.size + 
  n24x_24xequities_memoirtopofbook_sbe_v1_3.sequence_number.size

-- Display: Common Header
n24x_24xequities_memoirtopofbook_sbe_v1_3.common_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Common Header
n24x_24xequities_memoirtopofbook_sbe_v1_3.common_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 3 values
  index, message_type = n24x_24xequities_memoirtopofbook_sbe_v1_3.message_type.dissect(buffer, index, packet, parent)

  -- Header Length: 1 Byte Unsigned Fixed Width Integer
  index, header_length = n24x_24xequities_memoirtopofbook_sbe_v1_3.header_length.dissect(buffer, index, packet, parent)

  -- Session Id: 8 Byte Unsigned Fixed Width Integer
  index, session_id = n24x_24xequities_memoirtopofbook_sbe_v1_3.session_id.dissect(buffer, index, packet, parent)

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = n24x_24xequities_memoirtopofbook_sbe_v1_3.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Common Header
n24x_24xequities_memoirtopofbook_sbe_v1_3.common_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.fields.common_header, buffer(offset, 0))
    local index = n24x_24xequities_memoirtopofbook_sbe_v1_3.common_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = n24x_24xequities_memoirtopofbook_sbe_v1_3.common_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return n24x_24xequities_memoirtopofbook_sbe_v1_3.common_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Memx Udp Packet

n24x_24xequities_memoirtopofbook_sbe_v1_3.packet = {}

-- Verify required size of Udp packet
n24x_24xequities_memoirtopofbook_sbe_v1_3.packet.requiredsize = function(buffer)
  return buffer:len() >= n24x_24xequities_memoirtopofbook_sbe_v1_3.common_header.size
end

-- Dissect Packet
n24x_24xequities_memoirtopofbook_sbe_v1_3.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Common Header: Struct of 4 fields
  index, common_header = n24x_24xequities_memoirtopofbook_sbe_v1_3.common_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 18, 1):uint()

  -- Sequenced Messages: Runtime Type with 3 branches
  index = n24x_24xequities_memoirtopofbook_sbe_v1_3.sequenced_messages.dissect(buffer, index, packet, parent, message_type)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.init()
end

-- Dissector for 24X 24XEquities MemoirTopOfBook Sbe 1.3
function omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_n24x_24xequities_memoirtopofbook_sbe_v1_3, buffer(), omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.description, "("..buffer:len().." Bytes)")
  return n24x_24xequities_memoirtopofbook_sbe_v1_3.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
n24x_24xequities_memoirtopofbook_sbe_v1_3.packet.fingerprint = function(buffer)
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

-- Dissector Heuristic for 24X 24XEquities MemoirTopOfBook Sbe 1.3 (Udp)
local function omi_n24x_24xequities_memoirtopofbook_sbe_v1_3_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not n24x_24xequities_memoirtopofbook_sbe_v1_3.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not n24x_24xequities_memoirtopofbook_sbe_v1_3.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_n24x_24xequities_memoirtopofbook_sbe_v1_3
  omi_n24x_24xequities_memoirtopofbook_sbe_v1_3.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for 24X 24XEquities MemoirTopOfBook Sbe 1.3
omi_n24x_24xequities_memoirtopofbook_sbe_v1_3:register_heuristic("udp", omi_n24x_24xequities_memoirtopofbook_sbe_v1_3_udp_heuristic)

-- Register 24X 24XEquities MemoirTopOfBook Sbe 1.3 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_n24x_24xequities_memoirtopofbook_sbe_v1_3)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: 24 National Exchange
--   Version: 1.3
--   Date: Monday, September 1, 2025
--   Specification: MEMOIR Top of Book Feed-v1_3.pdf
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
