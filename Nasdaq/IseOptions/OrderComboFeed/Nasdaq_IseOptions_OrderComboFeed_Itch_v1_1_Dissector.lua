-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nasdaq IseOptions OrderComboFeed Itch 1.1 Protocol
local omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1 = Proto("Omi.Nasdaq.IseOptions.OrderComboFeed.Itch.v1.1", "Nasdaq IseOptions OrderComboFeed Itch 1.1")

-- Protocol table
local nasdaq_iseoptions_ordercombofeed_itch_v1_1 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nasdaq IseOptions OrderComboFeed Itch 1.1 Fields
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.auction_event = ProtoField.new("Auction Event", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.auctionevent", ftypes.STRING, nil, nil, nil, "‘S’ = Start ‘U’ = Auction Update ‘E’ = End of Auction")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.auction_id = ProtoField.new("Auction Id", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.auctionid", ftypes.UINT32, nil, nil, nil, "Integer which uniquely identifies the auction.")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.auction_response = ProtoField.new("Auction Response", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.auctionresponse", ftypes.STRING, nil, nil, nil, "Auction Response information")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.auction_type = ProtoField.new("Auction Type", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.auctiontype", ftypes.STRING, nil, nil, nil, "‘E’ = Exposure ‘C’ = Facilitation ‘S’ = Solicitation ‘P’ = PIM")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.cmta = ProtoField.new("Cmta", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.cmta", ftypes.STRING, nil, nil, nil, "Spaces when not set")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.current_day = ProtoField.new("Current Day", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.currentday", ftypes.UINT8, nil, nil, nil, "The current calendar day, with values 1 to 31 inclusive.")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.current_month = ProtoField.new("Current Month", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.currentmonth", ftypes.UINT8, nil, nil, nil, "The current calendar month, with values 1 to 12 inclusive, January=1, etc.")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.current_trading_state = ProtoField.new("Current Trading State", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.currenttradingstate", ftypes.STRING, nil, nil, nil, "Reflects the current trading state for the strategy on the ISE market.")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.current_year = ProtoField.new("Current Year", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.currentyear", ftypes.UINT16, nil, nil, nil, "The current calendar year (example: 2016).")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.event_code = ProtoField.new("Event Code", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.eventcode", ftypes.STRING, nil, nil, nil, "Refer to System Event Codes below")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.exec_flag = ProtoField.new("Exec Flag", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.execflag", ftypes.STRING, nil, nil, nil, "‘N’ = None ‘A’ = AON")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.expiration_day = ProtoField.new("Expiration Day", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.expirationday", ftypes.UINT8, nil, nil, nil, "Day of the Month of expiration (1-31)")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.expiration_month = ProtoField.new("Expiration Month", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.expirationmonth", ftypes.UINT8, nil, nil, nil, "Expiration Month of the option (1-12)")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.expiration_year = ProtoField.new("Expiration Year", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.expirationyear", ftypes.UINT8, nil, nil, nil, "Last two digits of the year of the option expiration")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.explicit_strike_price = ProtoField.new("Explicit Strike Price", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.explicitstrikeprice", ftypes.DOUBLE, nil, nil, nil, "Denotes the explicit strike price of the option. Refer to Data Types for field processing notes.")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.giveup = ProtoField.new("Giveup", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.giveup", ftypes.STRING, nil, nil, nil, "Spaces when not set")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.leg_id = ProtoField.new("Leg Id", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.legid", ftypes.UINT8, nil, nil, nil, "Leg identifier within this strategy. This is an exchange-assigned 0-based index. E.g. Nth leg has LegId=N-1.")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.leg_information = ProtoField.new("Leg Information", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.leginformation", ftypes.STRING)
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.leg_ratio = ProtoField.new("Leg Ratio", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.legratio", ftypes.UINT32)
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.leg_side = ProtoField.new("Leg Side", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.legside", ftypes.STRING, nil, nil, nil, "Indicates the side of the leg")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.message_count = ProtoField.new("Message Count", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages to follow this header")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.message_length = ProtoField.new("Message Length", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.messagelength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.message_type = ProtoField.new("Message Type", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.number_of_legs = ProtoField.new("Number Of Legs", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.numberoflegs", ftypes.UINT8, nil, nil, nil, "Number of legs in the strategy NOTE: Leg field offsets below are an equation, where “n” is the zero based leg number (0, 1, …)")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.number_of_responses = ProtoField.new("Number Of Responses", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.numberofresponses", ftypes.UINT8, nil, nil, nil, "Number of auction Responses. Next two fields repeat that number of times. Allowable values for this field are 0 or 1.")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.open_state = ProtoField.new("Open State", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.openstate", ftypes.STRING, nil, nil, nil, "Reflects the current eligibility for auto execution of the options security in the options market.")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.option_id = ProtoField.new("Option Id", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.optionid", ftypes.UINT32, nil, nil, nil, "ISE’s Option ID for this leg, valid for the trading day. The same ID as the corresponding Option in the Options Directory Message. Zero (0) for Stock Leg.")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.option_type = ProtoField.new("Option Type", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.optiontype", ftypes.STRING, nil, nil, nil, "Option Type:")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.order_capacity = ProtoField.new("Order Capacity", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.ordercapacity", ftypes.STRING, nil, nil, nil, "Order Capacity value")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.order_type = ProtoField.new("Order Type", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.ordertype", ftypes.STRING)
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.owner_id = ProtoField.new("Owner Id", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.ownerid", ftypes.STRING, nil, nil, nil, "Spaces when not set")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.price = ProtoField.new("Price", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.price", ftypes.DOUBLE, nil, nil, nil, "Price of the order in fixed point format with 6 whole number places followed by 4 decimal digits.")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.response_price = ProtoField.new("Response Price", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.responseprice", ftypes.DOUBLE, nil, nil, nil, "Price of the auction response in fixed point format with 6 whole number places followed by 4 decimal digits. The response, if shown (zero if not shown) is the best response on the contra side.")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.response_size = ProtoField.new("Response Size", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.responsesize", ftypes.UINT32, nil, nil, nil, "Size of the auction response (zero if not shown).")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.scope = ProtoField.new("Scope", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.scope", ftypes.STRING, nil, nil, nil, "Scope value")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.security_symbol = ProtoField.new("Security Symbol", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.securitysymbol", ftypes.STRING, nil, nil, nil, "Denotes the option root symbol (security symbol)")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.sequence_number = ProtoField.new("Sequence Number", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.sequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the first message to follow this header")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.session = ProtoField.new("Session", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.session", ftypes.STRING, nil, nil, nil, "Identity of the multicast session")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.side = ProtoField.new("Side", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.side", ftypes.STRING, nil, nil, nil, "‘B’ = Bid ‘A’ = Offer (Ask) ‘ ’ (blank) = not set (hidden)")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.size = ProtoField.new("Size", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.size", ftypes.UINT32, nil, nil, nil, "Size of the order")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.source = ProtoField.new("Source", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.source", ftypes.UINT8, nil, nil, nil, "Identifies the source of the Strategy, valid for the trading day")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.strategy_id = ProtoField.new("Strategy Id", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.strategyid", ftypes.UINT32, nil, nil, nil, "ISE’s Strategy ID assigned daily, valid while there are any open complex orders for the day")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.strategy_type = ProtoField.new("Strategy Type", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.strategytype", ftypes.STRING, nil, nil, nil, "StrategyType value")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.sub_version = ProtoField.new("Sub Version", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.subversion", ftypes.UINT8, nil, nil, nil, "Sub-version of this interface. Currently set to 0.")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.timestamp = ProtoField.new("Timestamp", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.timestamp", ftypes.UINT64, nil, nil, nil, "The time, expressed as the number of nanoseconds after midnight.")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.underlying_symbol = ProtoField.new("Underlying Symbol", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.underlyingsymbol", ftypes.STRING, nil, nil, nil, "Underlying Symbol for the strategy. All legs in this strategy belong to this Underlying")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.version = ProtoField.new("Version", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.version", ftypes.UINT8, nil, nil, nil, "Version of this interface. Currently set to 1.")

-- Nasdaq IseOptions OrderComboFeed Itch 1.1 Framing
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.message = ProtoField.new("Message", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.message", ftypes.STRING, nil, nil, nil, "Mold Udp64 Message")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.message_header = ProtoField.new("Message Header", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.messageheader", ftypes.STRING, nil, nil, nil, "Mold Udp 64 Message Header")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.packet = ProtoField.new("Packet", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.packet", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.packet_header = ProtoField.new("Packet Header", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.packetheader", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet Header")

-- Nasdaq IseOptions OrderComboFeed 1.1 Application Messages
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.complex_strategy_auction_message = ProtoField.new("Complex Strategy Auction Message", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.complexstrategyauctionmessage", ftypes.STRING, nil, nil, nil, "This message is used to announce strategy auctions. The start of auction is announced, followed by possible updates on the auction, and announcing the end of the auction.")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.complex_strategy_directory_message = ProtoField.new("Complex Strategy Directory Message", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.complexstrategydirectorymessage", ftypes.STRING, nil, nil, nil, "Whenever a complex order is added in the system for an underlying, the order is normalized and results in either the creation of a new complex strategy or is added to an existing strategy. A Complex Strategy Message containing the strategy definition will be sent.")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.complex_strategy_order_on_book_message = ProtoField.new("Complex Strategy Order On Book Message", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.complexstrategyorderonbookmessage", ftypes.STRING, nil, nil, nil, "An Order on Book message is generated for all the following situations whenever an order free from any display restrictions is reported by the matching engine. In all such cases the order size to be displayed is as reported by the matching engine")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.strategy_open_closed_message = ProtoField.new("Strategy Open Closed Message", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.strategyopenclosedmessage", ftypes.STRING, nil, nil, nil, "The options system uses this administrative message to indicate when an strategy has completed the opening process and is now available for auto execution or when the option has closed and is no longer available for auto execution.")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.strategy_trading_action_message = ProtoField.new("Strategy Trading Action Message", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.strategytradingactionmessage", ftypes.STRING, nil, nil, nil, "ISE uses this administrative message to indicate the current trading status of a strategy within the ISE Options Market.")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.system_event_message = ProtoField.new("System Event Message", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.systemeventmessage", ftypes.STRING, nil, nil, nil, "The system event message type is used to signal a market or data feed handler event.")

-- Nasdaq IseOptions OrderComboFeed 1.1 Session Messages
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.end_of_session = ProtoField.new("End Of Session", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.endofsession", ftypes.BYTES, nil, nil, nil, "Mold Udp64 end of session")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.heartbeat = ProtoField.new("Heartbeat", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.heartbeat", ftypes.BYTES, nil, nil, nil, "Mold Udp64 heartbeat")

-- Nasdaq IseOptions OrderComboFeed Itch 1.1 Generated Fields
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.auction_response_index = ProtoField.new("Auction Response Index", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.auctionresponseindex", ftypes.UINT16)
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.leg_information_index = ProtoField.new("Leg Information Index", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.leginformationindex", ftypes.UINT16)
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.message_index = ProtoField.new("Message Index", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.messageindex", ftypes.UINT16)
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "nasdaq.iseoptions.ordercombofeed.itch.v1.1.messagesequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Nasdaq IseOptions OrderComboFeed Itch 1.1 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 },
  { 5, "DateTime America/New York", 4 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nasdaq_iseoptions_ordercombofeed_itch_v1_1.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Nasdaq IseOptions OrderComboFeed Itch 1.1 Element Dissection Options
show.repeating_groups = true
show.application_messages = true
show.structs = true
show.headers = true
show.indexes = true
show.sequences = true

-- Register Nasdaq IseOptions OrderComboFeed Itch 1.1 Show Options
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.prefs.show_application_messages then
    show.application_messages = omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.prefs.show_application_messages
  end
  if show.headers ~= omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.prefs.show_headers then
    show.headers = omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.prefs.show_headers
  end
  if show.repeating_groups ~= omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.prefs.show_repeating_groups then
    show.repeating_groups = omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.prefs.show_repeating_groups
  end
  if show.structs ~= omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.prefs.show_structs then
    show.structs = omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.prefs.show_structs
  end
  if show.indexes ~= omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.prefs.show_indexes then
    show.indexes = omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.prefs.show_indexes
  end
  if show.sequences ~= omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.prefs.show_sequences then
    show.sequences = omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.prefs.show_sequences
  end
  if nasdaq_iseoptions_ordercombofeed_itch_v1_1.timestamp_format ~= omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.prefs.timestamp_format then
    nasdaq_iseoptions_ordercombofeed_itch_v1_1.timestamp_format = omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.prefs.timestamp_format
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
-- Nasdaq IseOptions OrderComboFeed Itch 1.1 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Auction Event: ‘S’ = Start ‘U’ = Auction Update ‘E’ = End of Auction

nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_event = {}

-- Size: Auction Event
nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_event.size = 1

-- Parse: Auction Event
nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_event.parse = TvbRange.string

-- Display: Auction Event
nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_event.labels = {
  ["S"] = "Auction Event: Start (S)",
  ["U"] = "Auction Event: Auction Update (U)",
  ["E"] = "Auction Event: End Of Auction (E)",
}

nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_event.display = function(value)
  return nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_event.labels[value] or "Auction Event: Unknown("..value..")"
end

-- Dissect: Auction Event
nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_event.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_event.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_event.parse(range)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_event.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.auction_event, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Id: Integer which uniquely identifies the auction.

nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_id = {}

-- Size: Auction Id
nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_id.size = 4

-- Parse: Auction Id
nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_id.parse = TvbRange.uint

-- Display: Auction Id
nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_id.display = function(value)
  return "Auction Id: "..value
end

-- Dissect: Auction Id
nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_id.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_id.parse(range)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.auction_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Type: ‘E’ = Exposure ‘C’ = Facilitation ‘S’ = Solicitation ‘P’ = PIM

nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_type = {}

-- Size: Auction Type
nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_type.size = 1

-- Parse: Auction Type
nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_type.parse = TvbRange.string

-- Display: Auction Type
nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_type.labels = {
  ["E"] = "Auction Type: Exposure (E)",
  ["C"] = "Auction Type: Facilitation (C)",
  ["S"] = "Auction Type: Solicitation (S)",
  ["P"] = "Auction Type: Pim (P)",
}

nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_type.display = function(value)
  return nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_type.labels[value] or "Auction Type: Unknown("..value..")"
end

-- Dissect: Auction Type
nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_type.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_type.parse(range)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.auction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cmta: Spaces when not set

nasdaq_iseoptions_ordercombofeed_itch_v1_1.cmta = {}

-- Size: Cmta
nasdaq_iseoptions_ordercombofeed_itch_v1_1.cmta.size = 6

-- Display: Cmta
nasdaq_iseoptions_ordercombofeed_itch_v1_1.cmta.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Cmta: No Value"
  end

  return "Cmta: "..value
end

-- Dissect: Cmta
nasdaq_iseoptions_ordercombofeed_itch_v1_1.cmta.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.cmta.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.cmta.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Cmta: No Value"
  end

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.cmta, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Day: The current calendar day, with values 1 to 31 inclusive.

nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_day = {}

-- Size: Current Day
nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_day.size = 1

-- Parse: Current Day
nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_day.parse = TvbRange.uint

-- Display: Current Day
nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_day.display = function(value)
  return "Current Day: "..value
end

-- Dissect: Current Day
nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_day.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_day.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_day.parse(range)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_day.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.current_day, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Month: The current calendar month, with values 1 to 12 inclusive, January=1, etc.

nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_month = {}

-- Size: Current Month
nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_month.size = 1

-- Parse: Current Month
nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_month.parse = TvbRange.uint

-- Display: Current Month
nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_month.display = function(value)
  return "Current Month: "..value
end

-- Dissect: Current Month
nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_month.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_month.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_month.parse(range)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_month.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.current_month, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Trading State: Reflects the current trading state for the strategy on the ISE market.

nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_trading_state = {}

-- Size: Current Trading State
nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_trading_state.size = 1

-- Parse: Current Trading State
nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_trading_state.parse = TvbRange.string

-- Display: Current Trading State
nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_trading_state.labels = {
  ["H"] = "Current Trading State: Halt In Effect (H)",
  ["T"] = "Current Trading State: Trading Resumed (T)",
}

nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_trading_state.display = function(value)
  return nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_trading_state.labels[value] or "Current Trading State: Unknown("..value..")"
end

-- Dissect: Current Trading State
nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_trading_state.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_trading_state.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_trading_state.parse(range)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_trading_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.current_trading_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Year: The current calendar year (example: 2016).

nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_year = {}

-- Size: Current Year
nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_year.size = 2

-- Parse: Current Year
nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_year.parse = TvbRange.uint

-- Display: Current Year
nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_year.display = function(value)
  return "Current Year: "..value
end

-- Dissect: Current Year
nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_year.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_year.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_year.parse(range)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_year.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.current_year, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Code: Refer to System Event Codes below

nasdaq_iseoptions_ordercombofeed_itch_v1_1.event_code = {}

-- Size: Event Code
nasdaq_iseoptions_ordercombofeed_itch_v1_1.event_code.size = 1

-- Parse: Event Code
nasdaq_iseoptions_ordercombofeed_itch_v1_1.event_code.parse = TvbRange.string

-- Display: Event Code
nasdaq_iseoptions_ordercombofeed_itch_v1_1.event_code.labels = {
  ["O"] = "Event Code: Start Of Messages (O)",
  ["S"] = "Event Code: Start Of System Hours (S)",
  ["Q"] = "Event Code: Start Of Opening Process (Q)",
  ["N"] = "Event Code: Start Of Normal Hours Closing Process (N)",
  ["L"] = "Event Code: Start Of Late Hours Closing Process (L)",
  ["E"] = "Event Code: End Of System Hours (E)",
  ["C"] = "Event Code: End Of Messages (C)",
  ["W"] = "Event Code: End Of Wco Early Closing (W)",
}

nasdaq_iseoptions_ordercombofeed_itch_v1_1.event_code.display = function(value)
  return nasdaq_iseoptions_ordercombofeed_itch_v1_1.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
nasdaq_iseoptions_ordercombofeed_itch_v1_1.event_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.event_code.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_ordercombofeed_itch_v1_1.event_code.parse(range)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exec Flag: ‘N’ = None ‘A’ = AON

nasdaq_iseoptions_ordercombofeed_itch_v1_1.exec_flag = {}

-- Size: Exec Flag
nasdaq_iseoptions_ordercombofeed_itch_v1_1.exec_flag.size = 1

-- Parse: Exec Flag
nasdaq_iseoptions_ordercombofeed_itch_v1_1.exec_flag.parse = TvbRange.string

-- Display: Exec Flag
nasdaq_iseoptions_ordercombofeed_itch_v1_1.exec_flag.labels = {
  ["N"] = "Exec Flag: None (N)",
  ["A"] = "Exec Flag: Aon (A)",
}

nasdaq_iseoptions_ordercombofeed_itch_v1_1.exec_flag.display = function(value)
  return nasdaq_iseoptions_ordercombofeed_itch_v1_1.exec_flag.labels[value] or "Exec Flag: Unknown("..value..")"
end

-- Dissect: Exec Flag
nasdaq_iseoptions_ordercombofeed_itch_v1_1.exec_flag.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.exec_flag.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_ordercombofeed_itch_v1_1.exec_flag.parse(range)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.exec_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.exec_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Day: Day of the Month of expiration (1-31)

nasdaq_iseoptions_ordercombofeed_itch_v1_1.expiration_day = {}

-- Size: Expiration Day
nasdaq_iseoptions_ordercombofeed_itch_v1_1.expiration_day.size = 1

-- Parse: Expiration Day
nasdaq_iseoptions_ordercombofeed_itch_v1_1.expiration_day.parse = TvbRange.uint

-- Display: Expiration Day
nasdaq_iseoptions_ordercombofeed_itch_v1_1.expiration_day.display = function(value)
  return "Expiration Day: "..value
end

-- Dissect: Expiration Day
nasdaq_iseoptions_ordercombofeed_itch_v1_1.expiration_day.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.expiration_day.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_ordercombofeed_itch_v1_1.expiration_day.parse(range)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.expiration_day.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.expiration_day, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Month: Expiration Month of the option (1-12)

nasdaq_iseoptions_ordercombofeed_itch_v1_1.expiration_month = {}

-- Size: Expiration Month
nasdaq_iseoptions_ordercombofeed_itch_v1_1.expiration_month.size = 1

-- Parse: Expiration Month
nasdaq_iseoptions_ordercombofeed_itch_v1_1.expiration_month.parse = TvbRange.uint

-- Display: Expiration Month
nasdaq_iseoptions_ordercombofeed_itch_v1_1.expiration_month.display = function(value)
  return "Expiration Month: "..value
end

-- Dissect: Expiration Month
nasdaq_iseoptions_ordercombofeed_itch_v1_1.expiration_month.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.expiration_month.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_ordercombofeed_itch_v1_1.expiration_month.parse(range)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.expiration_month.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.expiration_month, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Year: Last two digits of the year of the option expiration

nasdaq_iseoptions_ordercombofeed_itch_v1_1.expiration_year = {}

-- Size: Expiration Year
nasdaq_iseoptions_ordercombofeed_itch_v1_1.expiration_year.size = 1

-- Parse: Expiration Year
nasdaq_iseoptions_ordercombofeed_itch_v1_1.expiration_year.parse = TvbRange.uint

-- Display: Expiration Year
nasdaq_iseoptions_ordercombofeed_itch_v1_1.expiration_year.display = function(value)
  return "Expiration Year: "..value
end

-- Dissect: Expiration Year
nasdaq_iseoptions_ordercombofeed_itch_v1_1.expiration_year.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.expiration_year.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_ordercombofeed_itch_v1_1.expiration_year.parse(range)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.expiration_year.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.expiration_year, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Explicit Strike Price: Denotes the explicit strike price of the option. Refer to Data Types for
-- field processing notes.

nasdaq_iseoptions_ordercombofeed_itch_v1_1.explicit_strike_price = {}

-- Size: Explicit Strike Price
nasdaq_iseoptions_ordercombofeed_itch_v1_1.explicit_strike_price.size = 8

-- Parse: Explicit Strike Price
nasdaq_iseoptions_ordercombofeed_itch_v1_1.explicit_strike_price.parse = TvbRange.int64

-- Display: Explicit Strike Price
nasdaq_iseoptions_ordercombofeed_itch_v1_1.explicit_strike_price.display = function(value)
  return "Explicit Strike Price: "..value
end

-- Translate: Explicit Strike Price
nasdaq_iseoptions_ordercombofeed_itch_v1_1.explicit_strike_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Explicit Strike Price
nasdaq_iseoptions_ordercombofeed_itch_v1_1.explicit_strike_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.explicit_strike_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_iseoptions_ordercombofeed_itch_v1_1.explicit_strike_price.parse(range)
  local value = nasdaq_iseoptions_ordercombofeed_itch_v1_1.explicit_strike_price.translate(raw)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.explicit_strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.explicit_strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Giveup: Spaces when not set

nasdaq_iseoptions_ordercombofeed_itch_v1_1.giveup = {}

-- Size: Giveup
nasdaq_iseoptions_ordercombofeed_itch_v1_1.giveup.size = 6

-- Display: Giveup
nasdaq_iseoptions_ordercombofeed_itch_v1_1.giveup.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Giveup: No Value"
  end

  return "Giveup: "..value
end

-- Dissect: Giveup
nasdaq_iseoptions_ordercombofeed_itch_v1_1.giveup.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.giveup.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.giveup.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Giveup: No Value"
  end

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.giveup, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Id: Leg identifier within this strategy. This is an exchange-assigned 0-based index. E.g. Nth
-- leg has LegId=N-1.

nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_id = {}

-- Size: Leg Id
nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_id.size = 1

-- Parse: Leg Id
nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_id.parse = TvbRange.uint

-- Display: Leg Id
nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_id.display = function(value)
  return "Leg Id: "..value
end

-- Dissect: Leg Id
nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_id.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_id.parse(range)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.leg_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Ratio

nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_ratio = {}

-- Size: Leg Ratio
nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_ratio.size = 4

-- Parse: Leg Ratio
nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_ratio.parse = TvbRange.uint

-- Display: Leg Ratio
nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_ratio.display = function(value)
  return "Leg Ratio: "..value
end

-- Dissect: Leg Ratio
nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_ratio.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_ratio.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_ratio.parse(range)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.leg_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Side: Indicates the side of the leg

nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_side = {}

-- Size: Leg Side
nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_side.size = 1

-- Parse: Leg Side
nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_side.parse = TvbRange.string

-- Display: Leg Side
nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_side.labels = {
  ["B"] = "Leg Side: Buy (B)",
  ["S"] = "Leg Side: Sell (S)",
}

nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_side.display = function(value)
  return nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_side.labels[value] or "Leg Side: Unknown("..value..")"
end

-- Dissect: Leg Side
nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_side.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_side.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_side.parse(range)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.leg_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_count = {}

-- Size: Message Count
nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_count.size = 2

-- Parse: Message Count
nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_count.parse = TvbRange.uint

-- Display: Message Count
nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_count.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_count.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_count.parse(range)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of data message not including this field

nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_length = {}

-- Size: Message Length
nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_length.size = 2

-- Parse: Message Length
nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_length.parse = TvbRange.uint

-- Display: Message Length
nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_length.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_length.parse(range)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_type = {}

-- Size: Message Type
nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_type.size = 1

-- Parse: Message Type
nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_type.parse = TvbRange.string

-- Display: Message Type
nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_type.labels = {
  ["S"] = "Message Type: System Event Message (S)",
  ["R"] = "Message Type: Complex Strategy Directory Message (R)",
  ["H"] = "Message Type: Strategy Trading Action Message (H)",
  ["O"] = "Message Type: Strategy Open Closed Message (O)",
  ["L"] = "Message Type: Complex Strategy Order On Book Message (L)",
  ["J"] = "Message Type: Complex Strategy Auction Message (J)",
}

nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_type.display = function(value)
  return nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_type.parse(range)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Legs: Number of legs in the strategy NOTE: Leg field offsets below are an equation,
-- where “n” is the zero based leg number (0, 1, …)

nasdaq_iseoptions_ordercombofeed_itch_v1_1.number_of_legs = {}

-- Size: Number Of Legs
nasdaq_iseoptions_ordercombofeed_itch_v1_1.number_of_legs.size = 1

-- Parse: Number Of Legs
nasdaq_iseoptions_ordercombofeed_itch_v1_1.number_of_legs.parse = TvbRange.uint

-- Display: Number Of Legs
nasdaq_iseoptions_ordercombofeed_itch_v1_1.number_of_legs.display = function(value)
  return "Number Of Legs: "..value
end

-- Dissect: Number Of Legs
nasdaq_iseoptions_ordercombofeed_itch_v1_1.number_of_legs.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.number_of_legs.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_ordercombofeed_itch_v1_1.number_of_legs.parse(range)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.number_of_legs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.number_of_legs, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Responses: Number of auction Responses. Next two fields repeat that number of times.
-- Allowable values for this field are 0 or 1.

nasdaq_iseoptions_ordercombofeed_itch_v1_1.number_of_responses = {}

-- Size: Number Of Responses
nasdaq_iseoptions_ordercombofeed_itch_v1_1.number_of_responses.size = 1

-- Parse: Number Of Responses
nasdaq_iseoptions_ordercombofeed_itch_v1_1.number_of_responses.parse = TvbRange.uint

-- Display: Number Of Responses
nasdaq_iseoptions_ordercombofeed_itch_v1_1.number_of_responses.display = function(value)
  return "Number Of Responses: "..value
end

-- Dissect: Number Of Responses
nasdaq_iseoptions_ordercombofeed_itch_v1_1.number_of_responses.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.number_of_responses.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_ordercombofeed_itch_v1_1.number_of_responses.parse(range)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.number_of_responses.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.number_of_responses, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open State: Reflects the current eligibility for auto execution of the options security in the
-- options market.

nasdaq_iseoptions_ordercombofeed_itch_v1_1.open_state = {}

-- Size: Open State
nasdaq_iseoptions_ordercombofeed_itch_v1_1.open_state.size = 1

-- Parse: Open State
nasdaq_iseoptions_ordercombofeed_itch_v1_1.open_state.parse = TvbRange.string

-- Display: Open State
nasdaq_iseoptions_ordercombofeed_itch_v1_1.open_state.labels = {
  ["Y"] = "Open State: Open For Auto Execution (Y)",
  ["N"] = "Open State: Closed For Auto Execution (N)",
}

nasdaq_iseoptions_ordercombofeed_itch_v1_1.open_state.display = function(value)
  return nasdaq_iseoptions_ordercombofeed_itch_v1_1.open_state.labels[value] or "Open State: Unknown("..value..")"
end

-- Dissect: Open State
nasdaq_iseoptions_ordercombofeed_itch_v1_1.open_state.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.open_state.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_ordercombofeed_itch_v1_1.open_state.parse(range)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.open_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.open_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Id: ISE’s Option ID for this leg, valid for the trading day. The same ID as the
-- corresponding Option in the Options Directory Message. Zero (0) for Stock Leg.

nasdaq_iseoptions_ordercombofeed_itch_v1_1.option_id = {}

-- Size: Option Id
nasdaq_iseoptions_ordercombofeed_itch_v1_1.option_id.size = 4

-- Parse: Option Id
nasdaq_iseoptions_ordercombofeed_itch_v1_1.option_id.parse = TvbRange.uint

-- Display: Option Id
nasdaq_iseoptions_ordercombofeed_itch_v1_1.option_id.display = function(value)
  return "Option Id: "..value
end

-- Dissect: Option Id
nasdaq_iseoptions_ordercombofeed_itch_v1_1.option_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.option_id.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_ordercombofeed_itch_v1_1.option_id.parse(range)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.option_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.option_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Type: Option Type:

nasdaq_iseoptions_ordercombofeed_itch_v1_1.option_type = {}

-- Size: Option Type
nasdaq_iseoptions_ordercombofeed_itch_v1_1.option_type.size = 1

-- Parse: Option Type
nasdaq_iseoptions_ordercombofeed_itch_v1_1.option_type.parse = TvbRange.string

-- Display: Option Type
nasdaq_iseoptions_ordercombofeed_itch_v1_1.option_type.display = function(value)
  if value == "C" then
    return "Option Type: Call (C)"
  end
  if value == "P" then
    return "Option Type: Put (P)"
  end
  if value == " " then
    return "Option Type: Stock (<whitespace>)"
  end

  return "Option Type: Unknown("..value..")"
end

-- Dissect: Option Type
nasdaq_iseoptions_ordercombofeed_itch_v1_1.option_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.option_type.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_ordercombofeed_itch_v1_1.option_type.parse(range)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.option_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.option_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Capacity: Order Capacity value

nasdaq_iseoptions_ordercombofeed_itch_v1_1.order_capacity = {}

-- Size: Order Capacity
nasdaq_iseoptions_ordercombofeed_itch_v1_1.order_capacity.size = 1

-- Parse: Order Capacity
nasdaq_iseoptions_ordercombofeed_itch_v1_1.order_capacity.parse = TvbRange.string

-- Display: Order Capacity
nasdaq_iseoptions_ordercombofeed_itch_v1_1.order_capacity.labels = {
  ["C"] = "Order Capacity: Customer (C)",
  ["D"] = "Order Capacity: Customer Professional (D)",
  ["F"] = "Order Capacity: Firm (F)",
  ["B"] = "Order Capacity: Broker Dealer Customer (B)",
  ["K"] = "Order Capacity: Broker Dealer Firm (K)",
  ["E"] = "Order Capacity: Proprietary (E)",
  ["N"] = "Order Capacity: Away Market Maker (N)",
  ["M"] = "Order Capacity: Market Maker (M)",
}

nasdaq_iseoptions_ordercombofeed_itch_v1_1.order_capacity.display = function(value)
  return nasdaq_iseoptions_ordercombofeed_itch_v1_1.order_capacity.labels[value] or "Order Capacity: Unknown("..value..")"
end

-- Dissect: Order Capacity
nasdaq_iseoptions_ordercombofeed_itch_v1_1.order_capacity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.order_capacity.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_ordercombofeed_itch_v1_1.order_capacity.parse(range)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.order_capacity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.order_capacity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Type

nasdaq_iseoptions_ordercombofeed_itch_v1_1.order_type = {}

-- Size: Order Type
nasdaq_iseoptions_ordercombofeed_itch_v1_1.order_type.size = 1

-- Parse: Order Type
nasdaq_iseoptions_ordercombofeed_itch_v1_1.order_type.parse = TvbRange.string

-- Display: Order Type
nasdaq_iseoptions_ordercombofeed_itch_v1_1.order_type.labels = {
  ["M"] = "Order Type: Market (M)",
  ["L"] = "Order Type: Limit (L)",
}

nasdaq_iseoptions_ordercombofeed_itch_v1_1.order_type.display = function(value)
  return nasdaq_iseoptions_ordercombofeed_itch_v1_1.order_type.labels[value] or "Order Type: Unknown("..value..")"
end

-- Dissect: Order Type
nasdaq_iseoptions_ordercombofeed_itch_v1_1.order_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.order_type.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_ordercombofeed_itch_v1_1.order_type.parse(range)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.order_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.order_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Owner Id: Spaces when not set

nasdaq_iseoptions_ordercombofeed_itch_v1_1.owner_id = {}

-- Size: Owner Id
nasdaq_iseoptions_ordercombofeed_itch_v1_1.owner_id.size = 6

-- Display: Owner Id
nasdaq_iseoptions_ordercombofeed_itch_v1_1.owner_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Owner Id: No Value"
  end

  return "Owner Id: "..value
end

-- Dissect: Owner Id
nasdaq_iseoptions_ordercombofeed_itch_v1_1.owner_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.owner_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.owner_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Owner Id: No Value"
  end

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.owner_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Price of the order in fixed point format with 6 whole number places followed by 4 decimal
-- digits.

nasdaq_iseoptions_ordercombofeed_itch_v1_1.price = {}

-- Size: Price
nasdaq_iseoptions_ordercombofeed_itch_v1_1.price.size = 4

-- Parse: Price
nasdaq_iseoptions_ordercombofeed_itch_v1_1.price.parse = TvbRange.int

-- Display: Price
nasdaq_iseoptions_ordercombofeed_itch_v1_1.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
nasdaq_iseoptions_ordercombofeed_itch_v1_1.price.translate = function(raw)
  return raw/10000
end

-- Dissect: Price
nasdaq_iseoptions_ordercombofeed_itch_v1_1.price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.price.size
  local range = buffer(offset, length)
  local raw = nasdaq_iseoptions_ordercombofeed_itch_v1_1.price.parse(range)
  local value = nasdaq_iseoptions_ordercombofeed_itch_v1_1.price.translate(raw)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Response Price: Price of the auction response in fixed point format with 6 whole number places
-- followed by 4 decimal digits. The response, if shown (zero if not shown) is the best response on
-- the contra side.

nasdaq_iseoptions_ordercombofeed_itch_v1_1.response_price = {}

-- Size: Response Price
nasdaq_iseoptions_ordercombofeed_itch_v1_1.response_price.size = 4

-- Parse: Response Price
nasdaq_iseoptions_ordercombofeed_itch_v1_1.response_price.parse = TvbRange.int

-- Display: Response Price
nasdaq_iseoptions_ordercombofeed_itch_v1_1.response_price.display = function(value)
  return "Response Price: "..value
end

-- Translate: Response Price
nasdaq_iseoptions_ordercombofeed_itch_v1_1.response_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Response Price
nasdaq_iseoptions_ordercombofeed_itch_v1_1.response_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.response_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_iseoptions_ordercombofeed_itch_v1_1.response_price.parse(range)
  local value = nasdaq_iseoptions_ordercombofeed_itch_v1_1.response_price.translate(raw)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.response_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.response_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Response Size: Size of the auction response (zero if not shown).

nasdaq_iseoptions_ordercombofeed_itch_v1_1.response_size = {}

-- Size: Response Size
nasdaq_iseoptions_ordercombofeed_itch_v1_1.response_size.size = 4

-- Parse: Response Size
nasdaq_iseoptions_ordercombofeed_itch_v1_1.response_size.parse = TvbRange.uint

-- Display: Response Size
nasdaq_iseoptions_ordercombofeed_itch_v1_1.response_size.display = function(value)
  return "Response Size: "..value
end

-- Dissect: Response Size
nasdaq_iseoptions_ordercombofeed_itch_v1_1.response_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.response_size.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_ordercombofeed_itch_v1_1.response_size.parse(range)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.response_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.response_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Scope: Scope value

nasdaq_iseoptions_ordercombofeed_itch_v1_1.scope = {}

-- Size: Scope
nasdaq_iseoptions_ordercombofeed_itch_v1_1.scope.size = 1

-- Parse: Scope
nasdaq_iseoptions_ordercombofeed_itch_v1_1.scope.parse = TvbRange.string

-- Display: Scope
nasdaq_iseoptions_ordercombofeed_itch_v1_1.scope.labels = {
  ["L"] = "Scope: Local (L)",
  ["N"] = "Scope: National (N)",
}

nasdaq_iseoptions_ordercombofeed_itch_v1_1.scope.display = function(value)
  return nasdaq_iseoptions_ordercombofeed_itch_v1_1.scope.labels[value] or "Scope: Unknown("..value..")"
end

-- Dissect: Scope
nasdaq_iseoptions_ordercombofeed_itch_v1_1.scope.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.scope.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_ordercombofeed_itch_v1_1.scope.parse(range)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.scope.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.scope, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol: Denotes the option root symbol (security symbol)

nasdaq_iseoptions_ordercombofeed_itch_v1_1.security_symbol = {}

-- Size: Security Symbol
nasdaq_iseoptions_ordercombofeed_itch_v1_1.security_symbol.size = 6

-- Display: Security Symbol
nasdaq_iseoptions_ordercombofeed_itch_v1_1.security_symbol.display = function(value)
  return "Security Symbol: "..value
end

-- Dissect: Security Symbol
nasdaq_iseoptions_ordercombofeed_itch_v1_1.security_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.security_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.security_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.security_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of the first message to follow this header

nasdaq_iseoptions_ordercombofeed_itch_v1_1.sequence_number = {}

-- Size: Sequence Number
nasdaq_iseoptions_ordercombofeed_itch_v1_1.sequence_number.size = 8

-- Parse: Sequence Number
nasdaq_iseoptions_ordercombofeed_itch_v1_1.sequence_number.parse = TvbRange.uint64

-- Display: Sequence Number
nasdaq_iseoptions_ordercombofeed_itch_v1_1.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
nasdaq_iseoptions_ordercombofeed_itch_v1_1.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.sequence_number.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_ordercombofeed_itch_v1_1.sequence_number.parse(range)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session: Identity of the multicast session

nasdaq_iseoptions_ordercombofeed_itch_v1_1.session = {}

-- Size: Session
nasdaq_iseoptions_ordercombofeed_itch_v1_1.session.size = 10

-- Display: Session
nasdaq_iseoptions_ordercombofeed_itch_v1_1.session.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Session: No Value"
  end

  return "Session: "..value
end

-- Dissect: Session
nasdaq_iseoptions_ordercombofeed_itch_v1_1.session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.session.size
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

  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: ‘B’ = Bid ‘A’ = Offer (Ask) ‘ ’ (blank) = not set (hidden)

nasdaq_iseoptions_ordercombofeed_itch_v1_1.side = {}

-- Size: Side
nasdaq_iseoptions_ordercombofeed_itch_v1_1.side.size = 1

-- Parse: Side
nasdaq_iseoptions_ordercombofeed_itch_v1_1.side.parse = TvbRange.string

-- Display: Side
nasdaq_iseoptions_ordercombofeed_itch_v1_1.side.display = function(value)
  if value == "B" then
    return "Side: Bid (B)"
  end
  if value == "A" then
    return "Side: Offer Ask (A)"
  end
  if value == " " then
    return "Side: Hidden (<whitespace>)"
  end

  return "Side: Unknown("..value..")"
end

-- Dissect: Side
nasdaq_iseoptions_ordercombofeed_itch_v1_1.side.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.side.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_ordercombofeed_itch_v1_1.side.parse(range)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Size: Size of the order

nasdaq_iseoptions_ordercombofeed_itch_v1_1.size = {}

-- Size: Size
nasdaq_iseoptions_ordercombofeed_itch_v1_1.size.size = 4

-- Parse: Size
nasdaq_iseoptions_ordercombofeed_itch_v1_1.size.parse = TvbRange.uint

-- Display: Size
nasdaq_iseoptions_ordercombofeed_itch_v1_1.size.display = function(value)
  return "Size: "..value
end

-- Dissect: Size
nasdaq_iseoptions_ordercombofeed_itch_v1_1.size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.size.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_ordercombofeed_itch_v1_1.size.parse(range)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Source: Identifies the source of the Strategy, valid for the trading day

nasdaq_iseoptions_ordercombofeed_itch_v1_1.source = {}

-- Size: Source
nasdaq_iseoptions_ordercombofeed_itch_v1_1.source.size = 1

-- Parse: Source
nasdaq_iseoptions_ordercombofeed_itch_v1_1.source.parse = TvbRange.uint

-- Display: Source
nasdaq_iseoptions_ordercombofeed_itch_v1_1.source.display = function(value)
  return "Source: "..value
end

-- Dissect: Source
nasdaq_iseoptions_ordercombofeed_itch_v1_1.source.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.source.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_ordercombofeed_itch_v1_1.source.parse(range)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.source, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strategy Id: ISE’s Strategy ID assigned daily, valid while there are any open complex orders for
-- the day

nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_id = {}

-- Size: Strategy Id
nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_id.size = 4

-- Parse: Strategy Id
nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_id.parse = TvbRange.uint

-- Display: Strategy Id
nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_id.display = function(value)
  return "Strategy Id: "..value
end

-- Dissect: Strategy Id
nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_id.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_id.parse(range)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.strategy_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strategy Type: StrategyType value

nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_type = {}

-- Size: Strategy Type
nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_type.size = 1

-- Parse: Strategy Type
nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_type.parse = TvbRange.string

-- Display: Strategy Type
nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_type.labels = {
  ["V"] = "Strategy Type: Vertical Spread (V)",
  ["T"] = "Strategy Type: Time Spread (T)",
  ["D"] = "Strategy Type: Diagonal Spread (D)",
  ["S"] = "Strategy Type: Straddle (S)",
  ["G"] = "Strategy Type: Strangle (G)",
  ["C"] = "Strategy Type: Combo (C)",
  ["R"] = "Strategy Type: Risk Reversal (R)",
  ["A"] = "Strategy Type: Ratio Spread (A)",
  ["U"] = "Strategy Type: Custom (U)",
}

nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_type.display = function(value)
  return nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_type.labels[value] or "Strategy Type: Unknown("..value..")"
end

-- Dissect: Strategy Type
nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_type.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_type.parse(range)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.strategy_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sub Version: Sub-version of this interface. Currently set to 0.

nasdaq_iseoptions_ordercombofeed_itch_v1_1.sub_version = {}

-- Size: Sub Version
nasdaq_iseoptions_ordercombofeed_itch_v1_1.sub_version.size = 1

-- Parse: Sub Version
nasdaq_iseoptions_ordercombofeed_itch_v1_1.sub_version.parse = TvbRange.uint

-- Display: Sub Version
nasdaq_iseoptions_ordercombofeed_itch_v1_1.sub_version.display = function(value)
  return "Sub Version: "..value
end

-- Dissect: Sub Version
nasdaq_iseoptions_ordercombofeed_itch_v1_1.sub_version.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.sub_version.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_ordercombofeed_itch_v1_1.sub_version.parse(range)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.sub_version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.sub_version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: The time, expressed as the number of nanoseconds after midnight.

nasdaq_iseoptions_ordercombofeed_itch_v1_1.timestamp = {}

-- Size: Timestamp
nasdaq_iseoptions_ordercombofeed_itch_v1_1.timestamp.size = 6

-- Parse: Timestamp
nasdaq_iseoptions_ordercombofeed_itch_v1_1.timestamp.parse = TvbRange.uint64

-- Display: Timestamp
nasdaq_iseoptions_ordercombofeed_itch_v1_1.timestamp.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if nasdaq_iseoptions_ordercombofeed_itch_v1_1.timestamp_format == 0 then
    return "Timestamp: "..value
  end

  -- Parse nanoseconds since midnight
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  -- Full datetime mode (the day the frame that carried it settled on)
  if nasdaq_iseoptions_ordercombofeed_itch_v1_1.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if nasdaq_iseoptions_ordercombofeed_itch_v1_1.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Timestamp: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%09d", nanoseconds).." America/New York"
      end

      local format = nasdaq_iseoptions_ordercombofeed_itch_v1_1.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", nanoseconds)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", nanoseconds)
end

-- Dissect: Timestamp
nasdaq_iseoptions_ordercombofeed_itch_v1_1.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.timestamp.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_ordercombofeed_itch_v1_1.timestamp.parse(range)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.timestamp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Symbol: Underlying Symbol for the strategy. All legs in this strategy belong to this
-- Underlying

nasdaq_iseoptions_ordercombofeed_itch_v1_1.underlying_symbol = {}

-- Size: Underlying Symbol
nasdaq_iseoptions_ordercombofeed_itch_v1_1.underlying_symbol.size = 13

-- Display: Underlying Symbol
nasdaq_iseoptions_ordercombofeed_itch_v1_1.underlying_symbol.display = function(value)
  return "Underlying Symbol: "..value
end

-- Dissect: Underlying Symbol
nasdaq_iseoptions_ordercombofeed_itch_v1_1.underlying_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.underlying_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.underlying_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.underlying_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: Version of this interface. Currently set to 1.

nasdaq_iseoptions_ordercombofeed_itch_v1_1.version = {}

-- Size: Version
nasdaq_iseoptions_ordercombofeed_itch_v1_1.version.size = 1

-- Parse: Version
nasdaq_iseoptions_ordercombofeed_itch_v1_1.version.parse = TvbRange.uint

-- Display: Version
nasdaq_iseoptions_ordercombofeed_itch_v1_1.version.display = function(value)
  return "Version: "..value
end

-- Dissect: Version
nasdaq_iseoptions_ordercombofeed_itch_v1_1.version.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.version.size
  local range = buffer(offset, length)
  local value = nasdaq_iseoptions_ordercombofeed_itch_v1_1.version.parse(range)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.version, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nasdaq IseOptions OrderComboFeed Itch 1.1
-----------------------------------------------------------------------

-- ***********************************************************************
-- Auction Response: Auction Response information

nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_response = {}

-- Size: Auction Response
nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_response.size =
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.response_price.size + 
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.response_size.size

-- Display: Auction Response
nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Response
nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_response.fields = function(buffer, offset, packet, parent, auction_response_index)
  local index = offset

  -- Implicit Auction Response Index
  if auction_response_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.auction_response_index, auction_response_index)
    tree.set_generated(iteration)
  end

  -- Response Price: Integer
  index, response_price = nasdaq_iseoptions_ordercombofeed_itch_v1_1.response_price.dissect(buffer, index, packet, parent)

  -- Response Size: Integer
  index, response_size = nasdaq_iseoptions_ordercombofeed_itch_v1_1.response_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Response
nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_response.dissect = function(buffer, offset, packet, parent, auction_response_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.auction_response, buffer(offset, 0))
    local index = nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_response.fields(buffer, offset, packet, parent, auction_response_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_response.fields(buffer, offset, packet, parent, auction_response_index)
  end
end

-- ***********************************************************************
-- Complex Strategy Auction Message: This message is used to announce strategy auctions. The start
-- of auction is announced, followed by possible updates on the auction, and announcing the end of
-- the auction.

nasdaq_iseoptions_ordercombofeed_itch_v1_1.complex_strategy_auction_message = {}

-- Calculate size of: Complex Strategy Auction Message
nasdaq_iseoptions_ordercombofeed_itch_v1_1.complex_strategy_auction_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_iseoptions_ordercombofeed_itch_v1_1.timestamp.size

  index = index + nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_id.size

  index = index + nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_id.size

  index = index + nasdaq_iseoptions_ordercombofeed_itch_v1_1.order_type.size

  index = index + nasdaq_iseoptions_ordercombofeed_itch_v1_1.side.size

  index = index + nasdaq_iseoptions_ordercombofeed_itch_v1_1.price.size

  index = index + nasdaq_iseoptions_ordercombofeed_itch_v1_1.size.size

  index = index + nasdaq_iseoptions_ordercombofeed_itch_v1_1.exec_flag.size

  index = index + nasdaq_iseoptions_ordercombofeed_itch_v1_1.order_capacity.size

  index = index + nasdaq_iseoptions_ordercombofeed_itch_v1_1.scope.size

  index = index + nasdaq_iseoptions_ordercombofeed_itch_v1_1.owner_id.size

  index = index + nasdaq_iseoptions_ordercombofeed_itch_v1_1.giveup.size

  index = index + nasdaq_iseoptions_ordercombofeed_itch_v1_1.cmta.size

  index = index + nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_event.size

  index = index + nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_type.size

  index = index + nasdaq_iseoptions_ordercombofeed_itch_v1_1.number_of_responses.size

  -- Calculate field size from count
  local auction_response_count = buffer(offset + index - 1, 1):uint()
  index = index + auction_response_count * 8

  return index
end

-- Display: Complex Strategy Auction Message
nasdaq_iseoptions_ordercombofeed_itch_v1_1.complex_strategy_auction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Strategy Auction Message
nasdaq_iseoptions_ordercombofeed_itch_v1_1.complex_strategy_auction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = nasdaq_iseoptions_ordercombofeed_itch_v1_1.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_id.dissect(buffer, index, packet, parent)

  -- Auction Id: Integer
  index, auction_id = nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_id.dissect(buffer, index, packet, parent)

  -- Order Type: Alpha
  index, order_type = nasdaq_iseoptions_ordercombofeed_itch_v1_1.order_type.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_iseoptions_ordercombofeed_itch_v1_1.side.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = nasdaq_iseoptions_ordercombofeed_itch_v1_1.price.dissect(buffer, index, packet, parent)

  -- Size: Integer
  index, size = nasdaq_iseoptions_ordercombofeed_itch_v1_1.size.dissect(buffer, index, packet, parent)

  -- Exec Flag: Alpha
  index, exec_flag = nasdaq_iseoptions_ordercombofeed_itch_v1_1.exec_flag.dissect(buffer, index, packet, parent)

  -- Order Capacity: Alpha
  index, order_capacity = nasdaq_iseoptions_ordercombofeed_itch_v1_1.order_capacity.dissect(buffer, index, packet, parent)

  -- Scope: Alpha
  index, scope = nasdaq_iseoptions_ordercombofeed_itch_v1_1.scope.dissect(buffer, index, packet, parent)

  -- Owner Id: Alpha
  index, owner_id = nasdaq_iseoptions_ordercombofeed_itch_v1_1.owner_id.dissect(buffer, index, packet, parent)

  -- Giveup: Alpha
  index, giveup = nasdaq_iseoptions_ordercombofeed_itch_v1_1.giveup.dissect(buffer, index, packet, parent)

  -- Cmta: Alpha
  index, cmta = nasdaq_iseoptions_ordercombofeed_itch_v1_1.cmta.dissect(buffer, index, packet, parent)

  -- Auction Event: Alpha
  index, auction_event = nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_event.dissect(buffer, index, packet, parent)

  -- Auction Type: Alpha
  index, auction_type = nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_type.dissect(buffer, index, packet, parent)

  -- Number Of Responses: Integer
  index, number_of_responses = nasdaq_iseoptions_ordercombofeed_itch_v1_1.number_of_responses.dissect(buffer, index, packet, parent)

  -- Repeating: Auction Response
  for auction_response_index = 1, number_of_responses do
    index, auction_response = nasdaq_iseoptions_ordercombofeed_itch_v1_1.auction_response.dissect(buffer, index, packet, parent, auction_response_index)
  end

  return index
end

-- Dissect: Complex Strategy Auction Message
nasdaq_iseoptions_ordercombofeed_itch_v1_1.complex_strategy_auction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.complex_strategy_auction_message, buffer(offset, 0))
    local index = nasdaq_iseoptions_ordercombofeed_itch_v1_1.complex_strategy_auction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.complex_strategy_auction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_iseoptions_ordercombofeed_itch_v1_1.complex_strategy_auction_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Strategy Order On Book Message: An Order on Book message is generated for all the
-- following situations whenever an order free from any display restrictions is reported by the
-- matching engine. In all such cases the order size to be displayed is as reported by the matching
-- engine

nasdaq_iseoptions_ordercombofeed_itch_v1_1.complex_strategy_order_on_book_message = {}

-- Size: Complex Strategy Order On Book Message
nasdaq_iseoptions_ordercombofeed_itch_v1_1.complex_strategy_order_on_book_message.size =
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.timestamp.size + 
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_id.size + 
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.order_type.size + 
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.side.size + 
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.price.size + 
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.size.size + 
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.exec_flag.size + 
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.order_capacity.size + 
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.scope.size + 
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.owner_id.size + 
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.giveup.size + 
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.cmta.size

-- Display: Complex Strategy Order On Book Message
nasdaq_iseoptions_ordercombofeed_itch_v1_1.complex_strategy_order_on_book_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Strategy Order On Book Message
nasdaq_iseoptions_ordercombofeed_itch_v1_1.complex_strategy_order_on_book_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = nasdaq_iseoptions_ordercombofeed_itch_v1_1.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_id.dissect(buffer, index, packet, parent)

  -- Order Type: Alpha
  index, order_type = nasdaq_iseoptions_ordercombofeed_itch_v1_1.order_type.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_iseoptions_ordercombofeed_itch_v1_1.side.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = nasdaq_iseoptions_ordercombofeed_itch_v1_1.price.dissect(buffer, index, packet, parent)

  -- Size: Integer
  index, size = nasdaq_iseoptions_ordercombofeed_itch_v1_1.size.dissect(buffer, index, packet, parent)

  -- Exec Flag: Alpha
  index, exec_flag = nasdaq_iseoptions_ordercombofeed_itch_v1_1.exec_flag.dissect(buffer, index, packet, parent)

  -- Order Capacity: Alpha
  index, order_capacity = nasdaq_iseoptions_ordercombofeed_itch_v1_1.order_capacity.dissect(buffer, index, packet, parent)

  -- Scope: Alpha
  index, scope = nasdaq_iseoptions_ordercombofeed_itch_v1_1.scope.dissect(buffer, index, packet, parent)

  -- Owner Id: Alpha
  index, owner_id = nasdaq_iseoptions_ordercombofeed_itch_v1_1.owner_id.dissect(buffer, index, packet, parent)

  -- Giveup: Alpha
  index, giveup = nasdaq_iseoptions_ordercombofeed_itch_v1_1.giveup.dissect(buffer, index, packet, parent)

  -- Cmta: Alpha
  index, cmta = nasdaq_iseoptions_ordercombofeed_itch_v1_1.cmta.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Complex Strategy Order On Book Message
nasdaq_iseoptions_ordercombofeed_itch_v1_1.complex_strategy_order_on_book_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.complex_strategy_order_on_book_message, buffer(offset, 0))
    local index = nasdaq_iseoptions_ordercombofeed_itch_v1_1.complex_strategy_order_on_book_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.complex_strategy_order_on_book_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_iseoptions_ordercombofeed_itch_v1_1.complex_strategy_order_on_book_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Strategy Open Closed Message: The options system uses this administrative message to indicate
-- when an strategy has completed the opening process and is now available for auto execution or
-- when the option has closed and is no longer available for auto execution.

nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_open_closed_message = {}

-- Size: Strategy Open Closed Message
nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_open_closed_message.size =
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.timestamp.size + 
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_id.size + 
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.open_state.size

-- Display: Strategy Open Closed Message
nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_open_closed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Strategy Open Closed Message
nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_open_closed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = nasdaq_iseoptions_ordercombofeed_itch_v1_1.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_id.dissect(buffer, index, packet, parent)

  -- Open State: Alpha
  index, open_state = nasdaq_iseoptions_ordercombofeed_itch_v1_1.open_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Strategy Open Closed Message
nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_open_closed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.strategy_open_closed_message, buffer(offset, 0))
    local index = nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_open_closed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_open_closed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_open_closed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Strategy Trading Action Message: ISE uses this administrative message to indicate the current
-- trading status of a strategy within the ISE Options Market.

nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_trading_action_message = {}

-- Size: Strategy Trading Action Message
nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_trading_action_message.size =
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.timestamp.size + 
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_id.size + 
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_trading_state.size

-- Display: Strategy Trading Action Message
nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_trading_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Strategy Trading Action Message
nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_trading_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = nasdaq_iseoptions_ordercombofeed_itch_v1_1.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_id.dissect(buffer, index, packet, parent)

  -- Current Trading State: Alpha
  index, current_trading_state = nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_trading_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Strategy Trading Action Message
nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_trading_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.strategy_trading_action_message, buffer(offset, 0))
    local index = nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_trading_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_trading_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_trading_action_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Leg Information

nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_information = {}

-- Size: Leg Information
nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_information.size =
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.option_id.size + 
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.security_symbol.size + 
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_id.size + 
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.expiration_year.size + 
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.expiration_month.size + 
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.expiration_day.size + 
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.explicit_strike_price.size + 
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.option_type.size + 
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_side.size + 
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_ratio.size

-- Display: Leg Information
nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_information.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Leg Information
nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_information.fields = function(buffer, offset, packet, parent, leg_information_index)
  local index = offset

  -- Implicit Leg Information Index
  if leg_information_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.leg_information_index, leg_information_index)
    tree.set_generated(iteration)
  end

  -- Option Id: Integer
  index, option_id = nasdaq_iseoptions_ordercombofeed_itch_v1_1.option_id.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = nasdaq_iseoptions_ordercombofeed_itch_v1_1.security_symbol.dissect(buffer, index, packet, parent)

  -- Leg Id: Integer
  index, leg_id = nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_id.dissect(buffer, index, packet, parent)

  -- Expiration Year: Integer
  index, expiration_year = nasdaq_iseoptions_ordercombofeed_itch_v1_1.expiration_year.dissect(buffer, index, packet, parent)

  -- Expiration Month: Integer
  index, expiration_month = nasdaq_iseoptions_ordercombofeed_itch_v1_1.expiration_month.dissect(buffer, index, packet, parent)

  -- Expiration Day: Integer
  index, expiration_day = nasdaq_iseoptions_ordercombofeed_itch_v1_1.expiration_day.dissect(buffer, index, packet, parent)

  -- Explicit Strike Price: Integer
  index, explicit_strike_price = nasdaq_iseoptions_ordercombofeed_itch_v1_1.explicit_strike_price.dissect(buffer, index, packet, parent)

  -- Option Type: Alpha
  index, option_type = nasdaq_iseoptions_ordercombofeed_itch_v1_1.option_type.dissect(buffer, index, packet, parent)

  -- Leg Side: Alpha
  index, leg_side = nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_side.dissect(buffer, index, packet, parent)

  -- Leg Ratio: Integer
  index, leg_ratio = nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_ratio.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Leg Information
nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_information.dissect = function(buffer, offset, packet, parent, leg_information_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.leg_information, buffer(offset, 0))
    local index = nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_information.fields(buffer, offset, packet, parent, leg_information_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_information.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_information.fields(buffer, offset, packet, parent, leg_information_index)
  end
end

-- ***********************************************************************
-- Complex Strategy Directory Message: Whenever a complex order is added in the system for an
-- underlying, the order is normalized and results in either the creation of a new complex strategy
-- or is added to an existing strategy. A Complex Strategy Message containing the strategy
-- definition will be sent.

nasdaq_iseoptions_ordercombofeed_itch_v1_1.complex_strategy_directory_message = {}

-- Calculate size of: Complex Strategy Directory Message
nasdaq_iseoptions_ordercombofeed_itch_v1_1.complex_strategy_directory_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_iseoptions_ordercombofeed_itch_v1_1.timestamp.size

  index = index + nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_id.size

  index = index + nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_type.size

  index = index + nasdaq_iseoptions_ordercombofeed_itch_v1_1.source.size

  index = index + nasdaq_iseoptions_ordercombofeed_itch_v1_1.underlying_symbol.size

  index = index + nasdaq_iseoptions_ordercombofeed_itch_v1_1.number_of_legs.size

  -- Calculate field size from count
  local leg_information_count = buffer(offset + index - 1, 1):uint()
  index = index + leg_information_count * 28

  return index
end

-- Display: Complex Strategy Directory Message
nasdaq_iseoptions_ordercombofeed_itch_v1_1.complex_strategy_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Strategy Directory Message
nasdaq_iseoptions_ordercombofeed_itch_v1_1.complex_strategy_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = nasdaq_iseoptions_ordercombofeed_itch_v1_1.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_id.dissect(buffer, index, packet, parent)

  -- Strategy Type: Alpha
  index, strategy_type = nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_type.dissect(buffer, index, packet, parent)

  -- Source: Integer
  index, source = nasdaq_iseoptions_ordercombofeed_itch_v1_1.source.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = nasdaq_iseoptions_ordercombofeed_itch_v1_1.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Number Of Legs: Integer
  index, number_of_legs = nasdaq_iseoptions_ordercombofeed_itch_v1_1.number_of_legs.dissect(buffer, index, packet, parent)

  -- Repeating: Leg Information
  for leg_information_index = 1, number_of_legs do
    index, leg_information = nasdaq_iseoptions_ordercombofeed_itch_v1_1.leg_information.dissect(buffer, index, packet, parent, leg_information_index)
  end

  return index
end

-- Dissect: Complex Strategy Directory Message
nasdaq_iseoptions_ordercombofeed_itch_v1_1.complex_strategy_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.complex_strategy_directory_message, buffer(offset, 0))
    local index = nasdaq_iseoptions_ordercombofeed_itch_v1_1.complex_strategy_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.complex_strategy_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_iseoptions_ordercombofeed_itch_v1_1.complex_strategy_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: The system event message type is used to signal a market or data feed
-- handler event.

nasdaq_iseoptions_ordercombofeed_itch_v1_1.system_event_message = {}

-- Size: System Event Message
nasdaq_iseoptions_ordercombofeed_itch_v1_1.system_event_message.size =
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.timestamp.size + 
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.event_code.size + 
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_year.size + 
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_month.size + 
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_day.size + 
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.version.size + 
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.sub_version.size

-- Display: System Event Message
nasdaq_iseoptions_ordercombofeed_itch_v1_1.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
nasdaq_iseoptions_ordercombofeed_itch_v1_1.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = nasdaq_iseoptions_ordercombofeed_itch_v1_1.timestamp.dissect(buffer, index, packet, parent)

  -- Event Code: Alpha
  index, event_code = nasdaq_iseoptions_ordercombofeed_itch_v1_1.event_code.dissect(buffer, index, packet, parent)

  -- Current Year: Integer
  index, current_year = nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_year.dissect(buffer, index, packet, parent)

  -- Current Month: Integer
  index, current_month = nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_month.dissect(buffer, index, packet, parent)

  -- Current Day: Integer
  index, current_day = nasdaq_iseoptions_ordercombofeed_itch_v1_1.current_day.dissect(buffer, index, packet, parent)

  -- Version: Integer
  index, version = nasdaq_iseoptions_ordercombofeed_itch_v1_1.version.dissect(buffer, index, packet, parent)

  -- Sub Version: Integer
  index, sub_version = nasdaq_iseoptions_ordercombofeed_itch_v1_1.sub_version.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
nasdaq_iseoptions_ordercombofeed_itch_v1_1.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.system_event_message, buffer(offset, 0))
    local index = nasdaq_iseoptions_ordercombofeed_itch_v1_1.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_iseoptions_ordercombofeed_itch_v1_1.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

nasdaq_iseoptions_ordercombofeed_itch_v1_1.payload = {}

-- Dispatch: Payload
nasdaq_iseoptions_ordercombofeed_itch_v1_1.payload.dispatch = {
  ["S"] = nasdaq_iseoptions_ordercombofeed_itch_v1_1.system_event_message.dissect,
  ["R"] = nasdaq_iseoptions_ordercombofeed_itch_v1_1.complex_strategy_directory_message.dissect,
  ["H"] = nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_trading_action_message.dissect,
  ["O"] = nasdaq_iseoptions_ordercombofeed_itch_v1_1.strategy_open_closed_message.dissect,
  ["L"] = nasdaq_iseoptions_ordercombofeed_itch_v1_1.complex_strategy_order_on_book_message.dissect,
  ["J"] = nasdaq_iseoptions_ordercombofeed_itch_v1_1.complex_strategy_auction_message.dissect,
}

-- Dissect: Payload
nasdaq_iseoptions_ordercombofeed_itch_v1_1.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nasdaq_iseoptions_ordercombofeed_itch_v1_1.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Mold Udp 64 Message Header

nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_header = {}

-- Size: Message Header
nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_header.size =
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_length.size + 
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_type.size

-- Display: Message Header
nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 6 values
  index, message_type = nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.message_header, buffer(offset, 0))
    local index = nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Mold Udp64 Message

nasdaq_iseoptions_ordercombofeed_itch_v1_1.message = {}

-- Read runtime size of: Message
nasdaq_iseoptions_ordercombofeed_itch_v1_1.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 2):uint()

  return message_length + 2
end

-- Display: Message
nasdaq_iseoptions_ordercombofeed_itch_v1_1.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nasdaq_iseoptions_ordercombofeed_itch_v1_1.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and nasdaq_iseoptions_ordercombofeed_itch_v1_1.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.message_sequence_number, UInt64.new(nasdaq_iseoptions_ordercombofeed_itch_v1_1.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Payload: Runtime Type with 6 branches
  index = nasdaq_iseoptions_ordercombofeed_itch_v1_1.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
nasdaq_iseoptions_ordercombofeed_itch_v1_1.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = nasdaq_iseoptions_ordercombofeed_itch_v1_1.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.message, buffer(offset, 0))
    local current = nasdaq_iseoptions_ordercombofeed_itch_v1_1.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_iseoptions_ordercombofeed_itch_v1_1.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- End Of Session: Mold Udp64 end of session

nasdaq_iseoptions_ordercombofeed_itch_v1_1.end_of_session = {}

-- Display: End Of Session
nasdaq_iseoptions_ordercombofeed_itch_v1_1.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
nasdaq_iseoptions_ordercombofeed_itch_v1_1.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Heartbeat: Mold Udp64 heartbeat

nasdaq_iseoptions_ordercombofeed_itch_v1_1.heartbeat = {}

-- Display: Heartbeat
nasdaq_iseoptions_ordercombofeed_itch_v1_1.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
nasdaq_iseoptions_ordercombofeed_itch_v1_1.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

nasdaq_iseoptions_ordercombofeed_itch_v1_1.messages = {}

-- Dispatch: Messages
nasdaq_iseoptions_ordercombofeed_itch_v1_1.messages.dispatch = {
  [0] = nasdaq_iseoptions_ordercombofeed_itch_v1_1.heartbeat.dissect,
  [65535] = nasdaq_iseoptions_ordercombofeed_itch_v1_1.end_of_session.dissect,
}

-- Dissect: Messages
nasdaq_iseoptions_ordercombofeed_itch_v1_1.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = nasdaq_iseoptions_ordercombofeed_itch_v1_1.messages.dispatch[message_count]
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
    offset = nasdaq_iseoptions_ordercombofeed_itch_v1_1.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header: Itch Mold Udp 64 Packet Header

nasdaq_iseoptions_ordercombofeed_itch_v1_1.packet_header = {}

-- Size: Packet Header
nasdaq_iseoptions_ordercombofeed_itch_v1_1.packet_header.size =
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.session.size + 
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.sequence_number.size + 
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_count.size

-- Display: Packet Header
nasdaq_iseoptions_ordercombofeed_itch_v1_1.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nasdaq_iseoptions_ordercombofeed_itch_v1_1.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session: 10 Byte Ascii String
  index, session = nasdaq_iseoptions_ordercombofeed_itch_v1_1.session.dissect(buffer, index, packet, parent)

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = nasdaq_iseoptions_ordercombofeed_itch_v1_1.sequence_number.dissect(buffer, index, packet, parent)

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = nasdaq_iseoptions_ordercombofeed_itch_v1_1.message_count.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  nasdaq_iseoptions_ordercombofeed_itch_v1_1.packet_sequence = sequence_number

  return index
end

-- Dissect: Packet Header
nasdaq_iseoptions_ordercombofeed_itch_v1_1.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.fields.packet_header, buffer(offset, 0))
    local index = nasdaq_iseoptions_ordercombofeed_itch_v1_1.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_iseoptions_ordercombofeed_itch_v1_1.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_iseoptions_ordercombofeed_itch_v1_1.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Itch Mold Udp 64 Packet

nasdaq_iseoptions_ordercombofeed_itch_v1_1.packet = {}

-- Verify required size of Udp packet
nasdaq_iseoptions_ordercombofeed_itch_v1_1.packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_iseoptions_ordercombofeed_itch_v1_1.packet_header.size
end

-- Dissect Packet
nasdaq_iseoptions_ordercombofeed_itch_v1_1.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 3 fields
  index, packet_header = nasdaq_iseoptions_ordercombofeed_itch_v1_1.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 2, 2):uint()

  -- Messages: Runtime Type with 3 branches
  index = nasdaq_iseoptions_ordercombofeed_itch_v1_1.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.init()
end

-- Dissector for Nasdaq IseOptions OrderComboFeed Itch 1.1
function omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1, buffer(), omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.description, "("..buffer:len().." Bytes)")
  return nasdaq_iseoptions_ordercombofeed_itch_v1_1.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nasdaq IseOptions OrderComboFeed Itch 1.1 (Udp)
local function omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_iseoptions_ordercombofeed_itch_v1_1.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1
  omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Nasdaq IseOptions OrderComboFeed Itch 1.1
omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1:register_heuristic("udp", omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1_udp_heuristic)

-- Register Nasdaq IseOptions OrderComboFeed Itch 1.1 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nasdaq_iseoptions_ordercombofeed_itch_v1_1)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
--   Version: 1.1
--   Date: Tuesday, June 13, 2017
--   Specification: ISEOrderComboFeedSpecification_tcm5044-41354.pdf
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
