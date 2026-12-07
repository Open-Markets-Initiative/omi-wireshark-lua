-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Moex Asts InstrumentDefinitions Simba 1.13 Protocol
local omi_moex_asts_instrumentdefinitions_simba_v1_13 = Proto("Omi.Moex.Asts.InstrumentDefinitions.Simba.v1.13", "Moex Asts InstrumentDefinitions Simba 1.13")

-- Protocol table
local moex_asts_instrumentdefinitions_simba_v1_13 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Moex Asts InstrumentDefinitions Simba 1.13 Fields
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.base_swap_px = ProtoField.new("Base Swap Px", "moex.asts.instrumentdefinitions.simba.v1.13.baseswappx", ftypes.DOUBLE, nil, nil, nil, "BaseSwapPx")
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.block_length = ProtoField.new("Block Length", "moex.asts.instrumentdefinitions.simba.v1.13.blocklength", ftypes.UINT16, nil, nil, nil, "blockLength")
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.board = ProtoField.new("Board", "moex.asts.instrumentdefinitions.simba.v1.13.board", ftypes.STRING)
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.currency = ProtoField.new("Currency", "moex.asts.instrumentdefinitions.simba.v1.13.currency", ftypes.STRING)
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.day = ProtoField.new("Day", "moex.asts.instrumentdefinitions.simba.v1.13.day", ftypes.UINT8)
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.encoded_security_desc = ProtoField.new("Encoded Security Desc", "moex.asts.instrumentdefinitions.simba.v1.13.encodedsecuritydesc", ftypes.STRING, nil, nil, nil, "EncodedSecurityDesc data struct")
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.encoded_security_desc_data = ProtoField.new("Encoded Security Desc Data", "moex.asts.instrumentdefinitions.simba.v1.13.encodedsecuritydescdata", ftypes.STRING)
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.encoded_security_desc_length = ProtoField.new("Encoded Security Desc Length", "moex.asts.instrumentdefinitions.simba.v1.13.encodedsecuritydesclength", ftypes.UINT16)
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.encoded_short_security_desc = ProtoField.new("Encoded Short Security Desc", "moex.asts.instrumentdefinitions.simba.v1.13.encodedshortsecuritydesc", ftypes.STRING, nil, nil, nil, "EncodedShortSecurityDesc data struct")
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.encoded_short_security_desc_data = ProtoField.new("Encoded Short Security Desc Data", "moex.asts.instrumentdefinitions.simba.v1.13.encodedshortsecuritydescdata", ftypes.STRING)
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.encoded_short_security_desc_length = ProtoField.new("Encoded Short Security Desc Length", "moex.asts.instrumentdefinitions.simba.v1.13.encodedshortsecuritydesclength", ftypes.UINT16)
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.end_of_snapshot = ProtoField.new("End Of Snapshot", "moex.asts.instrumentdefinitions.simba.v1.13.endofsnapshot", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0004, "EndOfSnapshot")
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.face_value = ProtoField.new("Face Value", "moex.asts.instrumentdefinitions.simba.v1.13.facevalue", ftypes.DOUBLE, nil, nil, nil, "FaceValue")
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.high_limit_px = ProtoField.new("High Limit Px", "moex.asts.instrumentdefinitions.simba.v1.13.highlimitpx", ftypes.DOUBLE, nil, nil, nil, "HighLimitPx")
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.incremental_packet = ProtoField.new("Incremental Packet", "moex.asts.instrumentdefinitions.simba.v1.13.incrementalpacket", ftypes.UINT16, {[0]="Snapshot Packet", [1]="Incremental Packet"}, base.DEC, 0x0008, "IncrementalPacket")
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.last_fragment = ProtoField.new("Last Fragment", "moex.asts.instrumentdefinitions.simba.v1.13.lastfragment", ftypes.UINT16, {[0]="Fragment", [1]="Last Fragment"}, base.DEC, 0x0001, "LastFragment")
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.lot_divider = ProtoField.new("Lot Divider", "moex.asts.instrumentdefinitions.simba.v1.13.lotdivider", ftypes.UINT16, nil, nil, nil, "LotDivider")
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.low_limit_px = ProtoField.new("Low Limit Px", "moex.asts.instrumentdefinitions.simba.v1.13.lowlimitpx", ftypes.DOUBLE, nil, nil, nil, "LowLimitPx")
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.market_data_packet_header = ProtoField.new("Market Data Packet Header", "moex.asts.instrumentdefinitions.simba.v1.13.marketdatapacketheader", ftypes.STRING, nil, nil, nil, "MarketDataDummyMessage")
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.market_segment_id = ProtoField.new("Market Segment Id", "moex.asts.instrumentdefinitions.simba.v1.13.marketsegmentid", ftypes.STRING, nil, nil, nil, "MarketSegmentID")
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.min_price_increment = ProtoField.new("Min Price Increment", "moex.asts.instrumentdefinitions.simba.v1.13.minpriceincrement", ftypes.DOUBLE, nil, nil, nil, "MinPriceIncrement")
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.month = ProtoField.new("Month", "moex.asts.instrumentdefinitions.simba.v1.13.month", ftypes.UINT8)
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.msg_flags = ProtoField.new("Msg Flags", "moex.asts.instrumentdefinitions.simba.v1.13.msgflags", ftypes.STRING, nil, nil, nil, "MsgFlagsSet bit set")
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.msg_seq_num = ProtoField.new("Msg Seq Num", "moex.asts.instrumentdefinitions.simba.v1.13.msgseqnum", ftypes.UINT32, nil, nil, nil, "MsgSeqNum")
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.msg_size = ProtoField.new("Msg Size", "moex.asts.instrumentdefinitions.simba.v1.13.msgsize", ftypes.UINT16, nil, nil, nil, "MsgSize")
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.price_precision = ProtoField.new("Price Precision", "moex.asts.instrumentdefinitions.simba.v1.13.priceprecision", ftypes.UINT8, nil, nil, nil, "PricePrecision")
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.reserved_5_to_16 = ProtoField.new("Reserved 5 To 16", "moex.asts.instrumentdefinitions.simba.v1.13.reserved5to16", ftypes.UINT16, nil, base.DEC, 0xFFF0, "12 reserved bits")
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.round_lot = ProtoField.new("Round Lot", "moex.asts.instrumentdefinitions.simba.v1.13.roundlot", ftypes.UINT32, nil, nil, nil, "RoundLot")
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.schema_id = ProtoField.new("Schema Id", "moex.asts.instrumentdefinitions.simba.v1.13.schemaid", ftypes.UINT16, nil, nil, nil, "Message schema identifier")
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.sec_status = ProtoField.new("Sec Status", "moex.asts.instrumentdefinitions.simba.v1.13.secstatus", ftypes.STRING, nil, nil, nil, "SecStatus")
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.security_desc = ProtoField.new("Security Desc", "moex.asts.instrumentdefinitions.simba.v1.13.securitydesc", ftypes.STRING, nil, nil, nil, "SecurityDesc data struct")
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.security_desc_data = ProtoField.new("Security Desc Data", "moex.asts.instrumentdefinitions.simba.v1.13.securitydescdata", ftypes.STRING)
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.security_desc_length = ProtoField.new("Security Desc Length", "moex.asts.instrumentdefinitions.simba.v1.13.securitydesclength", ftypes.UINT16)
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.security_type = ProtoField.new("Security Type", "moex.asts.instrumentdefinitions.simba.v1.13.securitytype", ftypes.STRING, nil, nil, nil, "SecurityType")
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.sending_time_utc = ProtoField.new("Sending Time", "moex.asts.instrumentdefinitions.simba.v1.13.sendingtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "SendingTime")
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.sending_time = ProtoField.new("Sending Time", "moex.asts.instrumentdefinitions.simba.v1.13.sendingtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "SendingTime")
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.settl_currency = ProtoField.new("Settl Currency", "moex.asts.instrumentdefinitions.simba.v1.13.settlcurrency", ftypes.STRING, nil, nil, nil, "SettlCurrency")
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.settl_date_1 = ProtoField.new("Settl Date 1", "moex.asts.instrumentdefinitions.simba.v1.13.settldate1", ftypes.STRING, nil, nil, nil, "SecurityDefinitionMessage")
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.settl_date_2 = ProtoField.new("Settl Date 2", "moex.asts.instrumentdefinitions.simba.v1.13.settldate2", ftypes.STRING, nil, nil, nil, "SecurityDefinitionMessage")
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.settl_type = ProtoField.new("Settl Type", "moex.asts.instrumentdefinitions.simba.v1.13.settltype", ftypes.STRING, nil, nil, nil, "SettlType")
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.start_of_snapshot = ProtoField.new("Start Of Snapshot", "moex.asts.instrumentdefinitions.simba.v1.13.startofsnapshot", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0002, "StartOfSnapshot")
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.symbol = ProtoField.new("Symbol", "moex.asts.instrumentdefinitions.simba.v1.13.symbol", ftypes.STRING)
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.template_id = ProtoField.new("Template Id", "moex.asts.instrumentdefinitions.simba.v1.13.templateid", ftypes.UINT16, nil, nil, nil, "Message template identifier")
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.tot_num_reports = ProtoField.new("Tot Num Reports", "moex.asts.instrumentdefinitions.simba.v1.13.totnumreports", ftypes.UINT32, nil, nil, nil, "TotNumReports")
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.trading_session_id = ProtoField.new("Trading Session Id", "moex.asts.instrumentdefinitions.simba.v1.13.tradingsessionid", ftypes.STRING, nil, nil, nil, "TradingSessionID")
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.trading_session_sub_id = ProtoField.new("Trading Session Sub Id", "moex.asts.instrumentdefinitions.simba.v1.13.tradingsessionsubid", ftypes.STRING, nil, nil, nil, "TradingSessionSubID")
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.version = ProtoField.new("Version", "moex.asts.instrumentdefinitions.simba.v1.13.version", ftypes.UINT16, nil, nil, nil, "Message schema version")
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.year = ProtoField.new("Year", "moex.asts.instrumentdefinitions.simba.v1.13.year", ftypes.UINT16)

-- Moex Asts InstrumentDefinitions Simba 1.13 Framing
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.message = ProtoField.new("Message", "moex.asts.instrumentdefinitions.simba.v1.13.message", ftypes.STRING, nil, nil, nil, "Moex Asts Simba Market Data Message")
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.sbe_header = ProtoField.new("Sbe Header", "moex.asts.instrumentdefinitions.simba.v1.13.sbeheader", ftypes.STRING, nil, nil, nil, "Root block length, message template id, message schema id and schema version")
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.udp_packet = ProtoField.new("Udp Packet", "moex.asts.instrumentdefinitions.simba.v1.13.udppacket", ftypes.STRING, nil, nil, nil, "Moex Asts Simba Snapshot Packet")

-- Moex Asts InstrumentDefinitions 1.13 Application Messages
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.heartbeat_message = ProtoField.new("Heartbeat Message", "moex.asts.instrumentdefinitions.simba.v1.13.heartbeatmessage", ftypes.BYTES, nil, nil, nil, "HeartbeatMessage")
omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.security_definition_message = ProtoField.new("Security Definition Message", "moex.asts.instrumentdefinitions.simba.v1.13.securitydefinitionmessage", ftypes.STRING, nil, nil, nil, "SecurityDefinitionMessage")

-----------------------------------------------------------------------
-- Moex Asts InstrumentDefinitions Simba 1.13 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
moex_asts_instrumentdefinitions_simba_v1_13.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Moex Asts InstrumentDefinitions Simba 1.13 Element Dissection Options
show.structs = true
show.headers = true
show.application_messages = true

-- Register Moex Asts InstrumentDefinitions Simba 1.13 Show Options
omi_moex_asts_instrumentdefinitions_simba_v1_13.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_moex_asts_instrumentdefinitions_simba_v1_13.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_moex_asts_instrumentdefinitions_simba_v1_13.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")

omi_moex_asts_instrumentdefinitions_simba_v1_13.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_moex_asts_instrumentdefinitions_simba_v1_13.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_moex_asts_instrumentdefinitions_simba_v1_13.prefs.show_application_messages then
    show.application_messages = omi_moex_asts_instrumentdefinitions_simba_v1_13.prefs.show_application_messages
  end
  if show.headers ~= omi_moex_asts_instrumentdefinitions_simba_v1_13.prefs.show_headers then
    show.headers = omi_moex_asts_instrumentdefinitions_simba_v1_13.prefs.show_headers
  end
  if show.structs ~= omi_moex_asts_instrumentdefinitions_simba_v1_13.prefs.show_structs then
    show.structs = omi_moex_asts_instrumentdefinitions_simba_v1_13.prefs.show_structs
  end
  if moex_asts_instrumentdefinitions_simba_v1_13.timestamp_format ~= omi_moex_asts_instrumentdefinitions_simba_v1_13.prefs.timestamp_format then
    moex_asts_instrumentdefinitions_simba_v1_13.timestamp_format = omi_moex_asts_instrumentdefinitions_simba_v1_13.prefs.timestamp_format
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
-- Moex Asts InstrumentDefinitions Simba 1.13 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Base Swap Px

moex_asts_instrumentdefinitions_simba_v1_13.base_swap_px = {}

-- Size: Base Swap Px
moex_asts_instrumentdefinitions_simba_v1_13.base_swap_px.size = 8

-- Parse: Base Swap Px
moex_asts_instrumentdefinitions_simba_v1_13.base_swap_px.parse = TvbRange.le_int64

-- Display: Base Swap Px
moex_asts_instrumentdefinitions_simba_v1_13.base_swap_px.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Base Swap Px: No Value"
  end

  return "Base Swap Px: "..value
end

-- Translate: Base Swap Px
moex_asts_instrumentdefinitions_simba_v1_13.base_swap_px.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Base Swap Px
moex_asts_instrumentdefinitions_simba_v1_13.base_swap_px.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_instrumentdefinitions_simba_v1_13.base_swap_px.size
  local range = buffer(offset, length)
  local raw = moex_asts_instrumentdefinitions_simba_v1_13.base_swap_px.parse(range)
  local value = moex_asts_instrumentdefinitions_simba_v1_13.base_swap_px.translate(raw)
  local display = moex_asts_instrumentdefinitions_simba_v1_13.base_swap_px.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.base_swap_px, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Length

moex_asts_instrumentdefinitions_simba_v1_13.block_length = {}

-- Size: Block Length
moex_asts_instrumentdefinitions_simba_v1_13.block_length.size = 2

-- Parse: Block Length
moex_asts_instrumentdefinitions_simba_v1_13.block_length.parse = TvbRange.le_uint

-- Display: Block Length
moex_asts_instrumentdefinitions_simba_v1_13.block_length.display = function(value)
  return "Block Length: "..value
end

-- Dissect: Block Length
moex_asts_instrumentdefinitions_simba_v1_13.block_length.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_instrumentdefinitions_simba_v1_13.block_length.size
  local range = buffer(offset, length)
  local value = moex_asts_instrumentdefinitions_simba_v1_13.block_length.parse(range)
  local display = moex_asts_instrumentdefinitions_simba_v1_13.block_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.block_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Board

moex_asts_instrumentdefinitions_simba_v1_13.board = {}

-- Size: Board
moex_asts_instrumentdefinitions_simba_v1_13.board.size = 4

-- Display: Board
moex_asts_instrumentdefinitions_simba_v1_13.board.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Board: No Value"
  end

  return "Board: "..value
end

-- Dissect: Board
moex_asts_instrumentdefinitions_simba_v1_13.board.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_instrumentdefinitions_simba_v1_13.board.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = moex_asts_instrumentdefinitions_simba_v1_13.board.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Board: No Value"
  end

  tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.board, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Currency

moex_asts_instrumentdefinitions_simba_v1_13.currency = {}

-- Size: Currency
moex_asts_instrumentdefinitions_simba_v1_13.currency.size = 4

-- Display: Currency
moex_asts_instrumentdefinitions_simba_v1_13.currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Currency: No Value"
  end

  return "Currency: "..value
end

-- Dissect: Currency
moex_asts_instrumentdefinitions_simba_v1_13.currency.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_instrumentdefinitions_simba_v1_13.currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = moex_asts_instrumentdefinitions_simba_v1_13.currency.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Currency: No Value"
  end

  tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Day

moex_asts_instrumentdefinitions_simba_v1_13.day = {}

-- Size: Day
moex_asts_instrumentdefinitions_simba_v1_13.day.size = 1

-- Parse: Day
moex_asts_instrumentdefinitions_simba_v1_13.day.parse = TvbRange.uint

-- Display: Day
moex_asts_instrumentdefinitions_simba_v1_13.day.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Day: No Value"
  end

  return "Day: "..value
end

-- Dissect: Day
moex_asts_instrumentdefinitions_simba_v1_13.day.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_instrumentdefinitions_simba_v1_13.day.size
  local range = buffer(offset, length)
  local value = moex_asts_instrumentdefinitions_simba_v1_13.day.parse(range)
  local display = moex_asts_instrumentdefinitions_simba_v1_13.day.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.day, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Encoded Security Desc Data

moex_asts_instrumentdefinitions_simba_v1_13.encoded_security_desc_data = {}

-- Display: Encoded Security Desc Data
moex_asts_instrumentdefinitions_simba_v1_13.encoded_security_desc_data.display = function(value)
  return "Encoded Security Desc Data: "..value
end

-- Dissect runtime sized field: Encoded Security Desc Data
moex_asts_instrumentdefinitions_simba_v1_13.encoded_security_desc_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string(ENC_UTF_8)
  local display = moex_asts_instrumentdefinitions_simba_v1_13.encoded_security_desc_data.display(value, packet, parent, size)

  tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.encoded_security_desc_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Encoded Security Desc Length

moex_asts_instrumentdefinitions_simba_v1_13.encoded_security_desc_length = {}

-- Size: Encoded Security Desc Length
moex_asts_instrumentdefinitions_simba_v1_13.encoded_security_desc_length.size = 2

-- Parse: Encoded Security Desc Length
moex_asts_instrumentdefinitions_simba_v1_13.encoded_security_desc_length.parse = TvbRange.le_uint

-- Display: Encoded Security Desc Length
moex_asts_instrumentdefinitions_simba_v1_13.encoded_security_desc_length.display = function(value)
  return "Encoded Security Desc Length: "..value
end

-- Dissect: Encoded Security Desc Length
moex_asts_instrumentdefinitions_simba_v1_13.encoded_security_desc_length.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_instrumentdefinitions_simba_v1_13.encoded_security_desc_length.size
  local range = buffer(offset, length)
  local value = moex_asts_instrumentdefinitions_simba_v1_13.encoded_security_desc_length.parse(range)
  local display = moex_asts_instrumentdefinitions_simba_v1_13.encoded_security_desc_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.encoded_security_desc_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Encoded Short Security Desc Data

moex_asts_instrumentdefinitions_simba_v1_13.encoded_short_security_desc_data = {}

-- Display: Encoded Short Security Desc Data
moex_asts_instrumentdefinitions_simba_v1_13.encoded_short_security_desc_data.display = function(value)
  return "Encoded Short Security Desc Data: "..value
end

-- Dissect runtime sized field: Encoded Short Security Desc Data
moex_asts_instrumentdefinitions_simba_v1_13.encoded_short_security_desc_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string(ENC_UTF_8)
  local display = moex_asts_instrumentdefinitions_simba_v1_13.encoded_short_security_desc_data.display(value, packet, parent, size)

  tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.encoded_short_security_desc_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Encoded Short Security Desc Length

moex_asts_instrumentdefinitions_simba_v1_13.encoded_short_security_desc_length = {}

-- Size: Encoded Short Security Desc Length
moex_asts_instrumentdefinitions_simba_v1_13.encoded_short_security_desc_length.size = 2

-- Parse: Encoded Short Security Desc Length
moex_asts_instrumentdefinitions_simba_v1_13.encoded_short_security_desc_length.parse = TvbRange.le_uint

-- Display: Encoded Short Security Desc Length
moex_asts_instrumentdefinitions_simba_v1_13.encoded_short_security_desc_length.display = function(value)
  return "Encoded Short Security Desc Length: "..value
end

-- Dissect: Encoded Short Security Desc Length
moex_asts_instrumentdefinitions_simba_v1_13.encoded_short_security_desc_length.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_instrumentdefinitions_simba_v1_13.encoded_short_security_desc_length.size
  local range = buffer(offset, length)
  local value = moex_asts_instrumentdefinitions_simba_v1_13.encoded_short_security_desc_length.parse(range)
  local display = moex_asts_instrumentdefinitions_simba_v1_13.encoded_short_security_desc_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.encoded_short_security_desc_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Face Value

moex_asts_instrumentdefinitions_simba_v1_13.face_value = {}

-- Size: Face Value
moex_asts_instrumentdefinitions_simba_v1_13.face_value.size = 8

-- Parse: Face Value
moex_asts_instrumentdefinitions_simba_v1_13.face_value.parse = TvbRange.le_int64

-- Display: Face Value
moex_asts_instrumentdefinitions_simba_v1_13.face_value.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Face Value: No Value"
  end

  return "Face Value: "..value
end

-- Translate: Face Value
moex_asts_instrumentdefinitions_simba_v1_13.face_value.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Face Value
moex_asts_instrumentdefinitions_simba_v1_13.face_value.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_instrumentdefinitions_simba_v1_13.face_value.size
  local range = buffer(offset, length)
  local raw = moex_asts_instrumentdefinitions_simba_v1_13.face_value.parse(range)
  local value = moex_asts_instrumentdefinitions_simba_v1_13.face_value.translate(raw)
  local display = moex_asts_instrumentdefinitions_simba_v1_13.face_value.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.face_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- High Limit Px

moex_asts_instrumentdefinitions_simba_v1_13.high_limit_px = {}

-- Size: High Limit Px
moex_asts_instrumentdefinitions_simba_v1_13.high_limit_px.size = 8

-- Parse: High Limit Px
moex_asts_instrumentdefinitions_simba_v1_13.high_limit_px.parse = TvbRange.le_int64

-- Display: High Limit Px
moex_asts_instrumentdefinitions_simba_v1_13.high_limit_px.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "High Limit Px: No Value"
  end

  return "High Limit Px: "..value
end

-- Translate: High Limit Px
moex_asts_instrumentdefinitions_simba_v1_13.high_limit_px.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: High Limit Px
moex_asts_instrumentdefinitions_simba_v1_13.high_limit_px.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_instrumentdefinitions_simba_v1_13.high_limit_px.size
  local range = buffer(offset, length)
  local raw = moex_asts_instrumentdefinitions_simba_v1_13.high_limit_px.parse(range)
  local value = moex_asts_instrumentdefinitions_simba_v1_13.high_limit_px.translate(raw)
  local display = moex_asts_instrumentdefinitions_simba_v1_13.high_limit_px.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.high_limit_px, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lot Divider

moex_asts_instrumentdefinitions_simba_v1_13.lot_divider = {}

-- Size: Lot Divider
moex_asts_instrumentdefinitions_simba_v1_13.lot_divider.size = 2

-- Parse: Lot Divider
moex_asts_instrumentdefinitions_simba_v1_13.lot_divider.parse = TvbRange.le_uint

-- Display: Lot Divider
moex_asts_instrumentdefinitions_simba_v1_13.lot_divider.display = function(value)
  return "Lot Divider: "..value
end

-- Dissect: Lot Divider
moex_asts_instrumentdefinitions_simba_v1_13.lot_divider.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_instrumentdefinitions_simba_v1_13.lot_divider.size
  local range = buffer(offset, length)
  local value = moex_asts_instrumentdefinitions_simba_v1_13.lot_divider.parse(range)
  local display = moex_asts_instrumentdefinitions_simba_v1_13.lot_divider.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.lot_divider, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Low Limit Px

moex_asts_instrumentdefinitions_simba_v1_13.low_limit_px = {}

-- Size: Low Limit Px
moex_asts_instrumentdefinitions_simba_v1_13.low_limit_px.size = 8

-- Parse: Low Limit Px
moex_asts_instrumentdefinitions_simba_v1_13.low_limit_px.parse = TvbRange.le_int64

-- Display: Low Limit Px
moex_asts_instrumentdefinitions_simba_v1_13.low_limit_px.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Low Limit Px: No Value"
  end

  return "Low Limit Px: "..value
end

-- Translate: Low Limit Px
moex_asts_instrumentdefinitions_simba_v1_13.low_limit_px.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Low Limit Px
moex_asts_instrumentdefinitions_simba_v1_13.low_limit_px.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_instrumentdefinitions_simba_v1_13.low_limit_px.size
  local range = buffer(offset, length)
  local raw = moex_asts_instrumentdefinitions_simba_v1_13.low_limit_px.parse(range)
  local value = moex_asts_instrumentdefinitions_simba_v1_13.low_limit_px.translate(raw)
  local display = moex_asts_instrumentdefinitions_simba_v1_13.low_limit_px.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.low_limit_px, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Segment Id

moex_asts_instrumentdefinitions_simba_v1_13.market_segment_id = {}

-- Size: Market Segment Id
moex_asts_instrumentdefinitions_simba_v1_13.market_segment_id.size = 1

-- Display: Market Segment Id
moex_asts_instrumentdefinitions_simba_v1_13.market_segment_id.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Market Segment Id: No Value"
  end

  return "Market Segment Id: "..value
end

-- Dissect: Market Segment Id
moex_asts_instrumentdefinitions_simba_v1_13.market_segment_id.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_instrumentdefinitions_simba_v1_13.market_segment_id.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = moex_asts_instrumentdefinitions_simba_v1_13.market_segment_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.market_segment_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Min Price Increment

moex_asts_instrumentdefinitions_simba_v1_13.min_price_increment = {}

-- Size: Min Price Increment
moex_asts_instrumentdefinitions_simba_v1_13.min_price_increment.size = 8

-- Parse: Min Price Increment
moex_asts_instrumentdefinitions_simba_v1_13.min_price_increment.parse = TvbRange.le_int64

-- Display: Min Price Increment
moex_asts_instrumentdefinitions_simba_v1_13.min_price_increment.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Min Price Increment: No Value"
  end

  return "Min Price Increment: "..value
end

-- Translate: Min Price Increment
moex_asts_instrumentdefinitions_simba_v1_13.min_price_increment.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Min Price Increment
moex_asts_instrumentdefinitions_simba_v1_13.min_price_increment.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_instrumentdefinitions_simba_v1_13.min_price_increment.size
  local range = buffer(offset, length)
  local raw = moex_asts_instrumentdefinitions_simba_v1_13.min_price_increment.parse(range)
  local value = moex_asts_instrumentdefinitions_simba_v1_13.min_price_increment.translate(raw)
  local display = moex_asts_instrumentdefinitions_simba_v1_13.min_price_increment.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.min_price_increment, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Month

moex_asts_instrumentdefinitions_simba_v1_13.month = {}

-- Size: Month
moex_asts_instrumentdefinitions_simba_v1_13.month.size = 1

-- Parse: Month
moex_asts_instrumentdefinitions_simba_v1_13.month.parse = TvbRange.uint

-- Display: Month
moex_asts_instrumentdefinitions_simba_v1_13.month.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Month: No Value"
  end

  return "Month: "..value
end

-- Dissect: Month
moex_asts_instrumentdefinitions_simba_v1_13.month.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_instrumentdefinitions_simba_v1_13.month.size
  local range = buffer(offset, length)
  local value = moex_asts_instrumentdefinitions_simba_v1_13.month.parse(range)
  local display = moex_asts_instrumentdefinitions_simba_v1_13.month.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.month, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Msg Seq Num

moex_asts_instrumentdefinitions_simba_v1_13.msg_seq_num = {}

-- Size: Msg Seq Num
moex_asts_instrumentdefinitions_simba_v1_13.msg_seq_num.size = 4

-- Parse: Msg Seq Num
moex_asts_instrumentdefinitions_simba_v1_13.msg_seq_num.parse = TvbRange.le_uint

-- Display: Msg Seq Num
moex_asts_instrumentdefinitions_simba_v1_13.msg_seq_num.display = function(value)
  return "Msg Seq Num: "..value
end

-- Dissect: Msg Seq Num
moex_asts_instrumentdefinitions_simba_v1_13.msg_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_instrumentdefinitions_simba_v1_13.msg_seq_num.size
  local range = buffer(offset, length)
  local value = moex_asts_instrumentdefinitions_simba_v1_13.msg_seq_num.parse(range)
  local display = moex_asts_instrumentdefinitions_simba_v1_13.msg_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.msg_seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Msg Size

moex_asts_instrumentdefinitions_simba_v1_13.msg_size = {}

-- Size: Msg Size
moex_asts_instrumentdefinitions_simba_v1_13.msg_size.size = 2

-- Parse: Msg Size
moex_asts_instrumentdefinitions_simba_v1_13.msg_size.parse = TvbRange.le_uint

-- Display: Msg Size
moex_asts_instrumentdefinitions_simba_v1_13.msg_size.display = function(value)
  return "Msg Size: "..value
end

-- Dissect: Msg Size
moex_asts_instrumentdefinitions_simba_v1_13.msg_size.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_instrumentdefinitions_simba_v1_13.msg_size.size
  local range = buffer(offset, length)
  local value = moex_asts_instrumentdefinitions_simba_v1_13.msg_size.parse(range)
  local display = moex_asts_instrumentdefinitions_simba_v1_13.msg_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.msg_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Precision

moex_asts_instrumentdefinitions_simba_v1_13.price_precision = {}

-- Size: Price Precision
moex_asts_instrumentdefinitions_simba_v1_13.price_precision.size = 1

-- Parse: Price Precision
moex_asts_instrumentdefinitions_simba_v1_13.price_precision.parse = TvbRange.uint

-- Display: Price Precision
moex_asts_instrumentdefinitions_simba_v1_13.price_precision.display = function(value)
  return "Price Precision: "..value
end

-- Dissect: Price Precision
moex_asts_instrumentdefinitions_simba_v1_13.price_precision.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_instrumentdefinitions_simba_v1_13.price_precision.size
  local range = buffer(offset, length)
  local value = moex_asts_instrumentdefinitions_simba_v1_13.price_precision.parse(range)
  local display = moex_asts_instrumentdefinitions_simba_v1_13.price_precision.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.price_precision, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot

moex_asts_instrumentdefinitions_simba_v1_13.round_lot = {}

-- Size: Round Lot
moex_asts_instrumentdefinitions_simba_v1_13.round_lot.size = 4

-- Parse: Round Lot
moex_asts_instrumentdefinitions_simba_v1_13.round_lot.parse = TvbRange.le_uint

-- Display: Round Lot
moex_asts_instrumentdefinitions_simba_v1_13.round_lot.display = function(value)
  return "Round Lot: "..value
end

-- Dissect: Round Lot
moex_asts_instrumentdefinitions_simba_v1_13.round_lot.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_instrumentdefinitions_simba_v1_13.round_lot.size
  local range = buffer(offset, length)
  local value = moex_asts_instrumentdefinitions_simba_v1_13.round_lot.parse(range)
  local display = moex_asts_instrumentdefinitions_simba_v1_13.round_lot.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.round_lot, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Schema Id: Message schema identifier

moex_asts_instrumentdefinitions_simba_v1_13.schema_id = {}

-- Size: Schema Id
moex_asts_instrumentdefinitions_simba_v1_13.schema_id.size = 2

-- Parse: Schema Id
moex_asts_instrumentdefinitions_simba_v1_13.schema_id.parse = TvbRange.le_uint

-- Display: Schema Id
moex_asts_instrumentdefinitions_simba_v1_13.schema_id.display = function(value)
  if value == 19780 then
    return "Schema Id: Sbe Asts (19780)"
  end

  return "Schema Id: Unknown("..value..")"
end

-- Dissect: Schema Id
moex_asts_instrumentdefinitions_simba_v1_13.schema_id.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_instrumentdefinitions_simba_v1_13.schema_id.size
  local range = buffer(offset, length)
  local value = moex_asts_instrumentdefinitions_simba_v1_13.schema_id.parse(range)
  local display = moex_asts_instrumentdefinitions_simba_v1_13.schema_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.schema_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sec Status

moex_asts_instrumentdefinitions_simba_v1_13.sec_status = {}

-- Size: Sec Status
moex_asts_instrumentdefinitions_simba_v1_13.sec_status.size = 1

-- Display: Sec Status
moex_asts_instrumentdefinitions_simba_v1_13.sec_status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Sec Status: No Value"
  end

  return "Sec Status: "..value
end

-- Dissect: Sec Status
moex_asts_instrumentdefinitions_simba_v1_13.sec_status.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_instrumentdefinitions_simba_v1_13.sec_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = moex_asts_instrumentdefinitions_simba_v1_13.sec_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.sec_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Desc Data

moex_asts_instrumentdefinitions_simba_v1_13.security_desc_data = {}

-- Display: Security Desc Data
moex_asts_instrumentdefinitions_simba_v1_13.security_desc_data.display = function(value)
  return "Security Desc Data: "..value
end

-- Dissect runtime sized field: Security Desc Data
moex_asts_instrumentdefinitions_simba_v1_13.security_desc_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string(ENC_UTF_8)
  local display = moex_asts_instrumentdefinitions_simba_v1_13.security_desc_data.display(value, packet, parent, size)

  tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.security_desc_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Security Desc Length

moex_asts_instrumentdefinitions_simba_v1_13.security_desc_length = {}

-- Size: Security Desc Length
moex_asts_instrumentdefinitions_simba_v1_13.security_desc_length.size = 2

-- Parse: Security Desc Length
moex_asts_instrumentdefinitions_simba_v1_13.security_desc_length.parse = TvbRange.le_uint

-- Display: Security Desc Length
moex_asts_instrumentdefinitions_simba_v1_13.security_desc_length.display = function(value)
  return "Security Desc Length: "..value
end

-- Dissect: Security Desc Length
moex_asts_instrumentdefinitions_simba_v1_13.security_desc_length.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_instrumentdefinitions_simba_v1_13.security_desc_length.size
  local range = buffer(offset, length)
  local value = moex_asts_instrumentdefinitions_simba_v1_13.security_desc_length.parse(range)
  local display = moex_asts_instrumentdefinitions_simba_v1_13.security_desc_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.security_desc_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Type

moex_asts_instrumentdefinitions_simba_v1_13.security_type = {}

-- Size: Security Type
moex_asts_instrumentdefinitions_simba_v1_13.security_type.size = 6

-- Display: Security Type
moex_asts_instrumentdefinitions_simba_v1_13.security_type.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Type: No Value"
  end

  return "Security Type: "..value
end

-- Dissect: Security Type
moex_asts_instrumentdefinitions_simba_v1_13.security_type.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_instrumentdefinitions_simba_v1_13.security_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = moex_asts_instrumentdefinitions_simba_v1_13.security_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Security Type: No Value"
  end

  tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.security_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sending Time

moex_asts_instrumentdefinitions_simba_v1_13.sending_time = {}

-- Size: Sending Time
moex_asts_instrumentdefinitions_simba_v1_13.sending_time.size = 8

-- Parse: Sending Time
moex_asts_instrumentdefinitions_simba_v1_13.sending_time.parse = TvbRange.le_uint64

-- Dissect: Sending Time
moex_asts_instrumentdefinitions_simba_v1_13.sending_time.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_instrumentdefinitions_simba_v1_13.sending_time.size
  local range = buffer(offset, length)
  local value = moex_asts_instrumentdefinitions_simba_v1_13.sending_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.sending_time
  if moex_asts_instrumentdefinitions_simba_v1_13.timestamp_format == 3 then field = omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.sending_time_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Sending Time: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Settl Currency

moex_asts_instrumentdefinitions_simba_v1_13.settl_currency = {}

-- Size: Settl Currency
moex_asts_instrumentdefinitions_simba_v1_13.settl_currency.size = 4

-- Display: Settl Currency
moex_asts_instrumentdefinitions_simba_v1_13.settl_currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Settl Currency: No Value"
  end

  return "Settl Currency: "..value
end

-- Dissect: Settl Currency
moex_asts_instrumentdefinitions_simba_v1_13.settl_currency.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_instrumentdefinitions_simba_v1_13.settl_currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = moex_asts_instrumentdefinitions_simba_v1_13.settl_currency.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Settl Currency: No Value"
  end

  tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.settl_currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settl Type

moex_asts_instrumentdefinitions_simba_v1_13.settl_type = {}

-- Size: Settl Type
moex_asts_instrumentdefinitions_simba_v1_13.settl_type.size = 12

-- Display: Settl Type
moex_asts_instrumentdefinitions_simba_v1_13.settl_type.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Settl Type: No Value"
  end

  return "Settl Type: "..value
end

-- Dissect: Settl Type
moex_asts_instrumentdefinitions_simba_v1_13.settl_type.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_instrumentdefinitions_simba_v1_13.settl_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = moex_asts_instrumentdefinitions_simba_v1_13.settl_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Settl Type: No Value"
  end

  tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.settl_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol

moex_asts_instrumentdefinitions_simba_v1_13.symbol = {}

-- Size: Symbol
moex_asts_instrumentdefinitions_simba_v1_13.symbol.size = 12

-- Display: Symbol
moex_asts_instrumentdefinitions_simba_v1_13.symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol: No Value"
  end

  return "Symbol: "..value
end

-- Dissect: Symbol
moex_asts_instrumentdefinitions_simba_v1_13.symbol.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_instrumentdefinitions_simba_v1_13.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = moex_asts_instrumentdefinitions_simba_v1_13.symbol.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Symbol: No Value"
  end

  tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Template Id: Message template identifier

moex_asts_instrumentdefinitions_simba_v1_13.template_id = {}

-- Size: Template Id
moex_asts_instrumentdefinitions_simba_v1_13.template_id.size = 2

-- Parse: Template Id
moex_asts_instrumentdefinitions_simba_v1_13.template_id.parse = TvbRange.le_uint

-- Display: Template Id
moex_asts_instrumentdefinitions_simba_v1_13.template_id.labels = {
  [1] = "Template Id: Heartbeat Message (1)",
  [2] = "Template Id: Sequence Reset Message (2)",
  [3] = "Template Id: Best Prices Message (3)",
  [4] = "Template Id: Empty Book Message (4)",
  [5] = "Template Id: Order Update Message (5)",
  [6] = "Template Id: Order Execution Message (6)",
  [7] = "Template Id: Order Book Snapshot Message (7)",
  [8] = "Template Id: Security Definition Message (8)",
  [9] = "Template Id: Security Status Message (9)",
  [11] = "Template Id: Trading Session Status Message (11)",
  [16] = "Template Id: Trade Message (16)",
  [1000] = "Template Id: Logon Message (1000)",
  [1001] = "Template Id: Logout Message (1001)",
  [1002] = "Template Id: Market Data Request Message (1002)",
  [1003] = "Template Id: Market Data Dummy Message (1003)",
}

moex_asts_instrumentdefinitions_simba_v1_13.template_id.display = function(value)
  return moex_asts_instrumentdefinitions_simba_v1_13.template_id.labels[value] or "Template Id: Unknown("..value..")"
end

-- Dissect: Template Id
moex_asts_instrumentdefinitions_simba_v1_13.template_id.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_instrumentdefinitions_simba_v1_13.template_id.size
  local range = buffer(offset, length)
  local value = moex_asts_instrumentdefinitions_simba_v1_13.template_id.parse(range)
  local display = moex_asts_instrumentdefinitions_simba_v1_13.template_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.template_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tot Num Reports

moex_asts_instrumentdefinitions_simba_v1_13.tot_num_reports = {}

-- Size: Tot Num Reports
moex_asts_instrumentdefinitions_simba_v1_13.tot_num_reports.size = 4

-- Parse: Tot Num Reports
moex_asts_instrumentdefinitions_simba_v1_13.tot_num_reports.parse = TvbRange.le_uint

-- Display: Tot Num Reports
moex_asts_instrumentdefinitions_simba_v1_13.tot_num_reports.display = function(value)
  return "Tot Num Reports: "..value
end

-- Dissect: Tot Num Reports
moex_asts_instrumentdefinitions_simba_v1_13.tot_num_reports.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_instrumentdefinitions_simba_v1_13.tot_num_reports.size
  local range = buffer(offset, length)
  local value = moex_asts_instrumentdefinitions_simba_v1_13.tot_num_reports.parse(range)
  local display = moex_asts_instrumentdefinitions_simba_v1_13.tot_num_reports.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.tot_num_reports, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Session Id

moex_asts_instrumentdefinitions_simba_v1_13.trading_session_id = {}

-- Size: Trading Session Id
moex_asts_instrumentdefinitions_simba_v1_13.trading_session_id.size = 1

-- Display: Trading Session Id
moex_asts_instrumentdefinitions_simba_v1_13.trading_session_id.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trading Session Id: No Value"
  end

  if value == "N" then
    return "Trading Session Id: Unavailable (N)"
  end
  if value == "O" then
    return "Trading Session Id: Opening (O)"
  end
  if value == "C" then
    return "Trading Session Id: Closed (C)"
  end
  if value == "F" then
    return "Trading Session Id: Closing (F)"
  end
  if value == "B" then
    return "Trading Session Id: Break (B)"
  end
  if value == "T" then
    return "Trading Session Id: Trading (T)"
  end
  if value == "S" then
    return "Trading Session Id: A Opening (S)"
  end
  if value == "L" then
    return "Trading Session Id: A Closing (L)"
  end
  if value == "D" then
    return "Trading Session Id: A Large Packages (D)"
  end
  if value == "I" then
    return "Trading Session Id: A Discrete (I)"
  end
  if value == "E" then
    return "Trading Session Id: A Closing Price (E)"
  end
  if value == "A" then
    return "Trading Session Id: A Bid Collection (A)"
  end
  if value == "a" then
    return "Trading Session Id: A Trades (a)"
  end
  if value == "b" then
    return "Trading Session Id: A Bids Blocked (b)"
  end
  if value == "p" then
    return "Trading Session Id: A Bids Excecute (p)"
  end

  return "Trading Session Id: Unknown("..value..")"
end

-- Dissect: Trading Session Id
moex_asts_instrumentdefinitions_simba_v1_13.trading_session_id.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_instrumentdefinitions_simba_v1_13.trading_session_id.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = moex_asts_instrumentdefinitions_simba_v1_13.trading_session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.trading_session_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Session Sub Id

moex_asts_instrumentdefinitions_simba_v1_13.trading_session_sub_id = {}

-- Size: Trading Session Sub Id
moex_asts_instrumentdefinitions_simba_v1_13.trading_session_sub_id.size = 1

-- Display: Trading Session Sub Id
moex_asts_instrumentdefinitions_simba_v1_13.trading_session_sub_id.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trading Session Sub Id: No Value"
  end

  if value == "N" then
    return "Trading Session Sub Id: Unavailable (N)"
  end
  if value == "O" then
    return "Trading Session Sub Id: Opening (O)"
  end
  if value == "C" then
    return "Trading Session Sub Id: Closed (C)"
  end
  if value == "F" then
    return "Trading Session Sub Id: Closing (F)"
  end
  if value == "B" then
    return "Trading Session Sub Id: Break (B)"
  end
  if value == "T" then
    return "Trading Session Sub Id: Trading (T)"
  end
  if value == "S" then
    return "Trading Session Sub Id: A Opening (S)"
  end
  if value == "L" then
    return "Trading Session Sub Id: A Closing (L)"
  end
  if value == "D" then
    return "Trading Session Sub Id: A Large Packages (D)"
  end
  if value == "I" then
    return "Trading Session Sub Id: A Discrete (I)"
  end
  if value == "E" then
    return "Trading Session Sub Id: A Closing Price (E)"
  end
  if value == "A" then
    return "Trading Session Sub Id: A Bid Collection (A)"
  end
  if value == "a" then
    return "Trading Session Sub Id: A Trades (a)"
  end
  if value == "b" then
    return "Trading Session Sub Id: A Bids Blocked (b)"
  end
  if value == "p" then
    return "Trading Session Sub Id: A Bids Excecute (p)"
  end

  return "Trading Session Sub Id: Unknown("..value..")"
end

-- Dissect: Trading Session Sub Id
moex_asts_instrumentdefinitions_simba_v1_13.trading_session_sub_id.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_instrumentdefinitions_simba_v1_13.trading_session_sub_id.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = moex_asts_instrumentdefinitions_simba_v1_13.trading_session_sub_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.trading_session_sub_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: Message schema version

moex_asts_instrumentdefinitions_simba_v1_13.version = {}

-- Size: Version
moex_asts_instrumentdefinitions_simba_v1_13.version.size = 2

-- Parse: Version
moex_asts_instrumentdefinitions_simba_v1_13.version.parse = TvbRange.le_uint

-- Display: Version
moex_asts_instrumentdefinitions_simba_v1_13.version.display = function(value)
  if value == 1 then
    return "Version: 1"
  end

  return "Version: Unknown("..value..")"
end

-- Dissect: Version
moex_asts_instrumentdefinitions_simba_v1_13.version.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_instrumentdefinitions_simba_v1_13.version.size
  local range = buffer(offset, length)
  local value = moex_asts_instrumentdefinitions_simba_v1_13.version.parse(range)
  local display = moex_asts_instrumentdefinitions_simba_v1_13.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Year

moex_asts_instrumentdefinitions_simba_v1_13.year = {}

-- Size: Year
moex_asts_instrumentdefinitions_simba_v1_13.year.size = 2

-- Parse: Year
moex_asts_instrumentdefinitions_simba_v1_13.year.parse = TvbRange.le_uint

-- Display: Year
moex_asts_instrumentdefinitions_simba_v1_13.year.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Year: No Value"
  end

  return "Year: "..value
end

-- Dissect: Year
moex_asts_instrumentdefinitions_simba_v1_13.year.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_instrumentdefinitions_simba_v1_13.year.size
  local range = buffer(offset, length)
  local value = moex_asts_instrumentdefinitions_simba_v1_13.year.parse(range)
  local display = moex_asts_instrumentdefinitions_simba_v1_13.year.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.year, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Moex Asts InstrumentDefinitions Simba 1.13
-----------------------------------------------------------------------

-- ***********************************************************************
-- Encoded Short Security Desc: EncodedShortSecurityDesc data struct

moex_asts_instrumentdefinitions_simba_v1_13.encoded_short_security_desc = {}

-- Calculate size of: Encoded Short Security Desc
moex_asts_instrumentdefinitions_simba_v1_13.encoded_short_security_desc.size = function(buffer, offset)
  local index = 0

  index = index + moex_asts_instrumentdefinitions_simba_v1_13.encoded_short_security_desc_length.size

  local encoded_short_security_desc_length = buffer(offset + 0, 2):le_uint()

  if encoded_short_security_desc_length > 0 then
    -- Parse runtime size of: Encoded Short Security Desc Data
    index = index + buffer(offset + index - 2, 2):le_uint()

  end

  return index
end

-- Display: Encoded Short Security Desc
moex_asts_instrumentdefinitions_simba_v1_13.encoded_short_security_desc.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Encoded Short Security Desc
moex_asts_instrumentdefinitions_simba_v1_13.encoded_short_security_desc.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Encoded Short Security Desc Length: uint16
  index, encoded_short_security_desc_length = moex_asts_instrumentdefinitions_simba_v1_13.encoded_short_security_desc_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Encoded Short Security Desc Data
  local encoded_short_security_desc_data = nil

  local encoded_short_security_desc_data_exists = encoded_short_security_desc_length > 0

  if encoded_short_security_desc_data_exists then

    -- Runtime Size Of: Encoded Short Security Desc Data
    index, encoded_short_security_desc_data = moex_asts_instrumentdefinitions_simba_v1_13.encoded_short_security_desc_data.dissect(buffer, index, packet, parent, encoded_short_security_desc_length)
  end

  -- Composite value
  local encoded_short_security_desc = encoded_short_security_desc_data

  return index, encoded_short_security_desc
end

-- Dissect: Encoded Short Security Desc
moex_asts_instrumentdefinitions_simba_v1_13.encoded_short_security_desc.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.encoded_short_security_desc, buffer(offset, 0))
    local index, value = moex_asts_instrumentdefinitions_simba_v1_13.encoded_short_security_desc.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = moex_asts_instrumentdefinitions_simba_v1_13.encoded_short_security_desc.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return moex_asts_instrumentdefinitions_simba_v1_13.encoded_short_security_desc.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Desc: SecurityDesc data struct

moex_asts_instrumentdefinitions_simba_v1_13.security_desc = {}

-- Calculate size of: Security Desc
moex_asts_instrumentdefinitions_simba_v1_13.security_desc.size = function(buffer, offset)
  local index = 0

  index = index + moex_asts_instrumentdefinitions_simba_v1_13.security_desc_length.size

  local security_desc_length = buffer(offset + 0, 2):le_uint()

  if security_desc_length > 0 then
    -- Parse runtime size of: Security Desc Data
    index = index + buffer(offset + index - 2, 2):le_uint()

  end

  return index
end

-- Display: Security Desc
moex_asts_instrumentdefinitions_simba_v1_13.security_desc.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Security Desc
moex_asts_instrumentdefinitions_simba_v1_13.security_desc.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Desc Length: uint16
  index, security_desc_length = moex_asts_instrumentdefinitions_simba_v1_13.security_desc_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Security Desc Data
  local security_desc_data = nil

  local security_desc_data_exists = security_desc_length > 0

  if security_desc_data_exists then

    -- Runtime Size Of: Security Desc Data
    index, security_desc_data = moex_asts_instrumentdefinitions_simba_v1_13.security_desc_data.dissect(buffer, index, packet, parent, security_desc_length)
  end

  -- Composite value
  local security_desc = security_desc_data

  return index, security_desc
end

-- Dissect: Security Desc
moex_asts_instrumentdefinitions_simba_v1_13.security_desc.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.security_desc, buffer(offset, 0))
    local index, value = moex_asts_instrumentdefinitions_simba_v1_13.security_desc.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = moex_asts_instrumentdefinitions_simba_v1_13.security_desc.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return moex_asts_instrumentdefinitions_simba_v1_13.security_desc.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Encoded Security Desc: EncodedSecurityDesc data struct

moex_asts_instrumentdefinitions_simba_v1_13.encoded_security_desc = {}

-- Calculate size of: Encoded Security Desc
moex_asts_instrumentdefinitions_simba_v1_13.encoded_security_desc.size = function(buffer, offset)
  local index = 0

  index = index + moex_asts_instrumentdefinitions_simba_v1_13.encoded_security_desc_length.size

  local encoded_security_desc_length = buffer(offset + 0, 2):le_uint()

  if encoded_security_desc_length > 0 then
    -- Parse runtime size of: Encoded Security Desc Data
    index = index + buffer(offset + index - 2, 2):le_uint()

  end

  return index
end

-- Display: Encoded Security Desc
moex_asts_instrumentdefinitions_simba_v1_13.encoded_security_desc.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Encoded Security Desc
moex_asts_instrumentdefinitions_simba_v1_13.encoded_security_desc.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Encoded Security Desc Length: uint16
  index, encoded_security_desc_length = moex_asts_instrumentdefinitions_simba_v1_13.encoded_security_desc_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Encoded Security Desc Data
  local encoded_security_desc_data = nil

  local encoded_security_desc_data_exists = encoded_security_desc_length > 0

  if encoded_security_desc_data_exists then

    -- Runtime Size Of: Encoded Security Desc Data
    index, encoded_security_desc_data = moex_asts_instrumentdefinitions_simba_v1_13.encoded_security_desc_data.dissect(buffer, index, packet, parent, encoded_security_desc_length)
  end

  -- Composite value
  local encoded_security_desc = encoded_security_desc_data

  return index, encoded_security_desc
end

-- Dissect: Encoded Security Desc
moex_asts_instrumentdefinitions_simba_v1_13.encoded_security_desc.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.encoded_security_desc, buffer(offset, 0))
    local index, value = moex_asts_instrumentdefinitions_simba_v1_13.encoded_security_desc.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = moex_asts_instrumentdefinitions_simba_v1_13.encoded_security_desc.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return moex_asts_instrumentdefinitions_simba_v1_13.encoded_security_desc.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Settl Date 2: SecurityDefinitionMessage

moex_asts_instrumentdefinitions_simba_v1_13.settl_date_2 = {}

-- Size: Settl Date 2
moex_asts_instrumentdefinitions_simba_v1_13.settl_date_2.size =
  moex_asts_instrumentdefinitions_simba_v1_13.year.size + 
  moex_asts_instrumentdefinitions_simba_v1_13.month.size + 
  moex_asts_instrumentdefinitions_simba_v1_13.day.size

-- Display: Settl Date 2
moex_asts_instrumentdefinitions_simba_v1_13.settl_date_2.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Settl Date 2
moex_asts_instrumentdefinitions_simba_v1_13.settl_date_2.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Year: uint16
  index, year = moex_asts_instrumentdefinitions_simba_v1_13.year.dissect(buffer, index, packet, parent)

  -- Month: uint8
  index, month = moex_asts_instrumentdefinitions_simba_v1_13.month.dissect(buffer, index, packet, parent)

  -- Day: uint8
  index, day = moex_asts_instrumentdefinitions_simba_v1_13.day.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Settl Date 2
moex_asts_instrumentdefinitions_simba_v1_13.settl_date_2.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.settl_date_2, buffer(offset, 0))
    local index = moex_asts_instrumentdefinitions_simba_v1_13.settl_date_2.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = moex_asts_instrumentdefinitions_simba_v1_13.settl_date_2.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return moex_asts_instrumentdefinitions_simba_v1_13.settl_date_2.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Settl Date 1: SecurityDefinitionMessage

moex_asts_instrumentdefinitions_simba_v1_13.settl_date_1 = {}

-- Size: Settl Date 1
moex_asts_instrumentdefinitions_simba_v1_13.settl_date_1.size =
  moex_asts_instrumentdefinitions_simba_v1_13.year.size + 
  moex_asts_instrumentdefinitions_simba_v1_13.month.size + 
  moex_asts_instrumentdefinitions_simba_v1_13.day.size

-- Display: Settl Date 1
moex_asts_instrumentdefinitions_simba_v1_13.settl_date_1.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Settl Date 1
moex_asts_instrumentdefinitions_simba_v1_13.settl_date_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Year: uint16
  index, year = moex_asts_instrumentdefinitions_simba_v1_13.year.dissect(buffer, index, packet, parent)

  -- Month: uint8
  index, month = moex_asts_instrumentdefinitions_simba_v1_13.month.dissect(buffer, index, packet, parent)

  -- Day: uint8
  index, day = moex_asts_instrumentdefinitions_simba_v1_13.day.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Settl Date 1
moex_asts_instrumentdefinitions_simba_v1_13.settl_date_1.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.settl_date_1, buffer(offset, 0))
    local index = moex_asts_instrumentdefinitions_simba_v1_13.settl_date_1.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = moex_asts_instrumentdefinitions_simba_v1_13.settl_date_1.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return moex_asts_instrumentdefinitions_simba_v1_13.settl_date_1.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Definition Message

moex_asts_instrumentdefinitions_simba_v1_13.security_definition_message = {}

-- Calculate size of: Security Definition Message
moex_asts_instrumentdefinitions_simba_v1_13.security_definition_message.size = function(buffer, offset)
  local index = 0

  index = index + moex_asts_instrumentdefinitions_simba_v1_13.tot_num_reports.size

  index = index + moex_asts_instrumentdefinitions_simba_v1_13.board.size

  index = index + moex_asts_instrumentdefinitions_simba_v1_13.symbol.size

  index = index + moex_asts_instrumentdefinitions_simba_v1_13.trading_session_id.size

  index = index + moex_asts_instrumentdefinitions_simba_v1_13.trading_session_sub_id.size

  index = index + moex_asts_instrumentdefinitions_simba_v1_13.security_type.size

  index = index + moex_asts_instrumentdefinitions_simba_v1_13.round_lot.size

  index = index + moex_asts_instrumentdefinitions_simba_v1_13.lot_divider.size

  index = index + moex_asts_instrumentdefinitions_simba_v1_13.price_precision.size

  index = index + moex_asts_instrumentdefinitions_simba_v1_13.min_price_increment.size

  index = index + moex_asts_instrumentdefinitions_simba_v1_13.currency.size

  index = index + moex_asts_instrumentdefinitions_simba_v1_13.face_value.size

  index = index + moex_asts_instrumentdefinitions_simba_v1_13.settl_currency.size

  index = index + moex_asts_instrumentdefinitions_simba_v1_13.settl_date_1.size

  index = index + moex_asts_instrumentdefinitions_simba_v1_13.settl_date_2.size

  index = index + moex_asts_instrumentdefinitions_simba_v1_13.settl_type.size

  index = index + moex_asts_instrumentdefinitions_simba_v1_13.base_swap_px.size

  index = index + moex_asts_instrumentdefinitions_simba_v1_13.market_segment_id.size

  index = index + moex_asts_instrumentdefinitions_simba_v1_13.low_limit_px.size

  index = index + moex_asts_instrumentdefinitions_simba_v1_13.high_limit_px.size

  index = index + moex_asts_instrumentdefinitions_simba_v1_13.sec_status.size

  index = index + moex_asts_instrumentdefinitions_simba_v1_13.encoded_security_desc.size(buffer, offset + index)

  index = index + moex_asts_instrumentdefinitions_simba_v1_13.security_desc.size(buffer, offset + index)

  index = index + moex_asts_instrumentdefinitions_simba_v1_13.encoded_short_security_desc.size(buffer, offset + index)

  return index
end

-- Display: Security Definition Message
moex_asts_instrumentdefinitions_simba_v1_13.security_definition_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Definition Message
moex_asts_instrumentdefinitions_simba_v1_13.security_definition_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tot Num Reports: uInt32
  index, tot_num_reports = moex_asts_instrumentdefinitions_simba_v1_13.tot_num_reports.dissect(buffer, index, packet, parent)

  -- Board: BoardID
  index, board = moex_asts_instrumentdefinitions_simba_v1_13.board.dissect(buffer, index, packet, parent)

  -- Symbol: SecurityID
  index, symbol = moex_asts_instrumentdefinitions_simba_v1_13.symbol.dissect(buffer, index, packet, parent)

  -- Trading Session Id: SecuritySessionStatus
  index, trading_session_id = moex_asts_instrumentdefinitions_simba_v1_13.trading_session_id.dissect(buffer, index, packet, parent)

  -- Trading Session Sub Id: SecuritySessionStatus
  index, trading_session_sub_id = moex_asts_instrumentdefinitions_simba_v1_13.trading_session_sub_id.dissect(buffer, index, packet, parent)

  -- Security Type: String6
  index, security_type = moex_asts_instrumentdefinitions_simba_v1_13.security_type.dissect(buffer, index, packet, parent)

  -- Round Lot: uInt32
  index, round_lot = moex_asts_instrumentdefinitions_simba_v1_13.round_lot.dissect(buffer, index, packet, parent)

  -- Lot Divider: uInt16
  index, lot_divider = moex_asts_instrumentdefinitions_simba_v1_13.lot_divider.dissect(buffer, index, packet, parent)

  -- Price Precision: uInt8
  index, price_precision = moex_asts_instrumentdefinitions_simba_v1_13.price_precision.dissect(buffer, index, packet, parent)

  -- Min Price Increment: Decimal9NULL
  index, min_price_increment = moex_asts_instrumentdefinitions_simba_v1_13.min_price_increment.dissect(buffer, index, packet, parent)

  -- Currency: String4
  index, currency = moex_asts_instrumentdefinitions_simba_v1_13.currency.dissect(buffer, index, packet, parent)

  -- Face Value: Decimal9NULL
  index, face_value = moex_asts_instrumentdefinitions_simba_v1_13.face_value.dissect(buffer, index, packet, parent)

  -- Settl Currency: String4
  index, settl_currency = moex_asts_instrumentdefinitions_simba_v1_13.settl_currency.dissect(buffer, index, packet, parent)

  -- Settl Date 1: Struct of 3 fields
  index, settl_date_1 = moex_asts_instrumentdefinitions_simba_v1_13.settl_date_1.dissect(buffer, index, packet, parent)

  -- Settl Date 2: Struct of 3 fields
  index, settl_date_2 = moex_asts_instrumentdefinitions_simba_v1_13.settl_date_2.dissect(buffer, index, packet, parent)

  -- Settl Type: String12
  index, settl_type = moex_asts_instrumentdefinitions_simba_v1_13.settl_type.dissect(buffer, index, packet, parent)

  -- Base Swap Px: Decimal9NULL
  index, base_swap_px = moex_asts_instrumentdefinitions_simba_v1_13.base_swap_px.dissect(buffer, index, packet, parent)

  -- Market Segment Id: Char
  index, market_segment_id = moex_asts_instrumentdefinitions_simba_v1_13.market_segment_id.dissect(buffer, index, packet, parent)

  -- Low Limit Px: Decimal9NULL
  index, low_limit_px = moex_asts_instrumentdefinitions_simba_v1_13.low_limit_px.dissect(buffer, index, packet, parent)

  -- High Limit Px: Decimal9NULL
  index, high_limit_px = moex_asts_instrumentdefinitions_simba_v1_13.high_limit_px.dissect(buffer, index, packet, parent)

  -- Sec Status: Char
  index, sec_status = moex_asts_instrumentdefinitions_simba_v1_13.sec_status.dissect(buffer, index, packet, parent)

  -- Encoded Security Desc: Struct of 2 fields
  index, encoded_security_desc = moex_asts_instrumentdefinitions_simba_v1_13.encoded_security_desc.dissect(buffer, index, packet, parent)

  -- Security Desc: Struct of 2 fields
  index, security_desc = moex_asts_instrumentdefinitions_simba_v1_13.security_desc.dissect(buffer, index, packet, parent)

  -- Encoded Short Security Desc: Struct of 2 fields
  index, encoded_short_security_desc = moex_asts_instrumentdefinitions_simba_v1_13.encoded_short_security_desc.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Definition Message
moex_asts_instrumentdefinitions_simba_v1_13.security_definition_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.security_definition_message, buffer(offset, 0))
    local index = moex_asts_instrumentdefinitions_simba_v1_13.security_definition_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = moex_asts_instrumentdefinitions_simba_v1_13.security_definition_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return moex_asts_instrumentdefinitions_simba_v1_13.security_definition_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Heartbeat Message

moex_asts_instrumentdefinitions_simba_v1_13.heartbeat_message = {}

-- Display: Heartbeat Message
moex_asts_instrumentdefinitions_simba_v1_13.heartbeat_message.display = function(packet, parent, length)
  return "Heartbeat Message"
end


-- Dissect: Heartbeat Message
moex_asts_instrumentdefinitions_simba_v1_13.heartbeat_message.dissect = function(buffer, offset, packet, parent)
  local display = moex_asts_instrumentdefinitions_simba_v1_13.heartbeat_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Payload: Branch

moex_asts_instrumentdefinitions_simba_v1_13.payload = {}

-- Dispatch: Payload
moex_asts_instrumentdefinitions_simba_v1_13.payload.dispatch = {
  [1] = moex_asts_instrumentdefinitions_simba_v1_13.heartbeat_message.dissect,
  [8] = moex_asts_instrumentdefinitions_simba_v1_13.security_definition_message.dissect,
}

-- Dissect: Payload
moex_asts_instrumentdefinitions_simba_v1_13.payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = moex_asts_instrumentdefinitions_simba_v1_13.payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Sbe Header: Root block length, message template id, message schema id and schema version

moex_asts_instrumentdefinitions_simba_v1_13.sbe_header = {}

-- Size: Sbe Header
moex_asts_instrumentdefinitions_simba_v1_13.sbe_header.size =
  moex_asts_instrumentdefinitions_simba_v1_13.block_length.size + 
  moex_asts_instrumentdefinitions_simba_v1_13.template_id.size + 
  moex_asts_instrumentdefinitions_simba_v1_13.schema_id.size + 
  moex_asts_instrumentdefinitions_simba_v1_13.version.size

-- Display: Sbe Header
moex_asts_instrumentdefinitions_simba_v1_13.sbe_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sbe Header
moex_asts_instrumentdefinitions_simba_v1_13.sbe_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length: uint16
  index, block_length = moex_asts_instrumentdefinitions_simba_v1_13.block_length.dissect(buffer, index, packet, parent)

  -- Template Id: 2 Byte Unsigned Fixed Width Integer Enum with 15 values
  index, template_id = moex_asts_instrumentdefinitions_simba_v1_13.template_id.dissect(buffer, index, packet, parent)

  -- Schema Id: 2 Byte Unsigned Fixed Width Integer Static
  index, schema_id = moex_asts_instrumentdefinitions_simba_v1_13.schema_id.dissect(buffer, index, packet, parent)

  -- Version: 2 Byte Unsigned Fixed Width Integer Static
  index, version = moex_asts_instrumentdefinitions_simba_v1_13.version.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sbe Header
moex_asts_instrumentdefinitions_simba_v1_13.sbe_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.sbe_header, buffer(offset, 0))
    local index = moex_asts_instrumentdefinitions_simba_v1_13.sbe_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = moex_asts_instrumentdefinitions_simba_v1_13.sbe_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return moex_asts_instrumentdefinitions_simba_v1_13.sbe_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Moex Asts Simba Market Data Message

moex_asts_instrumentdefinitions_simba_v1_13.message = {}

-- Calculate size of: Message
moex_asts_instrumentdefinitions_simba_v1_13.message.size = function(buffer, offset)
  local index = 0

  index = index + moex_asts_instrumentdefinitions_simba_v1_13.sbe_header.size

  -- Calculate runtime size of Payload field
  local payload_offset = offset + index
  local payload_type = buffer(payload_offset - 6, 2):le_uint()
  index = index + moex_asts_instrumentdefinitions_simba_v1_13.payload.size(buffer, payload_offset, payload_type)

  return index
end

-- Display: Message
moex_asts_instrumentdefinitions_simba_v1_13.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
moex_asts_instrumentdefinitions_simba_v1_13.message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sbe Header: Struct of 4 fields
  index, sbe_header = moex_asts_instrumentdefinitions_simba_v1_13.sbe_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Template Id
  local template_id = buffer(index - 6, 2):le_uint()

  -- Payload: Runtime Type with 2 branches
  index = moex_asts_instrumentdefinitions_simba_v1_13.payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Message
moex_asts_instrumentdefinitions_simba_v1_13.message.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.message, buffer(offset, 0))
    local index = moex_asts_instrumentdefinitions_simba_v1_13.message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = moex_asts_instrumentdefinitions_simba_v1_13.message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return moex_asts_instrumentdefinitions_simba_v1_13.message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Msg Flags: MsgFlagsSet bit set

moex_asts_instrumentdefinitions_simba_v1_13.msg_flags = {}

-- Size: Msg Flags
moex_asts_instrumentdefinitions_simba_v1_13.msg_flags.size = 2

-- Parse: Msg Flags
moex_asts_instrumentdefinitions_simba_v1_13.msg_flags.parse = TvbRange.le_uint

-- Display: Msg Flags
moex_asts_instrumentdefinitions_simba_v1_13.msg_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Last Fragment flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "Last Fragment"
  end
  -- Is Start Of Snapshot flag set?
  if bit.band(value, 0x0002) ~= 0 then
    flags[#flags + 1] = "Start Of Snapshot"
  end
  -- Is End Of Snapshot flag set?
  if bit.band(value, 0x0004) ~= 0 then
    flags[#flags + 1] = "End Of Snapshot"
  end
  -- Is Incremental Packet flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Incremental Packet"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Msg Flags
moex_asts_instrumentdefinitions_simba_v1_13.msg_flags.bits = function(range, value, packet, parent)

  -- Last Fragment: 1 Bit Enum with 2 values
  tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.last_fragment, range, value)

  -- Start Of Snapshot: 1 Bit
  tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.start_of_snapshot, range, value)

  -- End Of Snapshot: 1 Bit
  tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.end_of_snapshot, range, value)

  -- Incremental Packet: 1 Bit Enum with 2 values
  tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.incremental_packet, range, value)

  -- Reserved 5 To 16: 12 Bit
  tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.reserved_5_to_16, range, value)
end

-- Dissect: Msg Flags
moex_asts_instrumentdefinitions_simba_v1_13.msg_flags.dissect = function(buffer, offset, packet, parent)
  local size = moex_asts_instrumentdefinitions_simba_v1_13.msg_flags.size
  local range = buffer(offset, size)
  local value = moex_asts_instrumentdefinitions_simba_v1_13.msg_flags.parse(range)
  local display = moex_asts_instrumentdefinitions_simba_v1_13.msg_flags.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.msg_flags, range, display)

  if show.structs then
    moex_asts_instrumentdefinitions_simba_v1_13.msg_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Market Data Packet Header: MarketDataDummyMessage

moex_asts_instrumentdefinitions_simba_v1_13.market_data_packet_header = {}

-- Size: Market Data Packet Header
moex_asts_instrumentdefinitions_simba_v1_13.market_data_packet_header.size =
  moex_asts_instrumentdefinitions_simba_v1_13.msg_seq_num.size + 
  moex_asts_instrumentdefinitions_simba_v1_13.msg_size.size + 
  moex_asts_instrumentdefinitions_simba_v1_13.msg_flags.size + 
  moex_asts_instrumentdefinitions_simba_v1_13.sending_time.size

-- Display: Market Data Packet Header
moex_asts_instrumentdefinitions_simba_v1_13.market_data_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Packet Header
moex_asts_instrumentdefinitions_simba_v1_13.market_data_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Seq Num: uint32
  index, msg_seq_num = moex_asts_instrumentdefinitions_simba_v1_13.msg_seq_num.dissect(buffer, index, packet, parent)

  -- Msg Size: uint16
  index, msg_size = moex_asts_instrumentdefinitions_simba_v1_13.msg_size.dissect(buffer, index, packet, parent)

  -- Msg Flags: Struct of 5 fields
  index, msg_flags = moex_asts_instrumentdefinitions_simba_v1_13.msg_flags.dissect(buffer, index, packet, parent)

  -- Sending Time: 8 Byte Unsigned Fixed Width Integer Nullable
  index, sending_time = moex_asts_instrumentdefinitions_simba_v1_13.sending_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Data Packet Header
moex_asts_instrumentdefinitions_simba_v1_13.market_data_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13.fields.market_data_packet_header, buffer(offset, 0))
    local index = moex_asts_instrumentdefinitions_simba_v1_13.market_data_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = moex_asts_instrumentdefinitions_simba_v1_13.market_data_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return moex_asts_instrumentdefinitions_simba_v1_13.market_data_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Udp Packet: Moex Asts Simba Snapshot Packet

moex_asts_instrumentdefinitions_simba_v1_13.udp_packet = {}

-- Verify required size of Udp packet
moex_asts_instrumentdefinitions_simba_v1_13.udp_packet.requiredsize = function(buffer)
  return buffer:len() >= moex_asts_instrumentdefinitions_simba_v1_13.market_data_packet_header.size + moex_asts_instrumentdefinitions_simba_v1_13.sbe_header.size
end

-- Dissect Udp Packet
moex_asts_instrumentdefinitions_simba_v1_13.udp_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Market Data Packet Header: Struct of 4 fields
  index, market_data_packet_header = moex_asts_instrumentdefinitions_simba_v1_13.market_data_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency for Message
  local end_of_payload = buffer:len()

  -- Message: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index
    index, message = moex_asts_instrumentdefinitions_simba_v1_13.message.dissect(buffer, index, packet, parent)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_moex_asts_instrumentdefinitions_simba_v1_13.init()
end

-- Dissector for Moex Asts InstrumentDefinitions Simba 1.13
function omi_moex_asts_instrumentdefinitions_simba_v1_13.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_moex_asts_instrumentdefinitions_simba_v1_13.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_moex_asts_instrumentdefinitions_simba_v1_13, buffer(), omi_moex_asts_instrumentdefinitions_simba_v1_13.description, "("..buffer:len().." Bytes)")
  return moex_asts_instrumentdefinitions_simba_v1_13.udp_packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Udp Packet: would its message dispatch accept this frame?
moex_asts_instrumentdefinitions_simba_v1_13.udp_packet.fingerprint = function(buffer)
  if buffer:len() < 20 then
    return false
  end

  local template_id = buffer(18, 2):le_uint()

  -- Heartbeat Message
  if template_id == 1 then
    return true
  end

  -- Security Definition Message
  if template_id == 8 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Verify Schema Id Field
moex_asts_instrumentdefinitions_simba_v1_13.schema_id.verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 20 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(20, 2):le_uint()

  if value == 19780 then
    return true
  end

  return false
end

-- Verify Version Field
moex_asts_instrumentdefinitions_simba_v1_13.version.verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 22 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(22, 2):le_uint()

  if value == 1 then
    return true
  end

  return false
end

-- Dissector Heuristic for Moex Asts InstrumentDefinitions Simba 1.13 (Udp)
local function omi_moex_asts_instrumentdefinitions_simba_v1_13_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not moex_asts_instrumentdefinitions_simba_v1_13.udp_packet.requiredsize(buffer) then return false end

  -- Verify Schema Id
  if not moex_asts_instrumentdefinitions_simba_v1_13.schema_id.verify(buffer) then return false end

  -- Verify Version
  if not moex_asts_instrumentdefinitions_simba_v1_13.version.verify(buffer) then return false end

  -- Verify the frame matches this udp udp packet message dispatch
  if not moex_asts_instrumentdefinitions_simba_v1_13.udp_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_moex_asts_instrumentdefinitions_simba_v1_13
  omi_moex_asts_instrumentdefinitions_simba_v1_13.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Moex Asts InstrumentDefinitions Simba 1.13
omi_moex_asts_instrumentdefinitions_simba_v1_13:register_heuristic("udp", omi_moex_asts_instrumentdefinitions_simba_v1_13_udp_heuristic)

-- Register Moex Asts InstrumentDefinitions Simba 1.13 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_moex_asts_instrumentdefinitions_simba_v1_13)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Moscow Exchange
--   Version: 1.13
--   Date: Tuesday, February 28, 2023
--   Specification: sbe_asts_marketdata_user_guide_eng_v_1.13.pdf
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
