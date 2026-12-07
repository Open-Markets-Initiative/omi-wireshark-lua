-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nasdaq NordicEquities LastSale Itch 1.2.11 Protocol
local omi_nasdaq_nordicequities_lastsale_itch_v1_2_11 = Proto("Omi.Nasdaq.NordicEquities.LastSale.Itch.v1.2.11", "Nasdaq NordicEquities LastSale Itch 1.2.11")

-- Protocol table
local nasdaq_nordicequities_lastsale_itch_v1_2_11 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nasdaq NordicEquities LastSale Itch 1.2.11 Fields
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.adjusted_closing_price = ProtoField.new("Adjusted Closing Price", "nasdaq.nordicequities.lastsale.itch.v1.2.11.adjustedclosingprice", ftypes.DOUBLE, nil, nil, nil, "Previous trading day closing price adjusted for corporate actions")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.agreement_date = ProtoField.new("Agreement Date", "nasdaq.nordicequities.lastsale.itch.v1.2.11.agreementdate", ftypes.UINT32, nil, nil, nil, "Date of agreement")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.agreement_time = ProtoField.new("Agreement Time", "nasdaq.nordicequities.lastsale.itch.v1.2.11.agreementtime", ftypes.UINT64, nil, nil, nil, "Time of agreement")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.execution_date = ProtoField.new("Execution Date", "nasdaq.nordicequities.lastsale.itch.v1.2.11.executiondate", ftypes.UINT32, nil, nil, nil, "Date of execution")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.execution_time = ProtoField.new("Execution Time", "nasdaq.nordicequities.lastsale.itch.v1.2.11.executiontime", ftypes.UINT64, nil, nil, nil, "Time of execution")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.instrument_identification_code = ProtoField.new("Instrument Identification Code", "nasdaq.nordicequities.lastsale.itch.v1.2.11.instrumentidentificationcode", ftypes.STRING, nil, nil, nil, "Isin code identifying the instrument")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.instrument_identification_code_type = ProtoField.new("Instrument Identification Code Type", "nasdaq.nordicequities.lastsale.itch.v1.2.11.instrumentidentificationcodetype", ftypes.STRING, nil, nil, nil, "Type of instrument identifier")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.message_count = ProtoField.new("Message Count", "nasdaq.nordicequities.lastsale.itch.v1.2.11.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages to follow this header")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.message_length = ProtoField.new("Message Length", "nasdaq.nordicequities.lastsale.itch.v1.2.11.messagelength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.message_type = ProtoField.new("Message Type", "nasdaq.nordicequities.lastsale.itch.v1.2.11.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.mmt_trade_flags = ProtoField.new("Mmt Trade Flags", "nasdaq.nordicequities.lastsale.itch.v1.2.11.mmttradeflags", ftypes.STRING, nil, nil, nil, "Market model typology trade flags")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.mpid_buyer = ProtoField.new("Mpid Buyer", "nasdaq.nordicequities.lastsale.itch.v1.2.11.mpidbuyer", ftypes.STRING, nil, nil, nil, "The Mpid of the buyer, if public")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.mpid_seller = ProtoField.new("Mpid Seller", "nasdaq.nordicequities.lastsale.itch.v1.2.11.mpidseller", ftypes.STRING, nil, nil, nil, "The Mpid of the seller, if public")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.notation_of_the_quantity_in_measurement_unit = ProtoField.new("Notation Of The Quantity In Measurement Unit", "nasdaq.nordicequities.lastsale.itch.v1.2.11.notationofthequantityinmeasurementunit", ftypes.STRING, nil, nil, nil, "Measurement units the quantity is expressed in")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.notional_amount = ProtoField.new("Notional Amount", "nasdaq.nordicequities.lastsale.itch.v1.2.11.notionalamount", ftypes.UINT64, nil, nil, nil, "Notional amount with runtime decimal places")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.notional_amount_fraction = ProtoField.new("Notional Amount Fraction", "nasdaq.nordicequities.lastsale.itch.v1.2.11.notionalamountfraction", ftypes.UINT8, nil, nil, nil, "Number of fractional digits in Notional amount")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.notional_currency = ProtoField.new("Notional Currency", "nasdaq.nordicequities.lastsale.itch.v1.2.11.notionalcurrency", ftypes.STRING, nil, nil, nil, "Iso currency code of the notional amount")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.order_book = ProtoField.new("Order Book", "nasdaq.nordicequities.lastsale.itch.v1.2.11.orderbook", ftypes.UINT32, nil, nil, nil, "Order book id")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.price_currency = ProtoField.new("Price Currency", "nasdaq.nordicequities.lastsale.itch.v1.2.11.pricecurrency", ftypes.STRING, nil, nil, nil, "Iso currency code of the price")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.price_fraction = ProtoField.new("Price Fraction", "nasdaq.nordicequities.lastsale.itch.v1.2.11.pricefraction", ftypes.UINT8, nil, nil, nil, "Number of fractional digits in Price")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.price_notation = ProtoField.new("Price Notation", "nasdaq.nordicequities.lastsale.itch.v1.2.11.pricenotation", ftypes.STRING, nil, nil, nil, "How the price is expressed")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.price_on_exchange = ProtoField.new("Price On Exchange", "nasdaq.nordicequities.lastsale.itch.v1.2.11.priceonexchange", ftypes.DOUBLE, nil, nil, nil, "Execution price")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.price_otc = ProtoField.new("Price Otc", "nasdaq.nordicequities.lastsale.itch.v1.2.11.priceotc", ftypes.UINT64, nil, nil, nil, "Execution price with runtime decimal places")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.quantity = ProtoField.new("Quantity", "nasdaq.nordicequities.lastsale.itch.v1.2.11.quantity", ftypes.UINT64, nil, nil, nil, "Execution quantity with runtime decimal places")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.quantity_fraction = ProtoField.new("Quantity Fraction", "nasdaq.nordicequities.lastsale.itch.v1.2.11.quantityfraction", ftypes.UINT8, nil, nil, nil, "Number of fractional digits in Quantity")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.quantity_in_measurement_unit = ProtoField.new("Quantity In Measurement Unit", "nasdaq.nordicequities.lastsale.itch.v1.2.11.quantityinmeasurementunit", ftypes.UINT64, nil, nil, nil, "Quantity expressed in measurement units")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.quantity_in_measurement_unit_fraction = ProtoField.new("Quantity In Measurement Unit Fraction", "nasdaq.nordicequities.lastsale.itch.v1.2.11.quantityinmeasurementunitfraction", ftypes.UINT8, nil, nil, nil, "Number of fractional digits in Quantity in measurement unit")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.sequence_number = ProtoField.new("Sequence Number", "nasdaq.nordicequities.lastsale.itch.v1.2.11.sequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the first message to follow this header")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.session = ProtoField.new("Session", "nasdaq.nordicequities.lastsale.itch.v1.2.11.session", ftypes.STRING, nil, nil, nil, "Identity of the multicast session")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.third_country_trading_venue_of_execution = ProtoField.new("Third Country Trading Venue Of Execution", "nasdaq.nordicequities.lastsale.itch.v1.2.11.thirdcountrytradingvenueofexecution", ftypes.STRING, nil, nil, nil, "Mic code of a third country execution venue")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.timestamp = ProtoField.new("Timestamp", "nasdaq.nordicequities.lastsale.itch.v1.2.11.timestamp", ftypes.UINT64, nil, nil, nil, "Nanoseconds since midnight, the publication time")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.tracking_number = ProtoField.new("Tracking Number", "nasdaq.nordicequities.lastsale.itch.v1.2.11.trackingnumber", ftypes.UINT16, nil, nil, nil, "Nasdaq Nordic internal tracking number")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.trade_type = ProtoField.new("Trade Type", "nasdaq.nordicequities.lastsale.itch.v1.2.11.tradetype", ftypes.STRING, nil, nil, nil, "Type of negotiated trade")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.transaction_identifier_code = ProtoField.new("Transaction Identifier Code", "nasdaq.nordicequities.lastsale.itch.v1.2.11.transactionidentifiercode", ftypes.STRING, nil, nil, nil, "Trade match id assigned to each trade")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.transaction_to_be_cleared = ProtoField.new("Transaction To Be Cleared", "nasdaq.nordicequities.lastsale.itch.v1.2.11.transactiontobecleared", ftypes.STRING, nil, nil, nil, "Whether the transaction is to be cleared")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.type = ProtoField.new("Type", "nasdaq.nordicequities.lastsale.itch.v1.2.11.type", ftypes.STRING, nil, nil, nil, "Emission allowance type, for emission allowance derivatives only")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.venue_of_execution = ProtoField.new("Venue Of Execution", "nasdaq.nordicequities.lastsale.itch.v1.2.11.venueofexecution", ftypes.STRING, nil, nil, nil, "Mic code of the execution venue")

-- Nasdaq NordicEquities LastSale Itch 1.2.11 Framing
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.message = ProtoField.new("Message", "nasdaq.nordicequities.lastsale.itch.v1.2.11.message", ftypes.STRING, nil, nil, nil, "Mold Udp64 Message")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.message_header = ProtoField.new("Message Header", "nasdaq.nordicequities.lastsale.itch.v1.2.11.messageheader", ftypes.STRING, nil, nil, nil, "Mold Udp 64 Message Header")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.packet = ProtoField.new("Packet", "nasdaq.nordicequities.lastsale.itch.v1.2.11.packet", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.packet_header = ProtoField.new("Packet Header", "nasdaq.nordicequities.lastsale.itch.v1.2.11.packetheader", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet Header")

-- Nasdaq NordicEquities LastSale 1.2.11 Application Messages
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.adjusted_closing_price_message = ProtoField.new("Adjusted Closing Price Message", "nasdaq.nordicequities.lastsale.itch.v1.2.11.adjustedclosingpricemessage", ftypes.STRING, nil, nil, nil, "Adjusted closing price disseminated for all active symbols at the start of each trading day")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.on_exchange_trade_message = ProtoField.new("On Exchange Trade Message", "nasdaq.nordicequities.lastsale.itch.v1.2.11.onexchangetrademessage", ftypes.STRING, nil, nil, nil, "Relays on exchange trade transactions executed or deferred to the current business day")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.otc_trade_message = ProtoField.new("Otc Trade Message", "nasdaq.nordicequities.lastsale.itch.v1.2.11.otctrademessage", ftypes.STRING, nil, nil, nil, "Relays over the counter and systematic internaliser trade transactions")

-- Nasdaq NordicEquities LastSale 1.2.11 Session Messages
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.end_of_session = ProtoField.new("End Of Session", "nasdaq.nordicequities.lastsale.itch.v1.2.11.endofsession", ftypes.BYTES, nil, nil, nil, "Mold Udp64 end of session")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.heartbeat = ProtoField.new("Heartbeat", "nasdaq.nordicequities.lastsale.itch.v1.2.11.heartbeat", ftypes.BYTES, nil, nil, nil, "Mold Udp64 heartbeat")

-- Nasdaq NordicEquities LastSale Itch 1.2.11 Generated Fields
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.message_index = ProtoField.new("Message Index", "nasdaq.nordicequities.lastsale.itch.v1.2.11.messageindex", ftypes.UINT16)
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "nasdaq.nordicequities.lastsale.itch.v1.2.11.messagesequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Nasdaq NordicEquities LastSale Itch 1.2.11 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nasdaq_nordicequities_lastsale_itch_v1_2_11.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Nasdaq NordicEquities LastSale Itch 1.2.11 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.indexes = true
show.sequences = true

-- Register Nasdaq NordicEquities LastSale Itch 1.2.11 Show Options
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.prefs.show_application_messages then
    show.application_messages = omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.prefs.show_application_messages
  end
  if show.headers ~= omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.prefs.show_headers then
    show.headers = omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.prefs.show_headers
  end
  if show.structs ~= omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.prefs.show_structs then
    show.structs = omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.prefs.show_structs
  end
  if show.indexes ~= omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.prefs.show_indexes then
    show.indexes = omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.prefs.show_indexes
  end
  if show.sequences ~= omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.prefs.show_sequences then
    show.sequences = omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.prefs.show_sequences
  end
  if nasdaq_nordicequities_lastsale_itch_v1_2_11.timestamp_format ~= omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.prefs.timestamp_format then
    nasdaq_nordicequities_lastsale_itch_v1_2_11.timestamp_format = omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.prefs.timestamp_format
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
-- Nasdaq NordicEquities LastSale Itch 1.2.11 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Adjusted Closing Price: Previous trading day closing price adjusted for corporate actions

nasdaq_nordicequities_lastsale_itch_v1_2_11.adjusted_closing_price = {}

-- Size: Adjusted Closing Price
nasdaq_nordicequities_lastsale_itch_v1_2_11.adjusted_closing_price.size = 8

-- Parse: Adjusted Closing Price
nasdaq_nordicequities_lastsale_itch_v1_2_11.adjusted_closing_price.parse = TvbRange.uint64

-- Display: Adjusted Closing Price
nasdaq_nordicequities_lastsale_itch_v1_2_11.adjusted_closing_price.display = function(value)
  return "Adjusted Closing Price: "..value
end

-- Translate: Adjusted Closing Price
nasdaq_nordicequities_lastsale_itch_v1_2_11.adjusted_closing_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Adjusted Closing Price
nasdaq_nordicequities_lastsale_itch_v1_2_11.adjusted_closing_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_lastsale_itch_v1_2_11.adjusted_closing_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nordicequities_lastsale_itch_v1_2_11.adjusted_closing_price.parse(range)
  local value = nasdaq_nordicequities_lastsale_itch_v1_2_11.adjusted_closing_price.translate(raw)
  local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.adjusted_closing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.adjusted_closing_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Agreement Date: Date of agreement

nasdaq_nordicequities_lastsale_itch_v1_2_11.agreement_date = {}

-- Size: Agreement Date
nasdaq_nordicequities_lastsale_itch_v1_2_11.agreement_date.size = 4

-- Parse: Agreement Date
nasdaq_nordicequities_lastsale_itch_v1_2_11.agreement_date.parse = TvbRange.uint

-- Display: Agreement Date
nasdaq_nordicequities_lastsale_itch_v1_2_11.agreement_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Agreement Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Agreement Date
nasdaq_nordicequities_lastsale_itch_v1_2_11.agreement_date.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_lastsale_itch_v1_2_11.agreement_date.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_lastsale_itch_v1_2_11.agreement_date.parse(range)
  local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.agreement_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.agreement_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Agreement Time: Time of agreement

nasdaq_nordicequities_lastsale_itch_v1_2_11.agreement_time = {}

-- Size: Agreement Time
nasdaq_nordicequities_lastsale_itch_v1_2_11.agreement_time.size = 8

-- Parse: Agreement Time
nasdaq_nordicequities_lastsale_itch_v1_2_11.agreement_time.parse = TvbRange.uint64

-- Display: Agreement Time
nasdaq_nordicequities_lastsale_itch_v1_2_11.agreement_time.display = function(value)
  local nanoseconds = (value % UInt64(1000000000)):tonumber()
  local clock = (value / UInt64(1000000000)):tonumber()
  local hour = math.floor(clock / 10000)
  local minute = math.floor(clock / 100) % 100
  local second = clock % 100
  return string.format("Agreement Time: %02d:%02d:%02d.%09d", hour, minute, second, nanoseconds)
end
-- Dissect: Agreement Time
nasdaq_nordicequities_lastsale_itch_v1_2_11.agreement_time.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_lastsale_itch_v1_2_11.agreement_time.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_lastsale_itch_v1_2_11.agreement_time.parse(range)
  local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.agreement_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.agreement_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution Date: Date of execution

nasdaq_nordicequities_lastsale_itch_v1_2_11.execution_date = {}

-- Size: Execution Date
nasdaq_nordicequities_lastsale_itch_v1_2_11.execution_date.size = 4

-- Parse: Execution Date
nasdaq_nordicequities_lastsale_itch_v1_2_11.execution_date.parse = TvbRange.uint

-- Display: Execution Date
nasdaq_nordicequities_lastsale_itch_v1_2_11.execution_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Execution Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Execution Date
nasdaq_nordicequities_lastsale_itch_v1_2_11.execution_date.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_lastsale_itch_v1_2_11.execution_date.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_lastsale_itch_v1_2_11.execution_date.parse(range)
  local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.execution_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.execution_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution Time: Time of execution

nasdaq_nordicequities_lastsale_itch_v1_2_11.execution_time = {}

-- Size: Execution Time
nasdaq_nordicequities_lastsale_itch_v1_2_11.execution_time.size = 8

-- Parse: Execution Time
nasdaq_nordicequities_lastsale_itch_v1_2_11.execution_time.parse = TvbRange.uint64

-- Display: Execution Time
nasdaq_nordicequities_lastsale_itch_v1_2_11.execution_time.display = function(value)
  local nanoseconds = (value % UInt64(1000000000)):tonumber()
  local clock = (value / UInt64(1000000000)):tonumber()
  local hour = math.floor(clock / 10000)
  local minute = math.floor(clock / 100) % 100
  local second = clock % 100
  return string.format("Execution Time: %02d:%02d:%02d.%09d", hour, minute, second, nanoseconds)
end
-- Dissect: Execution Time
nasdaq_nordicequities_lastsale_itch_v1_2_11.execution_time.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_lastsale_itch_v1_2_11.execution_time.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_lastsale_itch_v1_2_11.execution_time.parse(range)
  local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.execution_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.execution_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Identification Code: Isin code identifying the instrument

nasdaq_nordicequities_lastsale_itch_v1_2_11.instrument_identification_code = {}

-- Size: Instrument Identification Code
nasdaq_nordicequities_lastsale_itch_v1_2_11.instrument_identification_code.size = 12

-- Display: Instrument Identification Code
nasdaq_nordicequities_lastsale_itch_v1_2_11.instrument_identification_code.display = function(value)
  return "Instrument Identification Code: "..value
end

-- Dissect: Instrument Identification Code
nasdaq_nordicequities_lastsale_itch_v1_2_11.instrument_identification_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_lastsale_itch_v1_2_11.instrument_identification_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.instrument_identification_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.instrument_identification_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Identification Code Type: Type of instrument identifier

nasdaq_nordicequities_lastsale_itch_v1_2_11.instrument_identification_code_type = {}

-- Size: Instrument Identification Code Type
nasdaq_nordicequities_lastsale_itch_v1_2_11.instrument_identification_code_type.size = 4

-- Display: Instrument Identification Code Type
nasdaq_nordicequities_lastsale_itch_v1_2_11.instrument_identification_code_type.labels = {
  ["ISIN"] = "Instrument Identification Code Type: Isin Code (ISIN)",
  ["OTHR"] = "Instrument Identification Code Type: Other Identifier (OTHR)",
}

nasdaq_nordicequities_lastsale_itch_v1_2_11.instrument_identification_code_type.display = function(value)
  return nasdaq_nordicequities_lastsale_itch_v1_2_11.instrument_identification_code_type.labels[value] or "Instrument Identification Code Type: Unknown("..value..")"
end

-- Dissect: Instrument Identification Code Type
nasdaq_nordicequities_lastsale_itch_v1_2_11.instrument_identification_code_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_lastsale_itch_v1_2_11.instrument_identification_code_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.instrument_identification_code_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.instrument_identification_code_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

nasdaq_nordicequities_lastsale_itch_v1_2_11.message_count = {}

-- Size: Message Count
nasdaq_nordicequities_lastsale_itch_v1_2_11.message_count.size = 2

-- Parse: Message Count
nasdaq_nordicequities_lastsale_itch_v1_2_11.message_count.parse = TvbRange.uint

-- Display: Message Count
nasdaq_nordicequities_lastsale_itch_v1_2_11.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
nasdaq_nordicequities_lastsale_itch_v1_2_11.message_count.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_lastsale_itch_v1_2_11.message_count.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_lastsale_itch_v1_2_11.message_count.parse(range)
  local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of data message not including this field

nasdaq_nordicequities_lastsale_itch_v1_2_11.message_length = {}

-- Size: Message Length
nasdaq_nordicequities_lastsale_itch_v1_2_11.message_length.size = 2

-- Parse: Message Length
nasdaq_nordicequities_lastsale_itch_v1_2_11.message_length.parse = TvbRange.uint

-- Display: Message Length
nasdaq_nordicequities_lastsale_itch_v1_2_11.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
nasdaq_nordicequities_lastsale_itch_v1_2_11.message_length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_lastsale_itch_v1_2_11.message_length.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_lastsale_itch_v1_2_11.message_length.parse(range)
  local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

nasdaq_nordicequities_lastsale_itch_v1_2_11.message_type = {}

-- Size: Message Type
nasdaq_nordicequities_lastsale_itch_v1_2_11.message_type.size = 1

-- Parse: Message Type
nasdaq_nordicequities_lastsale_itch_v1_2_11.message_type.parse = TvbRange.string

-- Display: Message Type
nasdaq_nordicequities_lastsale_itch_v1_2_11.message_type.labels = {
  ["G"] = "Message Type: Adjusted Closing Price Message (G)",
  ["T"] = "Message Type: On Exchange Trade Message (T)",
  ["Z"] = "Message Type: Otc Trade Message (Z)",
}

nasdaq_nordicequities_lastsale_itch_v1_2_11.message_type.display = function(value)
  return nasdaq_nordicequities_lastsale_itch_v1_2_11.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nasdaq_nordicequities_lastsale_itch_v1_2_11.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_lastsale_itch_v1_2_11.message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_lastsale_itch_v1_2_11.message_type.parse(range)
  local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mmt Trade Flags: Market model typology trade flags

nasdaq_nordicequities_lastsale_itch_v1_2_11.mmt_trade_flags = {}

-- Size: Mmt Trade Flags
nasdaq_nordicequities_lastsale_itch_v1_2_11.mmt_trade_flags.size = 14

-- Display: Mmt Trade Flags
nasdaq_nordicequities_lastsale_itch_v1_2_11.mmt_trade_flags.display = function(value)
  return "Mmt Trade Flags: "..value
end

-- Dissect: Mmt Trade Flags
nasdaq_nordicequities_lastsale_itch_v1_2_11.mmt_trade_flags.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_lastsale_itch_v1_2_11.mmt_trade_flags.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.mmt_trade_flags.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.mmt_trade_flags, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mpid Buyer: The Mpid of the buyer, if public

nasdaq_nordicequities_lastsale_itch_v1_2_11.mpid_buyer = {}

-- Size: Mpid Buyer
nasdaq_nordicequities_lastsale_itch_v1_2_11.mpid_buyer.size = 4

-- Display: Mpid Buyer
nasdaq_nordicequities_lastsale_itch_v1_2_11.mpid_buyer.display = function(value)
  return "Mpid Buyer: "..value
end

-- Dissect: Mpid Buyer
nasdaq_nordicequities_lastsale_itch_v1_2_11.mpid_buyer.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_lastsale_itch_v1_2_11.mpid_buyer.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.mpid_buyer.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.mpid_buyer, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mpid Seller: The Mpid of the seller, if public

nasdaq_nordicequities_lastsale_itch_v1_2_11.mpid_seller = {}

-- Size: Mpid Seller
nasdaq_nordicequities_lastsale_itch_v1_2_11.mpid_seller.size = 4

-- Display: Mpid Seller
nasdaq_nordicequities_lastsale_itch_v1_2_11.mpid_seller.display = function(value)
  return "Mpid Seller: "..value
end

-- Dissect: Mpid Seller
nasdaq_nordicequities_lastsale_itch_v1_2_11.mpid_seller.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_lastsale_itch_v1_2_11.mpid_seller.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.mpid_seller.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.mpid_seller, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Notation Of The Quantity In Measurement Unit: Measurement units the quantity is expressed in

nasdaq_nordicequities_lastsale_itch_v1_2_11.notation_of_the_quantity_in_measurement_unit = {}

-- Size: Notation Of The Quantity In Measurement Unit
nasdaq_nordicequities_lastsale_itch_v1_2_11.notation_of_the_quantity_in_measurement_unit.size = 25

-- Display: Notation Of The Quantity In Measurement Unit
nasdaq_nordicequities_lastsale_itch_v1_2_11.notation_of_the_quantity_in_measurement_unit.display = function(value)
  return "Notation Of The Quantity In Measurement Unit: "..value
end

-- Dissect: Notation Of The Quantity In Measurement Unit
nasdaq_nordicequities_lastsale_itch_v1_2_11.notation_of_the_quantity_in_measurement_unit.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_lastsale_itch_v1_2_11.notation_of_the_quantity_in_measurement_unit.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.notation_of_the_quantity_in_measurement_unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.notation_of_the_quantity_in_measurement_unit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Notional Amount: Notional amount with runtime decimal places

nasdaq_nordicequities_lastsale_itch_v1_2_11.notional_amount = {}

-- Size: Notional Amount
nasdaq_nordicequities_lastsale_itch_v1_2_11.notional_amount.size = 8

-- Parse: Notional Amount
nasdaq_nordicequities_lastsale_itch_v1_2_11.notional_amount.parse = TvbRange.uint64

-- Display: Notional Amount
nasdaq_nordicequities_lastsale_itch_v1_2_11.notional_amount.display = function(value)
  return "Notional Amount: "..value
end

-- Dissect: Notional Amount
nasdaq_nordicequities_lastsale_itch_v1_2_11.notional_amount.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_lastsale_itch_v1_2_11.notional_amount.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_lastsale_itch_v1_2_11.notional_amount.parse(range)
  local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.notional_amount.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.notional_amount, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Notional Amount Fraction: Number of fractional digits in Notional amount

nasdaq_nordicequities_lastsale_itch_v1_2_11.notional_amount_fraction = {}

-- Size: Notional Amount Fraction
nasdaq_nordicequities_lastsale_itch_v1_2_11.notional_amount_fraction.size = 1

-- Parse: Notional Amount Fraction
nasdaq_nordicequities_lastsale_itch_v1_2_11.notional_amount_fraction.parse = TvbRange.uint

-- Display: Notional Amount Fraction
nasdaq_nordicequities_lastsale_itch_v1_2_11.notional_amount_fraction.display = function(value)
  return "Notional Amount Fraction: "..value
end

-- Dissect: Notional Amount Fraction
nasdaq_nordicequities_lastsale_itch_v1_2_11.notional_amount_fraction.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_lastsale_itch_v1_2_11.notional_amount_fraction.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_lastsale_itch_v1_2_11.notional_amount_fraction.parse(range)
  local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.notional_amount_fraction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.notional_amount_fraction, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Notional Currency: Iso currency code of the notional amount

nasdaq_nordicequities_lastsale_itch_v1_2_11.notional_currency = {}

-- Size: Notional Currency
nasdaq_nordicequities_lastsale_itch_v1_2_11.notional_currency.size = 3

-- Display: Notional Currency
nasdaq_nordicequities_lastsale_itch_v1_2_11.notional_currency.display = function(value)
  return "Notional Currency: "..value
end

-- Dissect: Notional Currency
nasdaq_nordicequities_lastsale_itch_v1_2_11.notional_currency.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_lastsale_itch_v1_2_11.notional_currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.notional_currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.notional_currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Book: Order book id

nasdaq_nordicequities_lastsale_itch_v1_2_11.order_book = {}

-- Size: Order Book
nasdaq_nordicequities_lastsale_itch_v1_2_11.order_book.size = 4

-- Parse: Order Book
nasdaq_nordicequities_lastsale_itch_v1_2_11.order_book.parse = TvbRange.uint

-- Display: Order Book
nasdaq_nordicequities_lastsale_itch_v1_2_11.order_book.display = function(value)
  return "Order Book: "..value
end

-- Dissect: Order Book
nasdaq_nordicequities_lastsale_itch_v1_2_11.order_book.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_lastsale_itch_v1_2_11.order_book.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_lastsale_itch_v1_2_11.order_book.parse(range)
  local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.order_book.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.order_book, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Currency: Iso currency code of the price

nasdaq_nordicequities_lastsale_itch_v1_2_11.price_currency = {}

-- Size: Price Currency
nasdaq_nordicequities_lastsale_itch_v1_2_11.price_currency.size = 3

-- Display: Price Currency
nasdaq_nordicequities_lastsale_itch_v1_2_11.price_currency.display = function(value)
  return "Price Currency: "..value
end

-- Dissect: Price Currency
nasdaq_nordicequities_lastsale_itch_v1_2_11.price_currency.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_lastsale_itch_v1_2_11.price_currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.price_currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.price_currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Fraction: Number of fractional digits in Price

nasdaq_nordicequities_lastsale_itch_v1_2_11.price_fraction = {}

-- Size: Price Fraction
nasdaq_nordicequities_lastsale_itch_v1_2_11.price_fraction.size = 1

-- Parse: Price Fraction
nasdaq_nordicequities_lastsale_itch_v1_2_11.price_fraction.parse = TvbRange.uint

-- Display: Price Fraction
nasdaq_nordicequities_lastsale_itch_v1_2_11.price_fraction.display = function(value)
  return "Price Fraction: "..value
end

-- Dissect: Price Fraction
nasdaq_nordicequities_lastsale_itch_v1_2_11.price_fraction.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_lastsale_itch_v1_2_11.price_fraction.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_lastsale_itch_v1_2_11.price_fraction.parse(range)
  local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.price_fraction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.price_fraction, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Notation: How the price is expressed

nasdaq_nordicequities_lastsale_itch_v1_2_11.price_notation = {}

-- Size: Price Notation
nasdaq_nordicequities_lastsale_itch_v1_2_11.price_notation.size = 4

-- Display: Price Notation
nasdaq_nordicequities_lastsale_itch_v1_2_11.price_notation.labels = {
  ["MONE"] = "Price Notation: Monetary Value (MONE)",
  ["PERC"] = "Price Notation: Percentage (PERC)",
  ["YIEL"] = "Price Notation: Yield (YIEL)",
  ["BAPO"] = "Price Notation: Basis Points (BAPO)",
}

nasdaq_nordicequities_lastsale_itch_v1_2_11.price_notation.display = function(value)
  return nasdaq_nordicequities_lastsale_itch_v1_2_11.price_notation.labels[value] or "Price Notation: Unknown("..value..")"
end

-- Dissect: Price Notation
nasdaq_nordicequities_lastsale_itch_v1_2_11.price_notation.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_lastsale_itch_v1_2_11.price_notation.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.price_notation.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.price_notation, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price On Exchange: Execution price

nasdaq_nordicequities_lastsale_itch_v1_2_11.price_on_exchange = {}

-- Size: Price On Exchange
nasdaq_nordicequities_lastsale_itch_v1_2_11.price_on_exchange.size = 8

-- Parse: Price On Exchange
nasdaq_nordicequities_lastsale_itch_v1_2_11.price_on_exchange.parse = TvbRange.uint64

-- Display: Price On Exchange
nasdaq_nordicequities_lastsale_itch_v1_2_11.price_on_exchange.display = function(value)
  return "Price On Exchange: "..value
end

-- Translate: Price On Exchange
nasdaq_nordicequities_lastsale_itch_v1_2_11.price_on_exchange.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Price On Exchange
nasdaq_nordicequities_lastsale_itch_v1_2_11.price_on_exchange.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_lastsale_itch_v1_2_11.price_on_exchange.size
  local range = buffer(offset, length)
  local raw = nasdaq_nordicequities_lastsale_itch_v1_2_11.price_on_exchange.parse(range)
  local value = nasdaq_nordicequities_lastsale_itch_v1_2_11.price_on_exchange.translate(raw)
  local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.price_on_exchange.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.price_on_exchange, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Otc: Execution price with runtime decimal places

nasdaq_nordicequities_lastsale_itch_v1_2_11.price_otc = {}

-- Size: Price Otc
nasdaq_nordicequities_lastsale_itch_v1_2_11.price_otc.size = 8

-- Parse: Price Otc
nasdaq_nordicequities_lastsale_itch_v1_2_11.price_otc.parse = TvbRange.uint64

-- Display: Price Otc
nasdaq_nordicequities_lastsale_itch_v1_2_11.price_otc.display = function(value)
  return "Price Otc: "..value
end

-- Dissect: Price Otc
nasdaq_nordicequities_lastsale_itch_v1_2_11.price_otc.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_lastsale_itch_v1_2_11.price_otc.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_lastsale_itch_v1_2_11.price_otc.parse(range)
  local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.price_otc.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.price_otc, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity: Execution quantity with runtime decimal places

nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity = {}

-- Size: Quantity
nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity.size = 8

-- Parse: Quantity
nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity.parse = TvbRange.uint64

-- Display: Quantity
nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity.parse(range)
  local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity Fraction: Number of fractional digits in Quantity

nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity_fraction = {}

-- Size: Quantity Fraction
nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity_fraction.size = 1

-- Parse: Quantity Fraction
nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity_fraction.parse = TvbRange.uint

-- Display: Quantity Fraction
nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity_fraction.display = function(value)
  return "Quantity Fraction: "..value
end

-- Dissect: Quantity Fraction
nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity_fraction.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity_fraction.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity_fraction.parse(range)
  local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity_fraction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.quantity_fraction, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity In Measurement Unit: Quantity expressed in measurement units

nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity_in_measurement_unit = {}

-- Size: Quantity In Measurement Unit
nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity_in_measurement_unit.size = 8

-- Parse: Quantity In Measurement Unit
nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity_in_measurement_unit.parse = TvbRange.uint64

-- Display: Quantity In Measurement Unit
nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity_in_measurement_unit.display = function(value)
  return "Quantity In Measurement Unit: "..value
end

-- Dissect: Quantity In Measurement Unit
nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity_in_measurement_unit.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity_in_measurement_unit.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity_in_measurement_unit.parse(range)
  local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity_in_measurement_unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.quantity_in_measurement_unit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity In Measurement Unit Fraction: Number of fractional digits in Quantity in measurement
-- unit

nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity_in_measurement_unit_fraction = {}

-- Size: Quantity In Measurement Unit Fraction
nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity_in_measurement_unit_fraction.size = 1

-- Parse: Quantity In Measurement Unit Fraction
nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity_in_measurement_unit_fraction.parse = TvbRange.uint

-- Display: Quantity In Measurement Unit Fraction
nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity_in_measurement_unit_fraction.display = function(value)
  return "Quantity In Measurement Unit Fraction: "..value
end

-- Dissect: Quantity In Measurement Unit Fraction
nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity_in_measurement_unit_fraction.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity_in_measurement_unit_fraction.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity_in_measurement_unit_fraction.parse(range)
  local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity_in_measurement_unit_fraction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.quantity_in_measurement_unit_fraction, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of the first message to follow this header

nasdaq_nordicequities_lastsale_itch_v1_2_11.sequence_number = {}

-- Size: Sequence Number
nasdaq_nordicequities_lastsale_itch_v1_2_11.sequence_number.size = 8

-- Parse: Sequence Number
nasdaq_nordicequities_lastsale_itch_v1_2_11.sequence_number.parse = TvbRange.uint64

-- Display: Sequence Number
nasdaq_nordicequities_lastsale_itch_v1_2_11.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
nasdaq_nordicequities_lastsale_itch_v1_2_11.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_lastsale_itch_v1_2_11.sequence_number.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_lastsale_itch_v1_2_11.sequence_number.parse(range)
  local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session: Identity of the multicast session

nasdaq_nordicequities_lastsale_itch_v1_2_11.session = {}

-- Size: Session
nasdaq_nordicequities_lastsale_itch_v1_2_11.session.size = 10

-- Display: Session
nasdaq_nordicequities_lastsale_itch_v1_2_11.session.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Session: No Value"
  end

  return "Session: "..value
end

-- Dissect: Session
nasdaq_nordicequities_lastsale_itch_v1_2_11.session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_lastsale_itch_v1_2_11.session.size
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

  local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Third Country Trading Venue Of Execution: Mic code of a third country execution venue

nasdaq_nordicequities_lastsale_itch_v1_2_11.third_country_trading_venue_of_execution = {}

-- Size: Third Country Trading Venue Of Execution
nasdaq_nordicequities_lastsale_itch_v1_2_11.third_country_trading_venue_of_execution.size = 4

-- Display: Third Country Trading Venue Of Execution
nasdaq_nordicequities_lastsale_itch_v1_2_11.third_country_trading_venue_of_execution.display = function(value)
  return "Third Country Trading Venue Of Execution: "..value
end

-- Dissect: Third Country Trading Venue Of Execution
nasdaq_nordicequities_lastsale_itch_v1_2_11.third_country_trading_venue_of_execution.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_lastsale_itch_v1_2_11.third_country_trading_venue_of_execution.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.third_country_trading_venue_of_execution.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.third_country_trading_venue_of_execution, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Nanoseconds since midnight, the publication time

nasdaq_nordicequities_lastsale_itch_v1_2_11.timestamp = {}

-- Size: Timestamp
nasdaq_nordicequities_lastsale_itch_v1_2_11.timestamp.size = 8

-- Parse: Timestamp
nasdaq_nordicequities_lastsale_itch_v1_2_11.timestamp.parse = TvbRange.uint64

-- Display: Timestamp
nasdaq_nordicequities_lastsale_itch_v1_2_11.timestamp.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if nasdaq_nordicequities_lastsale_itch_v1_2_11.timestamp_format == 0 then
    return "Timestamp: "..value
  end

  -- Parse nanoseconds since midnight
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  -- Full datetime mode (the day the frame that carried it settled on)
  if nasdaq_nordicequities_lastsale_itch_v1_2_11.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      local format = nasdaq_nordicequities_lastsale_itch_v1_2_11.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", nanoseconds)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", nanoseconds)
end

-- Dissect: Timestamp
nasdaq_nordicequities_lastsale_itch_v1_2_11.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_lastsale_itch_v1_2_11.timestamp.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_lastsale_itch_v1_2_11.timestamp.parse(range)
  local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.timestamp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tracking Number: Nasdaq Nordic internal tracking number

nasdaq_nordicequities_lastsale_itch_v1_2_11.tracking_number = {}

-- Size: Tracking Number
nasdaq_nordicequities_lastsale_itch_v1_2_11.tracking_number.size = 2

-- Parse: Tracking Number
nasdaq_nordicequities_lastsale_itch_v1_2_11.tracking_number.parse = TvbRange.uint

-- Display: Tracking Number
nasdaq_nordicequities_lastsale_itch_v1_2_11.tracking_number.display = function(value)
  return "Tracking Number: "..value
end

-- Dissect: Tracking Number
nasdaq_nordicequities_lastsale_itch_v1_2_11.tracking_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_lastsale_itch_v1_2_11.tracking_number.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_lastsale_itch_v1_2_11.tracking_number.parse(range)
  local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.tracking_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.tracking_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Type: Type of negotiated trade

nasdaq_nordicequities_lastsale_itch_v1_2_11.trade_type = {}

-- Size: Trade Type
nasdaq_nordicequities_lastsale_itch_v1_2_11.trade_type.size = 1

-- Parse: Trade Type
nasdaq_nordicequities_lastsale_itch_v1_2_11.trade_type.parse = TvbRange.string

-- Display: Trade Type
nasdaq_nordicequities_lastsale_itch_v1_2_11.trade_type.labels = {
  ["1"] = "Trade Type: Standard Trade (1)",
  ["2"] = "Trade Type: Non Standard Settlement (2)",
  ["3"] = "Trade Type: Exchange Granted Trade (3)",
  ["5"] = "Trade Type: Portfolio Trade (5)",
  ["6"] = "Trade Type: Volume Weighted Average Price Trade (6)",
  ["8"] = "Trade Type: Pre Opening Trade (8)",
  ["D"] = "Trade Type: Standard Routed Trade (D)",
  ["E"] = "Trade Type: Standard Routed Dark Trade (E)",
  ["F"] = "Trade Type: Standard Dark Trade (F)",
  ["G"] = "Trade Type: Standard Auction On Demand Trade (G)",
  ["H"] = "Trade Type: Standard Trade At Closing Trade (H)",
  ["I"] = "Trade Type: Contingent Trade (I)",
  ["N"] = "Trade Type: Non Price Forming Trade (N)",
  ["V"] = "Trade Type: Auction Volume Discovery (V)",
  ["9"] = "Trade Type: Otc Standard Trade (9)",
  ["A"] = "Trade Type: Otc Non Standard Trade (A)",
  ["B"] = "Trade Type: Si Standard Trade (B)",
  ["C"] = "Trade Type: Si Non Standard Trade (C)",
  ["O"] = "Trade Type: Otc Loan Payment (O)",
  ["P"] = "Trade Type: Otc Primary Transaction (P)",
}

nasdaq_nordicequities_lastsale_itch_v1_2_11.trade_type.display = function(value)
  return nasdaq_nordicequities_lastsale_itch_v1_2_11.trade_type.labels[value] or "Trade Type: Unknown("..value..")"
end

-- Dissect: Trade Type
nasdaq_nordicequities_lastsale_itch_v1_2_11.trade_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_lastsale_itch_v1_2_11.trade_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_lastsale_itch_v1_2_11.trade_type.parse(range)
  local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.trade_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.trade_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transaction Identifier Code: Trade match id assigned to each trade

nasdaq_nordicequities_lastsale_itch_v1_2_11.transaction_identifier_code = {}

-- Size: Transaction Identifier Code
nasdaq_nordicequities_lastsale_itch_v1_2_11.transaction_identifier_code.size = 10

-- Display: Transaction Identifier Code
nasdaq_nordicequities_lastsale_itch_v1_2_11.transaction_identifier_code.display = function(value)
  return "Transaction Identifier Code: "..value
end

-- Dissect: Transaction Identifier Code
nasdaq_nordicequities_lastsale_itch_v1_2_11.transaction_identifier_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_lastsale_itch_v1_2_11.transaction_identifier_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.transaction_identifier_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.transaction_identifier_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transaction To Be Cleared: Whether the transaction is to be cleared

nasdaq_nordicequities_lastsale_itch_v1_2_11.transaction_to_be_cleared = {}

-- Size: Transaction To Be Cleared
nasdaq_nordicequities_lastsale_itch_v1_2_11.transaction_to_be_cleared.size = 1

-- Parse: Transaction To Be Cleared
nasdaq_nordicequities_lastsale_itch_v1_2_11.transaction_to_be_cleared.parse = TvbRange.string

-- Display: Transaction To Be Cleared
nasdaq_nordicequities_lastsale_itch_v1_2_11.transaction_to_be_cleared.labels = {
  ["Y"] = "Transaction To Be Cleared: Yes (Y)",
  ["N"] = "Transaction To Be Cleared: No (N)",
}

nasdaq_nordicequities_lastsale_itch_v1_2_11.transaction_to_be_cleared.display = function(value)
  return nasdaq_nordicequities_lastsale_itch_v1_2_11.transaction_to_be_cleared.labels[value] or "Transaction To Be Cleared: Unknown("..value..")"
end

-- Dissect: Transaction To Be Cleared
nasdaq_nordicequities_lastsale_itch_v1_2_11.transaction_to_be_cleared.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_lastsale_itch_v1_2_11.transaction_to_be_cleared.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_lastsale_itch_v1_2_11.transaction_to_be_cleared.parse(range)
  local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.transaction_to_be_cleared.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.transaction_to_be_cleared, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Type: Emission allowance type, for emission allowance derivatives only

nasdaq_nordicequities_lastsale_itch_v1_2_11.type = {}

-- Size: Type
nasdaq_nordicequities_lastsale_itch_v1_2_11.type.size = 4

-- Display: Type
nasdaq_nordicequities_lastsale_itch_v1_2_11.type.labels = {
  ["EUAE"] = "Type: Eua (EUAE)",
  ["CERE"] = "Type: Cer (CERE)",
  ["ERUE"] = "Type: Eru (ERUE)",
  ["EUAA"] = "Type: Euaa (EUAA)",
  ["OTHR"] = "Type: Other (OTHR)",
}

nasdaq_nordicequities_lastsale_itch_v1_2_11.type.display = function(value)
  return nasdaq_nordicequities_lastsale_itch_v1_2_11.type.labels[value] or "Type: Unknown("..value..")"
end

-- Dissect: Type
nasdaq_nordicequities_lastsale_itch_v1_2_11.type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_lastsale_itch_v1_2_11.type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Venue Of Execution: Mic code of the execution venue

nasdaq_nordicequities_lastsale_itch_v1_2_11.venue_of_execution = {}

-- Size: Venue Of Execution
nasdaq_nordicequities_lastsale_itch_v1_2_11.venue_of_execution.size = 4

-- Display: Venue Of Execution
nasdaq_nordicequities_lastsale_itch_v1_2_11.venue_of_execution.display = function(value)
  return "Venue Of Execution: "..value
end

-- Dissect: Venue Of Execution
nasdaq_nordicequities_lastsale_itch_v1_2_11.venue_of_execution.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_lastsale_itch_v1_2_11.venue_of_execution.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.venue_of_execution.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.venue_of_execution, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nasdaq NordicEquities LastSale Itch 1.2.11
-----------------------------------------------------------------------

-- ***********************************************************************
-- Otc Trade Message: Relays over the counter and systematic internaliser trade transactions

nasdaq_nordicequities_lastsale_itch_v1_2_11.otc_trade_message = {}

-- Size: Otc Trade Message
nasdaq_nordicequities_lastsale_itch_v1_2_11.otc_trade_message.size =
  nasdaq_nordicequities_lastsale_itch_v1_2_11.timestamp.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.tracking_number.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.instrument_identification_code_type.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.instrument_identification_code.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.agreement_date.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.agreement_time.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.price_otc.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.price_fraction.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.price_notation.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.price_currency.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity_fraction.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.notation_of_the_quantity_in_measurement_unit.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity_in_measurement_unit.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity_in_measurement_unit_fraction.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.venue_of_execution.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.notional_amount.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.notional_amount_fraction.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.notional_currency.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.type.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.transaction_identifier_code.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.mmt_trade_flags.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.transaction_to_be_cleared.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.trade_type.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.third_country_trading_venue_of_execution.size

-- Display: Otc Trade Message
nasdaq_nordicequities_lastsale_itch_v1_2_11.otc_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Otc Trade Message
nasdaq_nordicequities_lastsale_itch_v1_2_11.otc_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nordicequities_lastsale_itch_v1_2_11.timestamp.dissect(buffer, index, packet, parent)

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nordicequities_lastsale_itch_v1_2_11.tracking_number.dissect(buffer, index, packet, parent)

  -- Instrument Identification Code Type: Alpha
  index, instrument_identification_code_type = nasdaq_nordicequities_lastsale_itch_v1_2_11.instrument_identification_code_type.dissect(buffer, index, packet, parent)

  -- Instrument Identification Code: Alpha-numeric
  index, instrument_identification_code = nasdaq_nordicequities_lastsale_itch_v1_2_11.instrument_identification_code.dissect(buffer, index, packet, parent)

  -- Agreement Date: Date
  index, agreement_date = nasdaq_nordicequities_lastsale_itch_v1_2_11.agreement_date.dissect(buffer, index, packet, parent)

  -- Agreement Time: Time
  index, agreement_time = nasdaq_nordicequities_lastsale_itch_v1_2_11.agreement_time.dissect(buffer, index, packet, parent)

  -- Price Otc: Integer (18/n)
  index, price_otc = nasdaq_nordicequities_lastsale_itch_v1_2_11.price_otc.dissect(buffer, index, packet, parent)

  -- Price Fraction: Integer
  index, price_fraction = nasdaq_nordicequities_lastsale_itch_v1_2_11.price_fraction.dissect(buffer, index, packet, parent)

  -- Price Notation: Alpha
  index, price_notation = nasdaq_nordicequities_lastsale_itch_v1_2_11.price_notation.dissect(buffer, index, packet, parent)

  -- Price Currency: Alpha-numeric
  index, price_currency = nasdaq_nordicequities_lastsale_itch_v1_2_11.price_currency.dissect(buffer, index, packet, parent)

  -- Quantity: Integer (18/n)
  index, quantity = nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity.dissect(buffer, index, packet, parent)

  -- Quantity Fraction: Integer
  index, quantity_fraction = nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity_fraction.dissect(buffer, index, packet, parent)

  -- Notation Of The Quantity In Measurement Unit: Alpha-numeric
  index, notation_of_the_quantity_in_measurement_unit = nasdaq_nordicequities_lastsale_itch_v1_2_11.notation_of_the_quantity_in_measurement_unit.dissect(buffer, index, packet, parent)

  -- Quantity In Measurement Unit: Integer (18/n)
  index, quantity_in_measurement_unit = nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity_in_measurement_unit.dissect(buffer, index, packet, parent)

  -- Quantity In Measurement Unit Fraction: Integer
  index, quantity_in_measurement_unit_fraction = nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity_in_measurement_unit_fraction.dissect(buffer, index, packet, parent)

  -- Venue Of Execution: Alpha-numeric
  index, venue_of_execution = nasdaq_nordicequities_lastsale_itch_v1_2_11.venue_of_execution.dissect(buffer, index, packet, parent)

  -- Notional Amount: Integer (18/17)
  index, notional_amount = nasdaq_nordicequities_lastsale_itch_v1_2_11.notional_amount.dissect(buffer, index, packet, parent)

  -- Notional Amount Fraction: Integer
  index, notional_amount_fraction = nasdaq_nordicequities_lastsale_itch_v1_2_11.notional_amount_fraction.dissect(buffer, index, packet, parent)

  -- Notional Currency: Alpha-numeric
  index, notional_currency = nasdaq_nordicequities_lastsale_itch_v1_2_11.notional_currency.dissect(buffer, index, packet, parent)

  -- Type: Alpha-numeric
  index, type = nasdaq_nordicequities_lastsale_itch_v1_2_11.type.dissect(buffer, index, packet, parent)

  -- Transaction Identifier Code: Alpha-numeric
  index, transaction_identifier_code = nasdaq_nordicequities_lastsale_itch_v1_2_11.transaction_identifier_code.dissect(buffer, index, packet, parent)

  -- Mmt Trade Flags: Alpha-numeric
  index, mmt_trade_flags = nasdaq_nordicequities_lastsale_itch_v1_2_11.mmt_trade_flags.dissect(buffer, index, packet, parent)

  -- Transaction To Be Cleared: Alpha
  index, transaction_to_be_cleared = nasdaq_nordicequities_lastsale_itch_v1_2_11.transaction_to_be_cleared.dissect(buffer, index, packet, parent)

  -- Trade Type: Alpha-numeric
  index, trade_type = nasdaq_nordicequities_lastsale_itch_v1_2_11.trade_type.dissect(buffer, index, packet, parent)

  -- Third Country Trading Venue Of Execution: Alpha-numeric
  index, third_country_trading_venue_of_execution = nasdaq_nordicequities_lastsale_itch_v1_2_11.third_country_trading_venue_of_execution.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Otc Trade Message
nasdaq_nordicequities_lastsale_itch_v1_2_11.otc_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.otc_trade_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_lastsale_itch_v1_2_11.otc_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.otc_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_lastsale_itch_v1_2_11.otc_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- On Exchange Trade Message: Relays on exchange trade transactions executed or deferred to the
-- current business day

nasdaq_nordicequities_lastsale_itch_v1_2_11.on_exchange_trade_message = {}

-- Size: On Exchange Trade Message
nasdaq_nordicequities_lastsale_itch_v1_2_11.on_exchange_trade_message.size =
  nasdaq_nordicequities_lastsale_itch_v1_2_11.timestamp.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.tracking_number.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.order_book.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.execution_date.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.execution_time.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.agreement_date.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.agreement_time.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.price_on_exchange.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.venue_of_execution.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.transaction_identifier_code.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.mmt_trade_flags.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.trade_type.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.mpid_buyer.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.mpid_seller.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.transaction_to_be_cleared.size

-- Display: On Exchange Trade Message
nasdaq_nordicequities_lastsale_itch_v1_2_11.on_exchange_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: On Exchange Trade Message
nasdaq_nordicequities_lastsale_itch_v1_2_11.on_exchange_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nordicequities_lastsale_itch_v1_2_11.timestamp.dissect(buffer, index, packet, parent)

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nordicequities_lastsale_itch_v1_2_11.tracking_number.dissect(buffer, index, packet, parent)

  -- Order Book: Integer
  index, order_book = nasdaq_nordicequities_lastsale_itch_v1_2_11.order_book.dissect(buffer, index, packet, parent)

  -- Execution Date: Date
  index, execution_date = nasdaq_nordicequities_lastsale_itch_v1_2_11.execution_date.dissect(buffer, index, packet, parent)

  -- Execution Time: Time
  index, execution_time = nasdaq_nordicequities_lastsale_itch_v1_2_11.execution_time.dissect(buffer, index, packet, parent)

  -- Agreement Date: Date
  index, agreement_date = nasdaq_nordicequities_lastsale_itch_v1_2_11.agreement_date.dissect(buffer, index, packet, parent)

  -- Agreement Time: Time
  index, agreement_time = nasdaq_nordicequities_lastsale_itch_v1_2_11.agreement_time.dissect(buffer, index, packet, parent)

  -- Price On Exchange: Price (6)
  index, price_on_exchange = nasdaq_nordicequities_lastsale_itch_v1_2_11.price_on_exchange.dissect(buffer, index, packet, parent)

  -- Quantity: Integer (18/n)
  index, quantity = nasdaq_nordicequities_lastsale_itch_v1_2_11.quantity.dissect(buffer, index, packet, parent)

  -- Venue Of Execution: Alpha-numeric
  index, venue_of_execution = nasdaq_nordicequities_lastsale_itch_v1_2_11.venue_of_execution.dissect(buffer, index, packet, parent)

  -- Transaction Identifier Code: Alpha-numeric
  index, transaction_identifier_code = nasdaq_nordicequities_lastsale_itch_v1_2_11.transaction_identifier_code.dissect(buffer, index, packet, parent)

  -- Mmt Trade Flags: Alpha-numeric
  index, mmt_trade_flags = nasdaq_nordicequities_lastsale_itch_v1_2_11.mmt_trade_flags.dissect(buffer, index, packet, parent)

  -- Trade Type: Alpha-numeric
  index, trade_type = nasdaq_nordicequities_lastsale_itch_v1_2_11.trade_type.dissect(buffer, index, packet, parent)

  -- Mpid Buyer: Alpha-numeric
  index, mpid_buyer = nasdaq_nordicequities_lastsale_itch_v1_2_11.mpid_buyer.dissect(buffer, index, packet, parent)

  -- Mpid Seller: Alpha-numeric
  index, mpid_seller = nasdaq_nordicequities_lastsale_itch_v1_2_11.mpid_seller.dissect(buffer, index, packet, parent)

  -- Transaction To Be Cleared: Alpha
  index, transaction_to_be_cleared = nasdaq_nordicequities_lastsale_itch_v1_2_11.transaction_to_be_cleared.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: On Exchange Trade Message
nasdaq_nordicequities_lastsale_itch_v1_2_11.on_exchange_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.on_exchange_trade_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_lastsale_itch_v1_2_11.on_exchange_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.on_exchange_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_lastsale_itch_v1_2_11.on_exchange_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Adjusted Closing Price Message: Adjusted closing price disseminated for all active symbols at the
-- start of each trading day

nasdaq_nordicequities_lastsale_itch_v1_2_11.adjusted_closing_price_message = {}

-- Size: Adjusted Closing Price Message
nasdaq_nordicequities_lastsale_itch_v1_2_11.adjusted_closing_price_message.size =
  nasdaq_nordicequities_lastsale_itch_v1_2_11.timestamp.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.tracking_number.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.order_book.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.adjusted_closing_price.size

-- Display: Adjusted Closing Price Message
nasdaq_nordicequities_lastsale_itch_v1_2_11.adjusted_closing_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Adjusted Closing Price Message
nasdaq_nordicequities_lastsale_itch_v1_2_11.adjusted_closing_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nordicequities_lastsale_itch_v1_2_11.timestamp.dissect(buffer, index, packet, parent)

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nordicequities_lastsale_itch_v1_2_11.tracking_number.dissect(buffer, index, packet, parent)

  -- Order Book: Integer
  index, order_book = nasdaq_nordicequities_lastsale_itch_v1_2_11.order_book.dissect(buffer, index, packet, parent)

  -- Adjusted Closing Price: Price (6)
  index, adjusted_closing_price = nasdaq_nordicequities_lastsale_itch_v1_2_11.adjusted_closing_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Adjusted Closing Price Message
nasdaq_nordicequities_lastsale_itch_v1_2_11.adjusted_closing_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.adjusted_closing_price_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_lastsale_itch_v1_2_11.adjusted_closing_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.adjusted_closing_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_lastsale_itch_v1_2_11.adjusted_closing_price_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

nasdaq_nordicequities_lastsale_itch_v1_2_11.payload = {}

-- Dispatch: Payload
nasdaq_nordicequities_lastsale_itch_v1_2_11.payload.dispatch = {
  ["G"] = nasdaq_nordicequities_lastsale_itch_v1_2_11.adjusted_closing_price_message.dissect,
  ["T"] = nasdaq_nordicequities_lastsale_itch_v1_2_11.on_exchange_trade_message.dissect,
  ["Z"] = nasdaq_nordicequities_lastsale_itch_v1_2_11.otc_trade_message.dissect,
}

-- Dissect: Payload
nasdaq_nordicequities_lastsale_itch_v1_2_11.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nasdaq_nordicequities_lastsale_itch_v1_2_11.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Mold Udp 64 Message Header

nasdaq_nordicequities_lastsale_itch_v1_2_11.message_header = {}

-- Size: Message Header
nasdaq_nordicequities_lastsale_itch_v1_2_11.message_header.size =
  nasdaq_nordicequities_lastsale_itch_v1_2_11.message_length.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.message_type.size

-- Display: Message Header
nasdaq_nordicequities_lastsale_itch_v1_2_11.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nasdaq_nordicequities_lastsale_itch_v1_2_11.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = nasdaq_nordicequities_lastsale_itch_v1_2_11.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 3 values
  index, message_type = nasdaq_nordicequities_lastsale_itch_v1_2_11.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nasdaq_nordicequities_lastsale_itch_v1_2_11.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.message_header, buffer(offset, 0))
    local index = nasdaq_nordicequities_lastsale_itch_v1_2_11.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_lastsale_itch_v1_2_11.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Mold Udp64 Message

nasdaq_nordicequities_lastsale_itch_v1_2_11.message = {}

-- Read runtime size of: Message
nasdaq_nordicequities_lastsale_itch_v1_2_11.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 2):uint()

  return message_length + 2
end

-- Display: Message
nasdaq_nordicequities_lastsale_itch_v1_2_11.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nasdaq_nordicequities_lastsale_itch_v1_2_11.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and nasdaq_nordicequities_lastsale_itch_v1_2_11.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.message_sequence_number, UInt64.new(nasdaq_nordicequities_lastsale_itch_v1_2_11.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = nasdaq_nordicequities_lastsale_itch_v1_2_11.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Payload: Runtime Type with 3 branches
  index = nasdaq_nordicequities_lastsale_itch_v1_2_11.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
nasdaq_nordicequities_lastsale_itch_v1_2_11.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = nasdaq_nordicequities_lastsale_itch_v1_2_11.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.message, buffer(offset, 0))
    local current = nasdaq_nordicequities_lastsale_itch_v1_2_11.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_nordicequities_lastsale_itch_v1_2_11.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- End Of Session: Mold Udp64 end of session

nasdaq_nordicequities_lastsale_itch_v1_2_11.end_of_session = {}

-- Display: End Of Session
nasdaq_nordicequities_lastsale_itch_v1_2_11.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
nasdaq_nordicequities_lastsale_itch_v1_2_11.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Heartbeat: Mold Udp64 heartbeat

nasdaq_nordicequities_lastsale_itch_v1_2_11.heartbeat = {}

-- Display: Heartbeat
nasdaq_nordicequities_lastsale_itch_v1_2_11.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
nasdaq_nordicequities_lastsale_itch_v1_2_11.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

nasdaq_nordicequities_lastsale_itch_v1_2_11.messages = {}

-- Dispatch: Messages
nasdaq_nordicequities_lastsale_itch_v1_2_11.messages.dispatch = {
  [0] = nasdaq_nordicequities_lastsale_itch_v1_2_11.heartbeat.dissect,
  [65535] = nasdaq_nordicequities_lastsale_itch_v1_2_11.end_of_session.dissect,
}

-- Dissect: Messages
nasdaq_nordicequities_lastsale_itch_v1_2_11.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = nasdaq_nordicequities_lastsale_itch_v1_2_11.messages.dispatch[message_count]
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
    offset = nasdaq_nordicequities_lastsale_itch_v1_2_11.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header: Itch Mold Udp 64 Packet Header

nasdaq_nordicequities_lastsale_itch_v1_2_11.packet_header = {}

-- Size: Packet Header
nasdaq_nordicequities_lastsale_itch_v1_2_11.packet_header.size =
  nasdaq_nordicequities_lastsale_itch_v1_2_11.session.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.sequence_number.size + 
  nasdaq_nordicequities_lastsale_itch_v1_2_11.message_count.size

-- Display: Packet Header
nasdaq_nordicequities_lastsale_itch_v1_2_11.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nasdaq_nordicequities_lastsale_itch_v1_2_11.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session: 10 Byte Ascii String
  index, session = nasdaq_nordicequities_lastsale_itch_v1_2_11.session.dissect(buffer, index, packet, parent)

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = nasdaq_nordicequities_lastsale_itch_v1_2_11.sequence_number.dissect(buffer, index, packet, parent)

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = nasdaq_nordicequities_lastsale_itch_v1_2_11.message_count.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  nasdaq_nordicequities_lastsale_itch_v1_2_11.packet_sequence = sequence_number

  return index
end

-- Dissect: Packet Header
nasdaq_nordicequities_lastsale_itch_v1_2_11.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.fields.packet_header, buffer(offset, 0))
    local index = nasdaq_nordicequities_lastsale_itch_v1_2_11.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_lastsale_itch_v1_2_11.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_lastsale_itch_v1_2_11.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Itch Mold Udp 64 Packet

nasdaq_nordicequities_lastsale_itch_v1_2_11.packet = {}

-- Verify required size of Udp packet
nasdaq_nordicequities_lastsale_itch_v1_2_11.packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_nordicequities_lastsale_itch_v1_2_11.packet_header.size
end

-- Dissect Packet
nasdaq_nordicequities_lastsale_itch_v1_2_11.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 3 fields
  index, packet_header = nasdaq_nordicequities_lastsale_itch_v1_2_11.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 2, 2):uint()

  -- Messages: Runtime Type with 3 branches
  index = nasdaq_nordicequities_lastsale_itch_v1_2_11.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.init()
end

-- Dissector for Nasdaq NordicEquities LastSale Itch 1.2.11
function omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nasdaq_nordicequities_lastsale_itch_v1_2_11, buffer(), omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.description, "("..buffer:len().." Bytes)")
  return nasdaq_nordicequities_lastsale_itch_v1_2_11.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nasdaq NordicEquities LastSale Itch 1.2.11 (Udp)
local function omi_nasdaq_nordicequities_lastsale_itch_v1_2_11_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_nordicequities_lastsale_itch_v1_2_11.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_nordicequities_lastsale_itch_v1_2_11
  omi_nasdaq_nordicequities_lastsale_itch_v1_2_11.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Nasdaq NordicEquities LastSale Itch 1.2.11
omi_nasdaq_nordicequities_lastsale_itch_v1_2_11:register_heuristic("udp", omi_nasdaq_nordicequities_lastsale_itch_v1_2_11_udp_heuristic)

-- Register Nasdaq NordicEquities LastSale Itch 1.2.11 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nasdaq_nordicequities_lastsale_itch_v1_2_11)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
--   Version: 1.2.11
--   Date: Tuesday, June 2, 2026
--   Specification: Nordic-Equity-Last-Sale-1.2.11.pdf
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
