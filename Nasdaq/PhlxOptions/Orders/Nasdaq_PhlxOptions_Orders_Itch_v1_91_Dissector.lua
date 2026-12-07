-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nasdaq PhlxOptions Orders Itch 1.91 Protocol
local omi_nasdaq_phlxoptions_orders_itch_v1_91 = Proto("Omi.Nasdaq.PhlxOptions.Orders.Itch.v1.91", "Nasdaq PhlxOptions Orders Itch 1.91")

-- Protocol table
local nasdaq_phlxoptions_orders_itch_v1_91 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nasdaq PhlxOptions Orders Itch 1.91 Fields
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.action = ProtoField.new("Action", "nasdaq.phlxoptions.orders.itch.v1.91.action", ftypes.STRING, nil, nil, nil, "Defines the state of the strategy")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.all_or_none = ProtoField.new("All Or None", "nasdaq.phlxoptions.orders.itch.v1.91.allornone", ftypes.STRING, nil, nil, nil, "Indicates if order is All or None Order:")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.auction_id = ProtoField.new("Auction Id", "nasdaq.phlxoptions.orders.itch.v1.91.auctionid", ftypes.UINT32, nil, nil, nil, "Uniquely identifies the Auction for the trading day. Presently the Auction ID will be zero for non-PIXL auctions.")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.auction_side = ProtoField.new("Auction Side", "nasdaq.phlxoptions.orders.itch.v1.91.auctionside", ftypes.STRING, nil, nil, nil, "Indicates the side of the auction:")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.auction_type = ProtoField.new("Auction Type", "nasdaq.phlxoptions.orders.itch.v1.91.auctiontype", ftypes.STRING, nil, nil, nil, "Type of Auction:")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.complex_order_leg = ProtoField.new("Complex Order Leg", "nasdaq.phlxoptions.orders.itch.v1.91.complexorderleg", ftypes.STRING, nil, nil, nil, "Complex Order Leg Information")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.complex_order_strategy_leg = ProtoField.new("Complex Order Strategy Leg", "nasdaq.phlxoptions.orders.itch.v1.91.complexorderstrategyleg", ftypes.STRING, nil, nil, nil, "Complex Order Strategy Leg Information")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.current_trading_state = ProtoField.new("Current Trading State", "nasdaq.phlxoptions.orders.itch.v1.91.currenttradingstate", ftypes.STRING, nil, nil, nil, "Reflects the current trading state for the option on the PHLX market.")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.customer_firm_indicator = ProtoField.new("Customer Firm Indicator", "nasdaq.phlxoptions.orders.itch.v1.91.customerfirmindicator", ftypes.STRING, nil, nil, nil, "Indicates whether this is a Customer/Firm")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.day = ProtoField.new("Day", "nasdaq.phlxoptions.orders.itch.v1.91.day", ftypes.UINT16, nil, base.DEC, 0x001F, "Day bits")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.debit_or_credit = ProtoField.new("Debit Or Credit", "nasdaq.phlxoptions.orders.itch.v1.91.debitorcredit", ftypes.STRING, nil, nil, nil, "Price Debit or Credit value")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.event_code = ProtoField.new("Event Code", "nasdaq.phlxoptions.orders.itch.v1.91.eventcode", ftypes.STRING, nil, nil, nil, "Refer to System Event Codes below")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.executable_order_volume = ProtoField.new("Executable Order Volume", "nasdaq.phlxoptions.orders.itch.v1.91.executableordervolume", ftypes.UINT32, nil, nil, nil, "Volume available for execution at PHLX.")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.expiration = ProtoField.new("Expiration", "nasdaq.phlxoptions.orders.itch.v1.91.expiration", ftypes.STRING, nil, nil, nil, "Expiration Year, Month and Day Bitfield")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.explicit_strike_price = ProtoField.new("Explicit Strike Price", "nasdaq.phlxoptions.orders.itch.v1.91.explicitstrikeprice", ftypes.DOUBLE, nil, nil, nil, "Denotes the explicit strike price of the option. Refer to Data Types for field processing notes.")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.imbalance_volume = ProtoField.new("Imbalance Volume", "nasdaq.phlxoptions.orders.itch.v1.91.imbalancevolume", ftypes.UINT32, nil, nil, nil, "Total number of contracts better than Price (includes Orders that cannot be filled). The Exposed Order size.")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.leg_open_close_indicator = ProtoField.new("Leg Open Close Indicator", "nasdaq.phlxoptions.orders.itch.v1.91.legopencloseindicator", ftypes.STRING, nil, nil, nil, "Indicates whether this Order opens or closes a position for leg:")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.leg_ratio = ProtoField.new("Leg Ratio", "nasdaq.phlxoptions.orders.itch.v1.91.legratio", ftypes.UINT32, nil, nil, nil, "Strategy Leg Ratio")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.limit_price = ProtoField.new("Limit Price", "nasdaq.phlxoptions.orders.itch.v1.91.limitprice", ftypes.DOUBLE, nil, nil, nil, "Limit Price of Limit or Stop Order. Otherwise field is zero.")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.market_qualifier = ProtoField.new("Market Qualifier", "nasdaq.phlxoptions.orders.itch.v1.91.marketqualifier", ftypes.STRING, nil, nil, nil, "Market Qualifier value")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.matched_volume = ProtoField.new("Matched Volume", "nasdaq.phlxoptions.orders.itch.v1.91.matchedvolume", ftypes.UINT32, nil, nil, nil, "Volume that can be traded at Price. For Order Exposure, Matched Volume is zero")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.message_count = ProtoField.new("Message Count", "nasdaq.phlxoptions.orders.itch.v1.91.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages to follow this header")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.message_data = ProtoField.new("Message Data", "nasdaq.phlxoptions.orders.itch.v1.91.messagedata", ftypes.STRING, nil, nil, nil, "Mold Udp message data")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.message_length = ProtoField.new("Message Length", "nasdaq.phlxoptions.orders.itch.v1.91.messagelength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.message_type = ProtoField.new("Message Type", "nasdaq.phlxoptions.orders.itch.v1.91.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.month = ProtoField.new("Month", "nasdaq.phlxoptions.orders.itch.v1.91.month", ftypes.UINT16, nil, base.DEC, 0x01E0, "Month bits")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.nanoseconds = ProtoField.new("Nanoseconds", "nasdaq.phlxoptions.orders.itch.v1.91.nanoseconds", ftypes.UINT32, nil, nil, nil, "Nanoseconds portion of the timestamp")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.number_of_legs = ProtoField.new("Number Of Legs", "nasdaq.phlxoptions.orders.itch.v1.91.numberoflegs", ftypes.UINT8, nil, nil, nil, "Number of legs in the strategy")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.open_close_indicator = ProtoField.new("Open Close Indicator", "nasdaq.phlxoptions.orders.itch.v1.91.opencloseindicator", ftypes.STRING, nil, nil, nil, "Indicates whether this Order opens or closes a position")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.open_state = ProtoField.new("Open State", "nasdaq.phlxoptions.orders.itch.v1.91.openstate", ftypes.STRING, nil, nil, nil, "Reflects the current eligibility for auto execution of the options security on the PHLX. The allowable values are:")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.option_closing_type = ProtoField.new("Option Closing Type", "nasdaq.phlxoptions.orders.itch.v1.91.optionclosingtype", ftypes.STRING, nil, nil, nil, "Denotes the closing of the option.")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.option_id = ProtoField.new("Option Id", "nasdaq.phlxoptions.orders.itch.v1.91.optionid", ftypes.UINT32, nil, nil, nil, "PHLX Option ID assigned daily, valid for the trading day")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.option_type = ProtoField.new("Option Type", "nasdaq.phlxoptions.orders.itch.v1.91.optiontype", ftypes.STRING)
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.order_id = ProtoField.new("Order Id", "nasdaq.phlxoptions.orders.itch.v1.91.orderid", ftypes.UINT32, nil, nil, nil, "PHLX assigned order id")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.order_status = ProtoField.new("Order Status", "nasdaq.phlxoptions.orders.itch.v1.91.orderstatus", ftypes.STRING, nil, nil, nil, "Indicates the current status of the order")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.order_type = ProtoField.new("Order Type", "nasdaq.phlxoptions.orders.itch.v1.91.ordertype", ftypes.STRING, nil, nil, nil, "Indicates the type of order")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.original_order_volume = ProtoField.new("Original Order Volume", "nasdaq.phlxoptions.orders.itch.v1.91.originalordervolume", ftypes.UINT32, nil, nil, nil, "Original Order Volume for this order")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.phlx_tradable = ProtoField.new("Phlx Tradable", "nasdaq.phlxoptions.orders.itch.v1.91.phlxtradable", ftypes.STRING, nil, nil, nil, "Denotes whether or not this option is tradable at the PHLX exchange.")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.price = ProtoField.new("Price", "nasdaq.phlxoptions.orders.itch.v1.91.price", ftypes.DOUBLE, nil, nil, nil, "Price at which auction is started. For PIXL auctions, price is zero. The price at which an exposed order is available for execution.")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.reserved_3 = ProtoField.new("Reserved 3", "nasdaq.phlxoptions.orders.itch.v1.91.reserved3", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.seconds = ProtoField.new("Seconds", "nasdaq.phlxoptions.orders.itch.v1.91.seconds", ftypes.UINT32, nil, nil, nil, "Seconds portion of the timestamp")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.security_symbol = ProtoField.new("Security Symbol", "nasdaq.phlxoptions.orders.itch.v1.91.securitysymbol", ftypes.STRING, nil, nil, nil, "Denotes the option symbol (security symbol) post-symbology rollout. Denotes the root portion of the OPRA symbol pre-symbology rollout")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.sequence_number = ProtoField.new("Sequence Number", "nasdaq.phlxoptions.orders.itch.v1.91.sequencenumber", ftypes.UINT32, nil, nil, nil, "Sequence Number of the first message to follow this header")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.session = ProtoField.new("Session", "nasdaq.phlxoptions.orders.itch.v1.91.session", ftypes.STRING, nil, nil, nil, "Identity of the multicast session the payload relates to")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.side = ProtoField.new("Side", "nasdaq.phlxoptions.orders.itch.v1.91.side", ftypes.STRING, nil, nil, nil, "Indicates the side of the order")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.source = ProtoField.new("Source", "nasdaq.phlxoptions.orders.itch.v1.91.source", ftypes.UINT8, nil, nil, nil, "Identifies the source of the Option, valid for the trading day")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.strategy_id = ProtoField.new("Strategy Id", "nasdaq.phlxoptions.orders.itch.v1.91.strategyid", ftypes.UINT32, nil, nil, nil, "PHLX Strategy ID assigned daily, valid while there are any open complex orders for the day")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.time_in_force = ProtoField.new("Time In Force", "nasdaq.phlxoptions.orders.itch.v1.91.timeinforce", ftypes.STRING, nil, nil, nil, "Indicates duration of the order")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.timestamp = ProtoField.new("Timestamp", "nasdaq.phlxoptions.orders.itch.v1.91.timestamp", ftypes.STRING, nil, nil, nil, "Time the message was sent: seconds after midnight and the nanosecond portion, U.S. Eastern Time")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.underlying_symbol = ProtoField.new("Underlying Symbol", "nasdaq.phlxoptions.orders.itch.v1.91.underlyingsymbol", ftypes.STRING, nil, nil, nil, "Underlying Symbol for the strategy. All legs in this strategy belong to this Underlying")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.version = ProtoField.new("Version", "nasdaq.phlxoptions.orders.itch.v1.91.version", ftypes.UINT8, nil, nil, nil, "Version of PHLX Orders. Currently set to 1")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.volume = ProtoField.new("Volume", "nasdaq.phlxoptions.orders.itch.v1.91.volume", ftypes.UINT32, nil, nil, nil, "Total volume available in COLA/PIXL/Solicitation. This field will be 0 under certain conditions for COLA when the strategy is opening.")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.year = ProtoField.new("Year", "nasdaq.phlxoptions.orders.itch.v1.91.year", ftypes.UINT16, nil, base.DEC, 0xFE00, "Year bits")

-- Nasdaq PhlxOptions Orders Itch 1.91 Framing
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.message = ProtoField.new("Message", "nasdaq.phlxoptions.orders.itch.v1.91.message", ftypes.STRING)
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.message_header = ProtoField.new("Message Header", "nasdaq.phlxoptions.orders.itch.v1.91.messageheader", ftypes.STRING)
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.packet = ProtoField.new("Packet", "nasdaq.phlxoptions.orders.itch.v1.91.packet", ftypes.STRING, nil, nil, nil, "Itch Udp Packet")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.packet_header = ProtoField.new("Packet Header", "nasdaq.phlxoptions.orders.itch.v1.91.packetheader", ftypes.STRING)

-- Nasdaq PhlxOptions Orders 1.91 Application Messages
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.auction_notification_message = ProtoField.new("Auction Notification Message", "nasdaq.phlxoptions.orders.itch.v1.91.auctionnotificationmessage", ftypes.STRING, nil, nil, nil, "When a symbol goes into an auction, an Auction Notification Message is sent. Also if any auction parameters change during the auction, size for example, a new Auction Notification message will be sent for that symbol.")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.complex_auction_notification_message = ProtoField.new("Complex Auction Notification Message", "nasdaq.phlxoptions.orders.itch.v1.91.complexauctionnotificationmessage", ftypes.STRING, nil, nil, nil, "When a Complex Order Live Auction (COLA) or PIXL/Solicitation auction starts for a strategy of an underlying, a COLA/PIXL/Solicitation notification message containing the auction information will be sent.")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.complex_order_message = ProtoField.new("Complex Order Message", "nasdaq.phlxoptions.orders.itch.v1.91.complexordermessage", ftypes.STRING, nil, nil, nil, "When a Complex Order is received or any change is made to a complex order for an underlying, a Complex Order Message containing the order information will be sent.")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.complex_order_strategy_message = ProtoField.new("Complex Order Strategy Message", "nasdaq.phlxoptions.orders.itch.v1.91.complexorderstrategymessage", ftypes.STRING, nil, nil, nil, "Whenever a complex order is added in the system for an underlying, the order is normalized and results in either the creation of a new complex strategy or is added to an existing strategy. A Complex Order Strategy Message containing the strategy definition will be sent.")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.complex_trading_action_message = ProtoField.new("Complex Trading Action Message", "nasdaq.phlxoptions.orders.itch.v1.91.complextradingactionmessage", ftypes.STRING, nil, nil, nil, "PHLX uses this administrative message to indicate the current trading status of a strategy within the PHLX Options Market.")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.options_directory_message = ProtoField.new("Options Directory Message", "nasdaq.phlxoptions.orders.itch.v1.91.optionsdirectorymessage", ftypes.STRING, nil, nil, nil, "At the start of each trading day, PHLX disseminates directory messages for all symbols trading on the PHLX option system.")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.security_open_closed_message = ProtoField.new("Security Open Closed Message", "nasdaq.phlxoptions.orders.itch.v1.91.securityopenclosedmessage", ftypes.STRING, nil, nil, nil, "PHLX uses this administrative message to indicate when an option has completed the opening process and is now available for auto execution or when the option has closed and is no longer available for auto execution.")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.security_trading_action_message = ProtoField.new("Security Trading Action Message", "nasdaq.phlxoptions.orders.itch.v1.91.securitytradingactionmessage", ftypes.STRING, nil, nil, nil, "PHLX uses this administrative message to indicate the current trading status of an index or equity option within the PHLX Options Market.")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.simple_order_message = ProtoField.new("Simple Order Message", "nasdaq.phlxoptions.orders.itch.v1.91.simpleordermessage", ftypes.STRING, nil, nil, nil, "When a Single Order is received or any change is made to an order, an Order message containing the current order status will be sent.")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.strategy_open_closed_message = ProtoField.new("Strategy Open Closed Message", "nasdaq.phlxoptions.orders.itch.v1.91.strategyopenclosedmessage", ftypes.STRING, nil, nil, nil, "PHLX uses this administrative message to indicate when a strategy has completed the opening process or when the strategy has closed and is no longer available for auto execution.")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.system_event_message = ProtoField.new("System Event Message", "nasdaq.phlxoptions.orders.itch.v1.91.systemeventmessage", ftypes.STRING, nil, nil, nil, "The system event message type is used to signal a market or data feed handler event.")

-- Nasdaq PhlxOptions Orders 1.91 Session Messages
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.end_of_session = ProtoField.new("End Of Session", "nasdaq.phlxoptions.orders.itch.v1.91.endofsession", ftypes.BYTES, nil, nil, nil, "Mold Udp end of session")
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.heartbeat = ProtoField.new("Heartbeat", "nasdaq.phlxoptions.orders.itch.v1.91.heartbeat", ftypes.BYTES, nil, nil, nil, "Mold Udp heartbeat")

-- Nasdaq PhlxOptions Orders Itch 1.91 Generated Fields
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.complex_order_leg_index = ProtoField.new("Complex Order Leg Index", "nasdaq.phlxoptions.orders.itch.v1.91.complexorderlegindex", ftypes.UINT16)
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.complex_order_strategy_leg_index = ProtoField.new("Complex Order Strategy Leg Index", "nasdaq.phlxoptions.orders.itch.v1.91.complexorderstrategylegindex", ftypes.UINT16)
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.message_index = ProtoField.new("Message Index", "nasdaq.phlxoptions.orders.itch.v1.91.messageindex", ftypes.UINT16)
omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "nasdaq.phlxoptions.orders.itch.v1.91.messagesequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nasdaq_phlxoptions_orders_itch_v1_91.experts.message_after_end_of_session = ProtoExpert.new("nasdaq.phlxoptions.orders.itch.v1.91.messageafterendofsession", "Message after the end of session, which must be the last block of its packet", expert.group.SEQUENCE, expert.severity.WARN)

-----------------------------------------------------------------------
-- Nasdaq PhlxOptions Orders Itch 1.91 Formatting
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
nasdaq_phlxoptions_orders_itch_v1_91.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Nasdaq PhlxOptions Orders Itch 1.91 Element Dissection Options
show.application_messages = true
show.repeating_groups = true
show.structs = true
show.headers = true
show.indexes = true
show.sequences = true

-- Register Nasdaq PhlxOptions Orders Itch 1.91 Show Options
omi_nasdaq_phlxoptions_orders_itch_v1_91.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nasdaq_phlxoptions_orders_itch_v1_91.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_nasdaq_phlxoptions_orders_itch_v1_91.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nasdaq_phlxoptions_orders_itch_v1_91.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nasdaq_phlxoptions_orders_itch_v1_91.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_nasdaq_phlxoptions_orders_itch_v1_91.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_nasdaq_phlxoptions_orders_itch_v1_91.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nasdaq_phlxoptions_orders_itch_v1_91.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nasdaq_phlxoptions_orders_itch_v1_91.prefs.show_application_messages then
    show.application_messages = omi_nasdaq_phlxoptions_orders_itch_v1_91.prefs.show_application_messages
  end
  if show.headers ~= omi_nasdaq_phlxoptions_orders_itch_v1_91.prefs.show_headers then
    show.headers = omi_nasdaq_phlxoptions_orders_itch_v1_91.prefs.show_headers
  end
  if show.repeating_groups ~= omi_nasdaq_phlxoptions_orders_itch_v1_91.prefs.show_repeating_groups then
    show.repeating_groups = omi_nasdaq_phlxoptions_orders_itch_v1_91.prefs.show_repeating_groups
  end
  if show.structs ~= omi_nasdaq_phlxoptions_orders_itch_v1_91.prefs.show_structs then
    show.structs = omi_nasdaq_phlxoptions_orders_itch_v1_91.prefs.show_structs
  end
  if show.indexes ~= omi_nasdaq_phlxoptions_orders_itch_v1_91.prefs.show_indexes then
    show.indexes = omi_nasdaq_phlxoptions_orders_itch_v1_91.prefs.show_indexes
  end
  if show.sequences ~= omi_nasdaq_phlxoptions_orders_itch_v1_91.prefs.show_sequences then
    show.sequences = omi_nasdaq_phlxoptions_orders_itch_v1_91.prefs.show_sequences
  end
  if nasdaq_phlxoptions_orders_itch_v1_91.timestamp_format ~= omi_nasdaq_phlxoptions_orders_itch_v1_91.prefs.timestamp_format then
    nasdaq_phlxoptions_orders_itch_v1_91.timestamp_format = omi_nasdaq_phlxoptions_orders_itch_v1_91.prefs.timestamp_format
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
-- Nasdaq PhlxOptions Orders Itch 1.91 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Action: Defines the state of the strategy

nasdaq_phlxoptions_orders_itch_v1_91.action = {}

-- Size: Action
nasdaq_phlxoptions_orders_itch_v1_91.action.size = 1

-- Parse: Action
nasdaq_phlxoptions_orders_itch_v1_91.action.parse = TvbRange.string

-- Display: Action
nasdaq_phlxoptions_orders_itch_v1_91.action.labels = {
  ["A"] = "Action: Add (A)",
  ["D"] = "Action: Delete (D)",
}

nasdaq_phlxoptions_orders_itch_v1_91.action.display = function(value)
  return nasdaq_phlxoptions_orders_itch_v1_91.action.labels[value] or "Action: Unknown("..value..")"
end

-- Dissect: Action
nasdaq_phlxoptions_orders_itch_v1_91.action.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.action.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.action.parse(range)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- All Or None: Indicates if order is All or None Order:

nasdaq_phlxoptions_orders_itch_v1_91.all_or_none = {}

-- Size: All Or None
nasdaq_phlxoptions_orders_itch_v1_91.all_or_none.size = 1

-- Parse: All Or None
nasdaq_phlxoptions_orders_itch_v1_91.all_or_none.parse = TvbRange.string

-- Display: All Or None
nasdaq_phlxoptions_orders_itch_v1_91.all_or_none.labels = {
  ["Y"] = "All Or None: All Or None Order (Y)",
  ["N"] = "All Or None: Not All Or None Order (N)",
}

nasdaq_phlxoptions_orders_itch_v1_91.all_or_none.display = function(value)
  return nasdaq_phlxoptions_orders_itch_v1_91.all_or_none.labels[value] or "All Or None: Unknown("..value..")"
end

-- Dissect: All Or None
nasdaq_phlxoptions_orders_itch_v1_91.all_or_none.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.all_or_none.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.all_or_none.parse(range)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.all_or_none.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.all_or_none, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Id: Uniquely identifies the Auction for the trading day. Presently the Auction ID will be
-- zero for non-PIXL auctions.

nasdaq_phlxoptions_orders_itch_v1_91.auction_id = {}

-- Size: Auction Id
nasdaq_phlxoptions_orders_itch_v1_91.auction_id.size = 4

-- Parse: Auction Id
nasdaq_phlxoptions_orders_itch_v1_91.auction_id.parse = TvbRange.uint

-- Display: Auction Id
nasdaq_phlxoptions_orders_itch_v1_91.auction_id.display = function(value)
  return "Auction Id: "..value
end

-- Dissect: Auction Id
nasdaq_phlxoptions_orders_itch_v1_91.auction_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.auction_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.auction_id.parse(range)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.auction_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.auction_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Side: Indicates the side of the auction:

nasdaq_phlxoptions_orders_itch_v1_91.auction_side = {}

-- Size: Auction Side
nasdaq_phlxoptions_orders_itch_v1_91.auction_side.size = 1

-- Parse: Auction Side
nasdaq_phlxoptions_orders_itch_v1_91.auction_side.parse = TvbRange.string

-- Display: Auction Side
nasdaq_phlxoptions_orders_itch_v1_91.auction_side.labels = {
  ["B"] = "Auction Side: Buy (B)",
  ["S"] = "Auction Side: Sell (S)",
  ["*"] = "Auction Side: Solicitation Auction (*)",
}

nasdaq_phlxoptions_orders_itch_v1_91.auction_side.display = function(value)
  return nasdaq_phlxoptions_orders_itch_v1_91.auction_side.labels[value] or "Auction Side: Unknown("..value..")"
end

-- Dissect: Auction Side
nasdaq_phlxoptions_orders_itch_v1_91.auction_side.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.auction_side.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.auction_side.parse(range)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.auction_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.auction_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Type: Type of Auction:

nasdaq_phlxoptions_orders_itch_v1_91.auction_type = {}

-- Size: Auction Type
nasdaq_phlxoptions_orders_itch_v1_91.auction_type.size = 1

-- Parse: Auction Type
nasdaq_phlxoptions_orders_itch_v1_91.auction_type.parse = TvbRange.string

-- Display: Auction Type
nasdaq_phlxoptions_orders_itch_v1_91.auction_type.labels = {
  ["C"] = "Auction Type: Cola (C)",
  ["O"] = "Auction Type: Opening (O)",
  ["R"] = "Auction Type: Reopening (R)",
  ["P"] = "Auction Type: Pixl (P)",
  ["S"] = "Auction Type: Solicitation (S)",
  ["I"] = "Auction Type: Order Exposure (I)",
}

nasdaq_phlxoptions_orders_itch_v1_91.auction_type.display = function(value)
  return nasdaq_phlxoptions_orders_itch_v1_91.auction_type.labels[value] or "Auction Type: Unknown("..value..")"
end

-- Dissect: Auction Type
nasdaq_phlxoptions_orders_itch_v1_91.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.auction_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.auction_type.parse(range)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.auction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Trading State: Reflects the current trading state for the option on the PHLX market.

nasdaq_phlxoptions_orders_itch_v1_91.current_trading_state = {}

-- Size: Current Trading State
nasdaq_phlxoptions_orders_itch_v1_91.current_trading_state.size = 1

-- Parse: Current Trading State
nasdaq_phlxoptions_orders_itch_v1_91.current_trading_state.parse = TvbRange.string

-- Display: Current Trading State
nasdaq_phlxoptions_orders_itch_v1_91.current_trading_state.labels = {
  ["H"] = "Current Trading State: Halt In Effect (H)",
  ["T"] = "Current Trading State: Phlx Trading Resumed (T)",
}

nasdaq_phlxoptions_orders_itch_v1_91.current_trading_state.display = function(value)
  return nasdaq_phlxoptions_orders_itch_v1_91.current_trading_state.labels[value] or "Current Trading State: Unknown("..value..")"
end

-- Dissect: Current Trading State
nasdaq_phlxoptions_orders_itch_v1_91.current_trading_state.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.current_trading_state.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.current_trading_state.parse(range)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.current_trading_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.current_trading_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Customer Firm Indicator: Indicates whether this is a Customer/Firm

nasdaq_phlxoptions_orders_itch_v1_91.customer_firm_indicator = {}

-- Size: Customer Firm Indicator
nasdaq_phlxoptions_orders_itch_v1_91.customer_firm_indicator.size = 1

-- Parse: Customer Firm Indicator
nasdaq_phlxoptions_orders_itch_v1_91.customer_firm_indicator.parse = TvbRange.string

-- Display: Customer Firm Indicator
nasdaq_phlxoptions_orders_itch_v1_91.customer_firm_indicator.display = function(value)
  if value == "C" then
    return "Customer Firm Indicator: Customer Order (C)"
  end
  if value == "F" then
    return "Customer Firm Indicator: Firm Order (F)"
  end
  if value == "M" then
    return "Customer Firm Indicator: On Floor Market Maker (M)"
  end
  if value == "B" then
    return "Customer Firm Indicator: Broker Dealer Order (B)"
  end
  if value == "P" then
    return "Customer Firm Indicator: Professional Order (P)"
  end
  if value == " " then
    return "Customer Firm Indicator: Na For Implied Order (<whitespace>)"
  end

  return "Customer Firm Indicator: Unknown("..value..")"
end

-- Dissect: Customer Firm Indicator
nasdaq_phlxoptions_orders_itch_v1_91.customer_firm_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.customer_firm_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.customer_firm_indicator.parse(range)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.customer_firm_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.customer_firm_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Debit Or Credit: Price Debit or Credit value

nasdaq_phlxoptions_orders_itch_v1_91.debit_or_credit = {}

-- Size: Debit Or Credit
nasdaq_phlxoptions_orders_itch_v1_91.debit_or_credit.size = 1

-- Parse: Debit Or Credit
nasdaq_phlxoptions_orders_itch_v1_91.debit_or_credit.parse = TvbRange.string

-- Display: Debit Or Credit
nasdaq_phlxoptions_orders_itch_v1_91.debit_or_credit.display = function(value)
  if value == "D" then
    return "Debit Or Credit: Net Debit (D)"
  end
  if value == "C" then
    return "Debit Or Credit: Net Credit (C)"
  end
  if value == " " then
    return "Debit Or Credit: Even Or Market Order (<whitespace>)"
  end
  if value == "*" then
    return "Debit Or Credit: Anonymous (*)"
  end

  return "Debit Or Credit: Unknown("..value..")"
end

-- Dissect: Debit Or Credit
nasdaq_phlxoptions_orders_itch_v1_91.debit_or_credit.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.debit_or_credit.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.debit_or_credit.parse(range)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.debit_or_credit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.debit_or_credit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Code: Refer to System Event Codes below

nasdaq_phlxoptions_orders_itch_v1_91.event_code = {}

-- Size: Event Code
nasdaq_phlxoptions_orders_itch_v1_91.event_code.size = 1

-- Parse: Event Code
nasdaq_phlxoptions_orders_itch_v1_91.event_code.parse = TvbRange.string

-- Display: Event Code
nasdaq_phlxoptions_orders_itch_v1_91.event_code.labels = {
  ["O"] = "Event Code: Start Of Messages (O)",
  ["S"] = "Event Code: Start Of System Hours (S)",
  ["Q"] = "Event Code: Start Of Opening Process (Q)",
  ["N"] = "Event Code: Start Of Normal Hours Closing Process (N)",
  ["L"] = "Event Code: Start Of Late Hours Closing Process (L)",
  ["E"] = "Event Code: End Of System Hours (E)",
  ["C"] = "Event Code: End Of Messages (C)",
  ["W"] = "Event Code: End Of Wco Early Closing (W)",
}

nasdaq_phlxoptions_orders_itch_v1_91.event_code.display = function(value)
  return nasdaq_phlxoptions_orders_itch_v1_91.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
nasdaq_phlxoptions_orders_itch_v1_91.event_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.event_code.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.event_code.parse(range)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Executable Order Volume: Volume available for execution at PHLX.

nasdaq_phlxoptions_orders_itch_v1_91.executable_order_volume = {}

-- Size: Executable Order Volume
nasdaq_phlxoptions_orders_itch_v1_91.executable_order_volume.size = 4

-- Parse: Executable Order Volume
nasdaq_phlxoptions_orders_itch_v1_91.executable_order_volume.parse = TvbRange.uint

-- Display: Executable Order Volume
nasdaq_phlxoptions_orders_itch_v1_91.executable_order_volume.display = function(value)
  return "Executable Order Volume: "..value
end

-- Dissect: Executable Order Volume
nasdaq_phlxoptions_orders_itch_v1_91.executable_order_volume.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.executable_order_volume.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.executable_order_volume.parse(range)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.executable_order_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.executable_order_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Explicit Strike Price: Denotes the explicit strike price of the option. Refer to Data Types for
-- field processing notes.

nasdaq_phlxoptions_orders_itch_v1_91.explicit_strike_price = {}

-- Size: Explicit Strike Price
nasdaq_phlxoptions_orders_itch_v1_91.explicit_strike_price.size = 4

-- Parse: Explicit Strike Price
nasdaq_phlxoptions_orders_itch_v1_91.explicit_strike_price.parse = TvbRange.uint

-- Display: Explicit Strike Price
nasdaq_phlxoptions_orders_itch_v1_91.explicit_strike_price.display = function(value)
  return "Explicit Strike Price: "..value
end

-- Translate: Explicit Strike Price
nasdaq_phlxoptions_orders_itch_v1_91.explicit_strike_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Explicit Strike Price
nasdaq_phlxoptions_orders_itch_v1_91.explicit_strike_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.explicit_strike_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_phlxoptions_orders_itch_v1_91.explicit_strike_price.parse(range)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.explicit_strike_price.translate(raw)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.explicit_strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.explicit_strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Imbalance Volume: Total number of contracts better than Price (includes Orders that cannot be
-- filled). The Exposed Order size.

nasdaq_phlxoptions_orders_itch_v1_91.imbalance_volume = {}

-- Size: Imbalance Volume
nasdaq_phlxoptions_orders_itch_v1_91.imbalance_volume.size = 4

-- Parse: Imbalance Volume
nasdaq_phlxoptions_orders_itch_v1_91.imbalance_volume.parse = TvbRange.uint

-- Display: Imbalance Volume
nasdaq_phlxoptions_orders_itch_v1_91.imbalance_volume.display = function(value)
  return "Imbalance Volume: "..value
end

-- Dissect: Imbalance Volume
nasdaq_phlxoptions_orders_itch_v1_91.imbalance_volume.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.imbalance_volume.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.imbalance_volume.parse(range)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.imbalance_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.imbalance_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Open Close Indicator: Indicates whether this Order opens or closes a position for leg:

nasdaq_phlxoptions_orders_itch_v1_91.leg_open_close_indicator = {}

-- Size: Leg Open Close Indicator
nasdaq_phlxoptions_orders_itch_v1_91.leg_open_close_indicator.size = 1

-- Parse: Leg Open Close Indicator
nasdaq_phlxoptions_orders_itch_v1_91.leg_open_close_indicator.parse = TvbRange.string

-- Display: Leg Open Close Indicator
nasdaq_phlxoptions_orders_itch_v1_91.leg_open_close_indicator.display = function(value)
  if value == "O" then
    return "Leg Open Close Indicator: Opens Position (O)"
  end
  if value == "C" then
    return "Leg Open Close Indicator: Closes Position (C)"
  end
  if value == " " then
    return "Leg Open Close Indicator: Stock Leg (<whitespace>)"
  end

  return "Leg Open Close Indicator: Unknown("..value..")"
end

-- Dissect: Leg Open Close Indicator
nasdaq_phlxoptions_orders_itch_v1_91.leg_open_close_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.leg_open_close_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.leg_open_close_indicator.parse(range)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.leg_open_close_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.leg_open_close_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Ratio: Strategy Leg Ratio

nasdaq_phlxoptions_orders_itch_v1_91.leg_ratio = {}

-- Size: Leg Ratio
nasdaq_phlxoptions_orders_itch_v1_91.leg_ratio.size = 4

-- Parse: Leg Ratio
nasdaq_phlxoptions_orders_itch_v1_91.leg_ratio.parse = TvbRange.uint

-- Display: Leg Ratio
nasdaq_phlxoptions_orders_itch_v1_91.leg_ratio.display = function(value)
  return "Leg Ratio: "..value
end

-- Dissect: Leg Ratio
nasdaq_phlxoptions_orders_itch_v1_91.leg_ratio.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.leg_ratio.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.leg_ratio.parse(range)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.leg_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.leg_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Limit Price: Limit Price of Limit or Stop Order. Otherwise field is zero.

nasdaq_phlxoptions_orders_itch_v1_91.limit_price = {}

-- Size: Limit Price
nasdaq_phlxoptions_orders_itch_v1_91.limit_price.size = 4

-- Parse: Limit Price
nasdaq_phlxoptions_orders_itch_v1_91.limit_price.parse = TvbRange.uint

-- Display: Limit Price
nasdaq_phlxoptions_orders_itch_v1_91.limit_price.display = function(value)
  return "Limit Price: "..value
end

-- Translate: Limit Price
nasdaq_phlxoptions_orders_itch_v1_91.limit_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Limit Price
nasdaq_phlxoptions_orders_itch_v1_91.limit_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.limit_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_phlxoptions_orders_itch_v1_91.limit_price.parse(range)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.limit_price.translate(raw)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.limit_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.limit_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Qualifier: Market Qualifier value

nasdaq_phlxoptions_orders_itch_v1_91.market_qualifier = {}

-- Size: Market Qualifier
nasdaq_phlxoptions_orders_itch_v1_91.market_qualifier.size = 1

-- Parse: Market Qualifier
nasdaq_phlxoptions_orders_itch_v1_91.market_qualifier.parse = TvbRange.string

-- Display: Market Qualifier
nasdaq_phlxoptions_orders_itch_v1_91.market_qualifier.display = function(value)
  if value == "O" then
    return "Market Qualifier: Opening Order (O)"
  end
  if value == "I" then
    return "Market Qualifier: Implied Order (I)"
  end
  if value == " " then
    return "Market Qualifier: Na (<whitespace>)"
  end

  return "Market Qualifier: Unknown("..value..")"
end

-- Dissect: Market Qualifier
nasdaq_phlxoptions_orders_itch_v1_91.market_qualifier.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.market_qualifier.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.market_qualifier.parse(range)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.market_qualifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.market_qualifier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Matched Volume: Volume that can be traded at Price. For Order Exposure, Matched Volume is zero

nasdaq_phlxoptions_orders_itch_v1_91.matched_volume = {}

-- Size: Matched Volume
nasdaq_phlxoptions_orders_itch_v1_91.matched_volume.size = 4

-- Parse: Matched Volume
nasdaq_phlxoptions_orders_itch_v1_91.matched_volume.parse = TvbRange.uint

-- Display: Matched Volume
nasdaq_phlxoptions_orders_itch_v1_91.matched_volume.display = function(value)
  return "Matched Volume: "..value
end

-- Dissect: Matched Volume
nasdaq_phlxoptions_orders_itch_v1_91.matched_volume.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.matched_volume.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.matched_volume.parse(range)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.matched_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.matched_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

nasdaq_phlxoptions_orders_itch_v1_91.message_count = {}

-- Size: Message Count
nasdaq_phlxoptions_orders_itch_v1_91.message_count.size = 2

-- Parse: Message Count
nasdaq_phlxoptions_orders_itch_v1_91.message_count.parse = TvbRange.le_uint

-- Display: Message Count
nasdaq_phlxoptions_orders_itch_v1_91.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
nasdaq_phlxoptions_orders_itch_v1_91.message_count.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.message_count.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.message_count.parse(range)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of data message not including this field

nasdaq_phlxoptions_orders_itch_v1_91.message_length = {}

-- Size: Message Length
nasdaq_phlxoptions_orders_itch_v1_91.message_length.size = 2

-- Parse: Message Length
nasdaq_phlxoptions_orders_itch_v1_91.message_length.parse = TvbRange.le_uint

-- Display: Message Length
nasdaq_phlxoptions_orders_itch_v1_91.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
nasdaq_phlxoptions_orders_itch_v1_91.message_length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.message_length.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.message_length.parse(range)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

nasdaq_phlxoptions_orders_itch_v1_91.message_type = {}

-- Size: Message Type
nasdaq_phlxoptions_orders_itch_v1_91.message_type.size = 1

-- Parse: Message Type
nasdaq_phlxoptions_orders_itch_v1_91.message_type.parse = TvbRange.string

-- Display: Message Type
nasdaq_phlxoptions_orders_itch_v1_91.message_type.labels = {
  ["S"] = "Message Type: System Event Message (S)",
  ["D"] = "Message Type: Options Directory Message (D)",
  ["R"] = "Message Type: Complex Order Strategy Message (R)",
  ["H"] = "Message Type: Security Trading Action Message (H)",
  ["I"] = "Message Type: Complex Trading Action Message (I)",
  ["P"] = "Message Type: Security Open Closed Message (P)",
  ["Q"] = "Message Type: Strategy Open Closed Message (Q)",
  ["O"] = "Message Type: Simple Order Message (O)",
  ["X"] = "Message Type: Complex Order Message (X)",
  ["A"] = "Message Type: Auction Notification Message (A)",
  ["C"] = "Message Type: Complex Auction Notification Message (C)",
}

nasdaq_phlxoptions_orders_itch_v1_91.message_type.display = function(value)
  return nasdaq_phlxoptions_orders_itch_v1_91.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nasdaq_phlxoptions_orders_itch_v1_91.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.message_type.parse(range)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nanoseconds: Nanoseconds portion of the timestamp

nasdaq_phlxoptions_orders_itch_v1_91.nanoseconds = {}

-- Size: Nanoseconds
nasdaq_phlxoptions_orders_itch_v1_91.nanoseconds.size = 4

-- Parse: Nanoseconds
nasdaq_phlxoptions_orders_itch_v1_91.nanoseconds.parse = TvbRange.uint

-- Display: Nanoseconds
nasdaq_phlxoptions_orders_itch_v1_91.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
nasdaq_phlxoptions_orders_itch_v1_91.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.nanoseconds.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.nanoseconds.parse(range)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Legs: Number of legs in the strategy

nasdaq_phlxoptions_orders_itch_v1_91.number_of_legs = {}

-- Size: Number Of Legs
nasdaq_phlxoptions_orders_itch_v1_91.number_of_legs.size = 1

-- Parse: Number Of Legs
nasdaq_phlxoptions_orders_itch_v1_91.number_of_legs.parse = TvbRange.uint

-- Display: Number Of Legs
nasdaq_phlxoptions_orders_itch_v1_91.number_of_legs.display = function(value)
  return "Number Of Legs: "..value
end

-- Dissect: Number Of Legs
nasdaq_phlxoptions_orders_itch_v1_91.number_of_legs.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.number_of_legs.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.number_of_legs.parse(range)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.number_of_legs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.number_of_legs, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Close Indicator: Indicates whether this Order opens or closes a position

nasdaq_phlxoptions_orders_itch_v1_91.open_close_indicator = {}

-- Size: Open Close Indicator
nasdaq_phlxoptions_orders_itch_v1_91.open_close_indicator.size = 1

-- Parse: Open Close Indicator
nasdaq_phlxoptions_orders_itch_v1_91.open_close_indicator.parse = TvbRange.string

-- Display: Open Close Indicator
nasdaq_phlxoptions_orders_itch_v1_91.open_close_indicator.display = function(value)
  if value == "O" then
    return "Open Close Indicator: Opens Position (O)"
  end
  if value == "C" then
    return "Open Close Indicator: Closes Position (C)"
  end
  if value == " " then
    return "Open Close Indicator: Na (<whitespace>)"
  end

  return "Open Close Indicator: Unknown("..value..")"
end

-- Dissect: Open Close Indicator
nasdaq_phlxoptions_orders_itch_v1_91.open_close_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.open_close_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.open_close_indicator.parse(range)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.open_close_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.open_close_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open State: Reflects the current eligibility for auto execution of the options security on the
-- PHLX. The allowable values are:

nasdaq_phlxoptions_orders_itch_v1_91.open_state = {}

-- Size: Open State
nasdaq_phlxoptions_orders_itch_v1_91.open_state.size = 1

-- Parse: Open State
nasdaq_phlxoptions_orders_itch_v1_91.open_state.parse = TvbRange.string

-- Display: Open State
nasdaq_phlxoptions_orders_itch_v1_91.open_state.labels = {
  ["Y"] = "Open State: Open For Auto Execution (Y)",
  ["N"] = "Open State: Closed For Auto Execution (N)",
}

nasdaq_phlxoptions_orders_itch_v1_91.open_state.display = function(value)
  return nasdaq_phlxoptions_orders_itch_v1_91.open_state.labels[value] or "Open State: Unknown("..value..")"
end

-- Dissect: Open State
nasdaq_phlxoptions_orders_itch_v1_91.open_state.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.open_state.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.open_state.parse(range)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.open_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.open_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Closing Type: Denotes the closing of the option.

nasdaq_phlxoptions_orders_itch_v1_91.option_closing_type = {}

-- Size: Option Closing Type
nasdaq_phlxoptions_orders_itch_v1_91.option_closing_type.size = 1

-- Parse: Option Closing Type
nasdaq_phlxoptions_orders_itch_v1_91.option_closing_type.parse = TvbRange.string

-- Display: Option Closing Type
nasdaq_phlxoptions_orders_itch_v1_91.option_closing_type.labels = {
  ["N"] = "Option Closing Type: Normal (N)",
  ["L"] = "Option Closing Type: Late (L)",
  ["W"] = "Option Closing Type: Wco Early Closing (W)",
}

nasdaq_phlxoptions_orders_itch_v1_91.option_closing_type.display = function(value)
  return nasdaq_phlxoptions_orders_itch_v1_91.option_closing_type.labels[value] or "Option Closing Type: Unknown("..value..")"
end

-- Dissect: Option Closing Type
nasdaq_phlxoptions_orders_itch_v1_91.option_closing_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.option_closing_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.option_closing_type.parse(range)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.option_closing_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.option_closing_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Id: PHLX Option ID assigned daily, valid for the trading day

nasdaq_phlxoptions_orders_itch_v1_91.option_id = {}

-- Size: Option Id
nasdaq_phlxoptions_orders_itch_v1_91.option_id.size = 4

-- Parse: Option Id
nasdaq_phlxoptions_orders_itch_v1_91.option_id.parse = TvbRange.uint

-- Display: Option Id
nasdaq_phlxoptions_orders_itch_v1_91.option_id.display = function(value)
  return "Option Id: "..value
end

-- Dissect: Option Id
nasdaq_phlxoptions_orders_itch_v1_91.option_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.option_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.option_id.parse(range)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.option_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.option_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Type

nasdaq_phlxoptions_orders_itch_v1_91.option_type = {}

-- Size: Option Type
nasdaq_phlxoptions_orders_itch_v1_91.option_type.size = 1

-- Parse: Option Type
nasdaq_phlxoptions_orders_itch_v1_91.option_type.parse = TvbRange.string

-- Display: Option Type
nasdaq_phlxoptions_orders_itch_v1_91.option_type.display = function(value)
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
nasdaq_phlxoptions_orders_itch_v1_91.option_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.option_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.option_type.parse(range)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.option_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.option_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: PHLX assigned order id

nasdaq_phlxoptions_orders_itch_v1_91.order_id = {}

-- Size: Order Id
nasdaq_phlxoptions_orders_itch_v1_91.order_id.size = 4

-- Parse: Order Id
nasdaq_phlxoptions_orders_itch_v1_91.order_id.parse = TvbRange.uint

-- Display: Order Id
nasdaq_phlxoptions_orders_itch_v1_91.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
nasdaq_phlxoptions_orders_itch_v1_91.order_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.order_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.order_id.parse(range)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Status: Indicates the current status of the order

nasdaq_phlxoptions_orders_itch_v1_91.order_status = {}

-- Size: Order Status
nasdaq_phlxoptions_orders_itch_v1_91.order_status.size = 1

-- Parse: Order Status
nasdaq_phlxoptions_orders_itch_v1_91.order_status.parse = TvbRange.string

-- Display: Order Status
nasdaq_phlxoptions_orders_itch_v1_91.order_status.labels = {
  ["O"] = "Order Status: Open (O)",
  ["F"] = "Order Status: Filled (F)",
  ["C"] = "Order Status: Cancelled (C)",
  ["R"] = "Order Status: Renotification (R)",
}

nasdaq_phlxoptions_orders_itch_v1_91.order_status.display = function(value)
  return nasdaq_phlxoptions_orders_itch_v1_91.order_status.labels[value] or "Order Status: Unknown("..value..")"
end

-- Dissect: Order Status
nasdaq_phlxoptions_orders_itch_v1_91.order_status.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.order_status.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.order_status.parse(range)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.order_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.order_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Type: Indicates the type of order

nasdaq_phlxoptions_orders_itch_v1_91.order_type = {}

-- Size: Order Type
nasdaq_phlxoptions_orders_itch_v1_91.order_type.size = 1

-- Parse: Order Type
nasdaq_phlxoptions_orders_itch_v1_91.order_type.parse = TvbRange.string

-- Display: Order Type
nasdaq_phlxoptions_orders_itch_v1_91.order_type.labels = {
  ["M"] = "Order Type: Market (M)",
  ["L"] = "Order Type: Limit (L)",
  ["*"] = "Order Type: Anonymous (*)",
}

nasdaq_phlxoptions_orders_itch_v1_91.order_type.display = function(value)
  return nasdaq_phlxoptions_orders_itch_v1_91.order_type.labels[value] or "Order Type: Unknown("..value..")"
end

-- Dissect: Order Type
nasdaq_phlxoptions_orders_itch_v1_91.order_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.order_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.order_type.parse(range)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.order_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.order_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Order Volume: Original Order Volume for this order

nasdaq_phlxoptions_orders_itch_v1_91.original_order_volume = {}

-- Size: Original Order Volume
nasdaq_phlxoptions_orders_itch_v1_91.original_order_volume.size = 4

-- Parse: Original Order Volume
nasdaq_phlxoptions_orders_itch_v1_91.original_order_volume.parse = TvbRange.uint

-- Display: Original Order Volume
nasdaq_phlxoptions_orders_itch_v1_91.original_order_volume.display = function(value)
  return "Original Order Volume: "..value
end

-- Dissect: Original Order Volume
nasdaq_phlxoptions_orders_itch_v1_91.original_order_volume.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.original_order_volume.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.original_order_volume.parse(range)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.original_order_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.original_order_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Phlx Tradable: Denotes whether or not this option is tradable at the PHLX exchange.

nasdaq_phlxoptions_orders_itch_v1_91.phlx_tradable = {}

-- Size: Phlx Tradable
nasdaq_phlxoptions_orders_itch_v1_91.phlx_tradable.size = 1

-- Parse: Phlx Tradable
nasdaq_phlxoptions_orders_itch_v1_91.phlx_tradable.parse = TvbRange.string

-- Display: Phlx Tradable
nasdaq_phlxoptions_orders_itch_v1_91.phlx_tradable.labels = {
  ["Y"] = "Phlx Tradable: Tradable (Y)",
  ["N"] = "Phlx Tradable: Not Tradable (N)",
}

nasdaq_phlxoptions_orders_itch_v1_91.phlx_tradable.display = function(value)
  return nasdaq_phlxoptions_orders_itch_v1_91.phlx_tradable.labels[value] or "Phlx Tradable: Unknown("..value..")"
end

-- Dissect: Phlx Tradable
nasdaq_phlxoptions_orders_itch_v1_91.phlx_tradable.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.phlx_tradable.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.phlx_tradable.parse(range)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.phlx_tradable.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.phlx_tradable, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Price at which auction is started. For PIXL auctions, price is zero. The price at which an
-- exposed order is available for execution.

nasdaq_phlxoptions_orders_itch_v1_91.price = {}

-- Size: Price
nasdaq_phlxoptions_orders_itch_v1_91.price.size = 4

-- Parse: Price
nasdaq_phlxoptions_orders_itch_v1_91.price.parse = TvbRange.uint

-- Display: Price
nasdaq_phlxoptions_orders_itch_v1_91.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
nasdaq_phlxoptions_orders_itch_v1_91.price.translate = function(raw)
  return raw/10000
end

-- Dissect: Price
nasdaq_phlxoptions_orders_itch_v1_91.price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.price.size
  local range = buffer(offset, length)
  local raw = nasdaq_phlxoptions_orders_itch_v1_91.price.parse(range)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.price.translate(raw)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 3: Reserved for future use

nasdaq_phlxoptions_orders_itch_v1_91.reserved_3 = {}

-- Size: Reserved 3
nasdaq_phlxoptions_orders_itch_v1_91.reserved_3.size = 3

-- Parse: Reserved 3
nasdaq_phlxoptions_orders_itch_v1_91.reserved_3.parse = TvbRange.bytes

-- Display: Reserved 3
nasdaq_phlxoptions_orders_itch_v1_91.reserved_3.display = function(value)
  return "Reserved 3: "..value
end

-- Dissect: Reserved 3
nasdaq_phlxoptions_orders_itch_v1_91.reserved_3.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.reserved_3.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.reserved_3.parse(range):tohex(false, " ")
  local display = nasdaq_phlxoptions_orders_itch_v1_91.reserved_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.reserved_3, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Seconds: Seconds portion of the timestamp

nasdaq_phlxoptions_orders_itch_v1_91.seconds = {}

-- Size: Seconds
nasdaq_phlxoptions_orders_itch_v1_91.seconds.size = 4

-- Parse: Seconds
nasdaq_phlxoptions_orders_itch_v1_91.seconds.parse = TvbRange.uint

-- Display: Seconds
nasdaq_phlxoptions_orders_itch_v1_91.seconds.display = function(value)
  return "Seconds: "..value
end

-- Dissect: Seconds
nasdaq_phlxoptions_orders_itch_v1_91.seconds.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.seconds.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.seconds.parse(range)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.seconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.seconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol: Denotes the option symbol (security symbol) post-symbology rollout. Denotes the
-- root portion of the OPRA symbol pre-symbology rollout

nasdaq_phlxoptions_orders_itch_v1_91.security_symbol = {}

-- Size: Security Symbol
nasdaq_phlxoptions_orders_itch_v1_91.security_symbol.size = 5

-- Display: Security Symbol
nasdaq_phlxoptions_orders_itch_v1_91.security_symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Symbol: No Value"
  end

  return "Security Symbol: "..value
end

-- Dissect: Security Symbol
nasdaq_phlxoptions_orders_itch_v1_91.security_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.security_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_orders_itch_v1_91.security_symbol.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Security Symbol: No Value"
  end

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.security_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence Number of the first message to follow this header

nasdaq_phlxoptions_orders_itch_v1_91.sequence_number = {}

-- Size: Sequence Number
nasdaq_phlxoptions_orders_itch_v1_91.sequence_number.size = 4

-- Parse: Sequence Number
nasdaq_phlxoptions_orders_itch_v1_91.sequence_number.parse = TvbRange.le_uint

-- Display: Sequence Number
nasdaq_phlxoptions_orders_itch_v1_91.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
nasdaq_phlxoptions_orders_itch_v1_91.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.sequence_number.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.sequence_number.parse(range)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session: Identity of the multicast session the payload relates to

nasdaq_phlxoptions_orders_itch_v1_91.session = {}

-- Size: Session
nasdaq_phlxoptions_orders_itch_v1_91.session.size = 10

-- Display: Session
nasdaq_phlxoptions_orders_itch_v1_91.session.display = function(value)
  return "Session: "..value
end

-- Dissect: Session
nasdaq_phlxoptions_orders_itch_v1_91.session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.session.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_orders_itch_v1_91.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: Indicates the side of the order

nasdaq_phlxoptions_orders_itch_v1_91.side = {}

-- Size: Side
nasdaq_phlxoptions_orders_itch_v1_91.side.size = 1

-- Parse: Side
nasdaq_phlxoptions_orders_itch_v1_91.side.parse = TvbRange.string

-- Display: Side
nasdaq_phlxoptions_orders_itch_v1_91.side.labels = {
  ["B"] = "Side: Buy (B)",
  ["S"] = "Side: Sell (S)",
  ["*"] = "Side: Hidden (*)",
}

nasdaq_phlxoptions_orders_itch_v1_91.side.display = function(value)
  return nasdaq_phlxoptions_orders_itch_v1_91.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
nasdaq_phlxoptions_orders_itch_v1_91.side.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.side.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.side.parse(range)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Source: Identifies the source of the Option, valid for the trading day

nasdaq_phlxoptions_orders_itch_v1_91.source = {}

-- Size: Source
nasdaq_phlxoptions_orders_itch_v1_91.source.size = 1

-- Parse: Source
nasdaq_phlxoptions_orders_itch_v1_91.source.parse = TvbRange.uint

-- Display: Source
nasdaq_phlxoptions_orders_itch_v1_91.source.display = function(value)
  return "Source: "..value
end

-- Dissect: Source
nasdaq_phlxoptions_orders_itch_v1_91.source.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.source.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.source.parse(range)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.source, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strategy Id: PHLX Strategy ID assigned daily, valid while there are any open complex orders for
-- the day

nasdaq_phlxoptions_orders_itch_v1_91.strategy_id = {}

-- Size: Strategy Id
nasdaq_phlxoptions_orders_itch_v1_91.strategy_id.size = 4

-- Parse: Strategy Id
nasdaq_phlxoptions_orders_itch_v1_91.strategy_id.parse = TvbRange.uint

-- Display: Strategy Id
nasdaq_phlxoptions_orders_itch_v1_91.strategy_id.display = function(value)
  return "Strategy Id: "..value
end

-- Dissect: Strategy Id
nasdaq_phlxoptions_orders_itch_v1_91.strategy_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.strategy_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.strategy_id.parse(range)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.strategy_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.strategy_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time In Force: Indicates duration of the order

nasdaq_phlxoptions_orders_itch_v1_91.time_in_force = {}

-- Size: Time In Force
nasdaq_phlxoptions_orders_itch_v1_91.time_in_force.size = 1

-- Parse: Time In Force
nasdaq_phlxoptions_orders_itch_v1_91.time_in_force.parse = TvbRange.string

-- Display: Time In Force
nasdaq_phlxoptions_orders_itch_v1_91.time_in_force.labels = {
  ["D"] = "Time In Force: Day Order (D)",
  ["G"] = "Time In Force: Gtc (G)",
  ["I"] = "Time In Force: Ioc (I)",
}

nasdaq_phlxoptions_orders_itch_v1_91.time_in_force.display = function(value)
  return nasdaq_phlxoptions_orders_itch_v1_91.time_in_force.labels[value] or "Time In Force: Unknown("..value..")"
end

-- Dissect: Time In Force
nasdaq_phlxoptions_orders_itch_v1_91.time_in_force.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.time_in_force.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.time_in_force.parse(range)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.time_in_force.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.time_in_force, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Symbol: Underlying Symbol for the strategy. All legs in this strategy belong to this
-- Underlying

nasdaq_phlxoptions_orders_itch_v1_91.underlying_symbol = {}

-- Size: Underlying Symbol
nasdaq_phlxoptions_orders_itch_v1_91.underlying_symbol.size = 13

-- Display: Underlying Symbol
nasdaq_phlxoptions_orders_itch_v1_91.underlying_symbol.display = function(value)
  return "Underlying Symbol: "..value
end

-- Dissect: Underlying Symbol
nasdaq_phlxoptions_orders_itch_v1_91.underlying_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.underlying_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_orders_itch_v1_91.underlying_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.underlying_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: Version of PHLX Orders. Currently set to 1

nasdaq_phlxoptions_orders_itch_v1_91.version = {}

-- Size: Version
nasdaq_phlxoptions_orders_itch_v1_91.version.size = 1

-- Parse: Version
nasdaq_phlxoptions_orders_itch_v1_91.version.parse = TvbRange.uint

-- Display: Version
nasdaq_phlxoptions_orders_itch_v1_91.version.display = function(value)
  return "Version: "..value
end

-- Dissect: Version
nasdaq_phlxoptions_orders_itch_v1_91.version.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.version.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.version.parse(range)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume: Total volume available in COLA/PIXL/Solicitation. This field will be 0 under certain
-- conditions for COLA when the strategy is opening.

nasdaq_phlxoptions_orders_itch_v1_91.volume = {}

-- Size: Volume
nasdaq_phlxoptions_orders_itch_v1_91.volume.size = 4

-- Parse: Volume
nasdaq_phlxoptions_orders_itch_v1_91.volume.parse = TvbRange.uint

-- Display: Volume
nasdaq_phlxoptions_orders_itch_v1_91.volume.display = function(value)
  return "Volume: "..value
end

-- Dissect: Volume
nasdaq_phlxoptions_orders_itch_v1_91.volume.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_orders_itch_v1_91.volume.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.volume.parse(range)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.volume, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nasdaq PhlxOptions Orders Itch 1.91
-----------------------------------------------------------------------

-- ***********************************************************************
-- Timestamp: Time the message was sent: seconds after midnight and the nanosecond portion, U.S.
-- Eastern Time

nasdaq_phlxoptions_orders_itch_v1_91.timestamp = {}

-- Size: Timestamp
nasdaq_phlxoptions_orders_itch_v1_91.timestamp.size =
  nasdaq_phlxoptions_orders_itch_v1_91.seconds.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.nanoseconds.size

-- Display: Timestamp
nasdaq_phlxoptions_orders_itch_v1_91.timestamp.display = function(packet, parent, value)
  -- Check null value
  if value == nil then
    return ": No Value"

  end

  -- Parse nanoseconds since midnight
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  return ": "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Timestamp
nasdaq_phlxoptions_orders_itch_v1_91.timestamp.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = nasdaq_phlxoptions_orders_itch_v1_91.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_phlxoptions_orders_itch_v1_91.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local timestamp = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, timestamp
end

-- Dissect: Timestamp
nasdaq_phlxoptions_orders_itch_v1_91.timestamp.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.timestamp, buffer(offset, 0))
    local index, value = nasdaq_phlxoptions_orders_itch_v1_91.timestamp.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_orders_itch_v1_91.timestamp.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_orders_itch_v1_91.timestamp.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Auction Notification Message: When a Complex Order Live Auction (COLA) or
-- PIXL/Solicitation auction starts for a strategy of an underlying, a COLA/PIXL/Solicitation
-- notification message containing the auction information will be sent.

nasdaq_phlxoptions_orders_itch_v1_91.complex_auction_notification_message = {}

-- Size: Complex Auction Notification Message
nasdaq_phlxoptions_orders_itch_v1_91.complex_auction_notification_message.size =
  nasdaq_phlxoptions_orders_itch_v1_91.timestamp.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.strategy_id.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.auction_id.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.auction_type.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.price.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.auction_side.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.debit_or_credit.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.volume.size

-- Display: Complex Auction Notification Message
nasdaq_phlxoptions_orders_itch_v1_91.complex_auction_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Auction Notification Message
nasdaq_phlxoptions_orders_itch_v1_91.complex_auction_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Struct of 2 fields
  index, timestamp = nasdaq_phlxoptions_orders_itch_v1_91.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_phlxoptions_orders_itch_v1_91.strategy_id.dissect(buffer, index, packet, parent)

  -- Auction Id: Integer
  index, auction_id = nasdaq_phlxoptions_orders_itch_v1_91.auction_id.dissect(buffer, index, packet, parent)

  -- Auction Type: Alpha
  index, auction_type = nasdaq_phlxoptions_orders_itch_v1_91.auction_type.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = nasdaq_phlxoptions_orders_itch_v1_91.price.dissect(buffer, index, packet, parent)

  -- Auction Side: Alpha
  index, auction_side = nasdaq_phlxoptions_orders_itch_v1_91.auction_side.dissect(buffer, index, packet, parent)

  -- Debit Or Credit: Alpha
  index, debit_or_credit = nasdaq_phlxoptions_orders_itch_v1_91.debit_or_credit.dissect(buffer, index, packet, parent)

  -- Volume: Integer
  index, volume = nasdaq_phlxoptions_orders_itch_v1_91.volume.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Complex Auction Notification Message
nasdaq_phlxoptions_orders_itch_v1_91.complex_auction_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.complex_auction_notification_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_orders_itch_v1_91.complex_auction_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_orders_itch_v1_91.complex_auction_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_orders_itch_v1_91.complex_auction_notification_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Expiration: Expiration Year, Month and Day Bitfield

nasdaq_phlxoptions_orders_itch_v1_91.expiration = {}

-- Size: Expiration
nasdaq_phlxoptions_orders_itch_v1_91.expiration.size = 2

-- Parse: Expiration
nasdaq_phlxoptions_orders_itch_v1_91.expiration.parse = TvbRange.uint

-- Display: Expiration
nasdaq_phlxoptions_orders_itch_v1_91.expiration.display = function(range, value, packet, parent)
  local flags = {}

  -- Day: 5 Bits
  flags[#flags + 1] = "Day: "..bit.rshift(bit.band(value, 0x001F), 0)
  -- Month: 4 Bits
  flags[#flags + 1] = "Month: "..bit.rshift(bit.band(value, 0x01E0), 5)
  -- Year: 7 Bits
  flags[#flags + 1] = "Year: "..bit.rshift(bit.band(value, 0xFE00), 9)

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Expiration
nasdaq_phlxoptions_orders_itch_v1_91.expiration.bits = function(range, value, packet, parent)

  -- Day: 5 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.day, range, value)

  -- Month: 4 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.month, range, value)

  -- Year: 7 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.year, range, value)
end

-- Dissect: Expiration
nasdaq_phlxoptions_orders_itch_v1_91.expiration.dissect = function(buffer, offset, packet, parent)
  local size = nasdaq_phlxoptions_orders_itch_v1_91.expiration.size
  local range = buffer(offset, size)
  local value = nasdaq_phlxoptions_orders_itch_v1_91.expiration.parse(range)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.expiration.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.expiration, range, display)

  if show.structs then
    nasdaq_phlxoptions_orders_itch_v1_91.expiration.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Auction Notification Message: When a symbol goes into an auction, an Auction Notification Message
-- is sent. Also if any auction parameters change during the auction, size for example, a new
-- Auction Notification message will be sent for that symbol.

nasdaq_phlxoptions_orders_itch_v1_91.auction_notification_message = {}

-- Size: Auction Notification Message
nasdaq_phlxoptions_orders_itch_v1_91.auction_notification_message.size =
  nasdaq_phlxoptions_orders_itch_v1_91.timestamp.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.option_id.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.security_symbol.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.expiration.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.explicit_strike_price.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.option_type.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.auction_id.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.auction_type.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.price.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.auction_side.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.matched_volume.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.imbalance_volume.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.customer_firm_indicator.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.reserved_3.size

-- Display: Auction Notification Message
nasdaq_phlxoptions_orders_itch_v1_91.auction_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Notification Message
nasdaq_phlxoptions_orders_itch_v1_91.auction_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Struct of 2 fields
  index, timestamp = nasdaq_phlxoptions_orders_itch_v1_91.timestamp.dissect(buffer, index, packet, parent)

  -- Option Id: Integer
  index, option_id = nasdaq_phlxoptions_orders_itch_v1_91.option_id.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = nasdaq_phlxoptions_orders_itch_v1_91.security_symbol.dissect(buffer, index, packet, parent)

  -- Expiration: Struct of 3 fields
  index, expiration = nasdaq_phlxoptions_orders_itch_v1_91.expiration.dissect(buffer, index, packet, parent)

  -- Explicit Strike Price: Integer
  index, explicit_strike_price = nasdaq_phlxoptions_orders_itch_v1_91.explicit_strike_price.dissect(buffer, index, packet, parent)

  -- Option Type: Alpha
  index, option_type = nasdaq_phlxoptions_orders_itch_v1_91.option_type.dissect(buffer, index, packet, parent)

  -- Auction Id: Integer
  index, auction_id = nasdaq_phlxoptions_orders_itch_v1_91.auction_id.dissect(buffer, index, packet, parent)

  -- Auction Type: Alpha
  index, auction_type = nasdaq_phlxoptions_orders_itch_v1_91.auction_type.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = nasdaq_phlxoptions_orders_itch_v1_91.price.dissect(buffer, index, packet, parent)

  -- Auction Side: Alpha
  index, auction_side = nasdaq_phlxoptions_orders_itch_v1_91.auction_side.dissect(buffer, index, packet, parent)

  -- Matched Volume: Integer
  index, matched_volume = nasdaq_phlxoptions_orders_itch_v1_91.matched_volume.dissect(buffer, index, packet, parent)

  -- Imbalance Volume: Integer
  index, imbalance_volume = nasdaq_phlxoptions_orders_itch_v1_91.imbalance_volume.dissect(buffer, index, packet, parent)

  -- Customer Firm Indicator: Alpha
  index, customer_firm_indicator = nasdaq_phlxoptions_orders_itch_v1_91.customer_firm_indicator.dissect(buffer, index, packet, parent)

  -- Reserved 3: N/A
  index, reserved_3 = nasdaq_phlxoptions_orders_itch_v1_91.reserved_3.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Notification Message
nasdaq_phlxoptions_orders_itch_v1_91.auction_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.auction_notification_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_orders_itch_v1_91.auction_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_orders_itch_v1_91.auction_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_orders_itch_v1_91.auction_notification_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Order Leg: Complex Order Leg Information

nasdaq_phlxoptions_orders_itch_v1_91.complex_order_leg = {}

-- Size: Complex Order Leg
nasdaq_phlxoptions_orders_itch_v1_91.complex_order_leg.size =
  nasdaq_phlxoptions_orders_itch_v1_91.leg_open_close_indicator.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.option_id.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.security_symbol.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.expiration.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.explicit_strike_price.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.option_type.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.side.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.leg_ratio.size

-- Display: Complex Order Leg
nasdaq_phlxoptions_orders_itch_v1_91.complex_order_leg.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Order Leg
nasdaq_phlxoptions_orders_itch_v1_91.complex_order_leg.fields = function(buffer, offset, packet, parent, complex_order_leg_index)
  local index = offset

  -- Implicit Complex Order Leg Index
  if complex_order_leg_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.complex_order_leg_index, complex_order_leg_index)
    tree.set_generated(iteration)
  end

  -- Leg Open Close Indicator: Alpha
  index, leg_open_close_indicator = nasdaq_phlxoptions_orders_itch_v1_91.leg_open_close_indicator.dissect(buffer, index, packet, parent)

  -- Option Id: Integer
  index, option_id = nasdaq_phlxoptions_orders_itch_v1_91.option_id.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = nasdaq_phlxoptions_orders_itch_v1_91.security_symbol.dissect(buffer, index, packet, parent)

  -- Expiration: Struct of 3 fields
  index, expiration = nasdaq_phlxoptions_orders_itch_v1_91.expiration.dissect(buffer, index, packet, parent)

  -- Explicit Strike Price: Integer
  index, explicit_strike_price = nasdaq_phlxoptions_orders_itch_v1_91.explicit_strike_price.dissect(buffer, index, packet, parent)

  -- Option Type: Alpha
  index, option_type = nasdaq_phlxoptions_orders_itch_v1_91.option_type.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_phlxoptions_orders_itch_v1_91.side.dissect(buffer, index, packet, parent)

  -- Leg Ratio: Integer
  index, leg_ratio = nasdaq_phlxoptions_orders_itch_v1_91.leg_ratio.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Complex Order Leg
nasdaq_phlxoptions_orders_itch_v1_91.complex_order_leg.dissect = function(buffer, offset, packet, parent, complex_order_leg_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.complex_order_leg, buffer(offset, 0))
    local index = nasdaq_phlxoptions_orders_itch_v1_91.complex_order_leg.fields(buffer, offset, packet, parent, complex_order_leg_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_orders_itch_v1_91.complex_order_leg.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_orders_itch_v1_91.complex_order_leg.fields(buffer, offset, packet, parent, complex_order_leg_index)
  end
end

-- ***********************************************************************
-- Complex Order Message: When a Complex Order is received or any change is made to a complex order
-- for an underlying, a Complex Order Message containing the order information will be sent.

nasdaq_phlxoptions_orders_itch_v1_91.complex_order_message = {}

-- Calculate size of: Complex Order Message
nasdaq_phlxoptions_orders_itch_v1_91.complex_order_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_phlxoptions_orders_itch_v1_91.timestamp.size

  index = index + nasdaq_phlxoptions_orders_itch_v1_91.strategy_id.size

  index = index + nasdaq_phlxoptions_orders_itch_v1_91.order_id.size

  index = index + nasdaq_phlxoptions_orders_itch_v1_91.side.size

  index = index + nasdaq_phlxoptions_orders_itch_v1_91.original_order_volume.size

  index = index + nasdaq_phlxoptions_orders_itch_v1_91.executable_order_volume.size

  index = index + nasdaq_phlxoptions_orders_itch_v1_91.order_status.size

  index = index + nasdaq_phlxoptions_orders_itch_v1_91.order_type.size

  index = index + nasdaq_phlxoptions_orders_itch_v1_91.limit_price.size

  index = index + nasdaq_phlxoptions_orders_itch_v1_91.debit_or_credit.size

  index = index + nasdaq_phlxoptions_orders_itch_v1_91.all_or_none.size

  index = index + nasdaq_phlxoptions_orders_itch_v1_91.time_in_force.size

  index = index + nasdaq_phlxoptions_orders_itch_v1_91.customer_firm_indicator.size

  index = index + nasdaq_phlxoptions_orders_itch_v1_91.underlying_symbol.size

  index = index + nasdaq_phlxoptions_orders_itch_v1_91.number_of_legs.size

  -- Calculate field size from count
  local complex_order_leg_count = buffer(offset + index - 1, 1):uint()
  index = index + complex_order_leg_count * 22

  return index
end

-- Display: Complex Order Message
nasdaq_phlxoptions_orders_itch_v1_91.complex_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Order Message
nasdaq_phlxoptions_orders_itch_v1_91.complex_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Struct of 2 fields
  index, timestamp = nasdaq_phlxoptions_orders_itch_v1_91.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_phlxoptions_orders_itch_v1_91.strategy_id.dissect(buffer, index, packet, parent)

  -- Order Id: Integer
  index, order_id = nasdaq_phlxoptions_orders_itch_v1_91.order_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_phlxoptions_orders_itch_v1_91.side.dissect(buffer, index, packet, parent)

  -- Original Order Volume: Integer
  index, original_order_volume = nasdaq_phlxoptions_orders_itch_v1_91.original_order_volume.dissect(buffer, index, packet, parent)

  -- Executable Order Volume: Integer
  index, executable_order_volume = nasdaq_phlxoptions_orders_itch_v1_91.executable_order_volume.dissect(buffer, index, packet, parent)

  -- Order Status: Alpha
  index, order_status = nasdaq_phlxoptions_orders_itch_v1_91.order_status.dissect(buffer, index, packet, parent)

  -- Order Type: Alpha
  index, order_type = nasdaq_phlxoptions_orders_itch_v1_91.order_type.dissect(buffer, index, packet, parent)

  -- Limit Price: Integer
  index, limit_price = nasdaq_phlxoptions_orders_itch_v1_91.limit_price.dissect(buffer, index, packet, parent)

  -- Debit Or Credit: Alpha
  index, debit_or_credit = nasdaq_phlxoptions_orders_itch_v1_91.debit_or_credit.dissect(buffer, index, packet, parent)

  -- All Or None: Alpha
  index, all_or_none = nasdaq_phlxoptions_orders_itch_v1_91.all_or_none.dissect(buffer, index, packet, parent)

  -- Time In Force: Alpha
  index, time_in_force = nasdaq_phlxoptions_orders_itch_v1_91.time_in_force.dissect(buffer, index, packet, parent)

  -- Customer Firm Indicator: Alpha
  index, customer_firm_indicator = nasdaq_phlxoptions_orders_itch_v1_91.customer_firm_indicator.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = nasdaq_phlxoptions_orders_itch_v1_91.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Number Of Legs: Integer
  index, number_of_legs = nasdaq_phlxoptions_orders_itch_v1_91.number_of_legs.dissect(buffer, index, packet, parent)

  -- Repeating: Complex Order Leg
  for complex_order_leg_index = 1, number_of_legs do
    index, complex_order_leg = nasdaq_phlxoptions_orders_itch_v1_91.complex_order_leg.dissect(buffer, index, packet, parent, complex_order_leg_index)
  end

  return index
end

-- Dissect: Complex Order Message
nasdaq_phlxoptions_orders_itch_v1_91.complex_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.complex_order_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_orders_itch_v1_91.complex_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_orders_itch_v1_91.complex_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_orders_itch_v1_91.complex_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Simple Order Message: When a Single Order is received or any change is made to an order, an Order
-- message containing the current order status will be sent.

nasdaq_phlxoptions_orders_itch_v1_91.simple_order_message = {}

-- Size: Simple Order Message
nasdaq_phlxoptions_orders_itch_v1_91.simple_order_message.size =
  nasdaq_phlxoptions_orders_itch_v1_91.timestamp.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.option_id.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.security_symbol.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.expiration.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.explicit_strike_price.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.option_type.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.order_id.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.side.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.original_order_volume.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.executable_order_volume.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.order_status.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.order_type.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.market_qualifier.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.limit_price.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.all_or_none.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.time_in_force.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.customer_firm_indicator.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.open_close_indicator.size

-- Display: Simple Order Message
nasdaq_phlxoptions_orders_itch_v1_91.simple_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Simple Order Message
nasdaq_phlxoptions_orders_itch_v1_91.simple_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Struct of 2 fields
  index, timestamp = nasdaq_phlxoptions_orders_itch_v1_91.timestamp.dissect(buffer, index, packet, parent)

  -- Option Id: Integer
  index, option_id = nasdaq_phlxoptions_orders_itch_v1_91.option_id.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = nasdaq_phlxoptions_orders_itch_v1_91.security_symbol.dissect(buffer, index, packet, parent)

  -- Expiration: Struct of 3 fields
  index, expiration = nasdaq_phlxoptions_orders_itch_v1_91.expiration.dissect(buffer, index, packet, parent)

  -- Explicit Strike Price: Integer
  index, explicit_strike_price = nasdaq_phlxoptions_orders_itch_v1_91.explicit_strike_price.dissect(buffer, index, packet, parent)

  -- Option Type: Alpha
  index, option_type = nasdaq_phlxoptions_orders_itch_v1_91.option_type.dissect(buffer, index, packet, parent)

  -- Order Id: Integer
  index, order_id = nasdaq_phlxoptions_orders_itch_v1_91.order_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_phlxoptions_orders_itch_v1_91.side.dissect(buffer, index, packet, parent)

  -- Original Order Volume: Integer
  index, original_order_volume = nasdaq_phlxoptions_orders_itch_v1_91.original_order_volume.dissect(buffer, index, packet, parent)

  -- Executable Order Volume: Integer
  index, executable_order_volume = nasdaq_phlxoptions_orders_itch_v1_91.executable_order_volume.dissect(buffer, index, packet, parent)

  -- Order Status: Alpha
  index, order_status = nasdaq_phlxoptions_orders_itch_v1_91.order_status.dissect(buffer, index, packet, parent)

  -- Order Type: Alpha
  index, order_type = nasdaq_phlxoptions_orders_itch_v1_91.order_type.dissect(buffer, index, packet, parent)

  -- Market Qualifier: Alpha
  index, market_qualifier = nasdaq_phlxoptions_orders_itch_v1_91.market_qualifier.dissect(buffer, index, packet, parent)

  -- Limit Price: Integer
  index, limit_price = nasdaq_phlxoptions_orders_itch_v1_91.limit_price.dissect(buffer, index, packet, parent)

  -- All Or None: Alpha
  index, all_or_none = nasdaq_phlxoptions_orders_itch_v1_91.all_or_none.dissect(buffer, index, packet, parent)

  -- Time In Force: Alpha
  index, time_in_force = nasdaq_phlxoptions_orders_itch_v1_91.time_in_force.dissect(buffer, index, packet, parent)

  -- Customer Firm Indicator: Alpha
  index, customer_firm_indicator = nasdaq_phlxoptions_orders_itch_v1_91.customer_firm_indicator.dissect(buffer, index, packet, parent)

  -- Open Close Indicator: Alpha
  index, open_close_indicator = nasdaq_phlxoptions_orders_itch_v1_91.open_close_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Simple Order Message
nasdaq_phlxoptions_orders_itch_v1_91.simple_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.simple_order_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_orders_itch_v1_91.simple_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_orders_itch_v1_91.simple_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_orders_itch_v1_91.simple_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Strategy Open Closed Message: PHLX uses this administrative message to indicate when a strategy
-- has completed the opening process or when the strategy has closed and is no longer available for
-- auto execution.

nasdaq_phlxoptions_orders_itch_v1_91.strategy_open_closed_message = {}

-- Size: Strategy Open Closed Message
nasdaq_phlxoptions_orders_itch_v1_91.strategy_open_closed_message.size =
  nasdaq_phlxoptions_orders_itch_v1_91.timestamp.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.strategy_id.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.open_state.size

-- Display: Strategy Open Closed Message
nasdaq_phlxoptions_orders_itch_v1_91.strategy_open_closed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Strategy Open Closed Message
nasdaq_phlxoptions_orders_itch_v1_91.strategy_open_closed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Struct of 2 fields
  index, timestamp = nasdaq_phlxoptions_orders_itch_v1_91.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_phlxoptions_orders_itch_v1_91.strategy_id.dissect(buffer, index, packet, parent)

  -- Open State: Alpha
  index, open_state = nasdaq_phlxoptions_orders_itch_v1_91.open_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Strategy Open Closed Message
nasdaq_phlxoptions_orders_itch_v1_91.strategy_open_closed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.strategy_open_closed_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_orders_itch_v1_91.strategy_open_closed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_orders_itch_v1_91.strategy_open_closed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_orders_itch_v1_91.strategy_open_closed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Open Closed Message: PHLX uses this administrative message to indicate when an option
-- has completed the opening process and is now available for auto execution or when the option has
-- closed and is no longer available for auto execution.

nasdaq_phlxoptions_orders_itch_v1_91.security_open_closed_message = {}

-- Size: Security Open Closed Message
nasdaq_phlxoptions_orders_itch_v1_91.security_open_closed_message.size =
  nasdaq_phlxoptions_orders_itch_v1_91.timestamp.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.option_id.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.security_symbol.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.expiration.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.explicit_strike_price.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.option_type.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.open_state.size

-- Display: Security Open Closed Message
nasdaq_phlxoptions_orders_itch_v1_91.security_open_closed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Open Closed Message
nasdaq_phlxoptions_orders_itch_v1_91.security_open_closed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Struct of 2 fields
  index, timestamp = nasdaq_phlxoptions_orders_itch_v1_91.timestamp.dissect(buffer, index, packet, parent)

  -- Option Id: Integer
  index, option_id = nasdaq_phlxoptions_orders_itch_v1_91.option_id.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = nasdaq_phlxoptions_orders_itch_v1_91.security_symbol.dissect(buffer, index, packet, parent)

  -- Expiration: Struct of 3 fields
  index, expiration = nasdaq_phlxoptions_orders_itch_v1_91.expiration.dissect(buffer, index, packet, parent)

  -- Explicit Strike Price: Integer
  index, explicit_strike_price = nasdaq_phlxoptions_orders_itch_v1_91.explicit_strike_price.dissect(buffer, index, packet, parent)

  -- Option Type: Alpha
  index, option_type = nasdaq_phlxoptions_orders_itch_v1_91.option_type.dissect(buffer, index, packet, parent)

  -- Open State: Alpha
  index, open_state = nasdaq_phlxoptions_orders_itch_v1_91.open_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Open Closed Message
nasdaq_phlxoptions_orders_itch_v1_91.security_open_closed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.security_open_closed_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_orders_itch_v1_91.security_open_closed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_orders_itch_v1_91.security_open_closed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_orders_itch_v1_91.security_open_closed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Trading Action Message: PHLX uses this administrative message to indicate the current
-- trading status of a strategy within the PHLX Options Market.

nasdaq_phlxoptions_orders_itch_v1_91.complex_trading_action_message = {}

-- Size: Complex Trading Action Message
nasdaq_phlxoptions_orders_itch_v1_91.complex_trading_action_message.size =
  nasdaq_phlxoptions_orders_itch_v1_91.timestamp.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.strategy_id.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.current_trading_state.size

-- Display: Complex Trading Action Message
nasdaq_phlxoptions_orders_itch_v1_91.complex_trading_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Trading Action Message
nasdaq_phlxoptions_orders_itch_v1_91.complex_trading_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Struct of 2 fields
  index, timestamp = nasdaq_phlxoptions_orders_itch_v1_91.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_phlxoptions_orders_itch_v1_91.strategy_id.dissect(buffer, index, packet, parent)

  -- Current Trading State: Alpha
  index, current_trading_state = nasdaq_phlxoptions_orders_itch_v1_91.current_trading_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Complex Trading Action Message
nasdaq_phlxoptions_orders_itch_v1_91.complex_trading_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.complex_trading_action_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_orders_itch_v1_91.complex_trading_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_orders_itch_v1_91.complex_trading_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_orders_itch_v1_91.complex_trading_action_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Trading Action Message: PHLX uses this administrative message to indicate the current
-- trading status of an index or equity option within the PHLX Options Market.

nasdaq_phlxoptions_orders_itch_v1_91.security_trading_action_message = {}

-- Size: Security Trading Action Message
nasdaq_phlxoptions_orders_itch_v1_91.security_trading_action_message.size =
  nasdaq_phlxoptions_orders_itch_v1_91.timestamp.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.option_id.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.security_symbol.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.expiration.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.explicit_strike_price.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.option_type.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.current_trading_state.size

-- Display: Security Trading Action Message
nasdaq_phlxoptions_orders_itch_v1_91.security_trading_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Trading Action Message
nasdaq_phlxoptions_orders_itch_v1_91.security_trading_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Struct of 2 fields
  index, timestamp = nasdaq_phlxoptions_orders_itch_v1_91.timestamp.dissect(buffer, index, packet, parent)

  -- Option Id: Integer
  index, option_id = nasdaq_phlxoptions_orders_itch_v1_91.option_id.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = nasdaq_phlxoptions_orders_itch_v1_91.security_symbol.dissect(buffer, index, packet, parent)

  -- Expiration: Struct of 3 fields
  index, expiration = nasdaq_phlxoptions_orders_itch_v1_91.expiration.dissect(buffer, index, packet, parent)

  -- Explicit Strike Price: Integer
  index, explicit_strike_price = nasdaq_phlxoptions_orders_itch_v1_91.explicit_strike_price.dissect(buffer, index, packet, parent)

  -- Option Type: Alpha
  index, option_type = nasdaq_phlxoptions_orders_itch_v1_91.option_type.dissect(buffer, index, packet, parent)

  -- Current Trading State: Alpha
  index, current_trading_state = nasdaq_phlxoptions_orders_itch_v1_91.current_trading_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Trading Action Message
nasdaq_phlxoptions_orders_itch_v1_91.security_trading_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.security_trading_action_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_orders_itch_v1_91.security_trading_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_orders_itch_v1_91.security_trading_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_orders_itch_v1_91.security_trading_action_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Order Strategy Leg: Complex Order Strategy Leg Information

nasdaq_phlxoptions_orders_itch_v1_91.complex_order_strategy_leg = {}

-- Size: Complex Order Strategy Leg
nasdaq_phlxoptions_orders_itch_v1_91.complex_order_strategy_leg.size =
  nasdaq_phlxoptions_orders_itch_v1_91.option_id.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.security_symbol.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.expiration.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.explicit_strike_price.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.option_type.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.side.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.leg_ratio.size

-- Display: Complex Order Strategy Leg
nasdaq_phlxoptions_orders_itch_v1_91.complex_order_strategy_leg.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Order Strategy Leg
nasdaq_phlxoptions_orders_itch_v1_91.complex_order_strategy_leg.fields = function(buffer, offset, packet, parent, complex_order_strategy_leg_index)
  local index = offset

  -- Implicit Complex Order Strategy Leg Index
  if complex_order_strategy_leg_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.complex_order_strategy_leg_index, complex_order_strategy_leg_index)
    tree.set_generated(iteration)
  end

  -- Option Id: Integer
  index, option_id = nasdaq_phlxoptions_orders_itch_v1_91.option_id.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = nasdaq_phlxoptions_orders_itch_v1_91.security_symbol.dissect(buffer, index, packet, parent)

  -- Expiration: Struct of 3 fields
  index, expiration = nasdaq_phlxoptions_orders_itch_v1_91.expiration.dissect(buffer, index, packet, parent)

  -- Explicit Strike Price: Integer
  index, explicit_strike_price = nasdaq_phlxoptions_orders_itch_v1_91.explicit_strike_price.dissect(buffer, index, packet, parent)

  -- Option Type: Alpha
  index, option_type = nasdaq_phlxoptions_orders_itch_v1_91.option_type.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_phlxoptions_orders_itch_v1_91.side.dissect(buffer, index, packet, parent)

  -- Leg Ratio: Integer
  index, leg_ratio = nasdaq_phlxoptions_orders_itch_v1_91.leg_ratio.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Complex Order Strategy Leg
nasdaq_phlxoptions_orders_itch_v1_91.complex_order_strategy_leg.dissect = function(buffer, offset, packet, parent, complex_order_strategy_leg_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.complex_order_strategy_leg, buffer(offset, 0))
    local index = nasdaq_phlxoptions_orders_itch_v1_91.complex_order_strategy_leg.fields(buffer, offset, packet, parent, complex_order_strategy_leg_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_orders_itch_v1_91.complex_order_strategy_leg.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_orders_itch_v1_91.complex_order_strategy_leg.fields(buffer, offset, packet, parent, complex_order_strategy_leg_index)
  end
end

-- ***********************************************************************
-- Complex Order Strategy Message: Whenever a complex order is added in the system for an
-- underlying, the order is normalized and results in either the creation of a new complex strategy
-- or is added to an existing strategy. A Complex Order Strategy Message containing the strategy
-- definition will be sent.

nasdaq_phlxoptions_orders_itch_v1_91.complex_order_strategy_message = {}

-- Calculate size of: Complex Order Strategy Message
nasdaq_phlxoptions_orders_itch_v1_91.complex_order_strategy_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_phlxoptions_orders_itch_v1_91.timestamp.size

  index = index + nasdaq_phlxoptions_orders_itch_v1_91.strategy_id.size

  index = index + nasdaq_phlxoptions_orders_itch_v1_91.source.size

  index = index + nasdaq_phlxoptions_orders_itch_v1_91.underlying_symbol.size

  index = index + nasdaq_phlxoptions_orders_itch_v1_91.action.size

  index = index + nasdaq_phlxoptions_orders_itch_v1_91.number_of_legs.size

  -- Calculate field size from count
  local complex_order_strategy_leg_count = buffer(offset + index - 1, 1):uint()
  index = index + complex_order_strategy_leg_count * 21

  return index
end

-- Display: Complex Order Strategy Message
nasdaq_phlxoptions_orders_itch_v1_91.complex_order_strategy_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Order Strategy Message
nasdaq_phlxoptions_orders_itch_v1_91.complex_order_strategy_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Struct of 2 fields
  index, timestamp = nasdaq_phlxoptions_orders_itch_v1_91.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_phlxoptions_orders_itch_v1_91.strategy_id.dissect(buffer, index, packet, parent)

  -- Source: Integer
  index, source = nasdaq_phlxoptions_orders_itch_v1_91.source.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = nasdaq_phlxoptions_orders_itch_v1_91.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Action: Alphanumeric
  index, action = nasdaq_phlxoptions_orders_itch_v1_91.action.dissect(buffer, index, packet, parent)

  -- Number Of Legs: Integer
  index, number_of_legs = nasdaq_phlxoptions_orders_itch_v1_91.number_of_legs.dissect(buffer, index, packet, parent)

  -- Repeating: Complex Order Strategy Leg
  for complex_order_strategy_leg_index = 1, number_of_legs do
    index, complex_order_strategy_leg = nasdaq_phlxoptions_orders_itch_v1_91.complex_order_strategy_leg.dissect(buffer, index, packet, parent, complex_order_strategy_leg_index)
  end

  return index
end

-- Dissect: Complex Order Strategy Message
nasdaq_phlxoptions_orders_itch_v1_91.complex_order_strategy_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.complex_order_strategy_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_orders_itch_v1_91.complex_order_strategy_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_orders_itch_v1_91.complex_order_strategy_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_orders_itch_v1_91.complex_order_strategy_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Options Directory Message: At the start of each trading day, PHLX disseminates directory messages
-- for all symbols trading on the PHLX option system.

nasdaq_phlxoptions_orders_itch_v1_91.options_directory_message = {}

-- Size: Options Directory Message
nasdaq_phlxoptions_orders_itch_v1_91.options_directory_message.size =
  nasdaq_phlxoptions_orders_itch_v1_91.timestamp.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.option_id.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.security_symbol.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.expiration.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.explicit_strike_price.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.option_type.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.source.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.underlying_symbol.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.option_closing_type.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.phlx_tradable.size

-- Display: Options Directory Message
nasdaq_phlxoptions_orders_itch_v1_91.options_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Options Directory Message
nasdaq_phlxoptions_orders_itch_v1_91.options_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Struct of 2 fields
  index, timestamp = nasdaq_phlxoptions_orders_itch_v1_91.timestamp.dissect(buffer, index, packet, parent)

  -- Option Id: Integer
  index, option_id = nasdaq_phlxoptions_orders_itch_v1_91.option_id.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = nasdaq_phlxoptions_orders_itch_v1_91.security_symbol.dissect(buffer, index, packet, parent)

  -- Expiration: Struct of 3 fields
  index, expiration = nasdaq_phlxoptions_orders_itch_v1_91.expiration.dissect(buffer, index, packet, parent)

  -- Explicit Strike Price: Integer
  index, explicit_strike_price = nasdaq_phlxoptions_orders_itch_v1_91.explicit_strike_price.dissect(buffer, index, packet, parent)

  -- Option Type: Alpha
  index, option_type = nasdaq_phlxoptions_orders_itch_v1_91.option_type.dissect(buffer, index, packet, parent)

  -- Source: Integer
  index, source = nasdaq_phlxoptions_orders_itch_v1_91.source.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = nasdaq_phlxoptions_orders_itch_v1_91.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Option Closing Type: Alpha
  index, option_closing_type = nasdaq_phlxoptions_orders_itch_v1_91.option_closing_type.dissect(buffer, index, packet, parent)

  -- Phlx Tradable: Alpha
  index, phlx_tradable = nasdaq_phlxoptions_orders_itch_v1_91.phlx_tradable.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Options Directory Message
nasdaq_phlxoptions_orders_itch_v1_91.options_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.options_directory_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_orders_itch_v1_91.options_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_orders_itch_v1_91.options_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_orders_itch_v1_91.options_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: The system event message type is used to signal a market or data feed
-- handler event.

nasdaq_phlxoptions_orders_itch_v1_91.system_event_message = {}

-- Size: System Event Message
nasdaq_phlxoptions_orders_itch_v1_91.system_event_message.size =
  nasdaq_phlxoptions_orders_itch_v1_91.timestamp.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.event_code.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.version.size

-- Display: System Event Message
nasdaq_phlxoptions_orders_itch_v1_91.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
nasdaq_phlxoptions_orders_itch_v1_91.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Struct of 2 fields
  index, timestamp = nasdaq_phlxoptions_orders_itch_v1_91.timestamp.dissect(buffer, index, packet, parent)

  -- Event Code: Alpha
  index, event_code = nasdaq_phlxoptions_orders_itch_v1_91.event_code.dissect(buffer, index, packet, parent)

  -- Version: Integer
  index, version = nasdaq_phlxoptions_orders_itch_v1_91.version.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
nasdaq_phlxoptions_orders_itch_v1_91.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.system_event_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_orders_itch_v1_91.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_orders_itch_v1_91.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_orders_itch_v1_91.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

nasdaq_phlxoptions_orders_itch_v1_91.payload = {}

-- Dispatch: Payload
nasdaq_phlxoptions_orders_itch_v1_91.payload.dispatch = {
  ["S"] = nasdaq_phlxoptions_orders_itch_v1_91.system_event_message.dissect,
  ["D"] = nasdaq_phlxoptions_orders_itch_v1_91.options_directory_message.dissect,
  ["R"] = nasdaq_phlxoptions_orders_itch_v1_91.complex_order_strategy_message.dissect,
  ["H"] = nasdaq_phlxoptions_orders_itch_v1_91.security_trading_action_message.dissect,
  ["I"] = nasdaq_phlxoptions_orders_itch_v1_91.complex_trading_action_message.dissect,
  ["P"] = nasdaq_phlxoptions_orders_itch_v1_91.security_open_closed_message.dissect,
  ["Q"] = nasdaq_phlxoptions_orders_itch_v1_91.strategy_open_closed_message.dissect,
  ["O"] = nasdaq_phlxoptions_orders_itch_v1_91.simple_order_message.dissect,
  ["X"] = nasdaq_phlxoptions_orders_itch_v1_91.complex_order_message.dissect,
  ["A"] = nasdaq_phlxoptions_orders_itch_v1_91.auction_notification_message.dissect,
  ["C"] = nasdaq_phlxoptions_orders_itch_v1_91.complex_auction_notification_message.dissect,
}

-- Dissect: Payload
nasdaq_phlxoptions_orders_itch_v1_91.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nasdaq_phlxoptions_orders_itch_v1_91.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header

nasdaq_phlxoptions_orders_itch_v1_91.message_header = {}

-- Size: Message Header
nasdaq_phlxoptions_orders_itch_v1_91.message_header.size =
  nasdaq_phlxoptions_orders_itch_v1_91.message_type.size

-- Display: Message Header
nasdaq_phlxoptions_orders_itch_v1_91.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nasdaq_phlxoptions_orders_itch_v1_91.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Type: 1 Byte Ascii String Enum with 11 values
  index, message_type = nasdaq_phlxoptions_orders_itch_v1_91.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nasdaq_phlxoptions_orders_itch_v1_91.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.message_header, buffer(offset, 0))
    local index = nasdaq_phlxoptions_orders_itch_v1_91.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_orders_itch_v1_91.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_orders_itch_v1_91.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message Data: Mold Udp message data

nasdaq_phlxoptions_orders_itch_v1_91.message_data = {}

-- Calculate size of: Message Data
nasdaq_phlxoptions_orders_itch_v1_91.message_data.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_phlxoptions_orders_itch_v1_91.message_header.size

  -- Parse runtime size of: Payload
  local message_length = buffer(offset + index - 3, 2):le_uint()
  index = index + message_length - 1

  return index
end

-- Display: Message Data
nasdaq_phlxoptions_orders_itch_v1_91.message_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Data
nasdaq_phlxoptions_orders_itch_v1_91.message_data.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 1 fields
  index, message_header = nasdaq_phlxoptions_orders_itch_v1_91.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Payload: Runtime Type with 11 branches
  index = nasdaq_phlxoptions_orders_itch_v1_91.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message Data
nasdaq_phlxoptions_orders_itch_v1_91.message_data.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.message_data, buffer(offset, 0))
    local index = nasdaq_phlxoptions_orders_itch_v1_91.message_data.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_orders_itch_v1_91.message_data.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_orders_itch_v1_91.message_data.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Session: Mold Udp end of session

nasdaq_phlxoptions_orders_itch_v1_91.end_of_session = {}

-- Display: End Of Session
nasdaq_phlxoptions_orders_itch_v1_91.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
nasdaq_phlxoptions_orders_itch_v1_91.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Message Body: Branch

nasdaq_phlxoptions_orders_itch_v1_91.message_body = {}

-- Dispatch: Message Body
nasdaq_phlxoptions_orders_itch_v1_91.message_body.dispatch = {
  [0] = nasdaq_phlxoptions_orders_itch_v1_91.end_of_session.dissect,
}

-- Dissect: Message Body
nasdaq_phlxoptions_orders_itch_v1_91.message_body.dissect = function(buffer, offset, packet, parent, message_length)
  local dissect = nasdaq_phlxoptions_orders_itch_v1_91.message_body.dispatch[message_length]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Dissect Message Data
  return nasdaq_phlxoptions_orders_itch_v1_91.message_data.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Message

nasdaq_phlxoptions_orders_itch_v1_91.message = {}

-- Read runtime size of: Message
nasdaq_phlxoptions_orders_itch_v1_91.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 2):le_uint()

  return message_length + 2
end

-- Display: Message
nasdaq_phlxoptions_orders_itch_v1_91.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nasdaq_phlxoptions_orders_itch_v1_91.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and nasdaq_phlxoptions_orders_itch_v1_91.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.message_sequence_number, UInt64.new(nasdaq_phlxoptions_orders_itch_v1_91.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = nasdaq_phlxoptions_orders_itch_v1_91.message_length.dissect(buffer, index, packet, parent)

  -- Message Body: Runtime Type with 2 branches
  index = nasdaq_phlxoptions_orders_itch_v1_91.message_body.dissect(buffer, index, packet, parent, message_length)

  return index
end

-- Dissect: Message
nasdaq_phlxoptions_orders_itch_v1_91.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = nasdaq_phlxoptions_orders_itch_v1_91.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.message, buffer(offset, 0))
    local current = nasdaq_phlxoptions_orders_itch_v1_91.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = nasdaq_phlxoptions_orders_itch_v1_91.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_phlxoptions_orders_itch_v1_91.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- Heartbeat: Mold Udp heartbeat

nasdaq_phlxoptions_orders_itch_v1_91.heartbeat = {}

-- Display: Heartbeat
nasdaq_phlxoptions_orders_itch_v1_91.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
nasdaq_phlxoptions_orders_itch_v1_91.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_phlxoptions_orders_itch_v1_91.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

nasdaq_phlxoptions_orders_itch_v1_91.messages = {}

-- Dispatch: Messages
nasdaq_phlxoptions_orders_itch_v1_91.messages.dispatch = {
  [0] = nasdaq_phlxoptions_orders_itch_v1_91.heartbeat.dissect,
}

-- Dissect: Messages
nasdaq_phlxoptions_orders_itch_v1_91.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = nasdaq_phlxoptions_orders_itch_v1_91.messages.dispatch[message_count]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(offset, 2):le_uint()

    -- Runtime Size Of: Message
    local size_of_message = message_length + 2

    -- Message: Struct of 2 fields
    offset = nasdaq_phlxoptions_orders_itch_v1_91.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)

    -- End Of Session: the session ends here, nothing in the packet may follow it
    if message_length == 0 then
      if offset < buffer:len() then
        parent:add_tvb_expert_info(omi_nasdaq_phlxoptions_orders_itch_v1_91.experts.message_after_end_of_session, buffer(offset), "Message after the end of session: "..(buffer:len() - offset).." bytes follow it")
      elseif message_index < message_count then
        parent:add_proto_expert_info(omi_nasdaq_phlxoptions_orders_itch_v1_91.experts.message_after_end_of_session, "Message after the end of session: count states "..(message_count - message_index).." more")
      end
      break
    end
  end
end

-- ***********************************************************************
-- Packet Header

nasdaq_phlxoptions_orders_itch_v1_91.packet_header = {}

-- Size: Packet Header
nasdaq_phlxoptions_orders_itch_v1_91.packet_header.size =
  nasdaq_phlxoptions_orders_itch_v1_91.session.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.sequence_number.size + 
  nasdaq_phlxoptions_orders_itch_v1_91.message_count.size

-- Display: Packet Header
nasdaq_phlxoptions_orders_itch_v1_91.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nasdaq_phlxoptions_orders_itch_v1_91.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session: 10 Byte Ascii String
  index, session = nasdaq_phlxoptions_orders_itch_v1_91.session.dissect(buffer, index, packet, parent)

  -- Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, sequence_number = nasdaq_phlxoptions_orders_itch_v1_91.sequence_number.dissect(buffer, index, packet, parent)

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = nasdaq_phlxoptions_orders_itch_v1_91.message_count.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  nasdaq_phlxoptions_orders_itch_v1_91.packet_sequence = sequence_number

  return index
end

-- Dissect: Packet Header
nasdaq_phlxoptions_orders_itch_v1_91.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91.fields.packet_header, buffer(offset, 0))
    local index = nasdaq_phlxoptions_orders_itch_v1_91.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_orders_itch_v1_91.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_orders_itch_v1_91.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Itch Udp Packet

nasdaq_phlxoptions_orders_itch_v1_91.packet = {}

-- Verify required size of Udp packet
nasdaq_phlxoptions_orders_itch_v1_91.packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_phlxoptions_orders_itch_v1_91.packet_header.size
end

-- Dissect Packet
nasdaq_phlxoptions_orders_itch_v1_91.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 3 fields
  index, packet_header = nasdaq_phlxoptions_orders_itch_v1_91.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 2, 2):le_uint()

  -- Messages: Runtime Type with 2 branches
  index = nasdaq_phlxoptions_orders_itch_v1_91.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nasdaq_phlxoptions_orders_itch_v1_91.init()
end

-- Dissector for Nasdaq PhlxOptions Orders Itch 1.91
function omi_nasdaq_phlxoptions_orders_itch_v1_91.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nasdaq_phlxoptions_orders_itch_v1_91.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nasdaq_phlxoptions_orders_itch_v1_91, buffer(), omi_nasdaq_phlxoptions_orders_itch_v1_91.description, "("..buffer:len().." Bytes)")
  return nasdaq_phlxoptions_orders_itch_v1_91.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nasdaq PhlxOptions Orders Itch 1.91 (Udp)
local function omi_nasdaq_phlxoptions_orders_itch_v1_91_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_phlxoptions_orders_itch_v1_91.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_phlxoptions_orders_itch_v1_91
  omi_nasdaq_phlxoptions_orders_itch_v1_91.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Nasdaq PhlxOptions Orders Itch 1.91
omi_nasdaq_phlxoptions_orders_itch_v1_91:register_heuristic("udp", omi_nasdaq_phlxoptions_orders_itch_v1_91_udp_heuristic)

-- Register Nasdaq PhlxOptions Orders Itch 1.91 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nasdaq_phlxoptions_orders_itch_v1_91)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
--   Version: 1.91
--   Date: Monday, October 29, 2018
--   Specification: PHLX Orders Interface Specifications.pdf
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
