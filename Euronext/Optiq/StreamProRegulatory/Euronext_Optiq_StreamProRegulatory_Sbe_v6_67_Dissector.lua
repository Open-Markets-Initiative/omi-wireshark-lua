-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Euronext Optiq StreamProRegulatory Sbe 6.67 Protocol
local omi_euronext_optiq_streamproregulatory_sbe_v6_67 = Proto("Omi.Euronext.Optiq.StreamProRegulatory.Sbe.v6.67", "Euronext Optiq StreamProRegulatory Sbe 6.67")

-- Protocol table
local euronext_optiq_streamproregulatory_sbe_v6_67 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Euronext Optiq StreamProRegulatory Sbe 6.67 Fields
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.aggregated_number_of_orders_and_quotes = ProtoField.new("Aggregated Number Of Orders And Quotes", "euronext.optiq.streamproregulatory.sbe.v6.67.aggregatednumberofordersandquotes", ftypes.STRING, nil, nil, nil, "aggregatedNumberOfOrdersAndQuotes")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.block_length = ProtoField.new("Block Length", "euronext.optiq.streamproregulatory.sbe.v6.67.blocklength", ftypes.UINT16, nil, nil, nil, "Length of the root of the message contained before repeating groups or variable-length fields")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.channel_id = ProtoField.new("Channel Id", "euronext.optiq.streamproregulatory.sbe.v6.67.channelid", ftypes.UINT16, nil, nil, nil, "Identifies the channel")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.channel_type = ProtoField.new("Channel Type", "euronext.optiq.streamproregulatory.sbe.v6.67.channeltype", ftypes.UINT8, nil, nil, nil, "channelType")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.compression = ProtoField.new("Compression", "euronext.optiq.streamproregulatory.sbe.v6.67.compression", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0001, "body of the packet is compressed")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.data_set_family = ProtoField.new("Data Set Family", "euronext.optiq.streamproregulatory.sbe.v6.67.datasetfamily", ftypes.STRING, nil, nil, nil, "dataSetFamily")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.emitter_type = ProtoField.new("Emitter Type", "euronext.optiq.streamproregulatory.sbe.v6.67.emittertype", ftypes.UINT8, nil, nil, nil, "emitterType")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.environment = ProtoField.new("Environment", "euronext.optiq.streamproregulatory.sbe.v6.67.environment", ftypes.UINT8)
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.flags = ProtoField.new("Flags", "euronext.optiq.streamproregulatory.sbe.v6.67.flags", ftypes.STRING)
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.frame = ProtoField.new("Frame", "euronext.optiq.streamproregulatory.sbe.v6.67.frame", ftypes.UINT16, nil, nil, nil, "Total bytes of packet including this header")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.has_end_of_day_snapshot = ProtoField.new("Has End Of Day Snapshot", "euronext.optiq.streamproregulatory.sbe.v6.67.hasendofdaysnapshot", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0100, "Packet contains End Of Day Snapshot")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.has_start_of_day_snapshot = ProtoField.new("Has Start Of Day Snapshot", "euronext.optiq.streamproregulatory.sbe.v6.67.hasstartofdaysnapshot", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0080, "Packet contains Start Of Day Snapshot")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.has_status_message = ProtoField.new("Has Status Message", "euronext.optiq.streamproregulatory.sbe.v6.67.hasstatusmessage", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0200, "Packet contains a Health Status (1103) message, Start Of Day (1101) message or End Of Day (1102) message")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.instrument_identification_code = ProtoField.new("Instrument Identification Code", "euronext.optiq.streamproregulatory.sbe.v6.67.instrumentidentificationcode", ftypes.STRING, nil, nil, nil, "instrumentIdentificationCode")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.kafka_topic_content_label = ProtoField.new("Kafka Topic Content Label", "euronext.optiq.streamproregulatory.sbe.v6.67.kafkatopiccontentlabel", ftypes.STRING, nil, nil, nil, "kafkaTopicContentLabel")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.kafka_topic_name = ProtoField.new("Kafka Topic Name", "euronext.optiq.streamproregulatory.sbe.v6.67.kafkatopicname", ftypes.STRING, nil, nil, nil, "kafkaTopicName")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.market_maker = ProtoField.new("Market Maker", "euronext.optiq.streamproregulatory.sbe.v6.67.marketmaker", ftypes.STRING, nil, nil, nil, "marketMaker")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.mdg_restart_count = ProtoField.new("Mdg Restart Count", "euronext.optiq.streamproregulatory.sbe.v6.67.mdgrestartcount", ftypes.UINT16, nil, base.DEC, 0x000E, "Will be set to 0 every morning and incremented for each restart of MDG in the same day")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.message_name = ProtoField.new("Message Name", "euronext.optiq.streamproregulatory.sbe.v6.67.messagename", ftypes.STRING, nil, nil, nil, "messageName")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.missing_price = ProtoField.new("Missing Price", "euronext.optiq.streamproregulatory.sbe.v6.67.missingprice", ftypes.STRING, nil, nil, nil, "missingPrice")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.notation_of_the_quantity_in_measurement_unit = ProtoField.new("Notation Of The Quantity In Measurement Unit", "euronext.optiq.streamproregulatory.sbe.v6.67.notationofthequantityinmeasurementunit", ftypes.STRING, nil, nil, nil, "notationOfTheQuantityInMeasurementUnit")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.notional_amount = ProtoField.new("Notional Amount", "euronext.optiq.streamproregulatory.sbe.v6.67.notionalamount", ftypes.STRING, nil, nil, nil, "notionalAmount")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.notional_currency = ProtoField.new("Notional Currency", "euronext.optiq.streamproregulatory.sbe.v6.67.notionalcurrency", ftypes.STRING, nil, nil, nil, "notionalCurrency")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.number_of_transactions = ProtoField.new("Number Of Transactions", "euronext.optiq.streamproregulatory.sbe.v6.67.numberoftransactions", ftypes.STRING, nil, nil, nil, "numberOfTransactions")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.optiq_segment = ProtoField.new("Optiq Segment", "euronext.optiq.streamproregulatory.sbe.v6.67.optiqsegment", ftypes.UINT8, nil, nil, nil, "optiqSegment")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.packet_flags = ProtoField.new("Packet Flags", "euronext.optiq.streamproregulatory.sbe.v6.67.packetflags", ftypes.STRING)
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.packet_sequence_number = ProtoField.new("Packet Sequence Number", "euronext.optiq.streamproregulatory.sbe.v6.67.packetsequencenumber", ftypes.UINT32, nil, nil, nil, "Each channel has its own PSN sequence")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.packet_time_utc = ProtoField.new("Packet Time", "euronext.optiq.streamproregulatory.sbe.v6.67.packettime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time when the packet is pushed to the clients")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.packet_time = ProtoField.new("Packet Time", "euronext.optiq.streamproregulatory.sbe.v6.67.packettime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time when the packet is pushed to the clients")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.partition_number = ProtoField.new("Partition Number", "euronext.optiq.streamproregulatory.sbe.v6.67.partitionnumber", ftypes.UINT8, nil, nil, nil, "partitionNumber")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.price = ProtoField.new("Price", "euronext.optiq.streamproregulatory.sbe.v6.67.price", ftypes.STRING)
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.price_currency = ProtoField.new("Price Currency", "euronext.optiq.streamproregulatory.sbe.v6.67.pricecurrency", ftypes.STRING, nil, nil, nil, "priceCurrency")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.price_notation = ProtoField.new("Price Notation", "euronext.optiq.streamproregulatory.sbe.v6.67.pricenotation", ftypes.STRING, nil, nil, nil, "priceNotation")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.psn_high_weight = ProtoField.new("Psn High Weight", "euronext.optiq.streamproregulatory.sbe.v6.67.psnhighweight", ftypes.UINT16, nil, base.DEC, 0x0070, "Packet Sequence Number goes over (2^32)-1. They are PSN high weight bits")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.publication_date_and_time = ProtoField.new("Publication Date And Time", "euronext.optiq.streamproregulatory.sbe.v6.67.publicationdateandtime", ftypes.STRING, nil, nil, nil, "publicationDateAndTime")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.quantity = ProtoField.new("Quantity", "euronext.optiq.streamproregulatory.sbe.v6.67.quantity", ftypes.STRING)
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.quantity_currency = ProtoField.new("Quantity Currency", "euronext.optiq.streamproregulatory.sbe.v6.67.quantitycurrency", ftypes.STRING, nil, nil, nil, "quantityCurrency")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.quantity_in_measurement_unit = ProtoField.new("Quantity In Measurement Unit", "euronext.optiq.streamproregulatory.sbe.v6.67.quantityinmeasurementunit", ftypes.STRING, nil, nil, nil, "quantityInMeasurementUnit")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.reserved_bits = ProtoField.new("Reserved Bits", "euronext.optiq.streamproregulatory.sbe.v6.67.reservedbits", ftypes.UINT16, nil, base.DEC, 0xFC00, "Bits Reserved for future use")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.schema_id = ProtoField.new("Schema Id", "euronext.optiq.streamproregulatory.sbe.v6.67.schemaid", ftypes.UINT16, nil, nil, nil, "Identifier of the schema publishing the message")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.session_trading_day = ProtoField.new("Session Trading Day", "euronext.optiq.streamproregulatory.sbe.v6.67.sessiontradingday", ftypes.UINT16, nil, nil, nil, "sessionTradingDay")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.side = ProtoField.new("Side", "euronext.optiq.streamproregulatory.sbe.v6.67.side", ftypes.STRING)
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.subsegment = ProtoField.new("Subsegment", "euronext.optiq.streamproregulatory.sbe.v6.67.subsegment", ftypes.UINT8)
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.template_id = ProtoField.new("Template Id", "euronext.optiq.streamproregulatory.sbe.v6.67.templateid", ftypes.UINT16, nil, nil, nil, "Template ID used to encode the message")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.third_country_trading_venue_execution = ProtoField.new("Third Country Trading Venue Execution", "euronext.optiq.streamproregulatory.sbe.v6.67.thirdcountrytradingvenueexecution", ftypes.STRING, nil, nil, nil, "thirdCountryTradingVenueExecution")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.trading_date_and_time = ProtoField.new("Trading Date And Time", "euronext.optiq.streamproregulatory.sbe.v6.67.tradingdateandtime", ftypes.STRING, nil, nil, nil, "tradingDateAndTime")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.trading_phase = ProtoField.new("Trading Phase", "euronext.optiq.streamproregulatory.sbe.v6.67.tradingphase", ftypes.STRING, nil, nil, nil, "tradingPhase")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.trading_system = ProtoField.new("Trading System", "euronext.optiq.streamproregulatory.sbe.v6.67.tradingsystem", ftypes.STRING, nil, nil, nil, "tradingSystem")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.trading_system_type = ProtoField.new("Trading System Type", "euronext.optiq.streamproregulatory.sbe.v6.67.tradingsystemtype", ftypes.STRING, nil, nil, nil, "tradingSystemType")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.transaction_identification_code = ProtoField.new("Transaction Identification Code", "euronext.optiq.streamproregulatory.sbe.v6.67.transactionidentificationcode", ftypes.STRING, nil, nil, nil, "transactionIdentificationCode")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.transaction_to_be_cleared = ProtoField.new("Transaction To Be Cleared", "euronext.optiq.streamproregulatory.sbe.v6.67.transactiontobecleared", ftypes.STRING, nil, nil, nil, "transactionToBeCleared")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.update_date_and_time = ProtoField.new("Update Date And Time", "euronext.optiq.streamproregulatory.sbe.v6.67.updatedateandtime", ftypes.STRING, nil, nil, nil, "updateDateAndTime")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.venue = ProtoField.new("Venue", "euronext.optiq.streamproregulatory.sbe.v6.67.venue", ftypes.STRING)
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.venue_of_execution = ProtoField.new("Venue Of Execution", "euronext.optiq.streamproregulatory.sbe.v6.67.venueofexecution", ftypes.STRING, nil, nil, nil, "venueOfExecution")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.venue_of_publication = ProtoField.new("Venue Of Publication", "euronext.optiq.streamproregulatory.sbe.v6.67.venueofpublication", ftypes.STRING, nil, nil, nil, "venueOfPublication")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.version = ProtoField.new("Version", "euronext.optiq.streamproregulatory.sbe.v6.67.version", ftypes.UINT16, nil, nil, nil, "Schema version")

-- Euronext Optiq StreamProRegulatory Sbe 6.67 Framing
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.market_data_packet_header = ProtoField.new("Market Data Packet Header", "euronext.optiq.streamproregulatory.sbe.v6.67.marketdatapacketheader", ftypes.STRING, nil, nil, nil, "Stream Pro Market Data Packet Header")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.message_header = ProtoField.new("Message Header", "euronext.optiq.streamproregulatory.sbe.v6.67.messageheader", ftypes.STRING, nil, nil, nil, "Optiq Sbe message header — message identifiers and length of message root")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.optiq_message = ProtoField.new("Optiq Message", "euronext.optiq.streamproregulatory.sbe.v6.67.optiqmessage", ftypes.STRING, nil, nil, nil, "Stream Pro Message")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.packet = ProtoField.new("Packet", "euronext.optiq.streamproregulatory.sbe.v6.67.packet", ftypes.STRING, nil, nil, nil, "Stream Pro Kafka Packet")

-- Euronext Optiq StreamProRegulatory 6.67 Application Messages
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.channels_configuration_message = ProtoField.new("Channels Configuration Message", "euronext.optiq.streamproregulatory.sbe.v6.67.channelsconfigurationmessage", ftypes.STRING, nil, nil, nil, "ChannelsConfigurationMessage")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.rts_1_post_trade_transparency_message = ProtoField.new("Rts 1 Post Trade Transparency Message", "euronext.optiq.streamproregulatory.sbe.v6.67.rts1posttradetransparencymessage", ftypes.STRING, nil, nil, nil, "RTS1PostTradeTransparencyMessage")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.rts_1_pre_trade_transparency_message = ProtoField.new("Rts 1 Pre Trade Transparency Message", "euronext.optiq.streamproregulatory.sbe.v6.67.rts1pretradetransparencymessage", ftypes.STRING, nil, nil, nil, "RTS1PreTradeTransparencyMessage")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.rts_2_post_trade_transparency_message = ProtoField.new("Rts 2 Post Trade Transparency Message", "euronext.optiq.streamproregulatory.sbe.v6.67.rts2posttradetransparencymessage", ftypes.STRING, nil, nil, nil, "RTS2PostTradeTransparencyMessage")

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_euronext_optiq_streamproregulatory_sbe_v6_67.experts.undecoded = ProtoExpert.new("euronext.optiq.streamproregulatory.sbe.v6.67.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_euronext_optiq_streamproregulatory_sbe_v6_67.experts.trailing_bytes = ProtoExpert.new("euronext.optiq.streamproregulatory.sbe.v6.67.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_euronext_optiq_streamproregulatory_sbe_v6_67.experts.frame_too_small = ProtoExpert.new("euronext.optiq.streamproregulatory.sbe.v6.67.frametoosmall", "Frame too small to cover itself", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Euronext Optiq StreamProRegulatory Sbe 6.67 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
euronext_optiq_streamproregulatory_sbe_v6_67.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Euronext Optiq StreamProRegulatory Sbe 6.67 Element Dissection Options
show.application_messages = true
show.headers = true
show.structs = true

-- Register Euronext Optiq StreamProRegulatory Sbe 6.67 Show Options
omi_euronext_optiq_streamproregulatory_sbe_v6_67.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_euronext_optiq_streamproregulatory_sbe_v6_67.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")

omi_euronext_optiq_streamproregulatory_sbe_v6_67.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_euronext_optiq_streamproregulatory_sbe_v6_67.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_euronext_optiq_streamproregulatory_sbe_v6_67.prefs.show_application_messages then
    show.application_messages = omi_euronext_optiq_streamproregulatory_sbe_v6_67.prefs.show_application_messages
  end
  if show.headers ~= omi_euronext_optiq_streamproregulatory_sbe_v6_67.prefs.show_headers then
    show.headers = omi_euronext_optiq_streamproregulatory_sbe_v6_67.prefs.show_headers
  end
  if show.structs ~= omi_euronext_optiq_streamproregulatory_sbe_v6_67.prefs.show_structs then
    show.structs = omi_euronext_optiq_streamproregulatory_sbe_v6_67.prefs.show_structs
  end
  if euronext_optiq_streamproregulatory_sbe_v6_67.timestamp_format ~= omi_euronext_optiq_streamproregulatory_sbe_v6_67.prefs.timestamp_format then
    euronext_optiq_streamproregulatory_sbe_v6_67.timestamp_format = omi_euronext_optiq_streamproregulatory_sbe_v6_67.prefs.timestamp_format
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


-- LZ4 decompression
local function lz4_decompress(input, decompressed_size)
  local compressed_size = input:len()

  local compressed_position = 0
  local decompressed_position = 0

  local output = ByteArray.new()
  output:set_size(decompressed_size)

  while compressed_position < compressed_size do
    -- Read token
    local token = input:get_index(compressed_position)
    compressed_position = compressed_position + 1

    -- Literal length (high nibble)
    local literal_length = bit.rshift(token, 4)
    if literal_length == 15 then
      local extra
      repeat
        if compressed_position >= compressed_size then break end
        extra = input:get_index(compressed_position)
        compressed_position = compressed_position + 1
        literal_length = literal_length + extra
      until extra ~= 255
    end

    -- Cdecompressed_positiony literals
    for i = 0, literal_length - 1 do
      if compressed_position >= compressed_size then break end
      output:set_index(decompressed_position, input:get_index(compressed_position))
      decompressed_position = decompressed_position + 1
      compressed_position = compressed_position + 1
    end

    -- Check if we reached the end of input
    if compressed_position + 1 >= compressed_size then
      break
    end

    -- Match offset (2 bytes, little-endian)
    local match_offset = input:get_index(compressed_position) + input:get_index(compressed_position + 1) * 256
    compressed_position = compressed_position + 2

    -- Match length (low nibble + 4 minimum match)
    local match_length = bit.band(token, 0x0F) + 4
    if bit.band(token, 0x0F) == 15 then
      local extra
      repeat
        if compressed_position >= compressed_size then break end
        extra = input:get_index(compressed_position)
        compressed_position = compressed_position + 1
        match_length = match_length + extra
      until extra ~= 255
    end

    -- Cdecompressed_positiony match (byte-by-byte to handle overlapping cdecompressed_positionies)
    local match_pos = decompressed_position - match_offset
    for i = 0, match_length - 1 do
      output:set_index(decompressed_position, output:get_index(match_pos))
      decompressed_position = decompressed_position + 1
      match_pos = match_pos + 1
    end
  end

  output:set_size(decompressed_position)
  return output
end
-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Euronext Optiq StreamProRegulatory Sbe 6.67 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Aggregated Number Of Orders And Quotes

euronext_optiq_streamproregulatory_sbe_v6_67.aggregated_number_of_orders_and_quotes = {}

-- Size: Aggregated Number Of Orders And Quotes
euronext_optiq_streamproregulatory_sbe_v6_67.aggregated_number_of_orders_and_quotes.size = 18

-- Display: Aggregated Number Of Orders And Quotes
euronext_optiq_streamproregulatory_sbe_v6_67.aggregated_number_of_orders_and_quotes.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Aggregated Number Of Orders And Quotes: No Value"
  end

  return "Aggregated Number Of Orders And Quotes: "..value
end

-- Dissect: Aggregated Number Of Orders And Quotes
euronext_optiq_streamproregulatory_sbe_v6_67.aggregated_number_of_orders_and_quotes.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.aggregated_number_of_orders_and_quotes.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_streamproregulatory_sbe_v6_67.aggregated_number_of_orders_and_quotes.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Aggregated Number Of Orders And Quotes: No Value"
  end

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.aggregated_number_of_orders_and_quotes, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Length: Length of the root of the message contained before repeating groups or
-- variable-length fields

euronext_optiq_streamproregulatory_sbe_v6_67.block_length = {}

-- Size: Block Length
euronext_optiq_streamproregulatory_sbe_v6_67.block_length.size = 2

-- Parse: Block Length
euronext_optiq_streamproregulatory_sbe_v6_67.block_length.parse = TvbRange.le_uint

-- Display: Block Length
euronext_optiq_streamproregulatory_sbe_v6_67.block_length.display = function(value)
  return "Block Length: "..value
end

-- Dissect: Block Length
euronext_optiq_streamproregulatory_sbe_v6_67.block_length.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.block_length.size
  local range = buffer(offset, length)
  local value = euronext_optiq_streamproregulatory_sbe_v6_67.block_length.parse(range)
  local display = euronext_optiq_streamproregulatory_sbe_v6_67.block_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.block_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Channel Id: Identifies the channel

euronext_optiq_streamproregulatory_sbe_v6_67.channel_id = {}

-- Size: Channel Id
euronext_optiq_streamproregulatory_sbe_v6_67.channel_id.size = 2

-- Parse: Channel Id
euronext_optiq_streamproregulatory_sbe_v6_67.channel_id.parse = TvbRange.le_uint

-- Display: Channel Id
euronext_optiq_streamproregulatory_sbe_v6_67.channel_id.display = function(value)
  return "Channel Id: "..value
end

-- Dissect: Channel Id
euronext_optiq_streamproregulatory_sbe_v6_67.channel_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.channel_id.size
  local range = buffer(offset, length)
  local value = euronext_optiq_streamproregulatory_sbe_v6_67.channel_id.parse(range)
  local display = euronext_optiq_streamproregulatory_sbe_v6_67.channel_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.channel_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Channel Type

euronext_optiq_streamproregulatory_sbe_v6_67.channel_type = {}

-- Size: Channel Type
euronext_optiq_streamproregulatory_sbe_v6_67.channel_type.size = 1

-- Parse: Channel Type
euronext_optiq_streamproregulatory_sbe_v6_67.channel_type.parse = TvbRange.uint

-- Display: Channel Type
euronext_optiq_streamproregulatory_sbe_v6_67.channel_type.display = function(value)
  if value == 1 then
    return "Channel Type: Full Order Book Order Updatemessage (1)"
  end
  if value == 2 then
    return "Channel Type: Full Order Book Market Updatemessage (2)"
  end
  if value == 3 then
    return "Channel Type: Indicesandreferentialchannel (3)"
  end
  if value == 4 then
    return "Channel Type: Tradesandreferentialchannel (4)"
  end
  if value == 5 then
    return "Channel Type: Best Bidand Best Offerchannel (5)"
  end
  if value == 6 then
    return "Channel Type: Apasi Quoteschannel (6)"
  end
  if value == 7 then
    return "Channel Type: Apa Trade Publicationchannel (7)"
  end
  if value == 8 then
    return "Channel Type: Synapse Tradeschannel (8)"
  end
  if value == 9 then
    return "Channel Type: Blockchannel (9)"
  end
  if value == 255 then
    return "Channel Type: No Value"
  end

  return "Channel Type: Unknown("..value..")"
end

-- Dissect: Channel Type
euronext_optiq_streamproregulatory_sbe_v6_67.channel_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.channel_type.size
  local range = buffer(offset, length)
  local value = euronext_optiq_streamproregulatory_sbe_v6_67.channel_type.parse(range)
  local display = euronext_optiq_streamproregulatory_sbe_v6_67.channel_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.channel_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Data Set Family

euronext_optiq_streamproregulatory_sbe_v6_67.data_set_family = {}

-- Size: Data Set Family
euronext_optiq_streamproregulatory_sbe_v6_67.data_set_family.size = 255

-- Display: Data Set Family
euronext_optiq_streamproregulatory_sbe_v6_67.data_set_family.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Data Set Family: No Value"
  end

  return "Data Set Family: "..value
end

-- Dissect: Data Set Family
euronext_optiq_streamproregulatory_sbe_v6_67.data_set_family.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.data_set_family.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_streamproregulatory_sbe_v6_67.data_set_family.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.data_set_family, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Emitter Type

euronext_optiq_streamproregulatory_sbe_v6_67.emitter_type = {}

-- Size: Emitter Type
euronext_optiq_streamproregulatory_sbe_v6_67.emitter_type.size = 1

-- Parse: Emitter Type
euronext_optiq_streamproregulatory_sbe_v6_67.emitter_type.parse = TvbRange.uint

-- Display: Emitter Type
euronext_optiq_streamproregulatory_sbe_v6_67.emitter_type.display = function(value)
  if value == 1 then
    return "Emitter Type: Real Time (1)"
  end
  if value == 2 then
    return "Emitter Type: Snapshot (2)"
  end
  if value == 255 then
    return "Emitter Type: No Value"
  end

  return "Emitter Type: Unknown("..value..")"
end

-- Dissect: Emitter Type
euronext_optiq_streamproregulatory_sbe_v6_67.emitter_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.emitter_type.size
  local range = buffer(offset, length)
  local value = euronext_optiq_streamproregulatory_sbe_v6_67.emitter_type.parse(range)
  local display = euronext_optiq_streamproregulatory_sbe_v6_67.emitter_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.emitter_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Environment

euronext_optiq_streamproregulatory_sbe_v6_67.environment = {}

-- Size: Environment
euronext_optiq_streamproregulatory_sbe_v6_67.environment.size = 1

-- Parse: Environment
euronext_optiq_streamproregulatory_sbe_v6_67.environment.parse = TvbRange.uint

-- Display: Environment
euronext_optiq_streamproregulatory_sbe_v6_67.environment.display = function(value)
  if value == 1 then
    return "Environment: Prod (1)"
  end
  if value == 2 then
    return "Environment: Veua (2)"
  end
  if value == 3 then
    return "Environment: Peua (3)"
  end
  if value == 4 then
    return "Environment: Qaint (4)"
  end
  if value == 255 then
    return "Environment: No Value"
  end

  return "Environment: Unknown("..value..")"
end

-- Dissect: Environment
euronext_optiq_streamproregulatory_sbe_v6_67.environment.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.environment.size
  local range = buffer(offset, length)
  local value = euronext_optiq_streamproregulatory_sbe_v6_67.environment.parse(range)
  local display = euronext_optiq_streamproregulatory_sbe_v6_67.environment.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.environment, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Flags

euronext_optiq_streamproregulatory_sbe_v6_67.flags = {}

-- Size: Flags
euronext_optiq_streamproregulatory_sbe_v6_67.flags.size = 100

-- Display: Flags
euronext_optiq_streamproregulatory_sbe_v6_67.flags.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Flags: No Value"
  end

  return "Flags: "..value
end

-- Dissect: Flags
euronext_optiq_streamproregulatory_sbe_v6_67.flags.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.flags.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_streamproregulatory_sbe_v6_67.flags.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Flags: No Value"
  end

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.flags, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Frame: Total bytes of packet including this header

euronext_optiq_streamproregulatory_sbe_v6_67.frame = {}

-- Size: Frame
euronext_optiq_streamproregulatory_sbe_v6_67.frame.size = 2

-- Parse: Frame
euronext_optiq_streamproregulatory_sbe_v6_67.frame.parse = TvbRange.le_uint

-- Display: Frame
euronext_optiq_streamproregulatory_sbe_v6_67.frame.display = function(value)
  return "Frame: "..value
end

-- Dissect: Frame
euronext_optiq_streamproregulatory_sbe_v6_67.frame.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.frame.size
  local range = buffer(offset, length)
  local value = euronext_optiq_streamproregulatory_sbe_v6_67.frame.parse(range)
  local display = euronext_optiq_streamproregulatory_sbe_v6_67.frame.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.frame, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Identification Code

euronext_optiq_streamproregulatory_sbe_v6_67.instrument_identification_code = {}

-- Size: Instrument Identification Code
euronext_optiq_streamproregulatory_sbe_v6_67.instrument_identification_code.size = 12

-- Display: Instrument Identification Code
euronext_optiq_streamproregulatory_sbe_v6_67.instrument_identification_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Instrument Identification Code: No Value"
  end

  return "Instrument Identification Code: "..value
end

-- Dissect: Instrument Identification Code
euronext_optiq_streamproregulatory_sbe_v6_67.instrument_identification_code.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.instrument_identification_code.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_streamproregulatory_sbe_v6_67.instrument_identification_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Instrument Identification Code: No Value"
  end

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.instrument_identification_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Kafka Topic Content Label

euronext_optiq_streamproregulatory_sbe_v6_67.kafka_topic_content_label = {}

-- Size: Kafka Topic Content Label
euronext_optiq_streamproregulatory_sbe_v6_67.kafka_topic_content_label.size = 255

-- Display: Kafka Topic Content Label
euronext_optiq_streamproregulatory_sbe_v6_67.kafka_topic_content_label.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Kafka Topic Content Label: No Value"
  end

  return "Kafka Topic Content Label: "..value
end

-- Dissect: Kafka Topic Content Label
euronext_optiq_streamproregulatory_sbe_v6_67.kafka_topic_content_label.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.kafka_topic_content_label.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_streamproregulatory_sbe_v6_67.kafka_topic_content_label.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.kafka_topic_content_label, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Kafka Topic Name

euronext_optiq_streamproregulatory_sbe_v6_67.kafka_topic_name = {}

-- Size: Kafka Topic Name
euronext_optiq_streamproregulatory_sbe_v6_67.kafka_topic_name.size = 20

-- Display: Kafka Topic Name
euronext_optiq_streamproregulatory_sbe_v6_67.kafka_topic_name.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Kafka Topic Name: No Value"
  end

  return "Kafka Topic Name: "..value
end

-- Dissect: Kafka Topic Name
euronext_optiq_streamproregulatory_sbe_v6_67.kafka_topic_name.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.kafka_topic_name.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_streamproregulatory_sbe_v6_67.kafka_topic_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.kafka_topic_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Maker

euronext_optiq_streamproregulatory_sbe_v6_67.market_maker = {}

-- Size: Market Maker
euronext_optiq_streamproregulatory_sbe_v6_67.market_maker.size = 20

-- Display: Market Maker
euronext_optiq_streamproregulatory_sbe_v6_67.market_maker.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Market Maker: No Value"
  end

  return "Market Maker: "..value
end

-- Dissect: Market Maker
euronext_optiq_streamproregulatory_sbe_v6_67.market_maker.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.market_maker.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_streamproregulatory_sbe_v6_67.market_maker.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Market Maker: No Value"
  end

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.market_maker, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Name

euronext_optiq_streamproregulatory_sbe_v6_67.message_name = {}

-- Size: Message Name
euronext_optiq_streamproregulatory_sbe_v6_67.message_name.size = 255

-- Display: Message Name
euronext_optiq_streamproregulatory_sbe_v6_67.message_name.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Message Name: No Value"
  end

  return "Message Name: "..value
end

-- Dissect: Message Name
euronext_optiq_streamproregulatory_sbe_v6_67.message_name.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.message_name.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_streamproregulatory_sbe_v6_67.message_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.message_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Missing Price

euronext_optiq_streamproregulatory_sbe_v6_67.missing_price = {}

-- Size: Missing Price
euronext_optiq_streamproregulatory_sbe_v6_67.missing_price.size = 4

-- Display: Missing Price
euronext_optiq_streamproregulatory_sbe_v6_67.missing_price.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Missing Price: No Value"
  end

  return "Missing Price: "..value
end

-- Dissect: Missing Price
euronext_optiq_streamproregulatory_sbe_v6_67.missing_price.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.missing_price.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_streamproregulatory_sbe_v6_67.missing_price.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Missing Price: No Value"
  end

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.missing_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Notation Of The Quantity In Measurement Unit

euronext_optiq_streamproregulatory_sbe_v6_67.notation_of_the_quantity_in_measurement_unit = {}

-- Size: Notation Of The Quantity In Measurement Unit
euronext_optiq_streamproregulatory_sbe_v6_67.notation_of_the_quantity_in_measurement_unit.size = 4

-- Display: Notation Of The Quantity In Measurement Unit
euronext_optiq_streamproregulatory_sbe_v6_67.notation_of_the_quantity_in_measurement_unit.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Notation Of The Quantity In Measurement Unit: No Value"
  end

  return "Notation Of The Quantity In Measurement Unit: "..value
end

-- Dissect: Notation Of The Quantity In Measurement Unit
euronext_optiq_streamproregulatory_sbe_v6_67.notation_of_the_quantity_in_measurement_unit.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.notation_of_the_quantity_in_measurement_unit.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_streamproregulatory_sbe_v6_67.notation_of_the_quantity_in_measurement_unit.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Notation Of The Quantity In Measurement Unit: No Value"
  end

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.notation_of_the_quantity_in_measurement_unit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Notional Amount

euronext_optiq_streamproregulatory_sbe_v6_67.notional_amount = {}

-- Size: Notional Amount
euronext_optiq_streamproregulatory_sbe_v6_67.notional_amount.size = 20

-- Display: Notional Amount
euronext_optiq_streamproregulatory_sbe_v6_67.notional_amount.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Notional Amount: No Value"
  end

  return "Notional Amount: "..value
end

-- Dissect: Notional Amount
euronext_optiq_streamproregulatory_sbe_v6_67.notional_amount.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.notional_amount.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_streamproregulatory_sbe_v6_67.notional_amount.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Notional Amount: No Value"
  end

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.notional_amount, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Notional Currency

euronext_optiq_streamproregulatory_sbe_v6_67.notional_currency = {}

-- Size: Notional Currency
euronext_optiq_streamproregulatory_sbe_v6_67.notional_currency.size = 3

-- Display: Notional Currency
euronext_optiq_streamproregulatory_sbe_v6_67.notional_currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Notional Currency: No Value"
  end

  return "Notional Currency: "..value
end

-- Dissect: Notional Currency
euronext_optiq_streamproregulatory_sbe_v6_67.notional_currency.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.notional_currency.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_streamproregulatory_sbe_v6_67.notional_currency.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Notional Currency: No Value"
  end

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.notional_currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Transactions

euronext_optiq_streamproregulatory_sbe_v6_67.number_of_transactions = {}

-- Size: Number Of Transactions
euronext_optiq_streamproregulatory_sbe_v6_67.number_of_transactions.size = 20

-- Display: Number Of Transactions
euronext_optiq_streamproregulatory_sbe_v6_67.number_of_transactions.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Number Of Transactions: No Value"
  end

  return "Number Of Transactions: "..value
end

-- Dissect: Number Of Transactions
euronext_optiq_streamproregulatory_sbe_v6_67.number_of_transactions.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.number_of_transactions.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_streamproregulatory_sbe_v6_67.number_of_transactions.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Number Of Transactions: No Value"
  end

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.number_of_transactions, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Optiq Segment

euronext_optiq_streamproregulatory_sbe_v6_67.optiq_segment = {}

-- Size: Optiq Segment
euronext_optiq_streamproregulatory_sbe_v6_67.optiq_segment.size = 1

-- Parse: Optiq Segment
euronext_optiq_streamproregulatory_sbe_v6_67.optiq_segment.parse = TvbRange.uint

-- Display: Optiq Segment
euronext_optiq_streamproregulatory_sbe_v6_67.optiq_segment.display = function(value)
  if value == 1 then
    return "Optiq Segment: Equities (1)"
  end
  if value == 2 then
    return "Optiq Segment: Funds (2)"
  end
  if value == 3 then
    return "Optiq Segment: Fixed Income (3)"
  end
  if value == 4 then
    return "Optiq Segment: Warrantsand Certificates (4)"
  end
  if value == 5 then
    return "Optiq Segment: Boursede Luxembourg (5)"
  end
  if value == 6 then
    return "Optiq Segment: Options (6)"
  end
  if value == 7 then
    return "Optiq Segment: Futures (7)"
  end
  if value == 8 then
    return "Optiq Segment: Commodities (8)"
  end
  if value == 9 then
    return "Optiq Segment: Indices (9)"
  end
  if value == 10 then
    return "Optiq Segment: Trade Reportingand Publication (10)"
  end
  if value == 14 then
    return "Optiq Segment: Block (14)"
  end
  if value == 11 then
    return "Optiq Segment: Index Derivatives (11)"
  end
  if value == 12 then
    return "Optiq Segment: Equity Derivatives (12)"
  end
  if value == 13 then
    return "Optiq Segment: Financial Derivatives (13)"
  end
  if value == 15 then
    return "Optiq Segment: Forex (15)"
  end
  if value == 16 then
    return "Optiq Segment: Ibf (16)"
  end
  if value == 25 then
    return "Optiq Segment: Scottish Stock Exchange (25)"
  end
  if value == 98 then
    return "Optiq Segment: Cross Segment Derivatives (98)"
  end
  if value == 99 then
    return "Optiq Segment: Cross Segment Cash (99)"
  end
  if value == 255 then
    return "Optiq Segment: No Value"
  end

  return "Optiq Segment: Unknown("..value..")"
end

-- Dissect: Optiq Segment
euronext_optiq_streamproregulatory_sbe_v6_67.optiq_segment.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.optiq_segment.size
  local range = buffer(offset, length)
  local value = euronext_optiq_streamproregulatory_sbe_v6_67.optiq_segment.parse(range)
  local display = euronext_optiq_streamproregulatory_sbe_v6_67.optiq_segment.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.optiq_segment, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Sequence Number: Each channel has its own PSN sequence

euronext_optiq_streamproregulatory_sbe_v6_67.packet_sequence_number = {}

-- Size: Packet Sequence Number
euronext_optiq_streamproregulatory_sbe_v6_67.packet_sequence_number.size = 4

-- Parse: Packet Sequence Number
euronext_optiq_streamproregulatory_sbe_v6_67.packet_sequence_number.parse = TvbRange.le_uint

-- Display: Packet Sequence Number
euronext_optiq_streamproregulatory_sbe_v6_67.packet_sequence_number.display = function(value)
  return "Packet Sequence Number: "..value
end

-- Dissect: Packet Sequence Number
euronext_optiq_streamproregulatory_sbe_v6_67.packet_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.packet_sequence_number.size
  local range = buffer(offset, length)
  local value = euronext_optiq_streamproregulatory_sbe_v6_67.packet_sequence_number.parse(range)
  local display = euronext_optiq_streamproregulatory_sbe_v6_67.packet_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.packet_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Time: Time when the packet is pushed to the clients

euronext_optiq_streamproregulatory_sbe_v6_67.packet_time = {}

-- Size: Packet Time
euronext_optiq_streamproregulatory_sbe_v6_67.packet_time.size = 8

-- Parse: Packet Time
euronext_optiq_streamproregulatory_sbe_v6_67.packet_time.parse = TvbRange.le_uint64

-- Dissect: Packet Time
euronext_optiq_streamproregulatory_sbe_v6_67.packet_time.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.packet_time.size
  local range = buffer(offset, length)
  local value = euronext_optiq_streamproregulatory_sbe_v6_67.packet_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.packet_time
  if euronext_optiq_streamproregulatory_sbe_v6_67.timestamp_format == 3 then field = omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.packet_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Partition Number

euronext_optiq_streamproregulatory_sbe_v6_67.partition_number = {}

-- Size: Partition Number
euronext_optiq_streamproregulatory_sbe_v6_67.partition_number.size = 1

-- Parse: Partition Number
euronext_optiq_streamproregulatory_sbe_v6_67.partition_number.parse = TvbRange.uint

-- Display: Partition Number
euronext_optiq_streamproregulatory_sbe_v6_67.partition_number.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Partition Number: No Value"
  end

  return "Partition Number: "..value
end

-- Dissect: Partition Number
euronext_optiq_streamproregulatory_sbe_v6_67.partition_number.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.partition_number.size
  local range = buffer(offset, length)
  local value = euronext_optiq_streamproregulatory_sbe_v6_67.partition_number.parse(range)
  local display = euronext_optiq_streamproregulatory_sbe_v6_67.partition_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.partition_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price

euronext_optiq_streamproregulatory_sbe_v6_67.price = {}

-- Size: Price
euronext_optiq_streamproregulatory_sbe_v6_67.price.size = 20

-- Display: Price
euronext_optiq_streamproregulatory_sbe_v6_67.price.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Price: No Value"
  end

  return "Price: "..value
end

-- Dissect: Price
euronext_optiq_streamproregulatory_sbe_v6_67.price.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.price.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_streamproregulatory_sbe_v6_67.price.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Price: No Value"
  end

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Currency

euronext_optiq_streamproregulatory_sbe_v6_67.price_currency = {}

-- Size: Price Currency
euronext_optiq_streamproregulatory_sbe_v6_67.price_currency.size = 3

-- Display: Price Currency
euronext_optiq_streamproregulatory_sbe_v6_67.price_currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Price Currency: No Value"
  end

  return "Price Currency: "..value
end

-- Dissect: Price Currency
euronext_optiq_streamproregulatory_sbe_v6_67.price_currency.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.price_currency.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_streamproregulatory_sbe_v6_67.price_currency.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Price Currency: No Value"
  end

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.price_currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Notation

euronext_optiq_streamproregulatory_sbe_v6_67.price_notation = {}

-- Size: Price Notation
euronext_optiq_streamproregulatory_sbe_v6_67.price_notation.size = 4

-- Display: Price Notation
euronext_optiq_streamproregulatory_sbe_v6_67.price_notation.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Price Notation: No Value"
  end

  return "Price Notation: "..value
end

-- Dissect: Price Notation
euronext_optiq_streamproregulatory_sbe_v6_67.price_notation.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.price_notation.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_streamproregulatory_sbe_v6_67.price_notation.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Price Notation: No Value"
  end

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.price_notation, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Publication Date And Time

euronext_optiq_streamproregulatory_sbe_v6_67.publication_date_and_time = {}

-- Size: Publication Date And Time
euronext_optiq_streamproregulatory_sbe_v6_67.publication_date_and_time.size = 28

-- Display: Publication Date And Time
euronext_optiq_streamproregulatory_sbe_v6_67.publication_date_and_time.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Publication Date And Time: No Value"
  end

  return "Publication Date And Time: "..value
end

-- Dissect: Publication Date And Time
euronext_optiq_streamproregulatory_sbe_v6_67.publication_date_and_time.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.publication_date_and_time.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_streamproregulatory_sbe_v6_67.publication_date_and_time.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Publication Date And Time: No Value"
  end

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.publication_date_and_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity

euronext_optiq_streamproregulatory_sbe_v6_67.quantity = {}

-- Size: Quantity
euronext_optiq_streamproregulatory_sbe_v6_67.quantity.size = 20

-- Display: Quantity
euronext_optiq_streamproregulatory_sbe_v6_67.quantity.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Quantity: No Value"
  end

  return "Quantity: "..value
end

-- Dissect: Quantity
euronext_optiq_streamproregulatory_sbe_v6_67.quantity.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.quantity.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_streamproregulatory_sbe_v6_67.quantity.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Quantity: No Value"
  end

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity Currency

euronext_optiq_streamproregulatory_sbe_v6_67.quantity_currency = {}

-- Size: Quantity Currency
euronext_optiq_streamproregulatory_sbe_v6_67.quantity_currency.size = 3

-- Display: Quantity Currency
euronext_optiq_streamproregulatory_sbe_v6_67.quantity_currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Quantity Currency: No Value"
  end

  return "Quantity Currency: "..value
end

-- Dissect: Quantity Currency
euronext_optiq_streamproregulatory_sbe_v6_67.quantity_currency.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.quantity_currency.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_streamproregulatory_sbe_v6_67.quantity_currency.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Quantity Currency: No Value"
  end

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.quantity_currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity In Measurement Unit

euronext_optiq_streamproregulatory_sbe_v6_67.quantity_in_measurement_unit = {}

-- Size: Quantity In Measurement Unit
euronext_optiq_streamproregulatory_sbe_v6_67.quantity_in_measurement_unit.size = 20

-- Display: Quantity In Measurement Unit
euronext_optiq_streamproregulatory_sbe_v6_67.quantity_in_measurement_unit.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Quantity In Measurement Unit: No Value"
  end

  return "Quantity In Measurement Unit: "..value
end

-- Dissect: Quantity In Measurement Unit
euronext_optiq_streamproregulatory_sbe_v6_67.quantity_in_measurement_unit.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.quantity_in_measurement_unit.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_streamproregulatory_sbe_v6_67.quantity_in_measurement_unit.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Quantity In Measurement Unit: No Value"
  end

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.quantity_in_measurement_unit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Schema Id: Identifier of the schema publishing the message

euronext_optiq_streamproregulatory_sbe_v6_67.schema_id = {}

-- Size: Schema Id
euronext_optiq_streamproregulatory_sbe_v6_67.schema_id.size = 2

-- Parse: Schema Id
euronext_optiq_streamproregulatory_sbe_v6_67.schema_id.parse = TvbRange.le_uint

-- Display: Schema Id
euronext_optiq_streamproregulatory_sbe_v6_67.schema_id.display = function(value)
  if value == 0 then
    return "Schema Id: Com Euronext Optiq Dd (0)"
  end

  return "Schema Id: Unknown("..value..")"
end

-- Dissect: Schema Id
euronext_optiq_streamproregulatory_sbe_v6_67.schema_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.schema_id.size
  local range = buffer(offset, length)
  local value = euronext_optiq_streamproregulatory_sbe_v6_67.schema_id.parse(range)
  local display = euronext_optiq_streamproregulatory_sbe_v6_67.schema_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.schema_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Trading Day

euronext_optiq_streamproregulatory_sbe_v6_67.session_trading_day = {}

-- Size: Session Trading Day
euronext_optiq_streamproregulatory_sbe_v6_67.session_trading_day.size = 2

-- Parse: Session Trading Day
euronext_optiq_streamproregulatory_sbe_v6_67.session_trading_day.parse = TvbRange.le_uint

-- Display: Session Trading Day
euronext_optiq_streamproregulatory_sbe_v6_67.session_trading_day.display = function(value)
  return string.format("Session Trading Day: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Session Trading Day
euronext_optiq_streamproregulatory_sbe_v6_67.session_trading_day.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.session_trading_day.size
  local range = buffer(offset, length)
  local value = euronext_optiq_streamproregulatory_sbe_v6_67.session_trading_day.parse(range)
  local display = euronext_optiq_streamproregulatory_sbe_v6_67.session_trading_day.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.session_trading_day, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side

euronext_optiq_streamproregulatory_sbe_v6_67.side = {}

-- Size: Side
euronext_optiq_streamproregulatory_sbe_v6_67.side.size = 4

-- Display: Side
euronext_optiq_streamproregulatory_sbe_v6_67.side.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Side: No Value"
  end

  return "Side: "..value
end

-- Dissect: Side
euronext_optiq_streamproregulatory_sbe_v6_67.side.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.side.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_streamproregulatory_sbe_v6_67.side.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Side: No Value"
  end

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Subsegment

euronext_optiq_streamproregulatory_sbe_v6_67.subsegment = {}

-- Size: Subsegment
euronext_optiq_streamproregulatory_sbe_v6_67.subsegment.size = 1

-- Parse: Subsegment
euronext_optiq_streamproregulatory_sbe_v6_67.subsegment.parse = TvbRange.uint

-- Display: Subsegment
euronext_optiq_streamproregulatory_sbe_v6_67.subsegment.display = function(value)
  if value == 1 then
    return "Subsegment: Funds (1)"
  end
  if value == 2 then
    return "Subsegment: Fixed Income (2)"
  end
  if value == 3 then
    return "Subsegment: Bourse De Luxembourg (3)"
  end
  if value == 4 then
    return "Subsegment: Warrantsand Certificates (4)"
  end
  if value == 5 then
    return "Subsegment: Equities France (5)"
  end
  if value == 6 then
    return "Subsegment: Equities Netherlands (6)"
  end
  if value == 7 then
    return "Subsegment: Equities Belgium (7)"
  end
  if value == 8 then
    return "Subsegment: Equities Portugal (8)"
  end
  if value == 9 then
    return "Subsegment: Equities Dublin (9)"
  end
  if value == 10 then
    return "Subsegment: Equities Norway (10)"
  end
  if value == 11 then
    return "Subsegment: Bestof Book (11)"
  end
  if value == 12 then
    return "Subsegment: Fixed Income Nordic Abm (12)"
  end
  if value == 13 then
    return "Subsegment: Euronext Indices (13)"
  end
  if value == 14 then
    return "Subsegment: Euronexti Na Vs (14)"
  end
  if value == 15 then
    return "Subsegment: Euronext Dublin Indices (15)"
  end
  if value == 16 then
    return "Subsegment: Commodity Derivatives (16)"
  end
  if value == 17 then
    return "Subsegment: Currency Derivatives (17)"
  end
  if value == 18 then
    return "Subsegment: Equities Italy (18)"
  end
  if value == 19 then
    return "Subsegment: Equities Tah (19)"
  end
  if value == 20 then
    return "Subsegment: Equity Derivatives France (20)"
  end
  if value == 21 then
    return "Subsegment: Equity Derivatives Netherlands (21)"
  end
  if value == 22 then
    return "Subsegment: Equity Derivatives Other (22)"
  end
  if value == 23 then
    return "Subsegment: Index Options France (23)"
  end
  if value == 24 then
    return "Subsegment: Index Options Netherlands (24)"
  end
  if value == 25 then
    return "Subsegment: Index Derivatives Other (25)"
  end
  if value == 26 then
    return "Subsegment: Index Futures France (26)"
  end
  if value == 27 then
    return "Subsegment: Index Futures Netherlands (27)"
  end
  if value == 28 then
    return "Subsegment: Index Futures Italy (28)"
  end
  if value == 29 then
    return "Subsegment: Apasi Quotes (29)"
  end
  if value == 30 then
    return "Subsegment: Apa Trade Publication (30)"
  end
  if value == 31 then
    return "Subsegment: Best Of Book Funds (31)"
  end
  if value == 32 then
    return "Subsegment: Etf Access (32)"
  end
  if value == 33 then
    return "Subsegment: Block (33)"
  end
  if value == 34 then
    return "Subsegment: Forex (34)"
  end
  if value == 35 then
    return "Subsegment: Irish Bondsand Funds (35)"
  end
  if value == 36 then
    return "Subsegment: Equity Derivatives Italy (36)"
  end
  if value == 37 then
    return "Subsegment: Index Options Italy (37)"
  end
  if value == 38 then
    return "Subsegment: Commodity Energies (38)"
  end
  if value == 39 then
    return "Subsegment: Funds Etf Italy (39)"
  end
  if value == 40 then
    return "Subsegment: Fixed Income Italy (40)"
  end
  if value == 41 then
    return "Subsegment: Warrants Italy (41)"
  end
  if value == 42 then
    return "Subsegment: Fixed Income Etlx (42)"
  end
  if value == 43 then
    return "Subsegment: Warrants Etlx (43)"
  end
  if value == 44 then
    return "Subsegment: Equities Etlx (44)"
  end
  if value == 45 then
    return "Subsegment: Equities Gem (45)"
  end
  if value == 46 then
    return "Subsegment: Equities Ipo France (46)"
  end
  if value == 150 then
    return "Subsegment: Equities Sse (150)"
  end
  if value == 255 then
    return "Subsegment: No Value"
  end

  return "Subsegment: Unknown("..value..")"
end

-- Dissect: Subsegment
euronext_optiq_streamproregulatory_sbe_v6_67.subsegment.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.subsegment.size
  local range = buffer(offset, length)
  local value = euronext_optiq_streamproregulatory_sbe_v6_67.subsegment.parse(range)
  local display = euronext_optiq_streamproregulatory_sbe_v6_67.subsegment.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.subsegment, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Template Id: Template ID used to encode the message

euronext_optiq_streamproregulatory_sbe_v6_67.template_id = {}

-- Size: Template Id
euronext_optiq_streamproregulatory_sbe_v6_67.template_id.size = 2

-- Parse: Template Id
euronext_optiq_streamproregulatory_sbe_v6_67.template_id.parse = TvbRange.le_uint

-- Display: Template Id
euronext_optiq_streamproregulatory_sbe_v6_67.template_id.labels = {
  [1103] = "Template Id: Health Status Message (1103)",
  [802] = "Template Id: Rts 1 Pre Trade Transparency Message (802)",
  [803] = "Template Id: Rts 1 Post Trade Transparency Message (803)",
  [804] = "Template Id: Rts 2 Post Trade Transparency Message (804)",
  [805] = "Template Id: Channels Configuration Message (805)",
}

euronext_optiq_streamproregulatory_sbe_v6_67.template_id.display = function(value)
  return euronext_optiq_streamproregulatory_sbe_v6_67.template_id.labels[value] or "Template Id: Unknown("..value..")"
end

-- Dissect: Template Id
euronext_optiq_streamproregulatory_sbe_v6_67.template_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.template_id.size
  local range = buffer(offset, length)
  local value = euronext_optiq_streamproregulatory_sbe_v6_67.template_id.parse(range)
  local display = euronext_optiq_streamproregulatory_sbe_v6_67.template_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.template_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Third Country Trading Venue Execution

euronext_optiq_streamproregulatory_sbe_v6_67.third_country_trading_venue_execution = {}

-- Size: Third Country Trading Venue Execution
euronext_optiq_streamproregulatory_sbe_v6_67.third_country_trading_venue_execution.size = 4

-- Display: Third Country Trading Venue Execution
euronext_optiq_streamproregulatory_sbe_v6_67.third_country_trading_venue_execution.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Third Country Trading Venue Execution: No Value"
  end

  return "Third Country Trading Venue Execution: "..value
end

-- Dissect: Third Country Trading Venue Execution
euronext_optiq_streamproregulatory_sbe_v6_67.third_country_trading_venue_execution.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.third_country_trading_venue_execution.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_streamproregulatory_sbe_v6_67.third_country_trading_venue_execution.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Third Country Trading Venue Execution: No Value"
  end

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.third_country_trading_venue_execution, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Date And Time

euronext_optiq_streamproregulatory_sbe_v6_67.trading_date_and_time = {}

-- Size: Trading Date And Time
euronext_optiq_streamproregulatory_sbe_v6_67.trading_date_and_time.size = 28

-- Display: Trading Date And Time
euronext_optiq_streamproregulatory_sbe_v6_67.trading_date_and_time.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Trading Date And Time: No Value"
  end

  return "Trading Date And Time: "..value
end

-- Dissect: Trading Date And Time
euronext_optiq_streamproregulatory_sbe_v6_67.trading_date_and_time.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.trading_date_and_time.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_streamproregulatory_sbe_v6_67.trading_date_and_time.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Trading Date And Time: No Value"
  end

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.trading_date_and_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Phase

euronext_optiq_streamproregulatory_sbe_v6_67.trading_phase = {}

-- Size: Trading Phase
euronext_optiq_streamproregulatory_sbe_v6_67.trading_phase.size = 4

-- Display: Trading Phase
euronext_optiq_streamproregulatory_sbe_v6_67.trading_phase.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Trading Phase: No Value"
  end

  return "Trading Phase: "..value
end

-- Dissect: Trading Phase
euronext_optiq_streamproregulatory_sbe_v6_67.trading_phase.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.trading_phase.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_streamproregulatory_sbe_v6_67.trading_phase.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Trading Phase: No Value"
  end

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.trading_phase, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading System

euronext_optiq_streamproregulatory_sbe_v6_67.trading_system = {}

-- Size: Trading System
euronext_optiq_streamproregulatory_sbe_v6_67.trading_system.size = 4

-- Display: Trading System
euronext_optiq_streamproregulatory_sbe_v6_67.trading_system.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Trading System: No Value"
  end

  return "Trading System: "..value
end

-- Dissect: Trading System
euronext_optiq_streamproregulatory_sbe_v6_67.trading_system.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.trading_system.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_streamproregulatory_sbe_v6_67.trading_system.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Trading System: No Value"
  end

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.trading_system, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading System Type

euronext_optiq_streamproregulatory_sbe_v6_67.trading_system_type = {}

-- Size: Trading System Type
euronext_optiq_streamproregulatory_sbe_v6_67.trading_system_type.size = 4

-- Display: Trading System Type
euronext_optiq_streamproregulatory_sbe_v6_67.trading_system_type.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Trading System Type: No Value"
  end

  return "Trading System Type: "..value
end

-- Dissect: Trading System Type
euronext_optiq_streamproregulatory_sbe_v6_67.trading_system_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.trading_system_type.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_streamproregulatory_sbe_v6_67.trading_system_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Trading System Type: No Value"
  end

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.trading_system_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transaction Identification Code

euronext_optiq_streamproregulatory_sbe_v6_67.transaction_identification_code = {}

-- Size: Transaction Identification Code
euronext_optiq_streamproregulatory_sbe_v6_67.transaction_identification_code.size = 52

-- Display: Transaction Identification Code
euronext_optiq_streamproregulatory_sbe_v6_67.transaction_identification_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Transaction Identification Code: No Value"
  end

  return "Transaction Identification Code: "..value
end

-- Dissect: Transaction Identification Code
euronext_optiq_streamproregulatory_sbe_v6_67.transaction_identification_code.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.transaction_identification_code.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_streamproregulatory_sbe_v6_67.transaction_identification_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Transaction Identification Code: No Value"
  end

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.transaction_identification_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transaction To Be Cleared

euronext_optiq_streamproregulatory_sbe_v6_67.transaction_to_be_cleared = {}

-- Size: Transaction To Be Cleared
euronext_optiq_streamproregulatory_sbe_v6_67.transaction_to_be_cleared.size = 5

-- Display: Transaction To Be Cleared
euronext_optiq_streamproregulatory_sbe_v6_67.transaction_to_be_cleared.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Transaction To Be Cleared: No Value"
  end

  return "Transaction To Be Cleared: "..value
end

-- Dissect: Transaction To Be Cleared
euronext_optiq_streamproregulatory_sbe_v6_67.transaction_to_be_cleared.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.transaction_to_be_cleared.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_streamproregulatory_sbe_v6_67.transaction_to_be_cleared.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Transaction To Be Cleared: No Value"
  end

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.transaction_to_be_cleared, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Update Date And Time

euronext_optiq_streamproregulatory_sbe_v6_67.update_date_and_time = {}

-- Size: Update Date And Time
euronext_optiq_streamproregulatory_sbe_v6_67.update_date_and_time.size = 28

-- Display: Update Date And Time
euronext_optiq_streamproregulatory_sbe_v6_67.update_date_and_time.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Update Date And Time: No Value"
  end

  return "Update Date And Time: "..value
end

-- Dissect: Update Date And Time
euronext_optiq_streamproregulatory_sbe_v6_67.update_date_and_time.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.update_date_and_time.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_streamproregulatory_sbe_v6_67.update_date_and_time.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Update Date And Time: No Value"
  end

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.update_date_and_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Venue

euronext_optiq_streamproregulatory_sbe_v6_67.venue = {}

-- Size: Venue
euronext_optiq_streamproregulatory_sbe_v6_67.venue.size = 4

-- Display: Venue
euronext_optiq_streamproregulatory_sbe_v6_67.venue.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Venue: No Value"
  end

  return "Venue: "..value
end

-- Dissect: Venue
euronext_optiq_streamproregulatory_sbe_v6_67.venue.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.venue.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_streamproregulatory_sbe_v6_67.venue.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Venue: No Value"
  end

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.venue, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Venue Of Execution

euronext_optiq_streamproregulatory_sbe_v6_67.venue_of_execution = {}

-- Size: Venue Of Execution
euronext_optiq_streamproregulatory_sbe_v6_67.venue_of_execution.size = 4

-- Display: Venue Of Execution
euronext_optiq_streamproregulatory_sbe_v6_67.venue_of_execution.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Venue Of Execution: No Value"
  end

  return "Venue Of Execution: "..value
end

-- Dissect: Venue Of Execution
euronext_optiq_streamproregulatory_sbe_v6_67.venue_of_execution.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.venue_of_execution.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_streamproregulatory_sbe_v6_67.venue_of_execution.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Venue Of Execution: No Value"
  end

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.venue_of_execution, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Venue Of Publication

euronext_optiq_streamproregulatory_sbe_v6_67.venue_of_publication = {}

-- Size: Venue Of Publication
euronext_optiq_streamproregulatory_sbe_v6_67.venue_of_publication.size = 4

-- Display: Venue Of Publication
euronext_optiq_streamproregulatory_sbe_v6_67.venue_of_publication.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Venue Of Publication: No Value"
  end

  return "Venue Of Publication: "..value
end

-- Dissect: Venue Of Publication
euronext_optiq_streamproregulatory_sbe_v6_67.venue_of_publication.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.venue_of_publication.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_streamproregulatory_sbe_v6_67.venue_of_publication.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Venue Of Publication: No Value"
  end

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.venue_of_publication, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: Schema version

euronext_optiq_streamproregulatory_sbe_v6_67.version = {}

-- Size: Version
euronext_optiq_streamproregulatory_sbe_v6_67.version.size = 2

-- Parse: Version
euronext_optiq_streamproregulatory_sbe_v6_67.version.parse = TvbRange.le_uint

-- Display: Version
euronext_optiq_streamproregulatory_sbe_v6_67.version.display = function(value)
  if value == 367 then
    return "Version: 367"
  end

  return "Version: Unknown("..value..")"
end

-- Dissect: Version
euronext_optiq_streamproregulatory_sbe_v6_67.version.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_streamproregulatory_sbe_v6_67.version.size
  local range = buffer(offset, length)
  local value = euronext_optiq_streamproregulatory_sbe_v6_67.version.parse(range)
  local display = euronext_optiq_streamproregulatory_sbe_v6_67.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.version, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Euronext Optiq StreamProRegulatory Sbe 6.67
-----------------------------------------------------------------------

-- ***********************************************************************
-- Channels Configuration Message

euronext_optiq_streamproregulatory_sbe_v6_67.channels_configuration_message = {}

-- Size: Channels Configuration Message
euronext_optiq_streamproregulatory_sbe_v6_67.channels_configuration_message.size =
  euronext_optiq_streamproregulatory_sbe_v6_67.message_name.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.session_trading_day.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.kafka_topic_name.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.kafka_topic_content_label.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.data_set_family.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.environment.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.partition_number.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.optiq_segment.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.subsegment.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.channel_type.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.emitter_type.size

-- Display: Channels Configuration Message
euronext_optiq_streamproregulatory_sbe_v6_67.channels_configuration_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Channels Configuration Message
euronext_optiq_streamproregulatory_sbe_v6_67.channels_configuration_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Name: char255
  index, message_name = euronext_optiq_streamproregulatory_sbe_v6_67.message_name.dissect(buffer, index, packet, parent)

  -- Session Trading Day: uint16_t
  index, session_trading_day = euronext_optiq_streamproregulatory_sbe_v6_67.session_trading_day.dissect(buffer, index, packet, parent)

  -- Kafka Topic Name: char20
  index, kafka_topic_name = euronext_optiq_streamproregulatory_sbe_v6_67.kafka_topic_name.dissect(buffer, index, packet, parent)

  -- Kafka Topic Content Label: char255
  index, kafka_topic_content_label = euronext_optiq_streamproregulatory_sbe_v6_67.kafka_topic_content_label.dissect(buffer, index, packet, parent)

  -- Data Set Family: char255
  index, data_set_family = euronext_optiq_streamproregulatory_sbe_v6_67.data_set_family.dissect(buffer, index, packet, parent)

  -- Environment: Environment_enum
  index, environment = euronext_optiq_streamproregulatory_sbe_v6_67.environment.dissect(buffer, index, packet, parent)

  -- Partition Number: unsigned_char
  index, partition_number = euronext_optiq_streamproregulatory_sbe_v6_67.partition_number.dissect(buffer, index, packet, parent)

  -- Optiq Segment: OptiqSegment_enum
  index, optiq_segment = euronext_optiq_streamproregulatory_sbe_v6_67.optiq_segment.dissect(buffer, index, packet, parent)

  -- Subsegment: MDGSetOfChannelsID_enum
  index, subsegment = euronext_optiq_streamproregulatory_sbe_v6_67.subsegment.dissect(buffer, index, packet, parent)

  -- Channel Type: ChannelType2_enum
  index, channel_type = euronext_optiq_streamproregulatory_sbe_v6_67.channel_type.dissect(buffer, index, packet, parent)

  -- Emitter Type: EmitterType_enum
  index, emitter_type = euronext_optiq_streamproregulatory_sbe_v6_67.emitter_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Channels Configuration Message
euronext_optiq_streamproregulatory_sbe_v6_67.channels_configuration_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.channels_configuration_message, buffer(offset, 0))
    local index = euronext_optiq_streamproregulatory_sbe_v6_67.channels_configuration_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_streamproregulatory_sbe_v6_67.channels_configuration_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_streamproregulatory_sbe_v6_67.channels_configuration_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Rts 2 Post Trade Transparency Message

euronext_optiq_streamproregulatory_sbe_v6_67.rts_2_post_trade_transparency_message = {}

-- Size: Rts 2 Post Trade Transparency Message
euronext_optiq_streamproregulatory_sbe_v6_67.rts_2_post_trade_transparency_message.size =
  euronext_optiq_streamproregulatory_sbe_v6_67.trading_date_and_time.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.instrument_identification_code.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.price.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.missing_price.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.price_currency.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.price_notation.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.quantity.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.quantity_in_measurement_unit.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.notation_of_the_quantity_in_measurement_unit.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.notional_amount.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.notional_currency.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.venue_of_execution.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.third_country_trading_venue_execution.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.publication_date_and_time.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.venue_of_publication.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.transaction_identification_code.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.transaction_to_be_cleared.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.flags.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.trading_system.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.number_of_transactions.size

-- Display: Rts 2 Post Trade Transparency Message
euronext_optiq_streamproregulatory_sbe_v6_67.rts_2_post_trade_transparency_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Rts 2 Post Trade Transparency Message
euronext_optiq_streamproregulatory_sbe_v6_67.rts_2_post_trade_transparency_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trading Date And Time: char28
  index, trading_date_and_time = euronext_optiq_streamproregulatory_sbe_v6_67.trading_date_and_time.dissect(buffer, index, packet, parent)

  -- Instrument Identification Code: char12
  index, instrument_identification_code = euronext_optiq_streamproregulatory_sbe_v6_67.instrument_identification_code.dissect(buffer, index, packet, parent)

  -- Price: char20
  index, price = euronext_optiq_streamproregulatory_sbe_v6_67.price.dissect(buffer, index, packet, parent)

  -- Missing Price: char4
  index, missing_price = euronext_optiq_streamproregulatory_sbe_v6_67.missing_price.dissect(buffer, index, packet, parent)

  -- Price Currency: char3
  index, price_currency = euronext_optiq_streamproregulatory_sbe_v6_67.price_currency.dissect(buffer, index, packet, parent)

  -- Price Notation: char4
  index, price_notation = euronext_optiq_streamproregulatory_sbe_v6_67.price_notation.dissect(buffer, index, packet, parent)

  -- Quantity: char20
  index, quantity = euronext_optiq_streamproregulatory_sbe_v6_67.quantity.dissect(buffer, index, packet, parent)

  -- Quantity In Measurement Unit: char20
  index, quantity_in_measurement_unit = euronext_optiq_streamproregulatory_sbe_v6_67.quantity_in_measurement_unit.dissect(buffer, index, packet, parent)

  -- Notation Of The Quantity In Measurement Unit: char4
  index, notation_of_the_quantity_in_measurement_unit = euronext_optiq_streamproregulatory_sbe_v6_67.notation_of_the_quantity_in_measurement_unit.dissect(buffer, index, packet, parent)

  -- Notional Amount: char20
  index, notional_amount = euronext_optiq_streamproregulatory_sbe_v6_67.notional_amount.dissect(buffer, index, packet, parent)

  -- Notional Currency: char3
  index, notional_currency = euronext_optiq_streamproregulatory_sbe_v6_67.notional_currency.dissect(buffer, index, packet, parent)

  -- Venue Of Execution: char4
  index, venue_of_execution = euronext_optiq_streamproregulatory_sbe_v6_67.venue_of_execution.dissect(buffer, index, packet, parent)

  -- Third Country Trading Venue Execution: char4
  index, third_country_trading_venue_execution = euronext_optiq_streamproregulatory_sbe_v6_67.third_country_trading_venue_execution.dissect(buffer, index, packet, parent)

  -- Publication Date And Time: char28
  index, publication_date_and_time = euronext_optiq_streamproregulatory_sbe_v6_67.publication_date_and_time.dissect(buffer, index, packet, parent)

  -- Venue Of Publication: char4
  index, venue_of_publication = euronext_optiq_streamproregulatory_sbe_v6_67.venue_of_publication.dissect(buffer, index, packet, parent)

  -- Transaction Identification Code: char52
  index, transaction_identification_code = euronext_optiq_streamproregulatory_sbe_v6_67.transaction_identification_code.dissect(buffer, index, packet, parent)

  -- Transaction To Be Cleared: char5
  index, transaction_to_be_cleared = euronext_optiq_streamproregulatory_sbe_v6_67.transaction_to_be_cleared.dissect(buffer, index, packet, parent)

  -- Flags: char100
  index, flags = euronext_optiq_streamproregulatory_sbe_v6_67.flags.dissect(buffer, index, packet, parent)

  -- Trading System: char4
  index, trading_system = euronext_optiq_streamproregulatory_sbe_v6_67.trading_system.dissect(buffer, index, packet, parent)

  -- Number Of Transactions: char20
  index, number_of_transactions = euronext_optiq_streamproregulatory_sbe_v6_67.number_of_transactions.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Rts 2 Post Trade Transparency Message
euronext_optiq_streamproregulatory_sbe_v6_67.rts_2_post_trade_transparency_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.rts_2_post_trade_transparency_message, buffer(offset, 0))
    local index = euronext_optiq_streamproregulatory_sbe_v6_67.rts_2_post_trade_transparency_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_streamproregulatory_sbe_v6_67.rts_2_post_trade_transparency_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_streamproregulatory_sbe_v6_67.rts_2_post_trade_transparency_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Rts 1 Post Trade Transparency Message

euronext_optiq_streamproregulatory_sbe_v6_67.rts_1_post_trade_transparency_message = {}

-- Size: Rts 1 Post Trade Transparency Message
euronext_optiq_streamproregulatory_sbe_v6_67.rts_1_post_trade_transparency_message.size =
  euronext_optiq_streamproregulatory_sbe_v6_67.trading_date_and_time.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.instrument_identification_code.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.price.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.missing_price.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.price_currency.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.price_notation.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.quantity.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.venue_of_execution.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.third_country_trading_venue_execution.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.trading_system_type.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.publication_date_and_time.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.venue_of_publication.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.transaction_identification_code.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.flags.size

-- Display: Rts 1 Post Trade Transparency Message
euronext_optiq_streamproregulatory_sbe_v6_67.rts_1_post_trade_transparency_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Rts 1 Post Trade Transparency Message
euronext_optiq_streamproregulatory_sbe_v6_67.rts_1_post_trade_transparency_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trading Date And Time: char28
  index, trading_date_and_time = euronext_optiq_streamproregulatory_sbe_v6_67.trading_date_and_time.dissect(buffer, index, packet, parent)

  -- Instrument Identification Code: char12
  index, instrument_identification_code = euronext_optiq_streamproregulatory_sbe_v6_67.instrument_identification_code.dissect(buffer, index, packet, parent)

  -- Price: char20
  index, price = euronext_optiq_streamproregulatory_sbe_v6_67.price.dissect(buffer, index, packet, parent)

  -- Missing Price: char4
  index, missing_price = euronext_optiq_streamproregulatory_sbe_v6_67.missing_price.dissect(buffer, index, packet, parent)

  -- Price Currency: char3
  index, price_currency = euronext_optiq_streamproregulatory_sbe_v6_67.price_currency.dissect(buffer, index, packet, parent)

  -- Price Notation: char4
  index, price_notation = euronext_optiq_streamproregulatory_sbe_v6_67.price_notation.dissect(buffer, index, packet, parent)

  -- Quantity: char20
  index, quantity = euronext_optiq_streamproregulatory_sbe_v6_67.quantity.dissect(buffer, index, packet, parent)

  -- Venue Of Execution: char4
  index, venue_of_execution = euronext_optiq_streamproregulatory_sbe_v6_67.venue_of_execution.dissect(buffer, index, packet, parent)

  -- Third Country Trading Venue Execution: char4
  index, third_country_trading_venue_execution = euronext_optiq_streamproregulatory_sbe_v6_67.third_country_trading_venue_execution.dissect(buffer, index, packet, parent)

  -- Trading System Type: char4
  index, trading_system_type = euronext_optiq_streamproregulatory_sbe_v6_67.trading_system_type.dissect(buffer, index, packet, parent)

  -- Publication Date And Time: char28
  index, publication_date_and_time = euronext_optiq_streamproregulatory_sbe_v6_67.publication_date_and_time.dissect(buffer, index, packet, parent)

  -- Venue Of Publication: char4
  index, venue_of_publication = euronext_optiq_streamproregulatory_sbe_v6_67.venue_of_publication.dissect(buffer, index, packet, parent)

  -- Transaction Identification Code: char52
  index, transaction_identification_code = euronext_optiq_streamproregulatory_sbe_v6_67.transaction_identification_code.dissect(buffer, index, packet, parent)

  -- Flags: char100
  index, flags = euronext_optiq_streamproregulatory_sbe_v6_67.flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Rts 1 Post Trade Transparency Message
euronext_optiq_streamproregulatory_sbe_v6_67.rts_1_post_trade_transparency_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.rts_1_post_trade_transparency_message, buffer(offset, 0))
    local index = euronext_optiq_streamproregulatory_sbe_v6_67.rts_1_post_trade_transparency_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_streamproregulatory_sbe_v6_67.rts_1_post_trade_transparency_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_streamproregulatory_sbe_v6_67.rts_1_post_trade_transparency_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Rts 1 Pre Trade Transparency Message

euronext_optiq_streamproregulatory_sbe_v6_67.rts_1_pre_trade_transparency_message = {}

-- Size: Rts 1 Pre Trade Transparency Message
euronext_optiq_streamproregulatory_sbe_v6_67.rts_1_pre_trade_transparency_message.size =
  euronext_optiq_streamproregulatory_sbe_v6_67.update_date_and_time.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.instrument_identification_code.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.side.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.market_maker.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.price.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.price_currency.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.price_notation.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.quantity.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.quantity_currency.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.aggregated_number_of_orders_and_quotes.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.venue.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.trading_system_type.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.trading_phase.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.publication_date_and_time.size

-- Display: Rts 1 Pre Trade Transparency Message
euronext_optiq_streamproregulatory_sbe_v6_67.rts_1_pre_trade_transparency_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Rts 1 Pre Trade Transparency Message
euronext_optiq_streamproregulatory_sbe_v6_67.rts_1_pre_trade_transparency_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Update Date And Time: char28
  index, update_date_and_time = euronext_optiq_streamproregulatory_sbe_v6_67.update_date_and_time.dissect(buffer, index, packet, parent)

  -- Instrument Identification Code: char12
  index, instrument_identification_code = euronext_optiq_streamproregulatory_sbe_v6_67.instrument_identification_code.dissect(buffer, index, packet, parent)

  -- Side: char4
  index, side = euronext_optiq_streamproregulatory_sbe_v6_67.side.dissect(buffer, index, packet, parent)

  -- Market Maker: char20
  index, market_maker = euronext_optiq_streamproregulatory_sbe_v6_67.market_maker.dissect(buffer, index, packet, parent)

  -- Price: char20
  index, price = euronext_optiq_streamproregulatory_sbe_v6_67.price.dissect(buffer, index, packet, parent)

  -- Price Currency: char3
  index, price_currency = euronext_optiq_streamproregulatory_sbe_v6_67.price_currency.dissect(buffer, index, packet, parent)

  -- Price Notation: char4
  index, price_notation = euronext_optiq_streamproregulatory_sbe_v6_67.price_notation.dissect(buffer, index, packet, parent)

  -- Quantity: char20
  index, quantity = euronext_optiq_streamproregulatory_sbe_v6_67.quantity.dissect(buffer, index, packet, parent)

  -- Quantity Currency: char3
  index, quantity_currency = euronext_optiq_streamproregulatory_sbe_v6_67.quantity_currency.dissect(buffer, index, packet, parent)

  -- Aggregated Number Of Orders And Quotes: char18
  index, aggregated_number_of_orders_and_quotes = euronext_optiq_streamproregulatory_sbe_v6_67.aggregated_number_of_orders_and_quotes.dissect(buffer, index, packet, parent)

  -- Venue: char4
  index, venue = euronext_optiq_streamproregulatory_sbe_v6_67.venue.dissect(buffer, index, packet, parent)

  -- Trading System Type: char4
  index, trading_system_type = euronext_optiq_streamproregulatory_sbe_v6_67.trading_system_type.dissect(buffer, index, packet, parent)

  -- Trading Phase: char4
  index, trading_phase = euronext_optiq_streamproregulatory_sbe_v6_67.trading_phase.dissect(buffer, index, packet, parent)

  -- Publication Date And Time: char28
  index, publication_date_and_time = euronext_optiq_streamproregulatory_sbe_v6_67.publication_date_and_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Rts 1 Pre Trade Transparency Message
euronext_optiq_streamproregulatory_sbe_v6_67.rts_1_pre_trade_transparency_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.rts_1_pre_trade_transparency_message, buffer(offset, 0))
    local index = euronext_optiq_streamproregulatory_sbe_v6_67.rts_1_pre_trade_transparency_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_streamproregulatory_sbe_v6_67.rts_1_pre_trade_transparency_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_streamproregulatory_sbe_v6_67.rts_1_pre_trade_transparency_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

euronext_optiq_streamproregulatory_sbe_v6_67.payload = {}

-- Dispatch: Payload
euronext_optiq_streamproregulatory_sbe_v6_67.payload.dispatch = {
  [802] = euronext_optiq_streamproregulatory_sbe_v6_67.rts_1_pre_trade_transparency_message.dissect,
  [803] = euronext_optiq_streamproregulatory_sbe_v6_67.rts_1_post_trade_transparency_message.dissect,
  [804] = euronext_optiq_streamproregulatory_sbe_v6_67.rts_2_post_trade_transparency_message.dissect,
  [805] = euronext_optiq_streamproregulatory_sbe_v6_67.channels_configuration_message.dissect,
}

-- Dissect: Payload
euronext_optiq_streamproregulatory_sbe_v6_67.payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = euronext_optiq_streamproregulatory_sbe_v6_67.payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Optiq Sbe message header — message identifiers and length of message root

euronext_optiq_streamproregulatory_sbe_v6_67.message_header = {}

-- Size: Message Header
euronext_optiq_streamproregulatory_sbe_v6_67.message_header.size =
  euronext_optiq_streamproregulatory_sbe_v6_67.block_length.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.template_id.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.schema_id.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.version.size

-- Display: Message Header
euronext_optiq_streamproregulatory_sbe_v6_67.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
euronext_optiq_streamproregulatory_sbe_v6_67.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length: uint16
  index, block_length = euronext_optiq_streamproregulatory_sbe_v6_67.block_length.dissect(buffer, index, packet, parent)

  -- Template Id: uint16
  index, template_id = euronext_optiq_streamproregulatory_sbe_v6_67.template_id.dissect(buffer, index, packet, parent)

  -- Schema Id: uint16
  index, schema_id = euronext_optiq_streamproregulatory_sbe_v6_67.schema_id.dissect(buffer, index, packet, parent)

  -- Version: uint16
  index, version = euronext_optiq_streamproregulatory_sbe_v6_67.version.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
euronext_optiq_streamproregulatory_sbe_v6_67.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.message_header, buffer(offset, 0))
    local index = euronext_optiq_streamproregulatory_sbe_v6_67.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_streamproregulatory_sbe_v6_67.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_streamproregulatory_sbe_v6_67.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Optiq Message: Stream Pro Message

euronext_optiq_streamproregulatory_sbe_v6_67.optiq_message = {}

-- Display: Optiq Message
euronext_optiq_streamproregulatory_sbe_v6_67.optiq_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Optiq Message
euronext_optiq_streamproregulatory_sbe_v6_67.optiq_message.fields = function(buffer, offset, packet, parent, size_of_optiq_message)
  local index = offset

  -- Frame: 2 Byte Unsigned Fixed Width Integer
  index, frame = euronext_optiq_streamproregulatory_sbe_v6_67.frame.dissect(buffer, index, packet, parent)

  -- Message Header: Struct of 4 fields
  index, message_header = euronext_optiq_streamproregulatory_sbe_v6_67.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Template Id
  local template_id = buffer(index - 6, 2):le_uint()

  -- Payload: Runtime Type with 4 branches
  index = euronext_optiq_streamproregulatory_sbe_v6_67.payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Optiq Message
euronext_optiq_streamproregulatory_sbe_v6_67.optiq_message.dissect = function(buffer, offset, packet, parent, size_of_optiq_message)
  local index = offset + size_of_optiq_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.optiq_message, buffer(offset, 0))
    local decoded, failure = pcall(euronext_optiq_streamproregulatory_sbe_v6_67.optiq_message.fields, bounded, offset, packet, parent, size_of_optiq_message)
    if not decoded then
      undecoded(failure, parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.experts.undecoded, "Optiq Message does not decode within its "..size_of_optiq_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_euronext_optiq_streamproregulatory_sbe_v6_67.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Optiq Message reads "..(failure - offset).." of its "..size_of_optiq_message.." bytes")
    end
    tree.set_len(parent, size_of_optiq_message)
    local display = euronext_optiq_streamproregulatory_sbe_v6_67.optiq_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(euronext_optiq_streamproregulatory_sbe_v6_67.optiq_message.fields, bounded, offset, packet, parent, size_of_optiq_message)
    if not decoded then
      undecoded(failure, parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.experts.undecoded, "Optiq Message does not decode within its "..size_of_optiq_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_euronext_optiq_streamproregulatory_sbe_v6_67.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Optiq Message reads "..(failure - offset).." of its "..size_of_optiq_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Packet Flags

euronext_optiq_streamproregulatory_sbe_v6_67.packet_flags = {}

-- Size: Packet Flags
euronext_optiq_streamproregulatory_sbe_v6_67.packet_flags.size = 2

-- Parse: Packet Flags
euronext_optiq_streamproregulatory_sbe_v6_67.packet_flags.parse = TvbRange.le_uint

-- Display: Packet Flags
euronext_optiq_streamproregulatory_sbe_v6_67.packet_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Compression flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "Compression"
  end
  -- Is Has Start Of Day Snapshot flag set?
  if bit.band(value, 0x0080) ~= 0 then
    flags[#flags + 1] = "Has Start Of Day Snapshot"
  end
  -- Is Has End Of Day Snapshot flag set?
  if bit.band(value, 0x0100) ~= 0 then
    flags[#flags + 1] = "Has End Of Day Snapshot"
  end
  -- Is Has Status Message flag set?
  if bit.band(value, 0x0200) ~= 0 then
    flags[#flags + 1] = "Has Status Message"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Packet Flags
euronext_optiq_streamproregulatory_sbe_v6_67.packet_flags.bits = function(range, value, packet, parent)

  -- Compression: 1 Bit
  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.compression, range, value)

  -- Mdg Restart Count: 3 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.mdg_restart_count, range, value)

  -- Psn High Weight: 3 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.psn_high_weight, range, value)

  -- Has Start Of Day Snapshot: 1 Bit
  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.has_start_of_day_snapshot, range, value)

  -- Has End Of Day Snapshot: 1 Bit
  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.has_end_of_day_snapshot, range, value)

  -- Has Status Message: 1 Bit
  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.has_status_message, range, value)

  -- Reserved Bits: 6 Bit
  tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.reserved_bits, range, value)
end

-- Dissect: Packet Flags
euronext_optiq_streamproregulatory_sbe_v6_67.packet_flags.dissect = function(buffer, offset, packet, parent)
  local size = euronext_optiq_streamproregulatory_sbe_v6_67.packet_flags.size
  local range = buffer(offset, size)
  local value = euronext_optiq_streamproregulatory_sbe_v6_67.packet_flags.parse(range)
  local display = euronext_optiq_streamproregulatory_sbe_v6_67.packet_flags.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.packet_flags, range, display)

  if show.structs then
    euronext_optiq_streamproregulatory_sbe_v6_67.packet_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Market Data Packet Header: Stream Pro Market Data Packet Header

euronext_optiq_streamproregulatory_sbe_v6_67.market_data_packet_header = {}

-- Size: Market Data Packet Header
euronext_optiq_streamproregulatory_sbe_v6_67.market_data_packet_header.size =
  euronext_optiq_streamproregulatory_sbe_v6_67.packet_time.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.packet_sequence_number.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.packet_flags.size + 
  euronext_optiq_streamproregulatory_sbe_v6_67.channel_id.size

-- Display: Market Data Packet Header
euronext_optiq_streamproregulatory_sbe_v6_67.market_data_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Packet Header
euronext_optiq_streamproregulatory_sbe_v6_67.market_data_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Time: 8 Byte Unsigned Fixed Width Integer
  index, packet_time = euronext_optiq_streamproregulatory_sbe_v6_67.packet_time.dissect(buffer, index, packet, parent)

  -- Packet Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, packet_sequence_number = euronext_optiq_streamproregulatory_sbe_v6_67.packet_sequence_number.dissect(buffer, index, packet, parent)

  -- Packet Flags: Struct of 7 fields
  index, packet_flags = euronext_optiq_streamproregulatory_sbe_v6_67.packet_flags.dissect(buffer, index, packet, parent)

  -- Channel Id: 2 Byte Unsigned Fixed Width Integer
  index, channel_id = euronext_optiq_streamproregulatory_sbe_v6_67.channel_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Data Packet Header
euronext_optiq_streamproregulatory_sbe_v6_67.market_data_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67.fields.market_data_packet_header, buffer(offset, 0))
    local index = euronext_optiq_streamproregulatory_sbe_v6_67.market_data_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_streamproregulatory_sbe_v6_67.market_data_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_streamproregulatory_sbe_v6_67.market_data_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Stream Pro Kafka Packet

euronext_optiq_streamproregulatory_sbe_v6_67.packet = {}

-- Verify required size of Kafka packet
euronext_optiq_streamproregulatory_sbe_v6_67.packet.requiredsize = function(buffer)
  return buffer:len() >= euronext_optiq_streamproregulatory_sbe_v6_67.market_data_packet_header.size + euronext_optiq_streamproregulatory_sbe_v6_67.frame.size + euronext_optiq_streamproregulatory_sbe_v6_67.message_header.size
end

-- Dissect Packet
euronext_optiq_streamproregulatory_sbe_v6_67.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Market Data Packet Header: Struct of 4 fields
  index, market_data_packet_header = euronext_optiq_streamproregulatory_sbe_v6_67.market_data_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Packet Flags
  local packet_flags = buffer(index - 4, 2):le_uint()

  local optiq_message_conversion = bit.band(packet_flags, 0x0001) == 1

  local optiq_message_source_buffer = buffer
  local optiq_message_source_index = index
  if optiq_message_conversion then
    local compressed = buffer(index, buffer:len() - index):bytes()
    buffer = lz4_decompress(compressed, 8192):tvb("Decompressed")
    index = 0
  end

  -- Dependency for Optiq Message
  local end_of_payload = buffer:len()

  -- Optiq Message: Struct of 3 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 2 > end_of_payload then
      parent:add_proto_expert_info(omi_euronext_optiq_streamproregulatory_sbe_v6_67.experts.undecoded, "Frame runs past the end of the payload")
      break
    end

    -- Dependency element: Frame
    local frame = buffer(index, 2):le_uint()

    -- Stop where the size cannot hold what it is read from
    if frame < 2 then
      parent:add_proto_expert_info(omi_euronext_optiq_streamproregulatory_sbe_v6_67.experts.frame_too_small, "Optiq Message of "..frame.." bytes ends inside its Frame")
      break
    end

    -- Runtime Size Of: Optiq Message
    index, optiq_message = euronext_optiq_streamproregulatory_sbe_v6_67.optiq_message.dissect(buffer, index, packet, parent, frame)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  -- Resume the original buffer after the converted Optiq Message
  if optiq_message_conversion then
    buffer = optiq_message_source_buffer
    index = optiq_message_source_buffer:len()
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_euronext_optiq_streamproregulatory_sbe_v6_67.init()
end

-- Dissector for Euronext Optiq StreamProRegulatory Sbe 6.67
function omi_euronext_optiq_streamproregulatory_sbe_v6_67.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_euronext_optiq_streamproregulatory_sbe_v6_67.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_euronext_optiq_streamproregulatory_sbe_v6_67, buffer(), omi_euronext_optiq_streamproregulatory_sbe_v6_67.description, "("..buffer:len().." Bytes)")
  return euronext_optiq_streamproregulatory_sbe_v6_67.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
euronext_optiq_streamproregulatory_sbe_v6_67.packet.fingerprint = function(buffer)
  if buffer:len() < 22 then
    return false
  end

  local template_id = buffer(20, 2):le_uint()

  -- Rts 1 Pre Trade Transparency Message
  if template_id == 802 then
    return true
  end

  -- Rts 1 Post Trade Transparency Message
  if template_id == 803 then
    return true
  end

  -- Rts 2 Post Trade Transparency Message
  if template_id == 804 then
    return true
  end

  -- Channels Configuration Message
  if template_id == 805 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissect Euronext Optiq StreamProRegulatory Sbe 6.67 in each Kafka record value of a frame
local omi_euronext_optiq_streamproregulatory_sbe_v6_67_kafka_values = Field.new("kafka.message_value")
local omi_euronext_optiq_streamproregulatory_sbe_v6_67_kafka = Proto(omi_euronext_optiq_streamproregulatory_sbe_v6_67.name..".Kafka", omi_euronext_optiq_streamproregulatory_sbe_v6_67.description.." Kafka")

function omi_euronext_optiq_streamproregulatory_sbe_v6_67_kafka.dissector(buffer, packet, parent)
  for _, value in ipairs({ omi_euronext_optiq_streamproregulatory_sbe_v6_67_kafka_values() }) do
    omi_euronext_optiq_streamproregulatory_sbe_v6_67.dissector(value.range:tvb(), packet, parent)
  end
end

register_postdissector(omi_euronext_optiq_streamproregulatory_sbe_v6_67_kafka, true)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Euronext
--   Version: 6.67
--   Date: Friday, February 6, 2026
--   Specification: euronext-stream-pro-interface-specifications-v-63620.pdf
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
