-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Memx MemxOptions MemoirTop Sbe 1.6.a Protocol
local omi_memx_memxoptions_memoirtop_sbe_v1_6_a = Proto("Omi.Memx.MemxOptions.MemoirTop.Sbe.v1.6.a", "Memx MemxOptions MemoirTop Sbe 1.6.a")

-- Protocol table
local memx_memxoptions_memoirtop_sbe_v1_6_a = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Memx MemxOptions MemoirTop Sbe 1.6.a Fields
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.as_of_sequence_number = ProtoField.new("As Of Sequence Number", "memx.memxoptions.memoirtop.sbe.v1.6.a.asofsequencenumber", ftypes.UINT64, nil, nil, nil, "AsOfSequenceNumber")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.bid_price = ProtoField.new("Bid Price", "memx.memxoptions.memoirtop.sbe.v1.6.a.bidprice", ftypes.DOUBLE, nil, nil, nil, "BidPrice")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.bid_price_short = ProtoField.new("Bid Price Short", "memx.memxoptions.memoirtop.sbe.v1.6.a.bidpriceshort", ftypes.DOUBLE, nil, nil, nil, "BidPrice")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.block_length = ProtoField.new("Block Length", "memx.memxoptions.memoirtop.sbe.v1.6.a.blocklength", ftypes.UINT16, nil, nil, nil, "Memx Udp Message Type")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.capacity = ProtoField.new("Capacity", "memx.memxoptions.memoirtop.sbe.v1.6.a.capacity", ftypes.STRING)
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.closing_only = ProtoField.new("Closing Only", "memx.memxoptions.memoirtop.sbe.v1.6.a.closingonly", ftypes.UINT8, nil, nil, nil, "ClosingOnly")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.closing_time_utc = ProtoField.new("Closing Time", "memx.memxoptions.memoirtop.sbe.v1.6.a.closingtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "ClosingTime")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.closing_time = ProtoField.new("Closing Time", "memx.memxoptions.memoirtop.sbe.v1.6.a.closingtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "ClosingTime")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.corrected_price = ProtoField.new("Corrected Price", "memx.memxoptions.memoirtop.sbe.v1.6.a.correctedprice", ftypes.DOUBLE, nil, nil, nil, "CorrectedPrice")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.corrected_quantity = ProtoField.new("Corrected Quantity", "memx.memxoptions.memoirtop.sbe.v1.6.a.correctedquantity", ftypes.UINT32, nil, nil, nil, "CorrectedQuantity")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.cust_bid_size = ProtoField.new("Cust Bid Size", "memx.memxoptions.memoirtop.sbe.v1.6.a.custbidsize", ftypes.UINT32, nil, nil, nil, "CustBidSize")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.cust_bid_size_short = ProtoField.new("Cust Bid Size Short", "memx.memxoptions.memoirtop.sbe.v1.6.a.custbidsizeshort", ftypes.UINT16, nil, nil, nil, "CustBidSize")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.cust_offer_size = ProtoField.new("Cust Offer Size", "memx.memxoptions.memoirtop.sbe.v1.6.a.custoffersize", ftypes.UINT32, nil, nil, nil, "CustOfferSize")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.cust_offer_size_short = ProtoField.new("Cust Offer Size Short", "memx.memxoptions.memoirtop.sbe.v1.6.a.custoffersizeshort", ftypes.UINT16, nil, nil, nil, "CustOfferSize")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.cust_quantity = ProtoField.new("Cust Quantity", "memx.memxoptions.memoirtop.sbe.v1.6.a.custquantity", ftypes.UINT32, nil, nil, nil, "CustQuantity")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.header_length = ProtoField.new("Header Length", "memx.memxoptions.memoirtop.sbe.v1.6.a.headerlength", ftypes.UINT8, nil, nil, nil, "Total bytes in this header")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.instrument_trading_status = ProtoField.new("Instrument Trading Status", "memx.memxoptions.memoirtop.sbe.v1.6.a.instrumenttradingstatus", ftypes.STRING, nil, nil, nil, "InstrumentTradingStatus")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.instrument_trading_status_reason = ProtoField.new("Instrument Trading Status Reason", "memx.memxoptions.memoirtop.sbe.v1.6.a.instrumenttradingstatusreason", ftypes.STRING, nil, nil, nil, "InstrumentTradingStatusReason")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.intermarket_sweep = ProtoField.new("Intermarket Sweep", "memx.memxoptions.memoirtop.sbe.v1.6.a.intermarketsweep", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "IntermarketSweep")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.is_test_symbol = ProtoField.new("Is Test Symbol", "memx.memxoptions.memoirtop.sbe.v1.6.a.istestsymbol", ftypes.UINT8, nil, nil, nil, "IsTestSymbol")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.maturity_date = ProtoField.new("Maturity Date", "memx.memxoptions.memoirtop.sbe.v1.6.a.maturitydate", ftypes.STRING, nil, nil, nil, "MaturityDate")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.message = ProtoField.new("Message", "memx.memxoptions.memoirtop.sbe.v1.6.a.message", ftypes.STRING, nil, nil, nil, "Message List Element")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.message_count = ProtoField.new("Message Count", "memx.memxoptions.memoirtop.sbe.v1.6.a.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages in this packet")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.message_length = ProtoField.new("Message Length", "memx.memxoptions.memoirtop.sbe.v1.6.a.messagelength", ftypes.UINT16, nil, nil, nil, "Number of bytes in the following message")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.message_type = ProtoField.new("Message Type", "memx.memxoptions.memoirtop.sbe.v1.6.a.messagetype", ftypes.UINT8)
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.offer_price = ProtoField.new("Offer Price", "memx.memxoptions.memoirtop.sbe.v1.6.a.offerprice", ftypes.DOUBLE, nil, nil, nil, "OfferPrice")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.offer_price_short = ProtoField.new("Offer Price Short", "memx.memxoptions.memoirtop.sbe.v1.6.a.offerpriceshort", ftypes.DOUBLE, nil, nil, nil, "OfferPrice")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.options_product_type = ProtoField.new("Options Product Type", "memx.memxoptions.memoirtop.sbe.v1.6.a.optionsproducttype", ftypes.UINT8, nil, nil, nil, "OptionsProductType")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.original_price = ProtoField.new("Original Price", "memx.memxoptions.memoirtop.sbe.v1.6.a.originalprice", ftypes.DOUBLE, nil, nil, nil, "OriginalPrice")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.original_quantity = ProtoField.new("Original Quantity", "memx.memxoptions.memoirtop.sbe.v1.6.a.originalquantity", ftypes.UINT32, nil, nil, nil, "OriginalQuantity")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.osi_root = ProtoField.new("Osi Root", "memx.memxoptions.memoirtop.sbe.v1.6.a.osiroot", ftypes.STRING, nil, nil, nil, "OSIRoot")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.price = ProtoField.new("Price", "memx.memxoptions.memoirtop.sbe.v1.6.a.price", ftypes.DOUBLE)
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.quantity = ProtoField.new("Quantity", "memx.memxoptions.memoirtop.sbe.v1.6.a.quantity", ftypes.UINT32)
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.reserved_2_to_8 = ProtoField.new("Reserved 2 To 8", "memx.memxoptions.memoirtop.sbe.v1.6.a.reserved2to8", ftypes.UINT8, nil, base.DEC, 0xFE, "7 reserved bits")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.schema_id = ProtoField.new("Schema Id", "memx.memxoptions.memoirtop.sbe.v1.6.a.schemaid", ftypes.UINT8, nil, nil, nil, "The identifier of a message schema")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.sequence_number = ProtoField.new("Sequence Number", "memx.memxoptions.memoirtop.sbe.v1.6.a.sequencenumber", ftypes.UINT64)
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.sequenced_message = ProtoField.new("Sequenced Message", "memx.memxoptions.memoirtop.sbe.v1.6.a.sequencedmessage", ftypes.STRING)
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.session_id = ProtoField.new("Session Id", "memx.memxoptions.memoirtop.sbe.v1.6.a.sessionid", ftypes.UINT64, nil, nil, nil, "Session identifier")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.side = ProtoField.new("Side", "memx.memxoptions.memoirtop.sbe.v1.6.a.side", ftypes.STRING)
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.strike_price = ProtoField.new("Strike Price", "memx.memxoptions.memoirtop.sbe.v1.6.a.strikeprice", ftypes.DOUBLE, nil, nil, nil, "StrikePrice")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.strike_put_or_call = ProtoField.new("Strike Put Or Call", "memx.memxoptions.memoirtop.sbe.v1.6.a.strikeputorcall", ftypes.UINT8, nil, nil, nil, "StrikePutOrCall")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.symbol = ProtoField.new("Symbol", "memx.memxoptions.memoirtop.sbe.v1.6.a.symbol", ftypes.STRING)
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.template_id = ProtoField.new("Template Id", "memx.memxoptions.memoirtop.sbe.v1.6.a.templateid", ftypes.UINT8, nil, nil, nil, "T8 Identifier of the message template")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.timestamp_utc = ProtoField.new("Timestamp", "memx.memxoptions.memoirtop.sbe.v1.6.a.timestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.timestamp = ProtoField.new("Timestamp", "memx.memxoptions.memoirtop.sbe.v1.6.a.timestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.total_bid_size = ProtoField.new("Total Bid Size", "memx.memxoptions.memoirtop.sbe.v1.6.a.totalbidsize", ftypes.UINT32, nil, nil, nil, "TotalBidSize")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.total_bid_size_short = ProtoField.new("Total Bid Size Short", "memx.memxoptions.memoirtop.sbe.v1.6.a.totalbidsizeshort", ftypes.UINT16, nil, nil, nil, "TotalBidSize")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.total_offer_size = ProtoField.new("Total Offer Size", "memx.memxoptions.memoirtop.sbe.v1.6.a.totaloffersize", ftypes.UINT32, nil, nil, nil, "TotalOfferSize")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.total_offer_size_short = ProtoField.new("Total Offer Size Short", "memx.memxoptions.memoirtop.sbe.v1.6.a.totaloffersizeshort", ftypes.UINT16, nil, nil, nil, "TotalOfferSize")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.trade_conditions = ProtoField.new("Trade Conditions", "memx.memxoptions.memoirtop.sbe.v1.6.a.tradeconditions", ftypes.STRING, nil, nil, nil, "TradeConditions bit set")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.trade_id = ProtoField.new("Trade Id", "memx.memxoptions.memoirtop.sbe.v1.6.a.tradeid", ftypes.UINT64, nil, nil, nil, "TradeID")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.trading_session = ProtoField.new("Trading Session", "memx.memxoptions.memoirtop.sbe.v1.6.a.tradingsession", ftypes.STRING, nil, nil, nil, "TradingSession")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.underlier = ProtoField.new("Underlier", "memx.memxoptions.memoirtop.sbe.v1.6.a.underlier", ftypes.STRING)
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.version = ProtoField.new("Version", "memx.memxoptions.memoirtop.sbe.v1.6.a.version", ftypes.UINT16, nil, nil, nil, "The version number of the message schema that was used to encode a message")

-- Memx MemxOptions MemoirTop Sbe 1.6.a Framing
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.common_header = ProtoField.new("Common Header", "memx.memxoptions.memoirtop.sbe.v1.6.a.commonheader", ftypes.STRING)
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.packet = ProtoField.new("Packet", "memx.memxoptions.memoirtop.sbe.v1.6.a.packet", ftypes.STRING, nil, nil, nil, "Datagram")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.sbe_header = ProtoField.new("Sbe Header", "memx.memxoptions.memoirtop.sbe.v1.6.a.sbeheader", ftypes.STRING)
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.sbe_message = ProtoField.new("Sbe Message", "memx.memxoptions.memoirtop.sbe.v1.6.a.sbemessage", ftypes.STRING)

-- Memx MemxOptions MemoirTop 1.6.a Application Messages
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.best_bid_message = ProtoField.new("Best Bid Message", "memx.memxoptions.memoirtop.sbe.v1.6.a.bestbidmessage", ftypes.STRING, nil, nil, nil, "BestBidMessage")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.best_bid_offer_message = ProtoField.new("Best Bid Offer Message", "memx.memxoptions.memoirtop.sbe.v1.6.a.bestbidoffermessage", ftypes.STRING, nil, nil, nil, "BestBidOfferMessage")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.best_bid_short_message = ProtoField.new("Best Bid Short Message", "memx.memxoptions.memoirtop.sbe.v1.6.a.bestbidshortmessage", ftypes.STRING, nil, nil, nil, "BestBidShortMessage")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.best_offer_message = ProtoField.new("Best Offer Message", "memx.memxoptions.memoirtop.sbe.v1.6.a.bestoffermessage", ftypes.STRING, nil, nil, nil, "BestOfferMessage")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.best_offer_short_message = ProtoField.new("Best Offer Short Message", "memx.memxoptions.memoirtop.sbe.v1.6.a.bestoffershortmessage", ftypes.STRING, nil, nil, nil, "BestOfferShortMessage")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.broken_trade_message = ProtoField.new("Broken Trade Message", "memx.memxoptions.memoirtop.sbe.v1.6.a.brokentrademessage", ftypes.STRING, nil, nil, nil, "BrokenTradeMessage")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.clear_book_message = ProtoField.new("Clear Book Message", "memx.memxoptions.memoirtop.sbe.v1.6.a.clearbookmessage", ftypes.STRING, nil, nil, nil, "ClearBookMessage")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.corrected_trade_message = ProtoField.new("Corrected Trade Message", "memx.memxoptions.memoirtop.sbe.v1.6.a.correctedtrademessage", ftypes.STRING, nil, nil, nil, "CorrectedTradeMessage")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.instrument_directory_message = ProtoField.new("Instrument Directory Message", "memx.memxoptions.memoirtop.sbe.v1.6.a.instrumentdirectorymessage", ftypes.STRING, nil, nil, nil, "InstrumentDirectoryMessage")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.options_instrument_status_message = ProtoField.new("Options Instrument Status Message", "memx.memxoptions.memoirtop.sbe.v1.6.a.optionsinstrumentstatusmessage", ftypes.STRING, nil, nil, nil, "OptionsInstrumentStatusMessage")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.snapshot_complete_message = ProtoField.new("Snapshot Complete Message", "memx.memxoptions.memoirtop.sbe.v1.6.a.snapshotcompletemessage", ftypes.STRING, nil, nil, nil, "SnapshotCompleteMessage")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.trade_message = ProtoField.new("Trade Message", "memx.memxoptions.memoirtop.sbe.v1.6.a.trademessage", ftypes.STRING, nil, nil, nil, "TradeMessage")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.underlier_instrument_status_message = ProtoField.new("Underlier Instrument Status Message", "memx.memxoptions.memoirtop.sbe.v1.6.a.underlierinstrumentstatusmessage", ftypes.STRING, nil, nil, nil, "UnderlierInstrumentStatusMessage")

-- Memx MemxOptions MemoirTop 1.6.a Session Messages
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.heartbeat = ProtoField.new("Heartbeat", "memx.memxoptions.memoirtop.sbe.v1.6.a.heartbeat", ftypes.BYTES, nil, nil, nil, "The session is active; no data follows the header")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.session_shutdown = ProtoField.new("Session Shutdown", "memx.memxoptions.memoirtop.sbe.v1.6.a.sessionshutdown", ftypes.BYTES, nil, nil, nil, "No further sequenced messages will be sent for this session")

-- Memx MemxOptions MemoirTop Sbe 1.6.a Generated Fields
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.message_index = ProtoField.new("Message Index", "memx.memxoptions.memoirtop.sbe.v1.6.a.messageindex", ftypes.UINT16)
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "memx.memxoptions.memoirtop.sbe.v1.6.a.messagesequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_memx_memxoptions_memoirtop_sbe_v1_6_a.experts.undecoded = ProtoExpert.new("memx.memxoptions.memoirtop.sbe.v1.6.a.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.experts.trailing_bytes = ProtoExpert.new("memx.memxoptions.memoirtop.sbe.v1.6.a.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Memx MemxOptions MemoirTop Sbe 1.6.a Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
memx_memxoptions_memoirtop_sbe_v1_6_a.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Memx MemxOptions MemoirTop Sbe 1.6.a Element Dissection Options
show.application_messages = true
show.headers = true
show.structs = true
show.indexes = true
show.sequences = true

-- Register Memx MemxOptions MemoirTop Sbe 1.6.a Show Options
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_memx_memxoptions_memoirtop_sbe_v1_6_a.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_memx_memxoptions_memoirtop_sbe_v1_6_a.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_memx_memxoptions_memoirtop_sbe_v1_6_a.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_memx_memxoptions_memoirtop_sbe_v1_6_a.prefs.show_application_messages then
    show.application_messages = omi_memx_memxoptions_memoirtop_sbe_v1_6_a.prefs.show_application_messages
  end
  if show.headers ~= omi_memx_memxoptions_memoirtop_sbe_v1_6_a.prefs.show_headers then
    show.headers = omi_memx_memxoptions_memoirtop_sbe_v1_6_a.prefs.show_headers
  end
  if show.structs ~= omi_memx_memxoptions_memoirtop_sbe_v1_6_a.prefs.show_structs then
    show.structs = omi_memx_memxoptions_memoirtop_sbe_v1_6_a.prefs.show_structs
  end
  if show.indexes ~= omi_memx_memxoptions_memoirtop_sbe_v1_6_a.prefs.show_indexes then
    show.indexes = omi_memx_memxoptions_memoirtop_sbe_v1_6_a.prefs.show_indexes
  end
  if show.sequences ~= omi_memx_memxoptions_memoirtop_sbe_v1_6_a.prefs.show_sequences then
    show.sequences = omi_memx_memxoptions_memoirtop_sbe_v1_6_a.prefs.show_sequences
  end
  if memx_memxoptions_memoirtop_sbe_v1_6_a.timestamp_format ~= omi_memx_memxoptions_memoirtop_sbe_v1_6_a.prefs.timestamp_format then
    memx_memxoptions_memoirtop_sbe_v1_6_a.timestamp_format = omi_memx_memxoptions_memoirtop_sbe_v1_6_a.prefs.timestamp_format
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
-- Memx MemxOptions MemoirTop Sbe 1.6.a Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- As Of Sequence Number

memx_memxoptions_memoirtop_sbe_v1_6_a.as_of_sequence_number = {}

-- Size: As Of Sequence Number
memx_memxoptions_memoirtop_sbe_v1_6_a.as_of_sequence_number.size = 8

-- Parse: As Of Sequence Number
memx_memxoptions_memoirtop_sbe_v1_6_a.as_of_sequence_number.parse = TvbRange.uint64

-- Display: As Of Sequence Number
memx_memxoptions_memoirtop_sbe_v1_6_a.as_of_sequence_number.display = function(value)
  return "As Of Sequence Number: "..value
end

-- Dissect: As Of Sequence Number
memx_memxoptions_memoirtop_sbe_v1_6_a.as_of_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.as_of_sequence_number.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memoirtop_sbe_v1_6_a.as_of_sequence_number.parse(range)
  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.as_of_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.as_of_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price

memx_memxoptions_memoirtop_sbe_v1_6_a.bid_price = {}

-- Size: Bid Price
memx_memxoptions_memoirtop_sbe_v1_6_a.bid_price.size = 8

-- Parse: Bid Price
memx_memxoptions_memoirtop_sbe_v1_6_a.bid_price.parse = TvbRange.uint64

-- Display: Bid Price
memx_memxoptions_memoirtop_sbe_v1_6_a.bid_price.display = function(value)
  return "Bid Price: "..value
end

-- Translate: Bid Price
memx_memxoptions_memoirtop_sbe_v1_6_a.bid_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Bid Price
memx_memxoptions_memoirtop_sbe_v1_6_a.bid_price.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.bid_price.size
  local range = buffer(offset, length)
  local raw = memx_memxoptions_memoirtop_sbe_v1_6_a.bid_price.parse(range)
  local value = memx_memxoptions_memoirtop_sbe_v1_6_a.bid_price.translate(raw)
  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price Short: BidPrice

memx_memxoptions_memoirtop_sbe_v1_6_a.bid_price_short = {}

-- Size: Bid Price Short
memx_memxoptions_memoirtop_sbe_v1_6_a.bid_price_short.size = 2

-- Parse: Bid Price Short
memx_memxoptions_memoirtop_sbe_v1_6_a.bid_price_short.parse = TvbRange.uint

-- Display: Bid Price Short
memx_memxoptions_memoirtop_sbe_v1_6_a.bid_price_short.display = function(value)
  return "Bid Price Short: "..value
end

-- Translate: Bid Price Short
memx_memxoptions_memoirtop_sbe_v1_6_a.bid_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Bid Price Short
memx_memxoptions_memoirtop_sbe_v1_6_a.bid_price_short.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.bid_price_short.size
  local range = buffer(offset, length)
  local raw = memx_memxoptions_memoirtop_sbe_v1_6_a.bid_price_short.parse(range)
  local value = memx_memxoptions_memoirtop_sbe_v1_6_a.bid_price_short.translate(raw)
  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.bid_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.bid_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Length: Memx Udp Message Type

memx_memxoptions_memoirtop_sbe_v1_6_a.block_length = {}

-- Size: Block Length
memx_memxoptions_memoirtop_sbe_v1_6_a.block_length.size = 2

-- Parse: Block Length
memx_memxoptions_memoirtop_sbe_v1_6_a.block_length.parse = TvbRange.uint

-- Display: Block Length
memx_memxoptions_memoirtop_sbe_v1_6_a.block_length.display = function(value)
  return "Block Length: "..value
end

-- Dissect: Block Length
memx_memxoptions_memoirtop_sbe_v1_6_a.block_length.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.block_length.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memoirtop_sbe_v1_6_a.block_length.parse(range)
  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.block_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.block_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Capacity

memx_memxoptions_memoirtop_sbe_v1_6_a.capacity = {}

-- Size: Capacity
memx_memxoptions_memoirtop_sbe_v1_6_a.capacity.size = 1

-- Display: Capacity
memx_memxoptions_memoirtop_sbe_v1_6_a.capacity.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Capacity: No Value"
  end

  if value == "C" then
    return "Capacity: Customer (C)"
  end
  if value == "N" then
    return "Capacity: Non Customer (N)"
  end

  return "Capacity: Unknown("..value..")"
end

-- Dissect: Capacity
memx_memxoptions_memoirtop_sbe_v1_6_a.capacity.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.capacity.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.capacity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.capacity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Closing Only

memx_memxoptions_memoirtop_sbe_v1_6_a.closing_only = {}

-- Size: Closing Only
memx_memxoptions_memoirtop_sbe_v1_6_a.closing_only.size = 1

-- Parse: Closing Only
memx_memxoptions_memoirtop_sbe_v1_6_a.closing_only.parse = TvbRange.uint

-- Display: Closing Only
memx_memxoptions_memoirtop_sbe_v1_6_a.closing_only.labels = {
  [0] = "Closing Only: False (0)",
  [1] = "Closing Only: True (1)",
}

memx_memxoptions_memoirtop_sbe_v1_6_a.closing_only.display = function(value)
  return memx_memxoptions_memoirtop_sbe_v1_6_a.closing_only.labels[value] or "Closing Only: Unknown("..value..")"
end

-- Dissect: Closing Only
memx_memxoptions_memoirtop_sbe_v1_6_a.closing_only.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.closing_only.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memoirtop_sbe_v1_6_a.closing_only.parse(range)
  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.closing_only.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.closing_only, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Closing Time

memx_memxoptions_memoirtop_sbe_v1_6_a.closing_time = {}

-- Size: Closing Time
memx_memxoptions_memoirtop_sbe_v1_6_a.closing_time.size = 8

-- Parse: Closing Time
memx_memxoptions_memoirtop_sbe_v1_6_a.closing_time.parse = TvbRange.uint64

-- Dissect: Closing Time
memx_memxoptions_memoirtop_sbe_v1_6_a.closing_time.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.closing_time.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memoirtop_sbe_v1_6_a.closing_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.closing_time
  if memx_memxoptions_memoirtop_sbe_v1_6_a.timestamp_format == 3 then field = omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.closing_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Price

memx_memxoptions_memoirtop_sbe_v1_6_a.corrected_price = {}

-- Size: Corrected Price
memx_memxoptions_memoirtop_sbe_v1_6_a.corrected_price.size = 8

-- Parse: Corrected Price
memx_memxoptions_memoirtop_sbe_v1_6_a.corrected_price.parse = TvbRange.uint64

-- Display: Corrected Price
memx_memxoptions_memoirtop_sbe_v1_6_a.corrected_price.display = function(value)
  return "Corrected Price: "..value
end

-- Translate: Corrected Price
memx_memxoptions_memoirtop_sbe_v1_6_a.corrected_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Corrected Price
memx_memxoptions_memoirtop_sbe_v1_6_a.corrected_price.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.corrected_price.size
  local range = buffer(offset, length)
  local raw = memx_memxoptions_memoirtop_sbe_v1_6_a.corrected_price.parse(range)
  local value = memx_memxoptions_memoirtop_sbe_v1_6_a.corrected_price.translate(raw)
  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.corrected_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.corrected_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Quantity

memx_memxoptions_memoirtop_sbe_v1_6_a.corrected_quantity = {}

-- Size: Corrected Quantity
memx_memxoptions_memoirtop_sbe_v1_6_a.corrected_quantity.size = 4

-- Parse: Corrected Quantity
memx_memxoptions_memoirtop_sbe_v1_6_a.corrected_quantity.parse = TvbRange.uint

-- Display: Corrected Quantity
memx_memxoptions_memoirtop_sbe_v1_6_a.corrected_quantity.display = function(value)
  return "Corrected Quantity: "..value
end

-- Dissect: Corrected Quantity
memx_memxoptions_memoirtop_sbe_v1_6_a.corrected_quantity.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.corrected_quantity.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memoirtop_sbe_v1_6_a.corrected_quantity.parse(range)
  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.corrected_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.corrected_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cust Bid Size

memx_memxoptions_memoirtop_sbe_v1_6_a.cust_bid_size = {}

-- Size: Cust Bid Size
memx_memxoptions_memoirtop_sbe_v1_6_a.cust_bid_size.size = 4

-- Parse: Cust Bid Size
memx_memxoptions_memoirtop_sbe_v1_6_a.cust_bid_size.parse = TvbRange.uint

-- Display: Cust Bid Size
memx_memxoptions_memoirtop_sbe_v1_6_a.cust_bid_size.display = function(value)
  return "Cust Bid Size: "..value
end

-- Dissect: Cust Bid Size
memx_memxoptions_memoirtop_sbe_v1_6_a.cust_bid_size.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.cust_bid_size.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memoirtop_sbe_v1_6_a.cust_bid_size.parse(range)
  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.cust_bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.cust_bid_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cust Bid Size Short: CustBidSize

memx_memxoptions_memoirtop_sbe_v1_6_a.cust_bid_size_short = {}

-- Size: Cust Bid Size Short
memx_memxoptions_memoirtop_sbe_v1_6_a.cust_bid_size_short.size = 2

-- Parse: Cust Bid Size Short
memx_memxoptions_memoirtop_sbe_v1_6_a.cust_bid_size_short.parse = TvbRange.uint

-- Display: Cust Bid Size Short
memx_memxoptions_memoirtop_sbe_v1_6_a.cust_bid_size_short.display = function(value)
  return "Cust Bid Size Short: "..value
end

-- Dissect: Cust Bid Size Short
memx_memxoptions_memoirtop_sbe_v1_6_a.cust_bid_size_short.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.cust_bid_size_short.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memoirtop_sbe_v1_6_a.cust_bid_size_short.parse(range)
  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.cust_bid_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.cust_bid_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cust Offer Size

memx_memxoptions_memoirtop_sbe_v1_6_a.cust_offer_size = {}

-- Size: Cust Offer Size
memx_memxoptions_memoirtop_sbe_v1_6_a.cust_offer_size.size = 4

-- Parse: Cust Offer Size
memx_memxoptions_memoirtop_sbe_v1_6_a.cust_offer_size.parse = TvbRange.uint

-- Display: Cust Offer Size
memx_memxoptions_memoirtop_sbe_v1_6_a.cust_offer_size.display = function(value)
  return "Cust Offer Size: "..value
end

-- Dissect: Cust Offer Size
memx_memxoptions_memoirtop_sbe_v1_6_a.cust_offer_size.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.cust_offer_size.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memoirtop_sbe_v1_6_a.cust_offer_size.parse(range)
  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.cust_offer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.cust_offer_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cust Offer Size Short: CustOfferSize

memx_memxoptions_memoirtop_sbe_v1_6_a.cust_offer_size_short = {}

-- Size: Cust Offer Size Short
memx_memxoptions_memoirtop_sbe_v1_6_a.cust_offer_size_short.size = 2

-- Parse: Cust Offer Size Short
memx_memxoptions_memoirtop_sbe_v1_6_a.cust_offer_size_short.parse = TvbRange.uint

-- Display: Cust Offer Size Short
memx_memxoptions_memoirtop_sbe_v1_6_a.cust_offer_size_short.display = function(value)
  return "Cust Offer Size Short: "..value
end

-- Dissect: Cust Offer Size Short
memx_memxoptions_memoirtop_sbe_v1_6_a.cust_offer_size_short.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.cust_offer_size_short.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memoirtop_sbe_v1_6_a.cust_offer_size_short.parse(range)
  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.cust_offer_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.cust_offer_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cust Quantity

memx_memxoptions_memoirtop_sbe_v1_6_a.cust_quantity = {}

-- Size: Cust Quantity
memx_memxoptions_memoirtop_sbe_v1_6_a.cust_quantity.size = 4

-- Parse: Cust Quantity
memx_memxoptions_memoirtop_sbe_v1_6_a.cust_quantity.parse = TvbRange.uint

-- Display: Cust Quantity
memx_memxoptions_memoirtop_sbe_v1_6_a.cust_quantity.display = function(value)
  return "Cust Quantity: "..value
end

-- Dissect: Cust Quantity
memx_memxoptions_memoirtop_sbe_v1_6_a.cust_quantity.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.cust_quantity.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memoirtop_sbe_v1_6_a.cust_quantity.parse(range)
  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.cust_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.cust_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Header Length: Total bytes in this header

memx_memxoptions_memoirtop_sbe_v1_6_a.header_length = {}

-- Size: Header Length
memx_memxoptions_memoirtop_sbe_v1_6_a.header_length.size = 1

-- Parse: Header Length
memx_memxoptions_memoirtop_sbe_v1_6_a.header_length.parse = TvbRange.uint

-- Display: Header Length
memx_memxoptions_memoirtop_sbe_v1_6_a.header_length.display = function(value)
  return "Header Length: "..value
end

-- Dissect: Header Length
memx_memxoptions_memoirtop_sbe_v1_6_a.header_length.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.header_length.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memoirtop_sbe_v1_6_a.header_length.parse(range)
  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.header_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.header_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Trading Status

memx_memxoptions_memoirtop_sbe_v1_6_a.instrument_trading_status = {}

-- Size: Instrument Trading Status
memx_memxoptions_memoirtop_sbe_v1_6_a.instrument_trading_status.size = 1

-- Display: Instrument Trading Status
memx_memxoptions_memoirtop_sbe_v1_6_a.instrument_trading_status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Instrument Trading Status: No Value"
  end

  if value == "H" then
    return "Instrument Trading Status: Halted (H)"
  end
  if value == "T" then
    return "Instrument Trading Status: Trading (T)"
  end

  return "Instrument Trading Status: Unknown("..value..")"
end

-- Dissect: Instrument Trading Status
memx_memxoptions_memoirtop_sbe_v1_6_a.instrument_trading_status.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.instrument_trading_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.instrument_trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.instrument_trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Trading Status Reason

memx_memxoptions_memoirtop_sbe_v1_6_a.instrument_trading_status_reason = {}

-- Size: Instrument Trading Status Reason
memx_memxoptions_memoirtop_sbe_v1_6_a.instrument_trading_status_reason.size = 1

-- Display: Instrument Trading Status Reason
memx_memxoptions_memoirtop_sbe_v1_6_a.instrument_trading_status_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Instrument Trading Status Reason: No Value"
  end

  if value == "X" then
    return "Instrument Trading Status Reason: None (X)"
  end
  if value == "A" then
    return "Instrument Trading Status Reason: Administrative (A)"
  end

  return "Instrument Trading Status Reason: Unknown("..value..")"
end

-- Dissect: Instrument Trading Status Reason
memx_memxoptions_memoirtop_sbe_v1_6_a.instrument_trading_status_reason.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.instrument_trading_status_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.instrument_trading_status_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.instrument_trading_status_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Is Test Symbol

memx_memxoptions_memoirtop_sbe_v1_6_a.is_test_symbol = {}

-- Size: Is Test Symbol
memx_memxoptions_memoirtop_sbe_v1_6_a.is_test_symbol.size = 1

-- Parse: Is Test Symbol
memx_memxoptions_memoirtop_sbe_v1_6_a.is_test_symbol.parse = TvbRange.uint

-- Display: Is Test Symbol
memx_memxoptions_memoirtop_sbe_v1_6_a.is_test_symbol.labels = {
  [0] = "Is Test Symbol: False (0)",
  [1] = "Is Test Symbol: True (1)",
}

memx_memxoptions_memoirtop_sbe_v1_6_a.is_test_symbol.display = function(value)
  return memx_memxoptions_memoirtop_sbe_v1_6_a.is_test_symbol.labels[value] or "Is Test Symbol: Unknown("..value..")"
end

-- Dissect: Is Test Symbol
memx_memxoptions_memoirtop_sbe_v1_6_a.is_test_symbol.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.is_test_symbol.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memoirtop_sbe_v1_6_a.is_test_symbol.parse(range)
  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.is_test_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.is_test_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Maturity Date

memx_memxoptions_memoirtop_sbe_v1_6_a.maturity_date = {}

-- Size: Maturity Date
memx_memxoptions_memoirtop_sbe_v1_6_a.maturity_date.size = 8

-- Display: Maturity Date
memx_memxoptions_memoirtop_sbe_v1_6_a.maturity_date.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Maturity Date: No Value"
  end

  return "Maturity Date: "..value
end

-- Dissect: Maturity Date
memx_memxoptions_memoirtop_sbe_v1_6_a.maturity_date.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.maturity_date.size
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

  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.maturity_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.maturity_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages in this packet

memx_memxoptions_memoirtop_sbe_v1_6_a.message_count = {}

-- Size: Message Count
memx_memxoptions_memoirtop_sbe_v1_6_a.message_count.size = 2

-- Parse: Message Count
memx_memxoptions_memoirtop_sbe_v1_6_a.message_count.parse = TvbRange.uint

-- Display: Message Count
memx_memxoptions_memoirtop_sbe_v1_6_a.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
memx_memxoptions_memoirtop_sbe_v1_6_a.message_count.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.message_count.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memoirtop_sbe_v1_6_a.message_count.parse(range)
  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Number of bytes in the following message

memx_memxoptions_memoirtop_sbe_v1_6_a.message_length = {}

-- Size: Message Length
memx_memxoptions_memoirtop_sbe_v1_6_a.message_length.size = 2

-- Parse: Message Length
memx_memxoptions_memoirtop_sbe_v1_6_a.message_length.parse = TvbRange.uint

-- Display: Message Length
memx_memxoptions_memoirtop_sbe_v1_6_a.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
memx_memxoptions_memoirtop_sbe_v1_6_a.message_length.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.message_length.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memoirtop_sbe_v1_6_a.message_length.parse(range)
  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type

memx_memxoptions_memoirtop_sbe_v1_6_a.message_type = {}

-- Size: Message Type
memx_memxoptions_memoirtop_sbe_v1_6_a.message_type.size = 1

-- Parse: Message Type
memx_memxoptions_memoirtop_sbe_v1_6_a.message_type.parse = TvbRange.uint

-- Display: Message Type
memx_memxoptions_memoirtop_sbe_v1_6_a.message_type.labels = {
  [0] = "Message Type: Heartbeat Message (0)",
  [1] = "Message Type: Session Shutdown Message (1)",
  [2] = "Message Type: Sequenced Message (2)",
}

memx_memxoptions_memoirtop_sbe_v1_6_a.message_type.display = function(value)
  return memx_memxoptions_memoirtop_sbe_v1_6_a.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
memx_memxoptions_memoirtop_sbe_v1_6_a.message_type.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.message_type.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memoirtop_sbe_v1_6_a.message_type.parse(range)
  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Price

memx_memxoptions_memoirtop_sbe_v1_6_a.offer_price = {}

-- Size: Offer Price
memx_memxoptions_memoirtop_sbe_v1_6_a.offer_price.size = 8

-- Parse: Offer Price
memx_memxoptions_memoirtop_sbe_v1_6_a.offer_price.parse = TvbRange.uint64

-- Display: Offer Price
memx_memxoptions_memoirtop_sbe_v1_6_a.offer_price.display = function(value)
  return "Offer Price: "..value
end

-- Translate: Offer Price
memx_memxoptions_memoirtop_sbe_v1_6_a.offer_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Offer Price
memx_memxoptions_memoirtop_sbe_v1_6_a.offer_price.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.offer_price.size
  local range = buffer(offset, length)
  local raw = memx_memxoptions_memoirtop_sbe_v1_6_a.offer_price.parse(range)
  local value = memx_memxoptions_memoirtop_sbe_v1_6_a.offer_price.translate(raw)
  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.offer_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.offer_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Price Short: OfferPrice

memx_memxoptions_memoirtop_sbe_v1_6_a.offer_price_short = {}

-- Size: Offer Price Short
memx_memxoptions_memoirtop_sbe_v1_6_a.offer_price_short.size = 2

-- Parse: Offer Price Short
memx_memxoptions_memoirtop_sbe_v1_6_a.offer_price_short.parse = TvbRange.uint

-- Display: Offer Price Short
memx_memxoptions_memoirtop_sbe_v1_6_a.offer_price_short.display = function(value)
  return "Offer Price Short: "..value
end

-- Translate: Offer Price Short
memx_memxoptions_memoirtop_sbe_v1_6_a.offer_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Offer Price Short
memx_memxoptions_memoirtop_sbe_v1_6_a.offer_price_short.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.offer_price_short.size
  local range = buffer(offset, length)
  local raw = memx_memxoptions_memoirtop_sbe_v1_6_a.offer_price_short.parse(range)
  local value = memx_memxoptions_memoirtop_sbe_v1_6_a.offer_price_short.translate(raw)
  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.offer_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.offer_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Options Product Type

memx_memxoptions_memoirtop_sbe_v1_6_a.options_product_type = {}

-- Size: Options Product Type
memx_memxoptions_memoirtop_sbe_v1_6_a.options_product_type.size = 1

-- Parse: Options Product Type
memx_memxoptions_memoirtop_sbe_v1_6_a.options_product_type.parse = TvbRange.uint

-- Display: Options Product Type
memx_memxoptions_memoirtop_sbe_v1_6_a.options_product_type.labels = {
  [0] = "Options Product Type: Equity Underlying (0)",
  [1] = "Options Product Type: Index Underlying (1)",
}

memx_memxoptions_memoirtop_sbe_v1_6_a.options_product_type.display = function(value)
  return memx_memxoptions_memoirtop_sbe_v1_6_a.options_product_type.labels[value] or "Options Product Type: Unknown("..value..")"
end

-- Dissect: Options Product Type
memx_memxoptions_memoirtop_sbe_v1_6_a.options_product_type.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.options_product_type.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memoirtop_sbe_v1_6_a.options_product_type.parse(range)
  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.options_product_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.options_product_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Price

memx_memxoptions_memoirtop_sbe_v1_6_a.original_price = {}

-- Size: Original Price
memx_memxoptions_memoirtop_sbe_v1_6_a.original_price.size = 8

-- Parse: Original Price
memx_memxoptions_memoirtop_sbe_v1_6_a.original_price.parse = TvbRange.uint64

-- Display: Original Price
memx_memxoptions_memoirtop_sbe_v1_6_a.original_price.display = function(value)
  return "Original Price: "..value
end

-- Translate: Original Price
memx_memxoptions_memoirtop_sbe_v1_6_a.original_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Original Price
memx_memxoptions_memoirtop_sbe_v1_6_a.original_price.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.original_price.size
  local range = buffer(offset, length)
  local raw = memx_memxoptions_memoirtop_sbe_v1_6_a.original_price.parse(range)
  local value = memx_memxoptions_memoirtop_sbe_v1_6_a.original_price.translate(raw)
  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.original_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.original_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Quantity

memx_memxoptions_memoirtop_sbe_v1_6_a.original_quantity = {}

-- Size: Original Quantity
memx_memxoptions_memoirtop_sbe_v1_6_a.original_quantity.size = 4

-- Parse: Original Quantity
memx_memxoptions_memoirtop_sbe_v1_6_a.original_quantity.parse = TvbRange.uint

-- Display: Original Quantity
memx_memxoptions_memoirtop_sbe_v1_6_a.original_quantity.display = function(value)
  return "Original Quantity: "..value
end

-- Dissect: Original Quantity
memx_memxoptions_memoirtop_sbe_v1_6_a.original_quantity.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.original_quantity.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memoirtop_sbe_v1_6_a.original_quantity.parse(range)
  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.original_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.original_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Osi Root

memx_memxoptions_memoirtop_sbe_v1_6_a.osi_root = {}

-- Size: Osi Root
memx_memxoptions_memoirtop_sbe_v1_6_a.osi_root.size = 6

-- Display: Osi Root
memx_memxoptions_memoirtop_sbe_v1_6_a.osi_root.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Osi Root: No Value"
  end

  return "Osi Root: "..value
end

-- Dissect: Osi Root
memx_memxoptions_memoirtop_sbe_v1_6_a.osi_root.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.osi_root.size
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

  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.osi_root.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.osi_root, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price

memx_memxoptions_memoirtop_sbe_v1_6_a.price = {}

-- Size: Price
memx_memxoptions_memoirtop_sbe_v1_6_a.price.size = 8

-- Parse: Price
memx_memxoptions_memoirtop_sbe_v1_6_a.price.parse = TvbRange.uint64

-- Display: Price
memx_memxoptions_memoirtop_sbe_v1_6_a.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
memx_memxoptions_memoirtop_sbe_v1_6_a.price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Price
memx_memxoptions_memoirtop_sbe_v1_6_a.price.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.price.size
  local range = buffer(offset, length)
  local raw = memx_memxoptions_memoirtop_sbe_v1_6_a.price.parse(range)
  local value = memx_memxoptions_memoirtop_sbe_v1_6_a.price.translate(raw)
  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity

memx_memxoptions_memoirtop_sbe_v1_6_a.quantity = {}

-- Size: Quantity
memx_memxoptions_memoirtop_sbe_v1_6_a.quantity.size = 4

-- Parse: Quantity
memx_memxoptions_memoirtop_sbe_v1_6_a.quantity.parse = TvbRange.uint

-- Display: Quantity
memx_memxoptions_memoirtop_sbe_v1_6_a.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
memx_memxoptions_memoirtop_sbe_v1_6_a.quantity.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.quantity.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memoirtop_sbe_v1_6_a.quantity.parse(range)
  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Schema Id: The identifier of a message schema

memx_memxoptions_memoirtop_sbe_v1_6_a.schema_id = {}

-- Size: Schema Id
memx_memxoptions_memoirtop_sbe_v1_6_a.schema_id.size = 1

-- Parse: Schema Id
memx_memxoptions_memoirtop_sbe_v1_6_a.schema_id.parse = TvbRange.uint

-- Display: Schema Id
memx_memxoptions_memoirtop_sbe_v1_6_a.schema_id.display = function(value)
  if value == 11 then
    return "Schema Id: Com Memx Us Options Memoir Top Sbe V1 6 (11)"
  end

  return "Schema Id: Unknown("..value..")"
end

-- Dissect: Schema Id
memx_memxoptions_memoirtop_sbe_v1_6_a.schema_id.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.schema_id.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memoirtop_sbe_v1_6_a.schema_id.parse(range)
  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.schema_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.schema_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number

memx_memxoptions_memoirtop_sbe_v1_6_a.sequence_number = {}

-- Size: Sequence Number
memx_memxoptions_memoirtop_sbe_v1_6_a.sequence_number.size = 8

-- Parse: Sequence Number
memx_memxoptions_memoirtop_sbe_v1_6_a.sequence_number.parse = TvbRange.uint64

-- Display: Sequence Number
memx_memxoptions_memoirtop_sbe_v1_6_a.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
memx_memxoptions_memoirtop_sbe_v1_6_a.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.sequence_number.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memoirtop_sbe_v1_6_a.sequence_number.parse(range)
  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Id: Session identifier

memx_memxoptions_memoirtop_sbe_v1_6_a.session_id = {}

-- Size: Session Id
memx_memxoptions_memoirtop_sbe_v1_6_a.session_id.size = 8

-- Parse: Session Id
memx_memxoptions_memoirtop_sbe_v1_6_a.session_id.parse = TvbRange.uint64

-- Display: Session Id
memx_memxoptions_memoirtop_sbe_v1_6_a.session_id.display = function(value)
  return "Session Id: "..value
end

-- Dissect: Session Id
memx_memxoptions_memoirtop_sbe_v1_6_a.session_id.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.session_id.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memoirtop_sbe_v1_6_a.session_id.parse(range)
  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.session_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side

memx_memxoptions_memoirtop_sbe_v1_6_a.side = {}

-- Size: Side
memx_memxoptions_memoirtop_sbe_v1_6_a.side.size = 1

-- Display: Side
memx_memxoptions_memoirtop_sbe_v1_6_a.side.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Side: No Value"
  end

  if value == "B" then
    return "Side: Buy (B)"
  end
  if value == "S" then
    return "Side: Sell (S)"
  end

  return "Side: Unknown("..value..")"
end

-- Dissect: Side
memx_memxoptions_memoirtop_sbe_v1_6_a.side.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price

memx_memxoptions_memoirtop_sbe_v1_6_a.strike_price = {}

-- Size: Strike Price
memx_memxoptions_memoirtop_sbe_v1_6_a.strike_price.size = 8

-- Parse: Strike Price
memx_memxoptions_memoirtop_sbe_v1_6_a.strike_price.parse = TvbRange.uint64

-- Display: Strike Price
memx_memxoptions_memoirtop_sbe_v1_6_a.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Translate: Strike Price
memx_memxoptions_memoirtop_sbe_v1_6_a.strike_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Strike Price
memx_memxoptions_memoirtop_sbe_v1_6_a.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.strike_price.size
  local range = buffer(offset, length)
  local raw = memx_memxoptions_memoirtop_sbe_v1_6_a.strike_price.parse(range)
  local value = memx_memxoptions_memoirtop_sbe_v1_6_a.strike_price.translate(raw)
  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Put Or Call

memx_memxoptions_memoirtop_sbe_v1_6_a.strike_put_or_call = {}

-- Size: Strike Put Or Call
memx_memxoptions_memoirtop_sbe_v1_6_a.strike_put_or_call.size = 1

-- Parse: Strike Put Or Call
memx_memxoptions_memoirtop_sbe_v1_6_a.strike_put_or_call.parse = TvbRange.uint

-- Display: Strike Put Or Call
memx_memxoptions_memoirtop_sbe_v1_6_a.strike_put_or_call.labels = {
  [0] = "Strike Put Or Call: Put (0)",
  [1] = "Strike Put Or Call: Call (1)",
}

memx_memxoptions_memoirtop_sbe_v1_6_a.strike_put_or_call.display = function(value)
  return memx_memxoptions_memoirtop_sbe_v1_6_a.strike_put_or_call.labels[value] or "Strike Put Or Call: Unknown("..value..")"
end

-- Dissect: Strike Put Or Call
memx_memxoptions_memoirtop_sbe_v1_6_a.strike_put_or_call.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.strike_put_or_call.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memoirtop_sbe_v1_6_a.strike_put_or_call.parse(range)
  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.strike_put_or_call.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.strike_put_or_call, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol

memx_memxoptions_memoirtop_sbe_v1_6_a.symbol = {}

-- Size: Symbol
memx_memxoptions_memoirtop_sbe_v1_6_a.symbol.size = 8

-- Display: Symbol
memx_memxoptions_memoirtop_sbe_v1_6_a.symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol: No Value"
  end

  return "Symbol: "..value
end

-- Dissect: Symbol
memx_memxoptions_memoirtop_sbe_v1_6_a.symbol.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.symbol.size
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

  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Template Id: T8 Identifier of the message template

memx_memxoptions_memoirtop_sbe_v1_6_a.template_id = {}

-- Size: Template Id
memx_memxoptions_memoirtop_sbe_v1_6_a.template_id.size = 1

-- Parse: Template Id
memx_memxoptions_memoirtop_sbe_v1_6_a.template_id.parse = TvbRange.uint

-- Display: Template Id
memx_memxoptions_memoirtop_sbe_v1_6_a.template_id.labels = {
  [1] = "Template Id: Instrument Directory Message (1)",
  [2] = "Template Id: Options Instrument Status Message (2)",
  [3] = "Template Id: Underlier Instrument Status Message (3)",
  [5] = "Template Id: Broken Trade Message (5)",
  [6] = "Template Id: Corrected Trade Message (6)",
  [7] = "Template Id: Snapshot Complete Message (7)",
  [10] = "Template Id: Best Bid Offer Message (10)",
  [11] = "Template Id: Best Bid Message (11)",
  [12] = "Template Id: Best Offer Message (12)",
  [13] = "Template Id: Best Bid Short Message (13)",
  [14] = "Template Id: Best Offer Short Message (14)",
  [15] = "Template Id: Trade Message (15)",
  [16] = "Template Id: Clear Book Message (16)",
}

memx_memxoptions_memoirtop_sbe_v1_6_a.template_id.display = function(value)
  return memx_memxoptions_memoirtop_sbe_v1_6_a.template_id.labels[value] or "Template Id: Unknown("..value..")"
end

-- Dissect: Template Id
memx_memxoptions_memoirtop_sbe_v1_6_a.template_id.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.template_id.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memoirtop_sbe_v1_6_a.template_id.parse(range)
  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.template_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.template_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp

memx_memxoptions_memoirtop_sbe_v1_6_a.timestamp = {}

-- Size: Timestamp
memx_memxoptions_memoirtop_sbe_v1_6_a.timestamp.size = 8

-- Parse: Timestamp
memx_memxoptions_memoirtop_sbe_v1_6_a.timestamp.parse = TvbRange.uint64

-- Dissect: Timestamp
memx_memxoptions_memoirtop_sbe_v1_6_a.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.timestamp.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memoirtop_sbe_v1_6_a.timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.timestamp
  if memx_memxoptions_memoirtop_sbe_v1_6_a.timestamp_format == 3 then field = omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Total Bid Size

memx_memxoptions_memoirtop_sbe_v1_6_a.total_bid_size = {}

-- Size: Total Bid Size
memx_memxoptions_memoirtop_sbe_v1_6_a.total_bid_size.size = 4

-- Parse: Total Bid Size
memx_memxoptions_memoirtop_sbe_v1_6_a.total_bid_size.parse = TvbRange.uint

-- Display: Total Bid Size
memx_memxoptions_memoirtop_sbe_v1_6_a.total_bid_size.display = function(value)
  return "Total Bid Size: "..value
end

-- Dissect: Total Bid Size
memx_memxoptions_memoirtop_sbe_v1_6_a.total_bid_size.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.total_bid_size.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memoirtop_sbe_v1_6_a.total_bid_size.parse(range)
  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.total_bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.total_bid_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Total Bid Size Short: TotalBidSize

memx_memxoptions_memoirtop_sbe_v1_6_a.total_bid_size_short = {}

-- Size: Total Bid Size Short
memx_memxoptions_memoirtop_sbe_v1_6_a.total_bid_size_short.size = 2

-- Parse: Total Bid Size Short
memx_memxoptions_memoirtop_sbe_v1_6_a.total_bid_size_short.parse = TvbRange.uint

-- Display: Total Bid Size Short
memx_memxoptions_memoirtop_sbe_v1_6_a.total_bid_size_short.display = function(value)
  return "Total Bid Size Short: "..value
end

-- Dissect: Total Bid Size Short
memx_memxoptions_memoirtop_sbe_v1_6_a.total_bid_size_short.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.total_bid_size_short.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memoirtop_sbe_v1_6_a.total_bid_size_short.parse(range)
  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.total_bid_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.total_bid_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Total Offer Size

memx_memxoptions_memoirtop_sbe_v1_6_a.total_offer_size = {}

-- Size: Total Offer Size
memx_memxoptions_memoirtop_sbe_v1_6_a.total_offer_size.size = 4

-- Parse: Total Offer Size
memx_memxoptions_memoirtop_sbe_v1_6_a.total_offer_size.parse = TvbRange.uint

-- Display: Total Offer Size
memx_memxoptions_memoirtop_sbe_v1_6_a.total_offer_size.display = function(value)
  return "Total Offer Size: "..value
end

-- Dissect: Total Offer Size
memx_memxoptions_memoirtop_sbe_v1_6_a.total_offer_size.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.total_offer_size.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memoirtop_sbe_v1_6_a.total_offer_size.parse(range)
  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.total_offer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.total_offer_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Total Offer Size Short: TotalOfferSize

memx_memxoptions_memoirtop_sbe_v1_6_a.total_offer_size_short = {}

-- Size: Total Offer Size Short
memx_memxoptions_memoirtop_sbe_v1_6_a.total_offer_size_short.size = 2

-- Parse: Total Offer Size Short
memx_memxoptions_memoirtop_sbe_v1_6_a.total_offer_size_short.parse = TvbRange.uint

-- Display: Total Offer Size Short
memx_memxoptions_memoirtop_sbe_v1_6_a.total_offer_size_short.display = function(value)
  return "Total Offer Size Short: "..value
end

-- Dissect: Total Offer Size Short
memx_memxoptions_memoirtop_sbe_v1_6_a.total_offer_size_short.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.total_offer_size_short.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memoirtop_sbe_v1_6_a.total_offer_size_short.parse(range)
  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.total_offer_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.total_offer_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Id

memx_memxoptions_memoirtop_sbe_v1_6_a.trade_id = {}

-- Size: Trade Id
memx_memxoptions_memoirtop_sbe_v1_6_a.trade_id.size = 8

-- Parse: Trade Id
memx_memxoptions_memoirtop_sbe_v1_6_a.trade_id.parse = TvbRange.uint64

-- Display: Trade Id
memx_memxoptions_memoirtop_sbe_v1_6_a.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
memx_memxoptions_memoirtop_sbe_v1_6_a.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.trade_id.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memoirtop_sbe_v1_6_a.trade_id.parse(range)
  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Session

memx_memxoptions_memoirtop_sbe_v1_6_a.trading_session = {}

-- Size: Trading Session
memx_memxoptions_memoirtop_sbe_v1_6_a.trading_session.size = 1

-- Display: Trading Session
memx_memxoptions_memoirtop_sbe_v1_6_a.trading_session.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trading Session: No Value"
  end

  if value == "1" then
    return "Trading Session: Open (1)"
  end
  if value == "2" then
    return "Trading Session: Closed (2)"
  end

  return "Trading Session: Unknown("..value..")"
end

-- Dissect: Trading Session
memx_memxoptions_memoirtop_sbe_v1_6_a.trading_session.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.trading_session.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.trading_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.trading_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlier

memx_memxoptions_memoirtop_sbe_v1_6_a.underlier = {}

-- Size: Underlier
memx_memxoptions_memoirtop_sbe_v1_6_a.underlier.size = 6

-- Display: Underlier
memx_memxoptions_memoirtop_sbe_v1_6_a.underlier.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlier: No Value"
  end

  return "Underlier: "..value
end

-- Dissect: Underlier
memx_memxoptions_memoirtop_sbe_v1_6_a.underlier.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.underlier.size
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

  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.underlier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.underlier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: The version number of the message schema that was used to encode a message

memx_memxoptions_memoirtop_sbe_v1_6_a.version = {}

-- Size: Version
memx_memxoptions_memoirtop_sbe_v1_6_a.version.size = 2

-- Parse: Version
memx_memxoptions_memoirtop_sbe_v1_6_a.version.parse = TvbRange.uint

-- Display: Version
memx_memxoptions_memoirtop_sbe_v1_6_a.version.display = function(value)
  if value == 262 then
    return "Version: 262"
  end

  return "Version: Unknown("..value..")"
end

-- Dissect: Version
memx_memxoptions_memoirtop_sbe_v1_6_a.version.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memoirtop_sbe_v1_6_a.version.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memoirtop_sbe_v1_6_a.version.parse(range)
  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.version, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Memx MemxOptions MemoirTop Sbe 1.6.a
-----------------------------------------------------------------------

-- ***********************************************************************
-- Clear Book Message

memx_memxoptions_memoirtop_sbe_v1_6_a.clear_book_message = {}

-- Size: Clear Book Message
memx_memxoptions_memoirtop_sbe_v1_6_a.clear_book_message.size =
  memx_memxoptions_memoirtop_sbe_v1_6_a.timestamp.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.symbol.size

-- Display: Clear Book Message
memx_memxoptions_memoirtop_sbe_v1_6_a.clear_book_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Clear Book Message
memx_memxoptions_memoirtop_sbe_v1_6_a.clear_book_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = memx_memxoptions_memoirtop_sbe_v1_6_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: BestBidSymbol
  index, symbol = memx_memxoptions_memoirtop_sbe_v1_6_a.symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Clear Book Message
memx_memxoptions_memoirtop_sbe_v1_6_a.clear_book_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.clear_book_message, buffer(offset, 0))
    local index = memx_memxoptions_memoirtop_sbe_v1_6_a.clear_book_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memoirtop_sbe_v1_6_a.clear_book_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memoirtop_sbe_v1_6_a.clear_book_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Conditions: TradeConditions bit set

memx_memxoptions_memoirtop_sbe_v1_6_a.trade_conditions = {}

-- Size: Trade Conditions
memx_memxoptions_memoirtop_sbe_v1_6_a.trade_conditions.size = 1

-- Parse: Trade Conditions
memx_memxoptions_memoirtop_sbe_v1_6_a.trade_conditions.parse = TvbRange.le_uint

-- Display: Trade Conditions
memx_memxoptions_memoirtop_sbe_v1_6_a.trade_conditions.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Intermarket Sweep flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Intermarket Sweep"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Trade Conditions
memx_memxoptions_memoirtop_sbe_v1_6_a.trade_conditions.bits = function(range, value, packet, parent)

  -- Intermarket Sweep: 1 Bit
  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.intermarket_sweep, range, value)

  -- Reserved 2 To 8: 7 Bit
  tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.reserved_2_to_8, range, value)
end

-- Dissect: Trade Conditions
memx_memxoptions_memoirtop_sbe_v1_6_a.trade_conditions.dissect = function(buffer, offset, packet, parent)
  local size = memx_memxoptions_memoirtop_sbe_v1_6_a.trade_conditions.size
  local range = buffer(offset, size)
  local value = memx_memxoptions_memoirtop_sbe_v1_6_a.trade_conditions.parse(range)
  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.trade_conditions.display(range, value, packet, parent)
  local element = tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.trade_conditions, range, display)

  if show.structs then
    memx_memxoptions_memoirtop_sbe_v1_6_a.trade_conditions.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Trade Message

memx_memxoptions_memoirtop_sbe_v1_6_a.trade_message = {}

-- Size: Trade Message
memx_memxoptions_memoirtop_sbe_v1_6_a.trade_message.size =
  memx_memxoptions_memoirtop_sbe_v1_6_a.timestamp.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.symbol.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.trade_id.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.trade_conditions.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.side.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.quantity.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.price.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.cust_quantity.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.capacity.size

-- Display: Trade Message
memx_memxoptions_memoirtop_sbe_v1_6_a.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
memx_memxoptions_memoirtop_sbe_v1_6_a.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = memx_memxoptions_memoirtop_sbe_v1_6_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: BestBidSymbol
  index, symbol = memx_memxoptions_memoirtop_sbe_v1_6_a.symbol.dissect(buffer, index, packet, parent)

  -- Trade Id: uint64
  index, trade_id = memx_memxoptions_memoirtop_sbe_v1_6_a.trade_id.dissect(buffer, index, packet, parent)

  -- Trade Conditions: Struct of 2 fields
  index, trade_conditions = memx_memxoptions_memoirtop_sbe_v1_6_a.trade_conditions.dissect(buffer, index, packet, parent)

  -- Side: SideType
  index, side = memx_memxoptions_memoirtop_sbe_v1_6_a.side.dissect(buffer, index, packet, parent)

  -- Quantity: uint32
  index, quantity = memx_memxoptions_memoirtop_sbe_v1_6_a.quantity.dissect(buffer, index, packet, parent)

  -- Price: PriceType
  index, price = memx_memxoptions_memoirtop_sbe_v1_6_a.price.dissect(buffer, index, packet, parent)

  -- Cust Quantity: uint32
  index, cust_quantity = memx_memxoptions_memoirtop_sbe_v1_6_a.cust_quantity.dissect(buffer, index, packet, parent)

  -- Capacity: OrderCapacityType
  index, capacity = memx_memxoptions_memoirtop_sbe_v1_6_a.capacity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Message
memx_memxoptions_memoirtop_sbe_v1_6_a.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.trade_message, buffer(offset, 0))
    local index = memx_memxoptions_memoirtop_sbe_v1_6_a.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memoirtop_sbe_v1_6_a.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memoirtop_sbe_v1_6_a.trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Best Offer Short Message

memx_memxoptions_memoirtop_sbe_v1_6_a.best_offer_short_message = {}

-- Size: Best Offer Short Message
memx_memxoptions_memoirtop_sbe_v1_6_a.best_offer_short_message.size =
  memx_memxoptions_memoirtop_sbe_v1_6_a.timestamp.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.symbol.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.total_offer_size_short.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.cust_offer_size_short.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.offer_price_short.size

-- Display: Best Offer Short Message
memx_memxoptions_memoirtop_sbe_v1_6_a.best_offer_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Best Offer Short Message
memx_memxoptions_memoirtop_sbe_v1_6_a.best_offer_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = memx_memxoptions_memoirtop_sbe_v1_6_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: BestBidSymbol
  index, symbol = memx_memxoptions_memoirtop_sbe_v1_6_a.symbol.dissect(buffer, index, packet, parent)

  -- Total Offer Size Short: uint16
  index, total_offer_size_short = memx_memxoptions_memoirtop_sbe_v1_6_a.total_offer_size_short.dissect(buffer, index, packet, parent)

  -- Cust Offer Size Short: uint16
  index, cust_offer_size_short = memx_memxoptions_memoirtop_sbe_v1_6_a.cust_offer_size_short.dissect(buffer, index, packet, parent)

  -- Offer Price Short: ShortPriceType
  index, offer_price_short = memx_memxoptions_memoirtop_sbe_v1_6_a.offer_price_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Best Offer Short Message
memx_memxoptions_memoirtop_sbe_v1_6_a.best_offer_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.best_offer_short_message, buffer(offset, 0))
    local index = memx_memxoptions_memoirtop_sbe_v1_6_a.best_offer_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memoirtop_sbe_v1_6_a.best_offer_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memoirtop_sbe_v1_6_a.best_offer_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Best Bid Short Message

memx_memxoptions_memoirtop_sbe_v1_6_a.best_bid_short_message = {}

-- Size: Best Bid Short Message
memx_memxoptions_memoirtop_sbe_v1_6_a.best_bid_short_message.size =
  memx_memxoptions_memoirtop_sbe_v1_6_a.timestamp.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.symbol.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.total_bid_size_short.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.cust_bid_size_short.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.bid_price_short.size

-- Display: Best Bid Short Message
memx_memxoptions_memoirtop_sbe_v1_6_a.best_bid_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Best Bid Short Message
memx_memxoptions_memoirtop_sbe_v1_6_a.best_bid_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = memx_memxoptions_memoirtop_sbe_v1_6_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: BestBidSymbol
  index, symbol = memx_memxoptions_memoirtop_sbe_v1_6_a.symbol.dissect(buffer, index, packet, parent)

  -- Total Bid Size Short: uint16
  index, total_bid_size_short = memx_memxoptions_memoirtop_sbe_v1_6_a.total_bid_size_short.dissect(buffer, index, packet, parent)

  -- Cust Bid Size Short: uint16
  index, cust_bid_size_short = memx_memxoptions_memoirtop_sbe_v1_6_a.cust_bid_size_short.dissect(buffer, index, packet, parent)

  -- Bid Price Short: ShortPriceType
  index, bid_price_short = memx_memxoptions_memoirtop_sbe_v1_6_a.bid_price_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Best Bid Short Message
memx_memxoptions_memoirtop_sbe_v1_6_a.best_bid_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.best_bid_short_message, buffer(offset, 0))
    local index = memx_memxoptions_memoirtop_sbe_v1_6_a.best_bid_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memoirtop_sbe_v1_6_a.best_bid_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memoirtop_sbe_v1_6_a.best_bid_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Best Offer Message

memx_memxoptions_memoirtop_sbe_v1_6_a.best_offer_message = {}

-- Size: Best Offer Message
memx_memxoptions_memoirtop_sbe_v1_6_a.best_offer_message.size =
  memx_memxoptions_memoirtop_sbe_v1_6_a.timestamp.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.symbol.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.total_offer_size.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.cust_offer_size.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.offer_price.size

-- Display: Best Offer Message
memx_memxoptions_memoirtop_sbe_v1_6_a.best_offer_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Best Offer Message
memx_memxoptions_memoirtop_sbe_v1_6_a.best_offer_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = memx_memxoptions_memoirtop_sbe_v1_6_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: BestBidSymbol
  index, symbol = memx_memxoptions_memoirtop_sbe_v1_6_a.symbol.dissect(buffer, index, packet, parent)

  -- Total Offer Size: uint32
  index, total_offer_size = memx_memxoptions_memoirtop_sbe_v1_6_a.total_offer_size.dissect(buffer, index, packet, parent)

  -- Cust Offer Size: uint32
  index, cust_offer_size = memx_memxoptions_memoirtop_sbe_v1_6_a.cust_offer_size.dissect(buffer, index, packet, parent)

  -- Offer Price: PriceType
  index, offer_price = memx_memxoptions_memoirtop_sbe_v1_6_a.offer_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Best Offer Message
memx_memxoptions_memoirtop_sbe_v1_6_a.best_offer_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.best_offer_message, buffer(offset, 0))
    local index = memx_memxoptions_memoirtop_sbe_v1_6_a.best_offer_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memoirtop_sbe_v1_6_a.best_offer_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memoirtop_sbe_v1_6_a.best_offer_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Best Bid Message

memx_memxoptions_memoirtop_sbe_v1_6_a.best_bid_message = {}

-- Size: Best Bid Message
memx_memxoptions_memoirtop_sbe_v1_6_a.best_bid_message.size =
  memx_memxoptions_memoirtop_sbe_v1_6_a.timestamp.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.symbol.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.total_bid_size.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.cust_bid_size.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.bid_price.size

-- Display: Best Bid Message
memx_memxoptions_memoirtop_sbe_v1_6_a.best_bid_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Best Bid Message
memx_memxoptions_memoirtop_sbe_v1_6_a.best_bid_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = memx_memxoptions_memoirtop_sbe_v1_6_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: BestBidSymbol
  index, symbol = memx_memxoptions_memoirtop_sbe_v1_6_a.symbol.dissect(buffer, index, packet, parent)

  -- Total Bid Size: uint32
  index, total_bid_size = memx_memxoptions_memoirtop_sbe_v1_6_a.total_bid_size.dissect(buffer, index, packet, parent)

  -- Cust Bid Size: uint32
  index, cust_bid_size = memx_memxoptions_memoirtop_sbe_v1_6_a.cust_bid_size.dissect(buffer, index, packet, parent)

  -- Bid Price: PriceType
  index, bid_price = memx_memxoptions_memoirtop_sbe_v1_6_a.bid_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Best Bid Message
memx_memxoptions_memoirtop_sbe_v1_6_a.best_bid_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.best_bid_message, buffer(offset, 0))
    local index = memx_memxoptions_memoirtop_sbe_v1_6_a.best_bid_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memoirtop_sbe_v1_6_a.best_bid_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memoirtop_sbe_v1_6_a.best_bid_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Best Bid Offer Message

memx_memxoptions_memoirtop_sbe_v1_6_a.best_bid_offer_message = {}

-- Size: Best Bid Offer Message
memx_memxoptions_memoirtop_sbe_v1_6_a.best_bid_offer_message.size =
  memx_memxoptions_memoirtop_sbe_v1_6_a.timestamp.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.symbol.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.total_bid_size.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.cust_bid_size.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.bid_price.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.total_offer_size.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.cust_offer_size.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.offer_price.size

-- Display: Best Bid Offer Message
memx_memxoptions_memoirtop_sbe_v1_6_a.best_bid_offer_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Best Bid Offer Message
memx_memxoptions_memoirtop_sbe_v1_6_a.best_bid_offer_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = memx_memxoptions_memoirtop_sbe_v1_6_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: BestBidSymbol
  index, symbol = memx_memxoptions_memoirtop_sbe_v1_6_a.symbol.dissect(buffer, index, packet, parent)

  -- Total Bid Size: uint32
  index, total_bid_size = memx_memxoptions_memoirtop_sbe_v1_6_a.total_bid_size.dissect(buffer, index, packet, parent)

  -- Cust Bid Size: uint32
  index, cust_bid_size = memx_memxoptions_memoirtop_sbe_v1_6_a.cust_bid_size.dissect(buffer, index, packet, parent)

  -- Bid Price: PriceType
  index, bid_price = memx_memxoptions_memoirtop_sbe_v1_6_a.bid_price.dissect(buffer, index, packet, parent)

  -- Total Offer Size: uint32
  index, total_offer_size = memx_memxoptions_memoirtop_sbe_v1_6_a.total_offer_size.dissect(buffer, index, packet, parent)

  -- Cust Offer Size: uint32
  index, cust_offer_size = memx_memxoptions_memoirtop_sbe_v1_6_a.cust_offer_size.dissect(buffer, index, packet, parent)

  -- Offer Price: PriceType
  index, offer_price = memx_memxoptions_memoirtop_sbe_v1_6_a.offer_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Best Bid Offer Message
memx_memxoptions_memoirtop_sbe_v1_6_a.best_bid_offer_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.best_bid_offer_message, buffer(offset, 0))
    local index = memx_memxoptions_memoirtop_sbe_v1_6_a.best_bid_offer_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memoirtop_sbe_v1_6_a.best_bid_offer_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memoirtop_sbe_v1_6_a.best_bid_offer_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Snapshot Complete Message

memx_memxoptions_memoirtop_sbe_v1_6_a.snapshot_complete_message = {}

-- Size: Snapshot Complete Message
memx_memxoptions_memoirtop_sbe_v1_6_a.snapshot_complete_message.size =
  memx_memxoptions_memoirtop_sbe_v1_6_a.timestamp.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.as_of_sequence_number.size

-- Display: Snapshot Complete Message
memx_memxoptions_memoirtop_sbe_v1_6_a.snapshot_complete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Complete Message
memx_memxoptions_memoirtop_sbe_v1_6_a.snapshot_complete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = memx_memxoptions_memoirtop_sbe_v1_6_a.timestamp.dissect(buffer, index, packet, parent)

  -- As Of Sequence Number: uint64
  index, as_of_sequence_number = memx_memxoptions_memoirtop_sbe_v1_6_a.as_of_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Snapshot Complete Message
memx_memxoptions_memoirtop_sbe_v1_6_a.snapshot_complete_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.snapshot_complete_message, buffer(offset, 0))
    local index = memx_memxoptions_memoirtop_sbe_v1_6_a.snapshot_complete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memoirtop_sbe_v1_6_a.snapshot_complete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memoirtop_sbe_v1_6_a.snapshot_complete_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Corrected Trade Message

memx_memxoptions_memoirtop_sbe_v1_6_a.corrected_trade_message = {}

-- Size: Corrected Trade Message
memx_memxoptions_memoirtop_sbe_v1_6_a.corrected_trade_message.size =
  memx_memxoptions_memoirtop_sbe_v1_6_a.timestamp.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.symbol.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.trade_id.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.original_quantity.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.original_price.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.corrected_quantity.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.corrected_price.size

-- Display: Corrected Trade Message
memx_memxoptions_memoirtop_sbe_v1_6_a.corrected_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Corrected Trade Message
memx_memxoptions_memoirtop_sbe_v1_6_a.corrected_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = memx_memxoptions_memoirtop_sbe_v1_6_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: BestBidSymbol
  index, symbol = memx_memxoptions_memoirtop_sbe_v1_6_a.symbol.dissect(buffer, index, packet, parent)

  -- Trade Id: uint64
  index, trade_id = memx_memxoptions_memoirtop_sbe_v1_6_a.trade_id.dissect(buffer, index, packet, parent)

  -- Original Quantity: uint32
  index, original_quantity = memx_memxoptions_memoirtop_sbe_v1_6_a.original_quantity.dissect(buffer, index, packet, parent)

  -- Original Price: PriceType
  index, original_price = memx_memxoptions_memoirtop_sbe_v1_6_a.original_price.dissect(buffer, index, packet, parent)

  -- Corrected Quantity: uint32
  index, corrected_quantity = memx_memxoptions_memoirtop_sbe_v1_6_a.corrected_quantity.dissect(buffer, index, packet, parent)

  -- Corrected Price: PriceType
  index, corrected_price = memx_memxoptions_memoirtop_sbe_v1_6_a.corrected_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Corrected Trade Message
memx_memxoptions_memoirtop_sbe_v1_6_a.corrected_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.corrected_trade_message, buffer(offset, 0))
    local index = memx_memxoptions_memoirtop_sbe_v1_6_a.corrected_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memoirtop_sbe_v1_6_a.corrected_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memoirtop_sbe_v1_6_a.corrected_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Broken Trade Message

memx_memxoptions_memoirtop_sbe_v1_6_a.broken_trade_message = {}

-- Size: Broken Trade Message
memx_memxoptions_memoirtop_sbe_v1_6_a.broken_trade_message.size =
  memx_memxoptions_memoirtop_sbe_v1_6_a.timestamp.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.symbol.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.trade_id.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.original_quantity.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.original_price.size

-- Display: Broken Trade Message
memx_memxoptions_memoirtop_sbe_v1_6_a.broken_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Broken Trade Message
memx_memxoptions_memoirtop_sbe_v1_6_a.broken_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = memx_memxoptions_memoirtop_sbe_v1_6_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: BestBidSymbol
  index, symbol = memx_memxoptions_memoirtop_sbe_v1_6_a.symbol.dissect(buffer, index, packet, parent)

  -- Trade Id: uint64
  index, trade_id = memx_memxoptions_memoirtop_sbe_v1_6_a.trade_id.dissect(buffer, index, packet, parent)

  -- Original Quantity: uint32
  index, original_quantity = memx_memxoptions_memoirtop_sbe_v1_6_a.original_quantity.dissect(buffer, index, packet, parent)

  -- Original Price: PriceType
  index, original_price = memx_memxoptions_memoirtop_sbe_v1_6_a.original_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Broken Trade Message
memx_memxoptions_memoirtop_sbe_v1_6_a.broken_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.broken_trade_message, buffer(offset, 0))
    local index = memx_memxoptions_memoirtop_sbe_v1_6_a.broken_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memoirtop_sbe_v1_6_a.broken_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memoirtop_sbe_v1_6_a.broken_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Underlier Instrument Status Message

memx_memxoptions_memoirtop_sbe_v1_6_a.underlier_instrument_status_message = {}

-- Size: Underlier Instrument Status Message
memx_memxoptions_memoirtop_sbe_v1_6_a.underlier_instrument_status_message.size =
  memx_memxoptions_memoirtop_sbe_v1_6_a.timestamp.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.trading_session.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.underlier.size

-- Display: Underlier Instrument Status Message
memx_memxoptions_memoirtop_sbe_v1_6_a.underlier_instrument_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Underlier Instrument Status Message
memx_memxoptions_memoirtop_sbe_v1_6_a.underlier_instrument_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = memx_memxoptions_memoirtop_sbe_v1_6_a.timestamp.dissect(buffer, index, packet, parent)

  -- Trading Session: TradingSessionType
  index, trading_session = memx_memxoptions_memoirtop_sbe_v1_6_a.trading_session.dissect(buffer, index, packet, parent)

  -- Underlier: InstrumentDirectoryUnderlier
  index, underlier = memx_memxoptions_memoirtop_sbe_v1_6_a.underlier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Underlier Instrument Status Message
memx_memxoptions_memoirtop_sbe_v1_6_a.underlier_instrument_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.underlier_instrument_status_message, buffer(offset, 0))
    local index = memx_memxoptions_memoirtop_sbe_v1_6_a.underlier_instrument_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memoirtop_sbe_v1_6_a.underlier_instrument_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memoirtop_sbe_v1_6_a.underlier_instrument_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Options Instrument Status Message

memx_memxoptions_memoirtop_sbe_v1_6_a.options_instrument_status_message = {}

-- Size: Options Instrument Status Message
memx_memxoptions_memoirtop_sbe_v1_6_a.options_instrument_status_message.size =
  memx_memxoptions_memoirtop_sbe_v1_6_a.timestamp.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.symbol.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.instrument_trading_status.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.instrument_trading_status_reason.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.trading_session.size

-- Display: Options Instrument Status Message
memx_memxoptions_memoirtop_sbe_v1_6_a.options_instrument_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Options Instrument Status Message
memx_memxoptions_memoirtop_sbe_v1_6_a.options_instrument_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = memx_memxoptions_memoirtop_sbe_v1_6_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: BestBidSymbol
  index, symbol = memx_memxoptions_memoirtop_sbe_v1_6_a.symbol.dissect(buffer, index, packet, parent)

  -- Instrument Trading Status: InstrumentTradingStatusType
  index, instrument_trading_status = memx_memxoptions_memoirtop_sbe_v1_6_a.instrument_trading_status.dissect(buffer, index, packet, parent)

  -- Instrument Trading Status Reason: InstrumentTradingStatusReasonType
  index, instrument_trading_status_reason = memx_memxoptions_memoirtop_sbe_v1_6_a.instrument_trading_status_reason.dissect(buffer, index, packet, parent)

  -- Trading Session: TradingSessionType
  index, trading_session = memx_memxoptions_memoirtop_sbe_v1_6_a.trading_session.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Options Instrument Status Message
memx_memxoptions_memoirtop_sbe_v1_6_a.options_instrument_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.options_instrument_status_message, buffer(offset, 0))
    local index = memx_memxoptions_memoirtop_sbe_v1_6_a.options_instrument_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memoirtop_sbe_v1_6_a.options_instrument_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memoirtop_sbe_v1_6_a.options_instrument_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument Directory Message

memx_memxoptions_memoirtop_sbe_v1_6_a.instrument_directory_message = {}

-- Size: Instrument Directory Message
memx_memxoptions_memoirtop_sbe_v1_6_a.instrument_directory_message.size =
  memx_memxoptions_memoirtop_sbe_v1_6_a.timestamp.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.symbol.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.options_product_type.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.underlier.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.osi_root.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.maturity_date.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.strike_put_or_call.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.strike_price.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.closing_only.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.closing_time.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.is_test_symbol.size

-- Display: Instrument Directory Message
memx_memxoptions_memoirtop_sbe_v1_6_a.instrument_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Directory Message
memx_memxoptions_memoirtop_sbe_v1_6_a.instrument_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = memx_memxoptions_memoirtop_sbe_v1_6_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: BestBidSymbol
  index, symbol = memx_memxoptions_memoirtop_sbe_v1_6_a.symbol.dissect(buffer, index, packet, parent)

  -- Options Product Type: OptionsProductType
  index, options_product_type = memx_memxoptions_memoirtop_sbe_v1_6_a.options_product_type.dissect(buffer, index, packet, parent)

  -- Underlier: InstrumentDirectoryUnderlier
  index, underlier = memx_memxoptions_memoirtop_sbe_v1_6_a.underlier.dissect(buffer, index, packet, parent)

  -- Osi Root: InstrumentDirectoryOSIRoot
  index, osi_root = memx_memxoptions_memoirtop_sbe_v1_6_a.osi_root.dissect(buffer, index, packet, parent)

  -- Maturity Date: InstrumentDirectoryMaturityDate
  index, maturity_date = memx_memxoptions_memoirtop_sbe_v1_6_a.maturity_date.dissect(buffer, index, packet, parent)

  -- Strike Put Or Call: PutOrCallType
  index, strike_put_or_call = memx_memxoptions_memoirtop_sbe_v1_6_a.strike_put_or_call.dissect(buffer, index, packet, parent)

  -- Strike Price: PriceType
  index, strike_price = memx_memxoptions_memoirtop_sbe_v1_6_a.strike_price.dissect(buffer, index, packet, parent)

  -- Closing Only: BooleanType
  index, closing_only = memx_memxoptions_memoirtop_sbe_v1_6_a.closing_only.dissect(buffer, index, packet, parent)

  -- Closing Time: UTCTimestampNanos
  index, closing_time = memx_memxoptions_memoirtop_sbe_v1_6_a.closing_time.dissect(buffer, index, packet, parent)

  -- Is Test Symbol: BooleanType
  index, is_test_symbol = memx_memxoptions_memoirtop_sbe_v1_6_a.is_test_symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Directory Message
memx_memxoptions_memoirtop_sbe_v1_6_a.instrument_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.instrument_directory_message, buffer(offset, 0))
    local index = memx_memxoptions_memoirtop_sbe_v1_6_a.instrument_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memoirtop_sbe_v1_6_a.instrument_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memoirtop_sbe_v1_6_a.instrument_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

memx_memxoptions_memoirtop_sbe_v1_6_a.payload = {}

-- Dispatch: Payload
memx_memxoptions_memoirtop_sbe_v1_6_a.payload.dispatch = {
  [1] = memx_memxoptions_memoirtop_sbe_v1_6_a.instrument_directory_message.dissect,
  [2] = memx_memxoptions_memoirtop_sbe_v1_6_a.options_instrument_status_message.dissect,
  [3] = memx_memxoptions_memoirtop_sbe_v1_6_a.underlier_instrument_status_message.dissect,
  [5] = memx_memxoptions_memoirtop_sbe_v1_6_a.broken_trade_message.dissect,
  [6] = memx_memxoptions_memoirtop_sbe_v1_6_a.corrected_trade_message.dissect,
  [7] = memx_memxoptions_memoirtop_sbe_v1_6_a.snapshot_complete_message.dissect,
  [10] = memx_memxoptions_memoirtop_sbe_v1_6_a.best_bid_offer_message.dissect,
  [11] = memx_memxoptions_memoirtop_sbe_v1_6_a.best_bid_message.dissect,
  [12] = memx_memxoptions_memoirtop_sbe_v1_6_a.best_offer_message.dissect,
  [13] = memx_memxoptions_memoirtop_sbe_v1_6_a.best_bid_short_message.dissect,
  [14] = memx_memxoptions_memoirtop_sbe_v1_6_a.best_offer_short_message.dissect,
  [15] = memx_memxoptions_memoirtop_sbe_v1_6_a.trade_message.dissect,
  [16] = memx_memxoptions_memoirtop_sbe_v1_6_a.clear_book_message.dissect,
}

-- Dissect: Payload
memx_memxoptions_memoirtop_sbe_v1_6_a.payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = memx_memxoptions_memoirtop_sbe_v1_6_a.payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Sbe Header

memx_memxoptions_memoirtop_sbe_v1_6_a.sbe_header = {}

-- Size: Sbe Header
memx_memxoptions_memoirtop_sbe_v1_6_a.sbe_header.size =
  memx_memxoptions_memoirtop_sbe_v1_6_a.block_length.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.template_id.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.schema_id.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.version.size

-- Display: Sbe Header
memx_memxoptions_memoirtop_sbe_v1_6_a.sbe_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sbe Header
memx_memxoptions_memoirtop_sbe_v1_6_a.sbe_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length: 2 Byte Unsigned Fixed Width Integer
  index, block_length = memx_memxoptions_memoirtop_sbe_v1_6_a.block_length.dissect(buffer, index, packet, parent)

  -- Template Id: 1 Byte Unsigned Fixed Width Integer Enum with 13 values
  index, template_id = memx_memxoptions_memoirtop_sbe_v1_6_a.template_id.dissect(buffer, index, packet, parent)

  -- Schema Id: 1 Byte Unsigned Fixed Width Integer Static
  index, schema_id = memx_memxoptions_memoirtop_sbe_v1_6_a.schema_id.dissect(buffer, index, packet, parent)

  -- Version: 2 Byte Unsigned Fixed Width Integer Static
  index, version = memx_memxoptions_memoirtop_sbe_v1_6_a.version.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sbe Header
memx_memxoptions_memoirtop_sbe_v1_6_a.sbe_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.sbe_header, buffer(offset, 0))
    local index = memx_memxoptions_memoirtop_sbe_v1_6_a.sbe_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memoirtop_sbe_v1_6_a.sbe_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memoirtop_sbe_v1_6_a.sbe_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sbe Message

memx_memxoptions_memoirtop_sbe_v1_6_a.sbe_message = {}

-- Calculate size of: Sbe Message
memx_memxoptions_memoirtop_sbe_v1_6_a.sbe_message.size = function(buffer, offset)
  local index = 0

  index = index + memx_memxoptions_memoirtop_sbe_v1_6_a.sbe_header.size

  -- Calculate runtime size of Payload field
  local payload_offset = offset + index
  local payload_type = buffer(payload_offset - 4, 1):uint()
  index = index + memx_memxoptions_memoirtop_sbe_v1_6_a.payload.size(buffer, payload_offset, payload_type)

  return index
end

-- Display: Sbe Message
memx_memxoptions_memoirtop_sbe_v1_6_a.sbe_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sbe Message
memx_memxoptions_memoirtop_sbe_v1_6_a.sbe_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sbe Header: Struct of 4 fields
  index, sbe_header = memx_memxoptions_memoirtop_sbe_v1_6_a.sbe_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Template Id
  local template_id = buffer(index - 4, 1):uint()

  -- Payload: Runtime Type with 13 branches
  index = memx_memxoptions_memoirtop_sbe_v1_6_a.payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Sbe Message
memx_memxoptions_memoirtop_sbe_v1_6_a.sbe_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.sbe_message, buffer(offset, 0))
    local index = memx_memxoptions_memoirtop_sbe_v1_6_a.sbe_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memoirtop_sbe_v1_6_a.sbe_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memoirtop_sbe_v1_6_a.sbe_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Message List Element

memx_memxoptions_memoirtop_sbe_v1_6_a.message = {}

-- Display: Message
memx_memxoptions_memoirtop_sbe_v1_6_a.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
memx_memxoptions_memoirtop_sbe_v1_6_a.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and memx_memxoptions_memoirtop_sbe_v1_6_a.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.message_sequence_number, UInt64.new(memx_memxoptions_memoirtop_sbe_v1_6_a.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = memx_memxoptions_memoirtop_sbe_v1_6_a.message_length.dissect(buffer, index, packet, parent)

  -- Sbe Message: Struct of 2 fields
  index, sbe_message = memx_memxoptions_memoirtop_sbe_v1_6_a.sbe_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message
memx_memxoptions_memoirtop_sbe_v1_6_a.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(memx_memxoptions_memoirtop_sbe_v1_6_a.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_memx_memxoptions_memoirtop_sbe_v1_6_a.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = memx_memxoptions_memoirtop_sbe_v1_6_a.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(memx_memxoptions_memoirtop_sbe_v1_6_a.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_memx_memxoptions_memoirtop_sbe_v1_6_a.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Sequenced Message

memx_memxoptions_memoirtop_sbe_v1_6_a.sequenced_message = {}

-- Calculate size of: Sequenced Message
memx_memxoptions_memoirtop_sbe_v1_6_a.sequenced_message.size = function(buffer, offset)
  local index = 0

  index = index + memx_memxoptions_memoirtop_sbe_v1_6_a.message_count.size

  -- Parse runtime size of: Message
  local message_length = buffer(offset + index - 0, 2):uint()
  index = index + message_length + 2

  return index
end

-- Display: Sequenced Message
memx_memxoptions_memoirtop_sbe_v1_6_a.sequenced_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Message
memx_memxoptions_memoirtop_sbe_v1_6_a.sequenced_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = memx_memxoptions_memoirtop_sbe_v1_6_a.message_count.dissect(buffer, index, packet, parent)

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(index, 2):uint()

    -- Runtime Size Of: Message
    local size_of_message = message_length + 2

    -- Message: Struct of 2 fields
    index, message = memx_memxoptions_memoirtop_sbe_v1_6_a.message.dissect(buffer, index, packet, parent, size_of_message, message_index)
  end

  return index
end

-- Dissect: Sequenced Message
memx_memxoptions_memoirtop_sbe_v1_6_a.sequenced_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.sequenced_message, buffer(offset, 0))
    local index = memx_memxoptions_memoirtop_sbe_v1_6_a.sequenced_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memoirtop_sbe_v1_6_a.sequenced_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memoirtop_sbe_v1_6_a.sequenced_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Session Shutdown: No further sequenced messages will be sent for this session

memx_memxoptions_memoirtop_sbe_v1_6_a.session_shutdown = {}

-- Display: Session Shutdown
memx_memxoptions_memoirtop_sbe_v1_6_a.session_shutdown.display = function(packet, parent, length)
  return "Session Shutdown"
end


-- Dissect: Session Shutdown
memx_memxoptions_memoirtop_sbe_v1_6_a.session_shutdown.dissect = function(buffer, offset, packet, parent)
  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.session_shutdown.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Heartbeat: The session is active; no data follows the header

memx_memxoptions_memoirtop_sbe_v1_6_a.heartbeat = {}

-- Display: Heartbeat
memx_memxoptions_memoirtop_sbe_v1_6_a.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
memx_memxoptions_memoirtop_sbe_v1_6_a.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = memx_memxoptions_memoirtop_sbe_v1_6_a.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Sequenced Messages: Branch

memx_memxoptions_memoirtop_sbe_v1_6_a.sequenced_messages = {}

-- Dispatch: Sequenced Messages
memx_memxoptions_memoirtop_sbe_v1_6_a.sequenced_messages.dispatch = {
  [0] = memx_memxoptions_memoirtop_sbe_v1_6_a.heartbeat.dissect,
  [1] = memx_memxoptions_memoirtop_sbe_v1_6_a.session_shutdown.dissect,
  [2] = memx_memxoptions_memoirtop_sbe_v1_6_a.sequenced_message.dissect,
}

-- Dissect: Sequenced Messages
memx_memxoptions_memoirtop_sbe_v1_6_a.sequenced_messages.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = memx_memxoptions_memoirtop_sbe_v1_6_a.sequenced_messages.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Common Header

memx_memxoptions_memoirtop_sbe_v1_6_a.common_header = {}

-- Size: Common Header
memx_memxoptions_memoirtop_sbe_v1_6_a.common_header.size =
  memx_memxoptions_memoirtop_sbe_v1_6_a.message_type.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.header_length.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.session_id.size + 
  memx_memxoptions_memoirtop_sbe_v1_6_a.sequence_number.size

-- Display: Common Header
memx_memxoptions_memoirtop_sbe_v1_6_a.common_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Common Header
memx_memxoptions_memoirtop_sbe_v1_6_a.common_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 3 values
  index, message_type = memx_memxoptions_memoirtop_sbe_v1_6_a.message_type.dissect(buffer, index, packet, parent)

  -- Header Length: 1 Byte Unsigned Fixed Width Integer
  index, header_length = memx_memxoptions_memoirtop_sbe_v1_6_a.header_length.dissect(buffer, index, packet, parent)

  -- Session Id: 8 Byte Unsigned Fixed Width Integer
  index, session_id = memx_memxoptions_memoirtop_sbe_v1_6_a.session_id.dissect(buffer, index, packet, parent)

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = memx_memxoptions_memoirtop_sbe_v1_6_a.sequence_number.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  memx_memxoptions_memoirtop_sbe_v1_6_a.packet_sequence = sequence_number

  return index
end

-- Dissect: Common Header
memx_memxoptions_memoirtop_sbe_v1_6_a.common_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a.fields.common_header, buffer(offset, 0))
    local index = memx_memxoptions_memoirtop_sbe_v1_6_a.common_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memoirtop_sbe_v1_6_a.common_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memoirtop_sbe_v1_6_a.common_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Datagram

memx_memxoptions_memoirtop_sbe_v1_6_a.packet = {}

-- Verify required size of Udp packet
memx_memxoptions_memoirtop_sbe_v1_6_a.packet.requiredsize = function(buffer)
  return buffer:len() >= memx_memxoptions_memoirtop_sbe_v1_6_a.common_header.size
end

-- Dissect Packet
memx_memxoptions_memoirtop_sbe_v1_6_a.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Common Header: Struct of 4 fields
  index, common_header = memx_memxoptions_memoirtop_sbe_v1_6_a.common_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 18, 1):uint()

  -- Sequenced Messages: Runtime Type with 3 branches
  index = memx_memxoptions_memoirtop_sbe_v1_6_a.sequenced_messages.dissect(buffer, index, packet, parent, message_type)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_memx_memxoptions_memoirtop_sbe_v1_6_a.init()
end

-- Dissector for Memx MemxOptions MemoirTop Sbe 1.6.a
function omi_memx_memxoptions_memoirtop_sbe_v1_6_a.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_memx_memxoptions_memoirtop_sbe_v1_6_a.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_memx_memxoptions_memoirtop_sbe_v1_6_a, buffer(), omi_memx_memxoptions_memoirtop_sbe_v1_6_a.description, "("..buffer:len().." Bytes)")
  return memx_memxoptions_memoirtop_sbe_v1_6_a.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
memx_memxoptions_memoirtop_sbe_v1_6_a.packet.fingerprint = function(buffer)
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

-- Dissector Heuristic for Memx MemxOptions MemoirTop Sbe 1.6.a (Udp)
local function omi_memx_memxoptions_memoirtop_sbe_v1_6_a_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not memx_memxoptions_memoirtop_sbe_v1_6_a.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not memx_memxoptions_memoirtop_sbe_v1_6_a.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_memx_memxoptions_memoirtop_sbe_v1_6_a
  omi_memx_memxoptions_memoirtop_sbe_v1_6_a.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Memx MemxOptions MemoirTop Sbe 1.6.a
omi_memx_memxoptions_memoirtop_sbe_v1_6_a:register_heuristic("udp", omi_memx_memxoptions_memoirtop_sbe_v1_6_a_udp_heuristic)

-- Register Memx MemxOptions MemoirTop Sbe 1.6.a for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_memx_memxoptions_memoirtop_sbe_v1_6_a)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: The Members Exchange
--   Version: 1.6.a
--   Date: Monday, November 13, 2023
--   Specification: MEMOIR Top for US Options-v1_6a.pdf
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
