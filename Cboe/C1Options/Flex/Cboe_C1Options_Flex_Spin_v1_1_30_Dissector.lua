-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Cboe C1Options Flex Spin 1.1.30 Protocol
local omi_cboe_c1options_flex_spin_v1_1_30 = Proto("Omi.Cboe.C1Options.Flex.Spin.v1.1.30", "Cboe C1Options Flex Spin 1.1.30")

-- Protocol table
local cboe_c1options_flex_spin_v1_1_30 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Cboe C1Options Flex Spin 1.1.30 Fields
omi_cboe_c1options_flex_spin_v1_1_30.fields.bit_fields = ProtoField.new("Bit Fields", "cboe.c1options.flex.spin.v1.1.30.bitfields", ftypes.STRING)
omi_cboe_c1options_flex_spin_v1_1_30.fields.call_put_indicator = ProtoField.new("Call Put Indicator", "cboe.c1options.flex.spin.v1.1.30.callputindicator", ftypes.STRING, nil, nil, nil, "Call/Put indicator")
omi_cboe_c1options_flex_spin_v1_1_30.fields.complex_flex_leg = ProtoField.new("Complex Flex Leg", "cboe.c1options.flex.spin.v1.1.30.complexflexleg", ftypes.STRING, nil, nil, nil, "Repeating leg definition for complex FLEX instruments. Repeats Message Leg Count times.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.complex_instrument_id = ProtoField.new("Complex Instrument Id", "cboe.c1options.flex.spin.v1.1.30.complexinstrumentid", ftypes.STRING, nil, nil, nil, "Complex Instrument ID right padded with spaces.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.complex_instrument_type = ProtoField.new("Complex Instrument Type", "cboe.c1options.flex.spin.v1.1.30.complexinstrumenttype", ftypes.STRING, nil, nil, nil, "4 character field. Character 1: Complex Option Type. Characters 2-4: Reserved.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.creation_day = ProtoField.new("Creation Day", "cboe.c1options.flex.spin.v1.1.30.creationday", ftypes.STRING, nil, nil, nil, "Two digit creation day of the month. Valid only for Cliquet, otherwise space padded.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.day = ProtoField.new("Day", "cboe.c1options.flex.spin.v1.1.30.day", ftypes.STRING, nil, nil, nil, "Two digit day")
omi_cboe_c1options_flex_spin_v1_1_30.fields.decimal_strike = ProtoField.new("Decimal Strike", "cboe.c1options.flex.spin.v1.1.30.decimalstrike", ftypes.STRING, nil, nil, nil, "Decimal strike (if not percentage) left padded with zero. If percentage, field is space padded.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.dollar_strike = ProtoField.new("Dollar Strike", "cboe.c1options.flex.spin.v1.1.30.dollarstrike", ftypes.STRING, nil, nil, nil, "Dollar strike (if not percentage) left padded with zero. If percentage, field is space padded.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.epoch_time_utc = ProtoField.new("Epoch Time", "cboe.c1options.flex.spin.v1.1.30.epochtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Number of whole seconds since the Epoch (midnight January 1, 1970 UTC).")
omi_cboe_c1options_flex_spin_v1_1_30.fields.epoch_time = ProtoField.new("Epoch Time", "cboe.c1options.flex.spin.v1.1.30.epochtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Number of whole seconds since the Epoch (midnight January 1, 1970 UTC).")
omi_cboe_c1options_flex_spin_v1_1_30.fields.exercise_style = ProtoField.new("Exercise Style", "cboe.c1options.flex.spin.v1.1.30.exercisestyle", ftypes.STRING, nil, nil, nil, "Exercise style indicator")
omi_cboe_c1options_flex_spin_v1_1_30.fields.feed_symbol = ProtoField.new("Feed Symbol", "cboe.c1options.flex.spin.v1.1.30.feedsymbol", ftypes.STRING, nil, nil, nil, "Symbol right padded with spaces.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.filler = ProtoField.new("Filler", "cboe.c1options.flex.spin.v1.1.30.filler", ftypes.STRING, nil, nil, nil, "(space filled)")
omi_cboe_c1options_flex_spin_v1_1_30.fields.gth_trading_status = ProtoField.new("Gth Trading Status", "cboe.c1options.flex.spin.v1.1.30.gthtradingstatus", ftypes.STRING, nil, nil, nil, "GTH Trading Status indicator")
omi_cboe_c1options_flex_spin_v1_1_30.fields.instrument_count = ProtoField.new("Instrument Count", "cboe.c1options.flex.spin.v1.1.30.instrumentcount", ftypes.UINT32, nil, nil, nil, "Number of Symbol Mapping and Complex Instrument Definition Expanded (if applicable) messages which will be contained in this spin.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.instrument_definition_response_status = ProtoField.new("Instrument Definition Response Status", "cboe.c1options.flex.spin.v1.1.30.instrumentdefinitionresponsestatus", ftypes.STRING, nil, nil, nil, "Accepted or reason for reject.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.leg_count = ProtoField.new("Leg Count", "cboe.c1options.flex.spin.v1.1.30.legcount", ftypes.UINT8, nil, nil, nil, "The number of legs in the complex instrument. The maximum number of legs is 100.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.leg_ratio = ProtoField.new("Leg Ratio", "cboe.c1options.flex.spin.v1.1.30.legratio", ftypes.INT32, nil, nil, nil, "Leg ratio (positive for buy-side, negative for sell-side).")
omi_cboe_c1options_flex_spin_v1_1_30.fields.leg_security_type = ProtoField.new("Leg Security Type", "cboe.c1options.flex.spin.v1.1.30.legsecuritytype", ftypes.STRING, nil, nil, nil, "The instrument type of this leg.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.leg_symbol = ProtoField.new("Leg Symbol", "cboe.c1options.flex.spin.v1.1.30.legsymbol", ftypes.STRING, nil, nil, nil, "FLEX Symbol, right padded with spaces.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.length = ProtoField.new("Length", "cboe.c1options.flex.spin.v1.1.30.length", ftypes.UINT16, nil, nil, nil, "Length of entire block of messages. Includes this header and Message Count messages to follow")
omi_cboe_c1options_flex_spin_v1_1_30.fields.login_response_status = ProtoField.new("Login Response Status", "cboe.c1options.flex.spin.v1.1.30.loginresponsestatus", ftypes.STRING, nil, nil, nil, "Accepted or reason for reject.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.message_count = ProtoField.new("Message Count", "cboe.c1options.flex.spin.v1.1.30.messagecount", ftypes.UINT8, nil, nil, nil, "Number of messages required to define the complex instrument.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.message_leg_count = ProtoField.new("Message Leg Count", "cboe.c1options.flex.spin.v1.1.30.messagelegcount", ftypes.UINT8, nil, nil, nil, "The number of legs in this message.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.message_length = ProtoField.new("Message Length", "cboe.c1options.flex.spin.v1.1.30.messagelength", ftypes.UINT8, nil, nil, nil, "Current Pitch message length")
omi_cboe_c1options_flex_spin_v1_1_30.fields.message_number = ProtoField.new("Message Number", "cboe.c1options.flex.spin.v1.1.30.messagenumber", ftypes.UINT8, nil, nil, nil, "Message number of the message count, e.g. 1 of 5.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.message_type = ProtoField.new("Message Type", "cboe.c1options.flex.spin.v1.1.30.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_cboe_c1options_flex_spin_v1_1_30.fields.month = ProtoField.new("Month", "cboe.c1options.flex.spin.v1.1.30.month", ftypes.STRING, nil, nil, nil, "Two digit month")
omi_cboe_c1options_flex_spin_v1_1_30.fields.observation_day = ProtoField.new("Observation Day", "cboe.c1options.flex.spin.v1.1.30.observationday", ftypes.STRING, nil, nil, nil, "Two digit observation day of month. Valid only for Asian and Cliquet options, otherwise space padded.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.order_count = ProtoField.new("Order Count", "cboe.c1options.flex.spin.v1.1.30.ordercount", ftypes.UINT32, nil, nil, nil, "Always zero.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.osi_root = ProtoField.new("Osi Root", "cboe.c1options.flex.spin.v1.1.30.osiroot", ftypes.STRING, nil, nil, nil, "OSI Root right padded with spaces.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.osi_symbol = ProtoField.new("Osi Symbol", "cboe.c1options.flex.spin.v1.1.30.osisymbol", ftypes.STRING)
omi_cboe_c1options_flex_spin_v1_1_30.fields.password = ProtoField.new("Password", "cboe.c1options.flex.spin.v1.1.30.password", ftypes.STRING, nil, nil, nil, "Password supplied by Cboe.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.percentage = ProtoField.new("Percentage", "cboe.c1options.flex.spin.v1.1.30.percentage", ftypes.UINT32, nil, nil, nil, "Percentage when strike and price is percentage based (implied 4 decimal places). Otherwise zero.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.percentage_1 = ProtoField.new("Percentage 1", "cboe.c1options.flex.spin.v1.1.30.percentage1", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_cboe_c1options_flex_spin_v1_1_30.fields.reserved_1 = ProtoField.new("Reserved 1", "cboe.c1options.flex.spin.v1.1.30.reserved1", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_cboe_c1options_flex_spin_v1_1_30.fields.reserved_2 = ProtoField.new("Reserved 2", "cboe.c1options.flex.spin.v1.1.30.reserved2", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_cboe_c1options_flex_spin_v1_1_30.fields.reserved_7 = ProtoField.new("Reserved 7", "cboe.c1options.flex.spin.v1.1.30.reserved7", ftypes.UINT8, nil, base.DEC, 0xFE)
omi_cboe_c1options_flex_spin_v1_1_30.fields.return_cap_percentage = ProtoField.new("Return Cap Percentage", "cboe.c1options.flex.spin.v1.1.30.returncappercentage", ftypes.UINT32, nil, nil, nil, "Return cap percentage (implied 2 decimal places). Valid only for Cliquet, otherwise zero.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.second_reserved_1 = ProtoField.new("Second Reserved 1", "cboe.c1options.flex.spin.v1.1.30.secondreserved1", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_cboe_c1options_flex_spin_v1_1_30.fields.sequence = ProtoField.new("Sequence", "cboe.c1options.flex.spin.v1.1.30.sequence", ftypes.UINT32, nil, nil, nil, "Spin is available which is current through this sequence number.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.session_sub_id = ProtoField.new("Session Sub Id", "cboe.c1options.flex.spin.v1.1.30.sessionsubid", ftypes.STRING, nil, nil, nil, "SessionSubId supplied by Cboe.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.settlement_type = ProtoField.new("Settlement Type", "cboe.c1options.flex.spin.v1.1.30.settlementtype", ftypes.STRING, nil, nil, nil, "Settlement type indicator")
omi_cboe_c1options_flex_spin_v1_1_30.fields.spin_response_status = ProtoField.new("Spin Response Status", "cboe.c1options.flex.spin.v1.1.30.spinresponsestatus", ftypes.STRING, nil, nil, nil, "Accepted or reason for reject. All non-A status codes should be interpreted as a reject.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.symbol = ProtoField.new("Symbol", "cboe.c1options.flex.spin.v1.1.30.symbol", ftypes.STRING, nil, nil, nil, "Symbol right padded with spaces.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.symbol_condition = ProtoField.new("Symbol Condition", "cboe.c1options.flex.spin.v1.1.30.symbolcondition", ftypes.STRING, nil, nil, nil, "Symbol condition indicator")
omi_cboe_c1options_flex_spin_v1_1_30.fields.time = ProtoField.new("Time", "cboe.c1options.flex.spin.v1.1.30.time", ftypes.UINT32, nil, nil, nil, "Number of whole seconds elapsed since the start of the current Eastern Time calendar day.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.time_offset = ProtoField.new("Time Offset", "cboe.c1options.flex.spin.v1.1.30.timeoffset", ftypes.UINT32, nil, nil, nil, "Nanosecond offset from last unit timestamp.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.trading_status = ProtoField.new("Trading Status", "cboe.c1options.flex.spin.v1.1.30.tradingstatus", ftypes.STRING, nil, nil, nil, "Trading status indicator")
omi_cboe_c1options_flex_spin_v1_1_30.fields.underlying = ProtoField.new("Underlying", "cboe.c1options.flex.spin.v1.1.30.underlying", ftypes.STRING, nil, nil, nil, "Symbol of underlying equity right padded with spaces. All spaces if not available or not applicable.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.unit = ProtoField.new("Unit", "cboe.c1options.flex.spin.v1.1.30.unit", ftypes.UINT8, nil, nil, nil, "Unit that applies to messages included in this header")
omi_cboe_c1options_flex_spin_v1_1_30.fields.username = ProtoField.new("Username", "cboe.c1options.flex.spin.v1.1.30.username", ftypes.STRING, nil, nil, nil, "Username supplied by Cboe.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.year = ProtoField.new("Year", "cboe.c1options.flex.spin.v1.1.30.year", ftypes.STRING, nil, nil, nil, "Two digit year")

-- Cboe C1Options Flex Spin 1.1.30 Framing
omi_cboe_c1options_flex_spin_v1_1_30.fields.message = ProtoField.new("Message", "cboe.c1options.flex.spin.v1.1.30.message", ftypes.STRING)
omi_cboe_c1options_flex_spin_v1_1_30.fields.message_header = ProtoField.new("Message Header", "cboe.c1options.flex.spin.v1.1.30.messageheader", ftypes.STRING)
omi_cboe_c1options_flex_spin_v1_1_30.fields.packet = ProtoField.new("Packet", "cboe.c1options.flex.spin.v1.1.30.packet", ftypes.STRING, nil, nil, nil, "Pitch Tcp Packet")
omi_cboe_c1options_flex_spin_v1_1_30.fields.packet_header = ProtoField.new("Packet Header", "cboe.c1options.flex.spin.v1.1.30.packetheader", ftypes.STRING)

-- Cboe C1Options Flex 1.1.30 Application Messages
omi_cboe_c1options_flex_spin_v1_1_30.fields.complex_flex_instrument_definition_message = ProtoField.new("Complex Flex Instrument Definition Message", "cboe.c1options.flex.spin.v1.1.30.complexflexinstrumentdefinitionmessage", ftypes.STRING, nil, nil, nil, "A Complex FLEX Instrument Definition message represents a complex instrument that is available to place orders.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.flex_instrument_definition_message = ProtoField.new("Flex Instrument Definition Message", "cboe.c1options.flex.spin.v1.1.30.flexinstrumentdefinitionmessage", ftypes.STRING, nil, nil, nil, "A FLEX Instrument Definition message represents an instrument that is available to place orders.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.instrument_definition_finished_message = ProtoField.new("Instrument Definition Finished Message", "cboe.c1options.flex.spin.v1.1.30.instrumentdefinitionfinishedmessage", ftypes.BYTES, nil, nil, nil, "The Instrument Definition Finished message is sent to indicate that all Symbol Mapping and Complex Instrument Definition Expanded messages for this unit have been sent. An Instrument Definition Finished message is only sent if an Instrument Definition Request was not rejected.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.instrument_definition_request_message = ProtoField.new("Instrument Definition Request Message", "cboe.c1options.flex.spin.v1.1.30.instrumentdefinitionrequestmessage", ftypes.STRING, nil, nil, nil, "The Instrument Definition Request message is used by a user's process to request transmission of this unit's Symbol Mappings and Complex Instrument Definitions. All Symbol Mapping messages will be sent before Complex Instrument Definition Expanded and Exchange Designated Complex Instrument Definition messages.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.instrument_definition_response_message = ProtoField.new("Instrument Definition Response Message", "cboe.c1options.flex.spin.v1.1.30.instrumentdefinitionresponsemessage", ftypes.STRING, nil, nil, nil, "The Instrument Definition Response message is sent in response to a user's Instrument Definition Request message indicating whether a spin will be sent.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.login_message = ProtoField.new("Login Message", "cboe.c1options.flex.spin.v1.1.30.loginmessage", ftypes.STRING, nil, nil, nil, "The Login message is the first message sent to the Spin Server by a user's process after the connection to the Spin Server is established. Failure to login before sending any other message type will result in the connection being dropped by the Spin Server. The format of the Login message for the Spin Server is identical to that of the GRP.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.login_response_message = ProtoField.new("Login Response Message", "cboe.c1options.flex.spin.v1.1.30.loginresponsemessage", ftypes.STRING, nil, nil, nil, "The Login Response message is sent by the Spin Server to a user's process in response to a Login message. The status field is used to reflect an accepted login or the reason the session was not accepted. If login fails, the connection will be dropped after the Login Response message is sent.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.spin_finished_message = ProtoField.new("Spin Finished Message", "cboe.c1options.flex.spin.v1.1.30.spinfinishedmessage", ftypes.STRING, nil, nil, nil, "The Spin Finished message is sent to indicate that all messages for the spin requested have been sent. A Spin Finished message is only sent if a Spin Request was not rejected. Upon receipt of a Spin Finished message, any buffered multicast messages should be applied to the customer's copy of the book to make it current.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.spin_image_available_message = ProtoField.new("Spin Image Available Message", "cboe.c1options.flex.spin.v1.1.30.spinimageavailablemessage", ftypes.STRING, nil, nil, nil, "The Spin Image Available message is sent once per second and indicates through what sequence number a spin is available.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.spin_request_message = ProtoField.new("Spin Request Message", "cboe.c1options.flex.spin.v1.1.30.spinrequestmessage", ftypes.STRING, nil, nil, nil, "The Spin Request message is used by a user's process to request transmission of a spin of the unit's order book.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.spin_response_message = ProtoField.new("Spin Response Message", "cboe.c1options.flex.spin.v1.1.30.spinresponsemessage", ftypes.STRING, nil, nil, nil, "The Spin Response message is sent in response to a user's Spin Request message indicating whether a spin will be sent.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.symbol_mapping_message = ProtoField.new("Symbol Mapping Message", "cboe.c1options.flex.spin.v1.1.30.symbolmappingmessage", ftypes.STRING, nil, nil, nil, "A Symbol Mapping message is used to map the 6 character multicast feed symbol field to an OSI symbol and Underlying.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.time_message = ProtoField.new("Time Message", "cboe.c1options.flex.spin.v1.1.30.timemessage", ftypes.STRING, nil, nil, nil, "A Time message is immediately generated and sent when there is a FLEX event for a given clock second.")
omi_cboe_c1options_flex_spin_v1_1_30.fields.trading_status_message = ProtoField.new("Trading Status Message", "cboe.c1options.flex.spin.v1.1.30.tradingstatusmessage", ftypes.STRING, nil, nil, nil, "The Trading Status message is used to indicate the current trading status of a FLEX options instrument.")

-- Cboe C1Options Flex Spin 1.1.30 Generated Fields
omi_cboe_c1options_flex_spin_v1_1_30.fields.complex_flex_leg_index = ProtoField.new("Complex Flex Leg Index", "cboe.c1options.flex.spin.v1.1.30.complexflexlegindex", ftypes.UINT16)
omi_cboe_c1options_flex_spin_v1_1_30.fields.message_index = ProtoField.new("Message Index", "cboe.c1options.flex.spin.v1.1.30.messageindex", ftypes.UINT16)
omi_cboe_c1options_flex_spin_v1_1_30.fields.timestamp = ProtoField.new("Timestamp", "cboe.c1options.flex.spin.v1.1.30.timestamp", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_cboe_c1options_flex_spin_v1_1_30.experts.length_too_small = ProtoExpert.new("cboe.c1options.flex.spin.v1.1.30.lengthtoosmall", "Length too small to reach the end of its Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Cboe C1Options Flex Spin 1.1.30 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
cboe_c1options_flex_spin_v1_1_30.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Cboe C1Options Flex Spin 1.1.30 Element Dissection Options
show.structs = true
show.application_messages = true
show.repeating_groups = true
show.headers = true
show.padding = false
show.indexes = true

-- Register Cboe C1Options Flex Spin 1.1.30 Show Options
omi_cboe_c1options_flex_spin_v1_1_30.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_cboe_c1options_flex_spin_v1_1_30.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_cboe_c1options_flex_spin_v1_1_30.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_cboe_c1options_flex_spin_v1_1_30.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_cboe_c1options_flex_spin_v1_1_30.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_cboe_c1options_flex_spin_v1_1_30.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_cboe_c1options_flex_spin_v1_1_30.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_cboe_c1options_flex_spin_v1_1_30.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_cboe_c1options_flex_spin_v1_1_30.prefs.show_application_messages then
    show.application_messages = omi_cboe_c1options_flex_spin_v1_1_30.prefs.show_application_messages
  end
  if show.headers ~= omi_cboe_c1options_flex_spin_v1_1_30.prefs.show_headers then
    show.headers = omi_cboe_c1options_flex_spin_v1_1_30.prefs.show_headers
  end
  if show.padding ~= omi_cboe_c1options_flex_spin_v1_1_30.prefs.show_padding then
    show.padding = omi_cboe_c1options_flex_spin_v1_1_30.prefs.show_padding
  end
  if show.repeating_groups ~= omi_cboe_c1options_flex_spin_v1_1_30.prefs.show_repeating_groups then
    show.repeating_groups = omi_cboe_c1options_flex_spin_v1_1_30.prefs.show_repeating_groups
  end
  if show.structs ~= omi_cboe_c1options_flex_spin_v1_1_30.prefs.show_structs then
    show.structs = omi_cboe_c1options_flex_spin_v1_1_30.prefs.show_structs
  end
  if show.indexes ~= omi_cboe_c1options_flex_spin_v1_1_30.prefs.show_indexes then
    show.indexes = omi_cboe_c1options_flex_spin_v1_1_30.prefs.show_indexes
  end
  if cboe_c1options_flex_spin_v1_1_30.timestamp_format ~= omi_cboe_c1options_flex_spin_v1_1_30.prefs.timestamp_format then
    cboe_c1options_flex_spin_v1_1_30.timestamp_format = omi_cboe_c1options_flex_spin_v1_1_30.prefs.timestamp_format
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
-- Protocol Conversation State
-----------------------------------------------------------------------

-- State, keyed by src/dst tuple
cboe_c1options_flex_spin_v1_1_30.conversation = {}
cboe_c1options_flex_spin_v1_1_30.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
cboe_c1options_flex_spin_v1_1_30.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
cboe_c1options_flex_spin_v1_1_30.conversation.data = function(packet)
  local key = cboe_c1options_flex_spin_v1_1_30.conversation.key(packet)
  local data = cboe_c1options_flex_spin_v1_1_30.conversation.flows[key]
  if data == nil then
    data = { time = { last = nil, frames = {} } }
    cboe_c1options_flex_spin_v1_1_30.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
cboe_c1options_flex_spin_v1_1_30.conversation.current = nil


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
-- Cboe C1Options Flex Spin 1.1.30 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Call Put Indicator: Call/Put indicator

cboe_c1options_flex_spin_v1_1_30.call_put_indicator = {}

-- Size: Call Put Indicator
cboe_c1options_flex_spin_v1_1_30.call_put_indicator.size = 1

-- Parse: Call Put Indicator
cboe_c1options_flex_spin_v1_1_30.call_put_indicator.parse = TvbRange.string

-- Display: Call Put Indicator
cboe_c1options_flex_spin_v1_1_30.call_put_indicator.labels = {
  ["C"] = "Call Put Indicator: Call (C)",
  ["P"] = "Call Put Indicator: Put (P)",
}

cboe_c1options_flex_spin_v1_1_30.call_put_indicator.display = function(value)
  return cboe_c1options_flex_spin_v1_1_30.call_put_indicator.labels[value] or "Call Put Indicator: Unknown("..value..")"
end

-- Dissect: Call Put Indicator
cboe_c1options_flex_spin_v1_1_30.call_put_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.call_put_indicator.size
  local range = buffer(offset, length)
  local value = cboe_c1options_flex_spin_v1_1_30.call_put_indicator.parse(range)
  local display = cboe_c1options_flex_spin_v1_1_30.call_put_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.call_put_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Complex Instrument Id: Complex Instrument ID right padded with spaces.

cboe_c1options_flex_spin_v1_1_30.complex_instrument_id = {}

-- Size: Complex Instrument Id
cboe_c1options_flex_spin_v1_1_30.complex_instrument_id.size = 6

-- Display: Complex Instrument Id
cboe_c1options_flex_spin_v1_1_30.complex_instrument_id.display = function(value)
  return "Complex Instrument Id: "..value
end

-- Dissect: Complex Instrument Id
cboe_c1options_flex_spin_v1_1_30.complex_instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.complex_instrument_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_flex_spin_v1_1_30.complex_instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.complex_instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Complex Instrument Type: 4 character field. Character 1: Complex Option Type. Characters 2-4:
-- Reserved.

cboe_c1options_flex_spin_v1_1_30.complex_instrument_type = {}

-- Size: Complex Instrument Type
cboe_c1options_flex_spin_v1_1_30.complex_instrument_type.size = 4

-- Display: Complex Instrument Type
cboe_c1options_flex_spin_v1_1_30.complex_instrument_type.display = function(value)
  return "Complex Instrument Type: "..value
end

-- Dissect: Complex Instrument Type
cboe_c1options_flex_spin_v1_1_30.complex_instrument_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.complex_instrument_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_flex_spin_v1_1_30.complex_instrument_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.complex_instrument_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Creation Day: Two digit creation day of the month. Valid only for Cliquet, otherwise space
-- padded.

cboe_c1options_flex_spin_v1_1_30.creation_day = {}

-- Size: Creation Day
cboe_c1options_flex_spin_v1_1_30.creation_day.size = 2

-- Display: Creation Day
cboe_c1options_flex_spin_v1_1_30.creation_day.display = function(value)
  return "Creation Day: "..value
end

-- Dissect: Creation Day
cboe_c1options_flex_spin_v1_1_30.creation_day.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.creation_day.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_flex_spin_v1_1_30.creation_day.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.creation_day, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Day: Two digit day

cboe_c1options_flex_spin_v1_1_30.day = {}

-- Size: Day
cboe_c1options_flex_spin_v1_1_30.day.size = 2

-- Display: Day
cboe_c1options_flex_spin_v1_1_30.day.display = function(value)
  return "Day: "..value
end

-- Dissect: Day
cboe_c1options_flex_spin_v1_1_30.day.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.day.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_flex_spin_v1_1_30.day.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.day, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Decimal Strike: Decimal strike (if not percentage) left padded with zero. If percentage, field is
-- space padded.

cboe_c1options_flex_spin_v1_1_30.decimal_strike = {}

-- Size: Decimal Strike
cboe_c1options_flex_spin_v1_1_30.decimal_strike.size = 3

-- Display: Decimal Strike
cboe_c1options_flex_spin_v1_1_30.decimal_strike.display = function(value)
  return "Decimal Strike: "..value
end

-- Dissect: Decimal Strike
cboe_c1options_flex_spin_v1_1_30.decimal_strike.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.decimal_strike.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_flex_spin_v1_1_30.decimal_strike.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.decimal_strike, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Dollar Strike: Dollar strike (if not percentage) left padded with zero. If percentage, field is
-- space padded.

cboe_c1options_flex_spin_v1_1_30.dollar_strike = {}

-- Size: Dollar Strike
cboe_c1options_flex_spin_v1_1_30.dollar_strike.size = 5

-- Display: Dollar Strike
cboe_c1options_flex_spin_v1_1_30.dollar_strike.display = function(value)
  return "Dollar Strike: "..value
end

-- Dissect: Dollar Strike
cboe_c1options_flex_spin_v1_1_30.dollar_strike.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.dollar_strike.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_flex_spin_v1_1_30.dollar_strike.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.dollar_strike, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Epoch Time: Number of whole seconds since the Epoch (midnight January 1, 1970 UTC).

cboe_c1options_flex_spin_v1_1_30.epoch_time = {}

-- Size: Epoch Time
cboe_c1options_flex_spin_v1_1_30.epoch_time.size = 4

-- Parse: Epoch Time
cboe_c1options_flex_spin_v1_1_30.epoch_time.parse = TvbRange.le_uint

-- Dissect: Epoch Time
cboe_c1options_flex_spin_v1_1_30.epoch_time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.epoch_time.size
  local range = buffer(offset, length)
  local value = cboe_c1options_flex_spin_v1_1_30.epoch_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_c1options_flex_spin_v1_1_30.fields.epoch_time
  if cboe_c1options_flex_spin_v1_1_30.timestamp_format == 3 then field = omi_cboe_c1options_flex_spin_v1_1_30.fields.epoch_time_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Exercise Style: Exercise style indicator

cboe_c1options_flex_spin_v1_1_30.exercise_style = {}

-- Size: Exercise Style
cboe_c1options_flex_spin_v1_1_30.exercise_style.size = 1

-- Parse: Exercise Style
cboe_c1options_flex_spin_v1_1_30.exercise_style.parse = TvbRange.string

-- Display: Exercise Style
cboe_c1options_flex_spin_v1_1_30.exercise_style.labels = {
  ["A"] = "Exercise Style: American (A)",
  ["E"] = "Exercise Style: European (E)",
}

cboe_c1options_flex_spin_v1_1_30.exercise_style.display = function(value)
  return cboe_c1options_flex_spin_v1_1_30.exercise_style.labels[value] or "Exercise Style: Unknown("..value..")"
end

-- Dissect: Exercise Style
cboe_c1options_flex_spin_v1_1_30.exercise_style.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.exercise_style.size
  local range = buffer(offset, length)
  local value = cboe_c1options_flex_spin_v1_1_30.exercise_style.parse(range)
  local display = cboe_c1options_flex_spin_v1_1_30.exercise_style.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.exercise_style, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Feed Symbol: Symbol right padded with spaces.

cboe_c1options_flex_spin_v1_1_30.feed_symbol = {}

-- Size: Feed Symbol
cboe_c1options_flex_spin_v1_1_30.feed_symbol.size = 6

-- Display: Feed Symbol
cboe_c1options_flex_spin_v1_1_30.feed_symbol.display = function(value)
  return "Feed Symbol: "..value
end

-- Dissect: Feed Symbol
cboe_c1options_flex_spin_v1_1_30.feed_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.feed_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_flex_spin_v1_1_30.feed_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.feed_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Filler: (space filled)

cboe_c1options_flex_spin_v1_1_30.filler = {}

-- Size: Filler
cboe_c1options_flex_spin_v1_1_30.filler.size = 2

-- Display: Filler
cboe_c1options_flex_spin_v1_1_30.filler.display = function(value)
  return "Filler: "..value
end

-- Dissect: Filler
cboe_c1options_flex_spin_v1_1_30.filler.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.filler.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_flex_spin_v1_1_30.filler.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.filler, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Gth Trading Status: GTH Trading Status indicator

cboe_c1options_flex_spin_v1_1_30.gth_trading_status = {}

-- Size: Gth Trading Status
cboe_c1options_flex_spin_v1_1_30.gth_trading_status.size = 1

-- Parse: Gth Trading Status
cboe_c1options_flex_spin_v1_1_30.gth_trading_status.parse = TvbRange.string

-- Display: Gth Trading Status
cboe_c1options_flex_spin_v1_1_30.gth_trading_status.labels = {
  ["H"] = "Gth Trading Status: Halted (H)",
  ["Q"] = "Gth Trading Status: Quote Only (Q)",
  ["T"] = "Gth Trading Status: Trading (T)",
}

cboe_c1options_flex_spin_v1_1_30.gth_trading_status.display = function(value)
  return cboe_c1options_flex_spin_v1_1_30.gth_trading_status.labels[value] or "Gth Trading Status: Unknown("..value..")"
end

-- Dissect: Gth Trading Status
cboe_c1options_flex_spin_v1_1_30.gth_trading_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.gth_trading_status.size
  local range = buffer(offset, length)
  local value = cboe_c1options_flex_spin_v1_1_30.gth_trading_status.parse(range)
  local display = cboe_c1options_flex_spin_v1_1_30.gth_trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.gth_trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Count: Number of Symbol Mapping and Complex Instrument Definition Expanded (if
-- applicable) messages which will be contained in this spin.

cboe_c1options_flex_spin_v1_1_30.instrument_count = {}

-- Size: Instrument Count
cboe_c1options_flex_spin_v1_1_30.instrument_count.size = 4

-- Parse: Instrument Count
cboe_c1options_flex_spin_v1_1_30.instrument_count.parse = TvbRange.le_uint

-- Display: Instrument Count
cboe_c1options_flex_spin_v1_1_30.instrument_count.display = function(value)
  return "Instrument Count: "..value
end

-- Dissect: Instrument Count
cboe_c1options_flex_spin_v1_1_30.instrument_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.instrument_count.size
  local range = buffer(offset, length)
  local value = cboe_c1options_flex_spin_v1_1_30.instrument_count.parse(range)
  local display = cboe_c1options_flex_spin_v1_1_30.instrument_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.instrument_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Definition Response Status: Accepted or reason for reject.

cboe_c1options_flex_spin_v1_1_30.instrument_definition_response_status = {}

-- Size: Instrument Definition Response Status
cboe_c1options_flex_spin_v1_1_30.instrument_definition_response_status.size = 1

-- Parse: Instrument Definition Response Status
cboe_c1options_flex_spin_v1_1_30.instrument_definition_response_status.parse = TvbRange.string

-- Display: Instrument Definition Response Status
cboe_c1options_flex_spin_v1_1_30.instrument_definition_response_status.labels = {
  ["A"] = "Instrument Definition Response Status: Accepted (A)",
  ["O"] = "Instrument Definition Response Status: Out Of Range Sequence Must Be 0 (O)",
  ["S"] = "Instrument Definition Response Status: Spin Already In Progress Only One Spin Can Be Running At A Time (S)",
}

cboe_c1options_flex_spin_v1_1_30.instrument_definition_response_status.display = function(value)
  return cboe_c1options_flex_spin_v1_1_30.instrument_definition_response_status.labels[value] or "Instrument Definition Response Status: Unknown("..value..")"
end

-- Dissect: Instrument Definition Response Status
cboe_c1options_flex_spin_v1_1_30.instrument_definition_response_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.instrument_definition_response_status.size
  local range = buffer(offset, length)
  local value = cboe_c1options_flex_spin_v1_1_30.instrument_definition_response_status.parse(range)
  local display = cboe_c1options_flex_spin_v1_1_30.instrument_definition_response_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.instrument_definition_response_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Count: The number of legs in the complex instrument. The maximum number of legs is 100.

cboe_c1options_flex_spin_v1_1_30.leg_count = {}

-- Size: Leg Count
cboe_c1options_flex_spin_v1_1_30.leg_count.size = 1

-- Parse: Leg Count
cboe_c1options_flex_spin_v1_1_30.leg_count.parse = TvbRange.uint

-- Display: Leg Count
cboe_c1options_flex_spin_v1_1_30.leg_count.display = function(value)
  return "Leg Count: "..value
end

-- Dissect: Leg Count
cboe_c1options_flex_spin_v1_1_30.leg_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.leg_count.size
  local range = buffer(offset, length)
  local value = cboe_c1options_flex_spin_v1_1_30.leg_count.parse(range)
  local display = cboe_c1options_flex_spin_v1_1_30.leg_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.leg_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Ratio: Leg ratio (positive for buy-side, negative for sell-side).

cboe_c1options_flex_spin_v1_1_30.leg_ratio = {}

-- Size: Leg Ratio
cboe_c1options_flex_spin_v1_1_30.leg_ratio.size = 4

-- Parse: Leg Ratio
cboe_c1options_flex_spin_v1_1_30.leg_ratio.parse = TvbRange.le_int

-- Display: Leg Ratio
cboe_c1options_flex_spin_v1_1_30.leg_ratio.display = function(value)
  return "Leg Ratio: "..value
end

-- Dissect: Leg Ratio
cboe_c1options_flex_spin_v1_1_30.leg_ratio.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.leg_ratio.size
  local range = buffer(offset, length)
  local value = cboe_c1options_flex_spin_v1_1_30.leg_ratio.parse(range)
  local display = cboe_c1options_flex_spin_v1_1_30.leg_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.leg_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Security Type: The instrument type of this leg.

cboe_c1options_flex_spin_v1_1_30.leg_security_type = {}

-- Size: Leg Security Type
cboe_c1options_flex_spin_v1_1_30.leg_security_type.size = 1

-- Parse: Leg Security Type
cboe_c1options_flex_spin_v1_1_30.leg_security_type.parse = TvbRange.string

-- Display: Leg Security Type
cboe_c1options_flex_spin_v1_1_30.leg_security_type.labels = {
  ["X"] = "Leg Security Type: Flex Option (X)",
  ["E"] = "Leg Security Type: Equity (E)",
  ["O"] = "Leg Security Type: Listed Option (O)",
}

cboe_c1options_flex_spin_v1_1_30.leg_security_type.display = function(value)
  return cboe_c1options_flex_spin_v1_1_30.leg_security_type.labels[value] or "Leg Security Type: Unknown("..value..")"
end

-- Dissect: Leg Security Type
cboe_c1options_flex_spin_v1_1_30.leg_security_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.leg_security_type.size
  local range = buffer(offset, length)
  local value = cboe_c1options_flex_spin_v1_1_30.leg_security_type.parse(range)
  local display = cboe_c1options_flex_spin_v1_1_30.leg_security_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.leg_security_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Symbol: FLEX Symbol, right padded with spaces.

cboe_c1options_flex_spin_v1_1_30.leg_symbol = {}

-- Size: Leg Symbol
cboe_c1options_flex_spin_v1_1_30.leg_symbol.size = 8

-- Display: Leg Symbol
cboe_c1options_flex_spin_v1_1_30.leg_symbol.display = function(value)
  return "Leg Symbol: "..value
end

-- Dissect: Leg Symbol
cboe_c1options_flex_spin_v1_1_30.leg_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.leg_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_flex_spin_v1_1_30.leg_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.leg_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Length: Length of entire block of messages. Includes this header and Message Count messages to
-- follow

cboe_c1options_flex_spin_v1_1_30.length = {}

-- Size: Length
cboe_c1options_flex_spin_v1_1_30.length.size = 2

-- Parse: Length
cboe_c1options_flex_spin_v1_1_30.length.parse = TvbRange.le_uint

-- Display: Length
cboe_c1options_flex_spin_v1_1_30.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
cboe_c1options_flex_spin_v1_1_30.length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.length.size
  local range = buffer(offset, length)
  local value = cboe_c1options_flex_spin_v1_1_30.length.parse(range)
  local display = cboe_c1options_flex_spin_v1_1_30.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Login Response Status: Accepted or reason for reject.

cboe_c1options_flex_spin_v1_1_30.login_response_status = {}

-- Size: Login Response Status
cboe_c1options_flex_spin_v1_1_30.login_response_status.size = 1

-- Parse: Login Response Status
cboe_c1options_flex_spin_v1_1_30.login_response_status.parse = TvbRange.string

-- Display: Login Response Status
cboe_c1options_flex_spin_v1_1_30.login_response_status.labels = {
  ["A"] = "Login Response Status: Login Accepted (A)",
  ["N"] = "Login Response Status: Not Authorized Invalid Username Password (N)",
  ["B"] = "Login Response Status: Session In Use (B)",
  ["S"] = "Login Response Status: Invalid Session (S)",
}

cboe_c1options_flex_spin_v1_1_30.login_response_status.display = function(value)
  return cboe_c1options_flex_spin_v1_1_30.login_response_status.labels[value] or "Login Response Status: Unknown("..value..")"
end

-- Dissect: Login Response Status
cboe_c1options_flex_spin_v1_1_30.login_response_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.login_response_status.size
  local range = buffer(offset, length)
  local value = cboe_c1options_flex_spin_v1_1_30.login_response_status.parse(range)
  local display = cboe_c1options_flex_spin_v1_1_30.login_response_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.login_response_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages required to define the complex instrument.

cboe_c1options_flex_spin_v1_1_30.message_count = {}

-- Size: Message Count
cboe_c1options_flex_spin_v1_1_30.message_count.size = 1

-- Parse: Message Count
cboe_c1options_flex_spin_v1_1_30.message_count.parse = TvbRange.uint

-- Display: Message Count
cboe_c1options_flex_spin_v1_1_30.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
cboe_c1options_flex_spin_v1_1_30.message_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.message_count.size
  local range = buffer(offset, length)
  local value = cboe_c1options_flex_spin_v1_1_30.message_count.parse(range)
  local display = cboe_c1options_flex_spin_v1_1_30.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Leg Count: The number of legs in this message.

cboe_c1options_flex_spin_v1_1_30.message_leg_count = {}

-- Size: Message Leg Count
cboe_c1options_flex_spin_v1_1_30.message_leg_count.size = 1

-- Parse: Message Leg Count
cboe_c1options_flex_spin_v1_1_30.message_leg_count.parse = TvbRange.uint

-- Display: Message Leg Count
cboe_c1options_flex_spin_v1_1_30.message_leg_count.display = function(value)
  return "Message Leg Count: "..value
end

-- Dissect: Message Leg Count
cboe_c1options_flex_spin_v1_1_30.message_leg_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.message_leg_count.size
  local range = buffer(offset, length)
  local value = cboe_c1options_flex_spin_v1_1_30.message_leg_count.parse(range)
  local display = cboe_c1options_flex_spin_v1_1_30.message_leg_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.message_leg_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Current Pitch message length

cboe_c1options_flex_spin_v1_1_30.message_length = {}

-- Size: Message Length
cboe_c1options_flex_spin_v1_1_30.message_length.size = 1

-- Parse: Message Length
cboe_c1options_flex_spin_v1_1_30.message_length.parse = TvbRange.uint

-- Display: Message Length
cboe_c1options_flex_spin_v1_1_30.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
cboe_c1options_flex_spin_v1_1_30.message_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.message_length.size
  local range = buffer(offset, length)
  local value = cboe_c1options_flex_spin_v1_1_30.message_length.parse(range)
  local display = cboe_c1options_flex_spin_v1_1_30.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Number: Message number of the message count, e.g. 1 of 5.

cboe_c1options_flex_spin_v1_1_30.message_number = {}

-- Size: Message Number
cboe_c1options_flex_spin_v1_1_30.message_number.size = 1

-- Parse: Message Number
cboe_c1options_flex_spin_v1_1_30.message_number.parse = TvbRange.uint

-- Display: Message Number
cboe_c1options_flex_spin_v1_1_30.message_number.display = function(value)
  return "Message Number: "..value
end

-- Dissect: Message Number
cboe_c1options_flex_spin_v1_1_30.message_number.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.message_number.size
  local range = buffer(offset, length)
  local value = cboe_c1options_flex_spin_v1_1_30.message_number.parse(range)
  local display = cboe_c1options_flex_spin_v1_1_30.message_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.message_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

cboe_c1options_flex_spin_v1_1_30.message_type = {}

-- Size: Message Type
cboe_c1options_flex_spin_v1_1_30.message_type.size = 1

-- Parse: Message Type
cboe_c1options_flex_spin_v1_1_30.message_type.parse = TvbRange.uint

-- Display: Message Type
cboe_c1options_flex_spin_v1_1_30.message_type.display = function(value)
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
  if value == 0x84 then
    return "Message Type: Instrument Definition Request Message (0x84)"
  end
  if value == 0x85 then
    return "Message Type: Instrument Definition Response Message (0x85)"
  end
  if value == 0x86 then
    return "Message Type: Instrument Definition Finished Message (0x86)"
  end
  if value == 0x20 then
    return "Message Type: Time Message (0x20)"
  end
  if value == 0x2E then
    return "Message Type: Symbol Mapping Message (0x2E)"
  end
  if value == 0x9C then
    return "Message Type: Flex Instrument Definition Message (0x9C)"
  end
  if value == 0x9B then
    return "Message Type: Complex Flex Instrument Definition Message (0x9B)"
  end
  if value == 0x31 then
    return "Message Type: Trading Status Message (0x31)"
  end

  return "Message Type: Unknown("..string.format("0x%02X", value)..")"
end

-- Dissect: Message Type
cboe_c1options_flex_spin_v1_1_30.message_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.message_type.size
  local range = buffer(offset, length)
  local value = cboe_c1options_flex_spin_v1_1_30.message_type.parse(range)
  local display = cboe_c1options_flex_spin_v1_1_30.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Month: Two digit month

cboe_c1options_flex_spin_v1_1_30.month = {}

-- Size: Month
cboe_c1options_flex_spin_v1_1_30.month.size = 2

-- Display: Month
cboe_c1options_flex_spin_v1_1_30.month.display = function(value)
  return "Month: "..value
end

-- Dissect: Month
cboe_c1options_flex_spin_v1_1_30.month.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.month.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_flex_spin_v1_1_30.month.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.month, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Observation Day: Two digit observation day of month. Valid only for Asian and Cliquet options,
-- otherwise space padded.

cboe_c1options_flex_spin_v1_1_30.observation_day = {}

-- Size: Observation Day
cboe_c1options_flex_spin_v1_1_30.observation_day.size = 2

-- Display: Observation Day
cboe_c1options_flex_spin_v1_1_30.observation_day.display = function(value)
  return "Observation Day: "..value
end

-- Dissect: Observation Day
cboe_c1options_flex_spin_v1_1_30.observation_day.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.observation_day.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_flex_spin_v1_1_30.observation_day.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.observation_day, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Count: Always zero.

cboe_c1options_flex_spin_v1_1_30.order_count = {}

-- Size: Order Count
cboe_c1options_flex_spin_v1_1_30.order_count.size = 4

-- Parse: Order Count
cboe_c1options_flex_spin_v1_1_30.order_count.parse = TvbRange.le_uint

-- Display: Order Count
cboe_c1options_flex_spin_v1_1_30.order_count.display = function(value)
  return "Order Count: "..value
end

-- Dissect: Order Count
cboe_c1options_flex_spin_v1_1_30.order_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.order_count.size
  local range = buffer(offset, length)
  local value = cboe_c1options_flex_spin_v1_1_30.order_count.parse(range)
  local display = cboe_c1options_flex_spin_v1_1_30.order_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.order_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Osi Root: OSI Root right padded with spaces.

cboe_c1options_flex_spin_v1_1_30.osi_root = {}

-- Size: Osi Root
cboe_c1options_flex_spin_v1_1_30.osi_root.size = 6

-- Display: Osi Root
cboe_c1options_flex_spin_v1_1_30.osi_root.display = function(value)
  return "Osi Root: "..value
end

-- Dissect: Osi Root
cboe_c1options_flex_spin_v1_1_30.osi_root.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.osi_root.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_flex_spin_v1_1_30.osi_root.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.osi_root, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Osi Symbol

cboe_c1options_flex_spin_v1_1_30.osi_symbol = {}

-- Size: Osi Symbol
cboe_c1options_flex_spin_v1_1_30.osi_symbol.size = 21

-- Display: Osi Symbol
cboe_c1options_flex_spin_v1_1_30.osi_symbol.display = function(value)
  return "Osi Symbol: "..value
end

-- Dissect: Osi Symbol
cboe_c1options_flex_spin_v1_1_30.osi_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.osi_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_flex_spin_v1_1_30.osi_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.osi_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: Password supplied by Cboe.

cboe_c1options_flex_spin_v1_1_30.password = {}

-- Size: Password
cboe_c1options_flex_spin_v1_1_30.password.size = 10

-- Display: Password
cboe_c1options_flex_spin_v1_1_30.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
cboe_c1options_flex_spin_v1_1_30.password.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_flex_spin_v1_1_30.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Percentage: Percentage when strike and price is percentage based (implied 4 decimal places).
-- Otherwise zero.

cboe_c1options_flex_spin_v1_1_30.percentage = {}

-- Size: Percentage
cboe_c1options_flex_spin_v1_1_30.percentage.size = 4

-- Parse: Percentage
cboe_c1options_flex_spin_v1_1_30.percentage.parse = TvbRange.le_uint

-- Display: Percentage
cboe_c1options_flex_spin_v1_1_30.percentage.display = function(value)
  return "Percentage: "..value
end

-- Dissect: Percentage
cboe_c1options_flex_spin_v1_1_30.percentage.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.percentage.size
  local range = buffer(offset, length)
  local value = cboe_c1options_flex_spin_v1_1_30.percentage.parse(range)
  local display = cboe_c1options_flex_spin_v1_1_30.percentage.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.percentage, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 1: Reserved

cboe_c1options_flex_spin_v1_1_30.reserved_1 = {}

-- Size: Reserved 1
cboe_c1options_flex_spin_v1_1_30.reserved_1.size = 1

-- Parse: Reserved 1
cboe_c1options_flex_spin_v1_1_30.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
cboe_c1options_flex_spin_v1_1_30.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
cboe_c1options_flex_spin_v1_1_30.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.reserved_1.size
  local range = buffer(offset, length)
  local value = cboe_c1options_flex_spin_v1_1_30.reserved_1.parse(range):tohex(false, " ")
  local display = cboe_c1options_flex_spin_v1_1_30.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 2: Reserved

cboe_c1options_flex_spin_v1_1_30.reserved_2 = {}

-- Size: Reserved 2
cboe_c1options_flex_spin_v1_1_30.reserved_2.size = 2

-- Parse: Reserved 2
cboe_c1options_flex_spin_v1_1_30.reserved_2.parse = TvbRange.bytes

-- Display: Reserved 2
cboe_c1options_flex_spin_v1_1_30.reserved_2.display = function(value)
  return "Reserved 2: "..value
end

-- Dissect: Reserved 2
cboe_c1options_flex_spin_v1_1_30.reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.reserved_2.size
  local range = buffer(offset, length)
  local value = cboe_c1options_flex_spin_v1_1_30.reserved_2.parse(range):tohex(false, " ")
  local display = cboe_c1options_flex_spin_v1_1_30.reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.reserved_2, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Return Cap Percentage: Return cap percentage (implied 2 decimal places). Valid only for Cliquet,
-- otherwise zero.

cboe_c1options_flex_spin_v1_1_30.return_cap_percentage = {}

-- Size: Return Cap Percentage
cboe_c1options_flex_spin_v1_1_30.return_cap_percentage.size = 4

-- Parse: Return Cap Percentage
cboe_c1options_flex_spin_v1_1_30.return_cap_percentage.parse = TvbRange.le_uint

-- Display: Return Cap Percentage
cboe_c1options_flex_spin_v1_1_30.return_cap_percentage.display = function(value)
  return "Return Cap Percentage: "..value
end

-- Dissect: Return Cap Percentage
cboe_c1options_flex_spin_v1_1_30.return_cap_percentage.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.return_cap_percentage.size
  local range = buffer(offset, length)
  local value = cboe_c1options_flex_spin_v1_1_30.return_cap_percentage.parse(range)
  local display = cboe_c1options_flex_spin_v1_1_30.return_cap_percentage.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.return_cap_percentage, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Second Reserved 1: Reserved

cboe_c1options_flex_spin_v1_1_30.second_reserved_1 = {}

-- Size: Second Reserved 1
cboe_c1options_flex_spin_v1_1_30.second_reserved_1.size = 1

-- Parse: Second Reserved 1
cboe_c1options_flex_spin_v1_1_30.second_reserved_1.parse = TvbRange.bytes

-- Display: Second Reserved 1
cboe_c1options_flex_spin_v1_1_30.second_reserved_1.display = function(value)
  return "Second Reserved 1: "..value
end

-- Dissect: Second Reserved 1
cboe_c1options_flex_spin_v1_1_30.second_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.second_reserved_1.size
  local range = buffer(offset, length)
  local value = cboe_c1options_flex_spin_v1_1_30.second_reserved_1.parse(range):tohex(false, " ")
  local display = cboe_c1options_flex_spin_v1_1_30.second_reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.second_reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence: Spin is available which is current through this sequence number.

cboe_c1options_flex_spin_v1_1_30.sequence = {}

-- Size: Sequence
cboe_c1options_flex_spin_v1_1_30.sequence.size = 4

-- Parse: Sequence
cboe_c1options_flex_spin_v1_1_30.sequence.parse = TvbRange.le_uint

-- Display: Sequence
cboe_c1options_flex_spin_v1_1_30.sequence.display = function(value)
  return "Sequence: "..value
end

-- Dissect: Sequence
cboe_c1options_flex_spin_v1_1_30.sequence.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.sequence.size
  local range = buffer(offset, length)
  local value = cboe_c1options_flex_spin_v1_1_30.sequence.parse(range)
  local display = cboe_c1options_flex_spin_v1_1_30.sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Sub Id: SessionSubId supplied by Cboe.

cboe_c1options_flex_spin_v1_1_30.session_sub_id = {}

-- Size: Session Sub Id
cboe_c1options_flex_spin_v1_1_30.session_sub_id.size = 4

-- Display: Session Sub Id
cboe_c1options_flex_spin_v1_1_30.session_sub_id.display = function(value)
  return "Session Sub Id: "..value
end

-- Dissect: Session Sub Id
cboe_c1options_flex_spin_v1_1_30.session_sub_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.session_sub_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_flex_spin_v1_1_30.session_sub_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.session_sub_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Type: Settlement type indicator

cboe_c1options_flex_spin_v1_1_30.settlement_type = {}

-- Size: Settlement Type
cboe_c1options_flex_spin_v1_1_30.settlement_type.size = 1

-- Parse: Settlement Type
cboe_c1options_flex_spin_v1_1_30.settlement_type.parse = TvbRange.string

-- Display: Settlement Type
cboe_c1options_flex_spin_v1_1_30.settlement_type.labels = {
  ["A"] = "Settlement Type: Am (A)",
  ["P"] = "Settlement Type: Pm (P)",
  ["S"] = "Settlement Type: Asian (S)",
  ["Q"] = "Settlement Type: Cliquet (Q)",
}

cboe_c1options_flex_spin_v1_1_30.settlement_type.display = function(value)
  return cboe_c1options_flex_spin_v1_1_30.settlement_type.labels[value] or "Settlement Type: Unknown("..value..")"
end

-- Dissect: Settlement Type
cboe_c1options_flex_spin_v1_1_30.settlement_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.settlement_type.size
  local range = buffer(offset, length)
  local value = cboe_c1options_flex_spin_v1_1_30.settlement_type.parse(range)
  local display = cboe_c1options_flex_spin_v1_1_30.settlement_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.settlement_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Spin Response Status: Accepted or reason for reject. All non-A status codes should be interpreted
-- as a reject.

cboe_c1options_flex_spin_v1_1_30.spin_response_status = {}

-- Size: Spin Response Status
cboe_c1options_flex_spin_v1_1_30.spin_response_status.size = 1

-- Parse: Spin Response Status
cboe_c1options_flex_spin_v1_1_30.spin_response_status.parse = TvbRange.string

-- Display: Spin Response Status
cboe_c1options_flex_spin_v1_1_30.spin_response_status.labels = {
  ["A"] = "Spin Response Status: Accepted (A)",
  ["O"] = "Spin Response Status: Out Of Range Sequence Requested Is Greater Than Sequence Available By The Next Spin (O)",
  ["S"] = "Spin Response Status: Spin Already In Progress Only One Spin Can Be Running At A Time (S)",
}

cboe_c1options_flex_spin_v1_1_30.spin_response_status.display = function(value)
  return cboe_c1options_flex_spin_v1_1_30.spin_response_status.labels[value] or "Spin Response Status: Unknown("..value..")"
end

-- Dissect: Spin Response Status
cboe_c1options_flex_spin_v1_1_30.spin_response_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.spin_response_status.size
  local range = buffer(offset, length)
  local value = cboe_c1options_flex_spin_v1_1_30.spin_response_status.parse(range)
  local display = cboe_c1options_flex_spin_v1_1_30.spin_response_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.spin_response_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Symbol right padded with spaces.

cboe_c1options_flex_spin_v1_1_30.symbol = {}

-- Size: Symbol
cboe_c1options_flex_spin_v1_1_30.symbol.size = 6

-- Display: Symbol
cboe_c1options_flex_spin_v1_1_30.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
cboe_c1options_flex_spin_v1_1_30.symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_flex_spin_v1_1_30.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Condition: Symbol condition indicator

cboe_c1options_flex_spin_v1_1_30.symbol_condition = {}

-- Size: Symbol Condition
cboe_c1options_flex_spin_v1_1_30.symbol_condition.size = 1

-- Parse: Symbol Condition
cboe_c1options_flex_spin_v1_1_30.symbol_condition.parse = TvbRange.string

-- Display: Symbol Condition
cboe_c1options_flex_spin_v1_1_30.symbol_condition.labels = {
  ["N"] = "Symbol Condition: Normal (N)",
  ["C"] = "Symbol Condition: Closing Only (C)",
}

cboe_c1options_flex_spin_v1_1_30.symbol_condition.display = function(value)
  return cboe_c1options_flex_spin_v1_1_30.symbol_condition.labels[value] or "Symbol Condition: Unknown("..value..")"
end

-- Dissect: Symbol Condition
cboe_c1options_flex_spin_v1_1_30.symbol_condition.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.symbol_condition.size
  local range = buffer(offset, length)
  local value = cboe_c1options_flex_spin_v1_1_30.symbol_condition.parse(range)
  local display = cboe_c1options_flex_spin_v1_1_30.symbol_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.symbol_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time: Number of whole seconds elapsed since the start of the current Eastern Time calendar day.

cboe_c1options_flex_spin_v1_1_30.time = {}

-- Size: Time
cboe_c1options_flex_spin_v1_1_30.time.size = 4

-- Parse: Time
cboe_c1options_flex_spin_v1_1_30.time.parse = TvbRange.le_uint

-- Store: Time
cboe_c1options_flex_spin_v1_1_30.time.current = nil

-- Generated: Time
cboe_c1options_flex_spin_v1_1_30.time.generated = function(value, range, packet, parent)
  local display = cboe_c1options_flex_spin_v1_1_30.time.display(value)
  local time = tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.time, range, value, display)
  tree.set_generated(time)
end

-- Display: Time
cboe_c1options_flex_spin_v1_1_30.time.display = function(value)
  return "Time: "..value
end

-- Dissect: Time
cboe_c1options_flex_spin_v1_1_30.time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.time.size
  local range = buffer(offset, length)
  local value = cboe_c1options_flex_spin_v1_1_30.time.parse(range)
  local display = cboe_c1options_flex_spin_v1_1_30.time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time Offset: Nanosecond offset from last unit timestamp.

cboe_c1options_flex_spin_v1_1_30.time_offset = {}

-- Size: Time Offset
cboe_c1options_flex_spin_v1_1_30.time_offset.size = 4

-- Parse: Time Offset
cboe_c1options_flex_spin_v1_1_30.time_offset.parse = TvbRange.le_uint

-- Display: Time Offset
cboe_c1options_flex_spin_v1_1_30.time_offset.display = function(value)
  return "Time Offset: "..value
end

-- Dissect: Time Offset
cboe_c1options_flex_spin_v1_1_30.time_offset.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.time_offset.size
  local range = buffer(offset, length)
  local value = cboe_c1options_flex_spin_v1_1_30.time_offset.parse(range)
  local display = cboe_c1options_flex_spin_v1_1_30.time_offset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.time_offset, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Status: Trading status indicator

cboe_c1options_flex_spin_v1_1_30.trading_status = {}

-- Size: Trading Status
cboe_c1options_flex_spin_v1_1_30.trading_status.size = 1

-- Parse: Trading Status
cboe_c1options_flex_spin_v1_1_30.trading_status.parse = TvbRange.string

-- Display: Trading Status
cboe_c1options_flex_spin_v1_1_30.trading_status.labels = {
  ["H"] = "Trading Status: Halted (H)",
  ["L"] = "Trading Status: Curb Trading (L)",
  ["Q"] = "Trading Status: Quote Only (Q)",
  ["T"] = "Trading Status: Rth Trading (T)",
}

cboe_c1options_flex_spin_v1_1_30.trading_status.display = function(value)
  return cboe_c1options_flex_spin_v1_1_30.trading_status.labels[value] or "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
cboe_c1options_flex_spin_v1_1_30.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.trading_status.size
  local range = buffer(offset, length)
  local value = cboe_c1options_flex_spin_v1_1_30.trading_status.parse(range)
  local display = cboe_c1options_flex_spin_v1_1_30.trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying: Symbol of underlying equity right padded with spaces. All spaces if not available or
-- not applicable.

cboe_c1options_flex_spin_v1_1_30.underlying = {}

-- Size: Underlying
cboe_c1options_flex_spin_v1_1_30.underlying.size = 8

-- Display: Underlying
cboe_c1options_flex_spin_v1_1_30.underlying.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying: No Value"
  end

  return "Underlying: "..value
end

-- Dissect: Underlying
cboe_c1options_flex_spin_v1_1_30.underlying.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.underlying.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_flex_spin_v1_1_30.underlying.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Underlying: No Value"
  end

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.underlying, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unit: Unit that applies to messages included in this header

cboe_c1options_flex_spin_v1_1_30.unit = {}

-- Size: Unit
cboe_c1options_flex_spin_v1_1_30.unit.size = 1

-- Parse: Unit
cboe_c1options_flex_spin_v1_1_30.unit.parse = TvbRange.uint

-- Display: Unit
cboe_c1options_flex_spin_v1_1_30.unit.display = function(value)
  return "Unit: "..value
end

-- Dissect: Unit
cboe_c1options_flex_spin_v1_1_30.unit.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.unit.size
  local range = buffer(offset, length)
  local value = cboe_c1options_flex_spin_v1_1_30.unit.parse(range)
  local display = cboe_c1options_flex_spin_v1_1_30.unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.unit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: Username supplied by Cboe.

cboe_c1options_flex_spin_v1_1_30.username = {}

-- Size: Username
cboe_c1options_flex_spin_v1_1_30.username.size = 4

-- Display: Username
cboe_c1options_flex_spin_v1_1_30.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
cboe_c1options_flex_spin_v1_1_30.username.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_flex_spin_v1_1_30.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.username, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Year: Two digit year

cboe_c1options_flex_spin_v1_1_30.year = {}

-- Size: Year
cboe_c1options_flex_spin_v1_1_30.year.size = 2

-- Display: Year
cboe_c1options_flex_spin_v1_1_30.year.display = function(value)
  return "Year: "..value
end

-- Dissect: Year
cboe_c1options_flex_spin_v1_1_30.year.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.year.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_flex_spin_v1_1_30.year.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.year, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp

cboe_c1options_flex_spin_v1_1_30.timestamp = {}

-- Translate: Timestamp
cboe_c1options_flex_spin_v1_1_30.timestamp.translate = function(time_offset, stored_time)
  return UInt64.new(stored_time) * 1000000000 + time_offset
end

-- Display: Timestamp
cboe_c1options_flex_spin_v1_1_30.timestamp.display = function(time_offset, stored_time, packet)
  -- Raw display mode
  if cboe_c1options_flex_spin_v1_1_30.timestamp_format == 0 then
    return "Timestamp: "..(stored_time * 1000000000 + time_offset)
  end

  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_time + math.floor(time_offset / 1000000000)
  local fraction = time_offset % 1000000000

  -- Full datetime mode (the day the frame that carried it settled on)
  if cboe_c1options_flex_spin_v1_1_30.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      local format = cboe_c1options_flex_spin_v1_1_30.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", fraction)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
cboe_c1options_flex_spin_v1_1_30.timestamp.composite = function(buffer, offset, stored_time, packet, parent)
  local length = cboe_c1options_flex_spin_v1_1_30.time_offset.size
  local range = buffer(offset, length)
  local time_offset = range:le_uint()
  local value = cboe_c1options_flex_spin_v1_1_30.timestamp.translate(time_offset, stored_time)
  local display = cboe_c1options_flex_spin_v1_1_30.timestamp.display(time_offset, stored_time, packet)
  parent = tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.timestamp, range, value, display)

  cboe_c1options_flex_spin_v1_1_30.time.generated(stored_time, range, packet, parent)

  display = cboe_c1options_flex_spin_v1_1_30.time_offset.display(time_offset)
  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.time_offset, range, time_offset, display)

  return offset + length, value
end

-- Dissect: Timestamp
cboe_c1options_flex_spin_v1_1_30.timestamp.dissect = function(buffer, offset, packet, parent)
  if cboe_c1options_flex_spin_v1_1_30.timestamp_format ~= 0 then
    local stored_time = cboe_c1options_flex_spin_v1_1_30.time.current

    if stored_time ~= nil then
      return cboe_c1options_flex_spin_v1_1_30.timestamp.composite(buffer, offset, stored_time, packet, parent)
    end
  end

  return cboe_c1options_flex_spin_v1_1_30.time_offset.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Cboe C1Options Flex Spin 1.1.30
-----------------------------------------------------------------------

-- ***********************************************************************
-- Trading Status Message: The Trading Status message is used to indicate the current trading status
-- of a FLEX options instrument.

cboe_c1options_flex_spin_v1_1_30.trading_status_message = {}

-- Size: Trading Status Message
cboe_c1options_flex_spin_v1_1_30.trading_status_message.size =
  cboe_c1options_flex_spin_v1_1_30.time_offset.size + 
  cboe_c1options_flex_spin_v1_1_30.symbol.size + 
  cboe_c1options_flex_spin_v1_1_30.reserved_2.size + 
  cboe_c1options_flex_spin_v1_1_30.trading_status.size + 
  cboe_c1options_flex_spin_v1_1_30.reserved_1.size + 
  cboe_c1options_flex_spin_v1_1_30.gth_trading_status.size + 
  cboe_c1options_flex_spin_v1_1_30.second_reserved_1.size

-- Display: Trading Status Message
cboe_c1options_flex_spin_v1_1_30.trading_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Status Message
cboe_c1options_flex_spin_v1_1_30.trading_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_flex_spin_v1_1_30.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_c1options_flex_spin_v1_1_30.symbol.dissect(buffer, index, packet, parent)

  -- Reserved 2: Reserved
  if show.padding then
    index, reserved_2 = cboe_c1options_flex_spin_v1_1_30.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_c1options_flex_spin_v1_1_30.reserved_2.size
  end

  -- Trading Status: Alpha
  index, trading_status = cboe_c1options_flex_spin_v1_1_30.trading_status.dissect(buffer, index, packet, parent)

  -- Reserved 1: Reserved
  if show.padding then
    index, reserved_1 = cboe_c1options_flex_spin_v1_1_30.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_c1options_flex_spin_v1_1_30.reserved_1.size
  end

  -- Gth Trading Status: Alpha
  index, gth_trading_status = cboe_c1options_flex_spin_v1_1_30.gth_trading_status.dissect(buffer, index, packet, parent)

  -- Second Reserved 1: Reserved
  if show.padding then
    index, second_reserved_1 = cboe_c1options_flex_spin_v1_1_30.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_c1options_flex_spin_v1_1_30.second_reserved_1.size
  end

  return index
end

-- Dissect: Trading Status Message
cboe_c1options_flex_spin_v1_1_30.trading_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.trading_status_message, buffer(offset, 0))
    local index = cboe_c1options_flex_spin_v1_1_30.trading_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_flex_spin_v1_1_30.trading_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_flex_spin_v1_1_30.trading_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Flex Leg: Repeating leg definition for complex FLEX instruments. Repeats Message Leg
-- Count times.

cboe_c1options_flex_spin_v1_1_30.complex_flex_leg = {}

-- Size: Complex Flex Leg
cboe_c1options_flex_spin_v1_1_30.complex_flex_leg.size =
  cboe_c1options_flex_spin_v1_1_30.leg_symbol.size + 
  cboe_c1options_flex_spin_v1_1_30.leg_ratio.size + 
  cboe_c1options_flex_spin_v1_1_30.leg_security_type.size

-- Display: Complex Flex Leg
cboe_c1options_flex_spin_v1_1_30.complex_flex_leg.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Flex Leg
cboe_c1options_flex_spin_v1_1_30.complex_flex_leg.fields = function(buffer, offset, packet, parent, complex_flex_leg_index)
  local index = offset

  -- Implicit Complex Flex Leg Index
  if complex_flex_leg_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.complex_flex_leg_index, complex_flex_leg_index)
    tree.set_generated(iteration)
  end

  -- Leg Symbol: Printable ASCII
  index, leg_symbol = cboe_c1options_flex_spin_v1_1_30.leg_symbol.dissect(buffer, index, packet, parent)

  -- Leg Ratio: Signed Binary
  index, leg_ratio = cboe_c1options_flex_spin_v1_1_30.leg_ratio.dissect(buffer, index, packet, parent)

  -- Leg Security Type: Alphanumeric
  index, leg_security_type = cboe_c1options_flex_spin_v1_1_30.leg_security_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Complex Flex Leg
cboe_c1options_flex_spin_v1_1_30.complex_flex_leg.dissect = function(buffer, offset, packet, parent, complex_flex_leg_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.complex_flex_leg, buffer(offset, 0))
    local index = cboe_c1options_flex_spin_v1_1_30.complex_flex_leg.fields(buffer, offset, packet, parent, complex_flex_leg_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_flex_spin_v1_1_30.complex_flex_leg.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_flex_spin_v1_1_30.complex_flex_leg.fields(buffer, offset, packet, parent, complex_flex_leg_index)
  end
end

-- ***********************************************************************
-- Complex Flex Instrument Definition Message: A Complex FLEX Instrument Definition message
-- represents a complex instrument that is available to place orders.

cboe_c1options_flex_spin_v1_1_30.complex_flex_instrument_definition_message = {}

-- Calculate size of: Complex Flex Instrument Definition Message
cboe_c1options_flex_spin_v1_1_30.complex_flex_instrument_definition_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_c1options_flex_spin_v1_1_30.time_offset.size

  index = index + cboe_c1options_flex_spin_v1_1_30.complex_instrument_id.size

  index = index + cboe_c1options_flex_spin_v1_1_30.underlying.size

  index = index + cboe_c1options_flex_spin_v1_1_30.complex_instrument_type.size

  index = index + cboe_c1options_flex_spin_v1_1_30.leg_count.size

  index = index + cboe_c1options_flex_spin_v1_1_30.message_count.size

  index = index + cboe_c1options_flex_spin_v1_1_30.message_number.size

  index = index + cboe_c1options_flex_spin_v1_1_30.message_leg_count.size

  -- Calculate field size from count
  local complex_flex_leg_count = buffer(offset + index - 1, 1):uint()
  index = index + complex_flex_leg_count * 13

  return index
end

-- Display: Complex Flex Instrument Definition Message
cboe_c1options_flex_spin_v1_1_30.complex_flex_instrument_definition_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Flex Instrument Definition Message
cboe_c1options_flex_spin_v1_1_30.complex_flex_instrument_definition_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_flex_spin_v1_1_30.timestamp.dissect(buffer, index, packet, parent)

  -- Complex Instrument Id: Printable ASCII
  index, complex_instrument_id = cboe_c1options_flex_spin_v1_1_30.complex_instrument_id.dissect(buffer, index, packet, parent)

  -- Underlying: Alphanumeric
  index, underlying = cboe_c1options_flex_spin_v1_1_30.underlying.dissect(buffer, index, packet, parent)

  -- Complex Instrument Type: Alphanumeric
  index, complex_instrument_type = cboe_c1options_flex_spin_v1_1_30.complex_instrument_type.dissect(buffer, index, packet, parent)

  -- Leg Count: Binary
  index, leg_count = cboe_c1options_flex_spin_v1_1_30.leg_count.dissect(buffer, index, packet, parent)

  -- Message Count: Binary
  index, message_count = cboe_c1options_flex_spin_v1_1_30.message_count.dissect(buffer, index, packet, parent)

  -- Message Number: Binary
  index, message_number = cboe_c1options_flex_spin_v1_1_30.message_number.dissect(buffer, index, packet, parent)

  -- Message Leg Count: Binary
  index, message_leg_count = cboe_c1options_flex_spin_v1_1_30.message_leg_count.dissect(buffer, index, packet, parent)

  -- Repeating: Complex Flex Leg
  for complex_flex_leg_index = 1, message_leg_count do
    index, complex_flex_leg = cboe_c1options_flex_spin_v1_1_30.complex_flex_leg.dissect(buffer, index, packet, parent, complex_flex_leg_index)
  end

  return index
end

-- Dissect: Complex Flex Instrument Definition Message
cboe_c1options_flex_spin_v1_1_30.complex_flex_instrument_definition_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.complex_flex_instrument_definition_message, buffer(offset, 0))
    local index = cboe_c1options_flex_spin_v1_1_30.complex_flex_instrument_definition_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_flex_spin_v1_1_30.complex_flex_instrument_definition_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_flex_spin_v1_1_30.complex_flex_instrument_definition_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Bit Fields

cboe_c1options_flex_spin_v1_1_30.bit_fields = {}

-- Size: Bit Fields
cboe_c1options_flex_spin_v1_1_30.bit_fields.size = 1

-- Parse: Bit Fields
cboe_c1options_flex_spin_v1_1_30.bit_fields.parse = TvbRange.le_uint

-- Display: Bit Fields
cboe_c1options_flex_spin_v1_1_30.bit_fields.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Percentage 1 flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Percentage 1"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Bit Fields
cboe_c1options_flex_spin_v1_1_30.bit_fields.bits = function(range, value, packet, parent)

  -- Percentage 1: 1 Bit
  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.percentage_1, range, value)

  -- Reserved 7: 7 Bit
  tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.reserved_7, range, value)
end

-- Dissect: Bit Fields
cboe_c1options_flex_spin_v1_1_30.bit_fields.dissect = function(buffer, offset, packet, parent)
  local size = cboe_c1options_flex_spin_v1_1_30.bit_fields.size
  local range = buffer(offset, size)
  local value = cboe_c1options_flex_spin_v1_1_30.bit_fields.parse(range)
  local display = cboe_c1options_flex_spin_v1_1_30.bit_fields.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.bit_fields, range, display)

  if show.structs then
    cboe_c1options_flex_spin_v1_1_30.bit_fields.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Flex Instrument Definition Message: A FLEX Instrument Definition message represents an instrument
-- that is available to place orders.

cboe_c1options_flex_spin_v1_1_30.flex_instrument_definition_message = {}

-- Size: Flex Instrument Definition Message
cboe_c1options_flex_spin_v1_1_30.flex_instrument_definition_message.size =
  cboe_c1options_flex_spin_v1_1_30.time_offset.size + 
  cboe_c1options_flex_spin_v1_1_30.feed_symbol.size + 
  cboe_c1options_flex_spin_v1_1_30.osi_root.size + 
  cboe_c1options_flex_spin_v1_1_30.year.size + 
  cboe_c1options_flex_spin_v1_1_30.month.size + 
  cboe_c1options_flex_spin_v1_1_30.day.size + 
  cboe_c1options_flex_spin_v1_1_30.call_put_indicator.size + 
  cboe_c1options_flex_spin_v1_1_30.dollar_strike.size + 
  cboe_c1options_flex_spin_v1_1_30.decimal_strike.size + 
  cboe_c1options_flex_spin_v1_1_30.symbol_condition.size + 
  cboe_c1options_flex_spin_v1_1_30.underlying.size + 
  cboe_c1options_flex_spin_v1_1_30.exercise_style.size + 
  cboe_c1options_flex_spin_v1_1_30.settlement_type.size + 
  cboe_c1options_flex_spin_v1_1_30.percentage.size + 
  cboe_c1options_flex_spin_v1_1_30.observation_day.size + 
  cboe_c1options_flex_spin_v1_1_30.return_cap_percentage.size + 
  cboe_c1options_flex_spin_v1_1_30.creation_day.size + 
  cboe_c1options_flex_spin_v1_1_30.bit_fields.size

-- Display: Flex Instrument Definition Message
cboe_c1options_flex_spin_v1_1_30.flex_instrument_definition_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Flex Instrument Definition Message
cboe_c1options_flex_spin_v1_1_30.flex_instrument_definition_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_flex_spin_v1_1_30.timestamp.dissect(buffer, index, packet, parent)

  -- Feed Symbol: Printable ASCII
  index, feed_symbol = cboe_c1options_flex_spin_v1_1_30.feed_symbol.dissect(buffer, index, packet, parent)

  -- Osi Root: Printable ASCII
  index, osi_root = cboe_c1options_flex_spin_v1_1_30.osi_root.dissect(buffer, index, packet, parent)

  -- Year: Alphanumeric
  index, year = cboe_c1options_flex_spin_v1_1_30.year.dissect(buffer, index, packet, parent)

  -- Month: Alphanumeric
  index, month = cboe_c1options_flex_spin_v1_1_30.month.dissect(buffer, index, packet, parent)

  -- Day: Alphanumeric
  index, day = cboe_c1options_flex_spin_v1_1_30.day.dissect(buffer, index, packet, parent)

  -- Call Put Indicator: Alphanumeric
  index, call_put_indicator = cboe_c1options_flex_spin_v1_1_30.call_put_indicator.dissect(buffer, index, packet, parent)

  -- Dollar Strike: Alphanumeric
  index, dollar_strike = cboe_c1options_flex_spin_v1_1_30.dollar_strike.dissect(buffer, index, packet, parent)

  -- Decimal Strike: Alphanumeric
  index, decimal_strike = cboe_c1options_flex_spin_v1_1_30.decimal_strike.dissect(buffer, index, packet, parent)

  -- Symbol Condition: Alphanumeric
  index, symbol_condition = cboe_c1options_flex_spin_v1_1_30.symbol_condition.dissect(buffer, index, packet, parent)

  -- Underlying: Alphanumeric
  index, underlying = cboe_c1options_flex_spin_v1_1_30.underlying.dissect(buffer, index, packet, parent)

  -- Exercise Style: Alphanumeric
  index, exercise_style = cboe_c1options_flex_spin_v1_1_30.exercise_style.dissect(buffer, index, packet, parent)

  -- Settlement Type: Alphanumeric
  index, settlement_type = cboe_c1options_flex_spin_v1_1_30.settlement_type.dissect(buffer, index, packet, parent)

  -- Percentage: Binary
  index, percentage = cboe_c1options_flex_spin_v1_1_30.percentage.dissect(buffer, index, packet, parent)

  -- Observation Day: Alphanumeric
  index, observation_day = cboe_c1options_flex_spin_v1_1_30.observation_day.dissect(buffer, index, packet, parent)

  -- Return Cap Percentage: Binary
  index, return_cap_percentage = cboe_c1options_flex_spin_v1_1_30.return_cap_percentage.dissect(buffer, index, packet, parent)

  -- Creation Day: Alphanumeric
  index, creation_day = cboe_c1options_flex_spin_v1_1_30.creation_day.dissect(buffer, index, packet, parent)

  -- Bit Fields: Struct of 2 fields
  index, bit_fields = cboe_c1options_flex_spin_v1_1_30.bit_fields.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Flex Instrument Definition Message
cboe_c1options_flex_spin_v1_1_30.flex_instrument_definition_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.flex_instrument_definition_message, buffer(offset, 0))
    local index = cboe_c1options_flex_spin_v1_1_30.flex_instrument_definition_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_flex_spin_v1_1_30.flex_instrument_definition_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_flex_spin_v1_1_30.flex_instrument_definition_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Symbol Mapping Message: A Symbol Mapping message is used to map the 6 character multicast feed
-- symbol field to an OSI symbol and Underlying.

cboe_c1options_flex_spin_v1_1_30.symbol_mapping_message = {}

-- Size: Symbol Mapping Message
cboe_c1options_flex_spin_v1_1_30.symbol_mapping_message.size =
  cboe_c1options_flex_spin_v1_1_30.feed_symbol.size + 
  cboe_c1options_flex_spin_v1_1_30.osi_symbol.size + 
  cboe_c1options_flex_spin_v1_1_30.symbol_condition.size + 
  cboe_c1options_flex_spin_v1_1_30.underlying.size

-- Display: Symbol Mapping Message
cboe_c1options_flex_spin_v1_1_30.symbol_mapping_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Mapping Message
cboe_c1options_flex_spin_v1_1_30.symbol_mapping_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Feed Symbol: Printable ASCII
  index, feed_symbol = cboe_c1options_flex_spin_v1_1_30.feed_symbol.dissect(buffer, index, packet, parent)

  -- Osi Symbol: Printable ASCII
  index, osi_symbol = cboe_c1options_flex_spin_v1_1_30.osi_symbol.dissect(buffer, index, packet, parent)

  -- Symbol Condition: Alphanumeric
  index, symbol_condition = cboe_c1options_flex_spin_v1_1_30.symbol_condition.dissect(buffer, index, packet, parent)

  -- Underlying: Alphanumeric
  index, underlying = cboe_c1options_flex_spin_v1_1_30.underlying.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Mapping Message
cboe_c1options_flex_spin_v1_1_30.symbol_mapping_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.symbol_mapping_message, buffer(offset, 0))
    local index = cboe_c1options_flex_spin_v1_1_30.symbol_mapping_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_flex_spin_v1_1_30.symbol_mapping_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_flex_spin_v1_1_30.symbol_mapping_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Time Message: A Time message is immediately generated and sent when there is a FLEX event for a
-- given clock second.

cboe_c1options_flex_spin_v1_1_30.time_message = {}

-- Size: Time Message
cboe_c1options_flex_spin_v1_1_30.time_message.size =
  cboe_c1options_flex_spin_v1_1_30.time.size + 
  cboe_c1options_flex_spin_v1_1_30.epoch_time.size

-- Display: Time Message
cboe_c1options_flex_spin_v1_1_30.time_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Time Message
cboe_c1options_flex_spin_v1_1_30.time_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: Binary
  index, time = cboe_c1options_flex_spin_v1_1_30.time.dissect(buffer, index, packet, parent)

  -- Store Time Value
  cboe_c1options_flex_spin_v1_1_30.time.current = time

  if not packet.visited then
    cboe_c1options_flex_spin_v1_1_30.conversation.current.time.last = time
  end

  -- Epoch Time: Binary
  index, epoch_time = cboe_c1options_flex_spin_v1_1_30.epoch_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Time Message
cboe_c1options_flex_spin_v1_1_30.time_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.time_message, buffer(offset, 0))
    local index = cboe_c1options_flex_spin_v1_1_30.time_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_flex_spin_v1_1_30.time_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_flex_spin_v1_1_30.time_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument Definition Finished Message: The Instrument Definition Finished message is sent to
-- indicate that all Symbol Mapping and Complex Instrument Definition Expanded messages for this
-- unit have been sent. An Instrument Definition Finished message is only sent if an Instrument
-- Definition Request was not rejected.

cboe_c1options_flex_spin_v1_1_30.instrument_definition_finished_message = {}

-- Display: Instrument Definition Finished Message
cboe_c1options_flex_spin_v1_1_30.instrument_definition_finished_message.display = function(packet, parent, length)
  return "Instrument Definition Finished Message"
end


-- Dissect: Instrument Definition Finished Message
cboe_c1options_flex_spin_v1_1_30.instrument_definition_finished_message.dissect = function(buffer, offset, packet, parent)
  local display = cboe_c1options_flex_spin_v1_1_30.instrument_definition_finished_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Instrument Definition Response Message: The Instrument Definition Response message is sent in
-- response to a user's Instrument Definition Request message indicating whether a spin will be
-- sent.

cboe_c1options_flex_spin_v1_1_30.instrument_definition_response_message = {}

-- Size: Instrument Definition Response Message
cboe_c1options_flex_spin_v1_1_30.instrument_definition_response_message.size =
  cboe_c1options_flex_spin_v1_1_30.sequence.size + 
  cboe_c1options_flex_spin_v1_1_30.instrument_count.size + 
  cboe_c1options_flex_spin_v1_1_30.instrument_definition_response_status.size

-- Display: Instrument Definition Response Message
cboe_c1options_flex_spin_v1_1_30.instrument_definition_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Definition Response Message
cboe_c1options_flex_spin_v1_1_30.instrument_definition_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence: Binary
  index, sequence = cboe_c1options_flex_spin_v1_1_30.sequence.dissect(buffer, index, packet, parent)

  -- Instrument Count: Binary
  index, instrument_count = cboe_c1options_flex_spin_v1_1_30.instrument_count.dissect(buffer, index, packet, parent)

  -- Instrument Definition Response Status: Alphanumeric
  index, instrument_definition_response_status = cboe_c1options_flex_spin_v1_1_30.instrument_definition_response_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Definition Response Message
cboe_c1options_flex_spin_v1_1_30.instrument_definition_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.instrument_definition_response_message, buffer(offset, 0))
    local index = cboe_c1options_flex_spin_v1_1_30.instrument_definition_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_flex_spin_v1_1_30.instrument_definition_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_flex_spin_v1_1_30.instrument_definition_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument Definition Request Message: The Instrument Definition Request message is used by a
-- user's process to request transmission of this unit's Symbol Mappings and Complex Instrument
-- Definitions. All Symbol Mapping messages will be sent before Complex Instrument Definition
-- Expanded and Exchange Designated Complex Instrument Definition messages.

cboe_c1options_flex_spin_v1_1_30.instrument_definition_request_message = {}

-- Size: Instrument Definition Request Message
cboe_c1options_flex_spin_v1_1_30.instrument_definition_request_message.size =
  cboe_c1options_flex_spin_v1_1_30.sequence.size

-- Display: Instrument Definition Request Message
cboe_c1options_flex_spin_v1_1_30.instrument_definition_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Definition Request Message
cboe_c1options_flex_spin_v1_1_30.instrument_definition_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence: Binary
  index, sequence = cboe_c1options_flex_spin_v1_1_30.sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Definition Request Message
cboe_c1options_flex_spin_v1_1_30.instrument_definition_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.instrument_definition_request_message, buffer(offset, 0))
    local index = cboe_c1options_flex_spin_v1_1_30.instrument_definition_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_flex_spin_v1_1_30.instrument_definition_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_flex_spin_v1_1_30.instrument_definition_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Spin Finished Message: The Spin Finished message is sent to indicate that all messages for the
-- spin requested have been sent. A Spin Finished message is only sent if a Spin Request was not
-- rejected. Upon receipt of a Spin Finished message, any buffered multicast messages should be
-- applied to the customer's copy of the book to make it current.

cboe_c1options_flex_spin_v1_1_30.spin_finished_message = {}

-- Size: Spin Finished Message
cboe_c1options_flex_spin_v1_1_30.spin_finished_message.size =
  cboe_c1options_flex_spin_v1_1_30.sequence.size

-- Display: Spin Finished Message
cboe_c1options_flex_spin_v1_1_30.spin_finished_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spin Finished Message
cboe_c1options_flex_spin_v1_1_30.spin_finished_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence: Binary
  index, sequence = cboe_c1options_flex_spin_v1_1_30.sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spin Finished Message
cboe_c1options_flex_spin_v1_1_30.spin_finished_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.spin_finished_message, buffer(offset, 0))
    local index = cboe_c1options_flex_spin_v1_1_30.spin_finished_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_flex_spin_v1_1_30.spin_finished_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_flex_spin_v1_1_30.spin_finished_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Spin Response Message: The Spin Response message is sent in response to a user's Spin Request
-- message indicating whether a spin will be sent.

cboe_c1options_flex_spin_v1_1_30.spin_response_message = {}

-- Size: Spin Response Message
cboe_c1options_flex_spin_v1_1_30.spin_response_message.size =
  cboe_c1options_flex_spin_v1_1_30.sequence.size + 
  cboe_c1options_flex_spin_v1_1_30.order_count.size + 
  cboe_c1options_flex_spin_v1_1_30.spin_response_status.size

-- Display: Spin Response Message
cboe_c1options_flex_spin_v1_1_30.spin_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spin Response Message
cboe_c1options_flex_spin_v1_1_30.spin_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence: Binary
  index, sequence = cboe_c1options_flex_spin_v1_1_30.sequence.dissect(buffer, index, packet, parent)

  -- Order Count: Binary
  index, order_count = cboe_c1options_flex_spin_v1_1_30.order_count.dissect(buffer, index, packet, parent)

  -- Spin Response Status: Alphanumeric
  index, spin_response_status = cboe_c1options_flex_spin_v1_1_30.spin_response_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spin Response Message
cboe_c1options_flex_spin_v1_1_30.spin_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.spin_response_message, buffer(offset, 0))
    local index = cboe_c1options_flex_spin_v1_1_30.spin_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_flex_spin_v1_1_30.spin_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_flex_spin_v1_1_30.spin_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Spin Request Message: The Spin Request message is used by a user's process to request
-- transmission of a spin of the unit's order book.

cboe_c1options_flex_spin_v1_1_30.spin_request_message = {}

-- Size: Spin Request Message
cboe_c1options_flex_spin_v1_1_30.spin_request_message.size =
  cboe_c1options_flex_spin_v1_1_30.sequence.size

-- Display: Spin Request Message
cboe_c1options_flex_spin_v1_1_30.spin_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spin Request Message
cboe_c1options_flex_spin_v1_1_30.spin_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence: Binary
  index, sequence = cboe_c1options_flex_spin_v1_1_30.sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spin Request Message
cboe_c1options_flex_spin_v1_1_30.spin_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.spin_request_message, buffer(offset, 0))
    local index = cboe_c1options_flex_spin_v1_1_30.spin_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_flex_spin_v1_1_30.spin_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_flex_spin_v1_1_30.spin_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Spin Image Available Message: The Spin Image Available message is sent once per second and
-- indicates through what sequence number a spin is available.

cboe_c1options_flex_spin_v1_1_30.spin_image_available_message = {}

-- Size: Spin Image Available Message
cboe_c1options_flex_spin_v1_1_30.spin_image_available_message.size =
  cboe_c1options_flex_spin_v1_1_30.sequence.size

-- Display: Spin Image Available Message
cboe_c1options_flex_spin_v1_1_30.spin_image_available_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spin Image Available Message
cboe_c1options_flex_spin_v1_1_30.spin_image_available_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence: Binary
  index, sequence = cboe_c1options_flex_spin_v1_1_30.sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spin Image Available Message
cboe_c1options_flex_spin_v1_1_30.spin_image_available_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.spin_image_available_message, buffer(offset, 0))
    local index = cboe_c1options_flex_spin_v1_1_30.spin_image_available_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_flex_spin_v1_1_30.spin_image_available_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_flex_spin_v1_1_30.spin_image_available_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Response Message: The Login Response message is sent by the Spin Server to a user's process
-- in response to a Login message. The status field is used to reflect an accepted login or the
-- reason the session was not accepted. If login fails, the connection will be dropped after the
-- Login Response message is sent.

cboe_c1options_flex_spin_v1_1_30.login_response_message = {}

-- Size: Login Response Message
cboe_c1options_flex_spin_v1_1_30.login_response_message.size =
  cboe_c1options_flex_spin_v1_1_30.login_response_status.size

-- Display: Login Response Message
cboe_c1options_flex_spin_v1_1_30.login_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Response Message
cboe_c1options_flex_spin_v1_1_30.login_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Login Response Status: Alphanumeric
  index, login_response_status = cboe_c1options_flex_spin_v1_1_30.login_response_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Response Message
cboe_c1options_flex_spin_v1_1_30.login_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.login_response_message, buffer(offset, 0))
    local index = cboe_c1options_flex_spin_v1_1_30.login_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_flex_spin_v1_1_30.login_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_flex_spin_v1_1_30.login_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Message: The Login message is the first message sent to the Spin Server by a user's process
-- after the connection to the Spin Server is established. Failure to login before sending any other
-- message type will result in the connection being dropped by the Spin Server. The format of the
-- Login message for the Spin Server is identical to that of the GRP.

cboe_c1options_flex_spin_v1_1_30.login_message = {}

-- Size: Login Message
cboe_c1options_flex_spin_v1_1_30.login_message.size =
  cboe_c1options_flex_spin_v1_1_30.session_sub_id.size + 
  cboe_c1options_flex_spin_v1_1_30.username.size + 
  cboe_c1options_flex_spin_v1_1_30.filler.size + 
  cboe_c1options_flex_spin_v1_1_30.password.size

-- Display: Login Message
cboe_c1options_flex_spin_v1_1_30.login_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Message
cboe_c1options_flex_spin_v1_1_30.login_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Sub Id: Alphanumeric
  index, session_sub_id = cboe_c1options_flex_spin_v1_1_30.session_sub_id.dissect(buffer, index, packet, parent)

  -- Username: Alphanumeric
  index, username = cboe_c1options_flex_spin_v1_1_30.username.dissect(buffer, index, packet, parent)

  -- Filler: Alphanumeric
  index, filler = cboe_c1options_flex_spin_v1_1_30.filler.dissect(buffer, index, packet, parent)

  -- Password: Alphanumeric
  index, password = cboe_c1options_flex_spin_v1_1_30.password.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Message
cboe_c1options_flex_spin_v1_1_30.login_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.login_message, buffer(offset, 0))
    local index = cboe_c1options_flex_spin_v1_1_30.login_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_flex_spin_v1_1_30.login_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_flex_spin_v1_1_30.login_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

cboe_c1options_flex_spin_v1_1_30.payload = {}

-- Dissect: Payload
cboe_c1options_flex_spin_v1_1_30.payload.dissect = function(buffer, offset, packet, parent, message_type)
  -- Dissect Login Message
  if message_type == 0x01 then
    return cboe_c1options_flex_spin_v1_1_30.login_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Login Response Message
  if message_type == 0x02 then
    return cboe_c1options_flex_spin_v1_1_30.login_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Spin Image Available Message
  if message_type == 0x80 then
    return cboe_c1options_flex_spin_v1_1_30.spin_image_available_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Spin Request Message
  if message_type == 0x81 then
    return cboe_c1options_flex_spin_v1_1_30.spin_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Spin Response Message
  if message_type == 0x82 then
    return cboe_c1options_flex_spin_v1_1_30.spin_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Spin Finished Message
  if message_type == 0x83 then
    return cboe_c1options_flex_spin_v1_1_30.spin_finished_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Instrument Definition Request Message
  if message_type == 0x84 then
    return cboe_c1options_flex_spin_v1_1_30.instrument_definition_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Instrument Definition Response Message
  if message_type == 0x85 then
    return cboe_c1options_flex_spin_v1_1_30.instrument_definition_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Instrument Definition Finished Message
  if message_type == 0x86 then
    return cboe_c1options_flex_spin_v1_1_30.instrument_definition_finished_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Time Message
  if message_type == 0x20 then
    return cboe_c1options_flex_spin_v1_1_30.time_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Symbol Mapping Message
  if message_type == 0x2E then
    return cboe_c1options_flex_spin_v1_1_30.symbol_mapping_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Flex Instrument Definition Message
  if message_type == 0x9C then
    return cboe_c1options_flex_spin_v1_1_30.flex_instrument_definition_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Complex Flex Instrument Definition Message
  if message_type == 0x9B then
    return cboe_c1options_flex_spin_v1_1_30.complex_flex_instrument_definition_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trading Status Message
  if message_type == 0x31 then
    return cboe_c1options_flex_spin_v1_1_30.trading_status_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header

cboe_c1options_flex_spin_v1_1_30.message_header = {}

-- Size: Message Header
cboe_c1options_flex_spin_v1_1_30.message_header.size =
  cboe_c1options_flex_spin_v1_1_30.message_length.size + 
  cboe_c1options_flex_spin_v1_1_30.message_type.size

-- Display: Message Header
cboe_c1options_flex_spin_v1_1_30.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
cboe_c1options_flex_spin_v1_1_30.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 1 Byte Unsigned Fixed Width Integer
  index, message_length = cboe_c1options_flex_spin_v1_1_30.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 14 values
  index, message_type = cboe_c1options_flex_spin_v1_1_30.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
cboe_c1options_flex_spin_v1_1_30.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.message_header, buffer(offset, 0))
    local index = cboe_c1options_flex_spin_v1_1_30.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_flex_spin_v1_1_30.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_flex_spin_v1_1_30.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message

cboe_c1options_flex_spin_v1_1_30.message = {}

-- Read runtime size of: Message
cboe_c1options_flex_spin_v1_1_30.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 1):uint()

  return message_length
end

-- Display: Message
cboe_c1options_flex_spin_v1_1_30.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
cboe_c1options_flex_spin_v1_1_30.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = cboe_c1options_flex_spin_v1_1_30.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):uint()

  -- Payload: Runtime Type with 14 branches
  index = cboe_c1options_flex_spin_v1_1_30.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
cboe_c1options_flex_spin_v1_1_30.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = cboe_c1options_flex_spin_v1_1_30.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.message, buffer(offset, 0))
    local current = cboe_c1options_flex_spin_v1_1_30.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = cboe_c1options_flex_spin_v1_1_30.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_c1options_flex_spin_v1_1_30.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- Heartbeat: Cboe Pitch heartbeat packet

cboe_c1options_flex_spin_v1_1_30.heartbeat = {}

-- Display: Heartbeat
cboe_c1options_flex_spin_v1_1_30.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
cboe_c1options_flex_spin_v1_1_30.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = cboe_c1options_flex_spin_v1_1_30.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

cboe_c1options_flex_spin_v1_1_30.messages = {}

-- Dispatch: Messages
cboe_c1options_flex_spin_v1_1_30.messages.dispatch = {
  [0] = cboe_c1options_flex_spin_v1_1_30.heartbeat.dissect,
}

-- Dissect: Messages
cboe_c1options_flex_spin_v1_1_30.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = cboe_c1options_flex_spin_v1_1_30.messages.dispatch[message_count]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(offset, 1):uint()

    -- Message: Struct of 2 fields
    offset = cboe_c1options_flex_spin_v1_1_30.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header

cboe_c1options_flex_spin_v1_1_30.packet_header = {}

-- Size: Packet Header
cboe_c1options_flex_spin_v1_1_30.packet_header.size =
  cboe_c1options_flex_spin_v1_1_30.length.size + 
  cboe_c1options_flex_spin_v1_1_30.message_count.size + 
  cboe_c1options_flex_spin_v1_1_30.unit.size + 
  cboe_c1options_flex_spin_v1_1_30.sequence.size

-- Display: Packet Header
cboe_c1options_flex_spin_v1_1_30.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
cboe_c1options_flex_spin_v1_1_30.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Length: 2 Byte Unsigned Fixed Width Integer
  index, length = cboe_c1options_flex_spin_v1_1_30.length.dissect(buffer, index, packet, parent)

  -- Message Count: Binary
  index, message_count = cboe_c1options_flex_spin_v1_1_30.message_count.dissect(buffer, index, packet, parent)

  -- Unit: 1 Byte Unsigned Fixed Width Integer
  index, unit = cboe_c1options_flex_spin_v1_1_30.unit.dissect(buffer, index, packet, parent)

  -- Sequence: Binary
  index, sequence = cboe_c1options_flex_spin_v1_1_30.sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Packet Header
cboe_c1options_flex_spin_v1_1_30.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30.fields.packet_header, buffer(offset, 0))
    local index = cboe_c1options_flex_spin_v1_1_30.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_flex_spin_v1_1_30.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_flex_spin_v1_1_30.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Pitch Tcp Packet

cboe_c1options_flex_spin_v1_1_30.packet = {}

-- Verify required size of Tcp packet
cboe_c1options_flex_spin_v1_1_30.packet.requiredsize = function(buffer)
  return buffer:len() >= cboe_c1options_flex_spin_v1_1_30.packet_header.size
end

-- Dissect Packet
cboe_c1options_flex_spin_v1_1_30.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = cboe_c1options_flex_spin_v1_1_30.conversation.data(packet)
  if not packet.visited then
    data.time.frames[packet.number] = data.time.last
  end
  cboe_c1options_flex_spin_v1_1_30.time.current = data.time.frames[packet.number]
  cboe_c1options_flex_spin_v1_1_30.conversation.current = data

  local index = 0

  -- Packet Header: Struct of 4 fields
  index, packet_header = cboe_c1options_flex_spin_v1_1_30.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 6, 1):uint()

  -- Messages: Runtime Type with 2 branches
  index = cboe_c1options_flex_spin_v1_1_30.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_cboe_c1options_flex_spin_v1_1_30.init()
  cboe_c1options_flex_spin_v1_1_30.time.current = nil
  cboe_c1options_flex_spin_v1_1_30.conversation.current = nil
  cboe_c1options_flex_spin_v1_1_30.conversation.flows = {}
end

-- Dissector for Cboe C1Options Flex Spin 1.1.30
function omi_cboe_c1options_flex_spin_v1_1_30.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_cboe_c1options_flex_spin_v1_1_30.name

  local length = buffer:len()
  local index = 0

  -- Dissect each message the segment carries
  while index < length do
    local remaining = length - index

    -- The message length lives in the header: wait for the header before reading it
    if remaining < cboe_c1options_flex_spin_v1_1_30.packet_header.size then
      packet.desegment_offset = index
      packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
      return length
    end

    local size = buffer(index, 2):le_uint()
    -- Stop where the size cannot hold what it is read from: no message after it can be found
    if size < 8 then
      parent:add_proto_expert_info(omi_cboe_c1options_flex_spin_v1_1_30.experts.length_too_small, "Packet of "..size.." bytes ends inside its Packet Header")
      return length
    end

    -- A message split across segments: ask TCP for exactly the bytes still missing
    if remaining < size then
      packet.desegment_offset = index
      packet.desegment_len = size - remaining
      return length
    end

    local protocol = tree.add(parent, omi_cboe_c1options_flex_spin_v1_1_30, buffer(index, size), omi_cboe_c1options_flex_spin_v1_1_30.description, "("..size.." Bytes)")
    cboe_c1options_flex_spin_v1_1_30.packet.dissect(buffer(index, size):tvb(), packet, protocol)
    tree.set_len(protocol, size)
    index = index + size
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Cboe C1Options Flex Spin 1.1.30 (Tcp)
local function omi_cboe_c1options_flex_spin_v1_1_30_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cboe_c1options_flex_spin_v1_1_30.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cboe_c1options_flex_spin_v1_1_30
  omi_cboe_c1options_flex_spin_v1_1_30.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Cboe C1Options Flex Spin 1.1.30
omi_cboe_c1options_flex_spin_v1_1_30:register_heuristic("tcp", omi_cboe_c1options_flex_spin_v1_1_30_tcp_heuristic)

-- Register Cboe C1Options Flex Spin 1.1.30 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_cboe_c1options_flex_spin_v1_1_30)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Chicago Board Options Exchange
--   Version: 1.1.30
--   Date: Wednesday, April 1, 2026
--   Specification: US_Options_FLEX_Specification.pdf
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
