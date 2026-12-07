-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Cboe C1Options ComplexAuction Pitch 2.2.41 Protocol
local omi_cboe_c1options_complexauction_pitch_v2_2_41 = Proto("Omi.Cboe.C1Options.ComplexAuction.Pitch.v2.2.41", "Cboe C1Options ComplexAuction Pitch 2.2.41")

-- Protocol table
local cboe_c1options_complexauction_pitch_v2_2_41 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Cboe C1Options ComplexAuction Pitch 2.2.41 Fields
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.auction_end_offset = ProtoField.new("Auction End Offset", "cboe.c1options.complexauction.pitch.v2.2.41.auctionendoffset", ftypes.UINT32, nil, nil, nil, "Nanosecond offset from last timestamp.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.auction_id = ProtoField.new("Auction Id", "cboe.c1options.complexauction.pitch.v2.2.41.auctionid", ftypes.UINT64, nil, nil, nil, "Day specific identifier assigned to this auction.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.auction_notification_auction_type = ProtoField.new("Auction Notification Auction Type", "cboe.c1options.complexauction.pitch.v2.2.41.auctionnotificationauctiontype", ftypes.STRING, nil, nil, nil, "C = Complex Order Auction (COA) (or Stop Complex Order Auction (SCOA) effective TBD), S = Complex Solicitation Auction Mechanism, B = Complex AIM, O = COA All or None.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.auction_only_price = ProtoField.new("Auction Only Price", "cboe.c1options.complexauction.pitch.v2.2.41.auctiononlyprice", ftypes.DOUBLE, nil, nil, nil, "Not used for complex series. Will contain zero value.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.auction_summary_auction_type = ProtoField.new("Auction Summary Auction Type", "cboe.c1options.complexauction.pitch.v2.2.41.auctionsummaryauctiontype", ftypes.STRING, nil, nil, nil, "G = GTH Opening (C1 Only), O = RTH Opening (C1 Only), H = Halt Re-Opening.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.buy_contracts = ProtoField.new("Buy Contracts", "cboe.c1options.complexauction.pitch.v2.2.41.buycontracts", ftypes.UINT32, nil, nil, nil, "Cumulative Buy interest at the Indicative Price.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.client_id = ProtoField.new("Client Id", "cboe.c1options.complexauction.pitch.v2.2.41.clientid", ftypes.STRING, nil, nil, nil, "Optional user specified value attributed to this quote.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.complex_instrument_id_long = ProtoField.new("Complex Instrument Id Long", "cboe.c1options.complexauction.pitch.v2.2.41.complexinstrumentidlong", ftypes.STRING, nil, nil, nil, "Complex Instrument right padded with spaces.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.complex_instrument_id_short = ProtoField.new("Complex Instrument Id Short", "cboe.c1options.complexauction.pitch.v2.2.41.complexinstrumentidshort", ftypes.STRING, nil, nil, nil, "Complex Instrument Id right padded with spaces.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.complex_instrument_type = ProtoField.new("Complex Instrument Type", "cboe.c1options.complexauction.pitch.v2.2.41.complexinstrumenttype", ftypes.STRING, nil, nil, nil, "4 character field; each field describes a characteristic. Character 1: Complex Option Type. O = All legs are options, E = One leg is an equity leg. Characters 2-4: Reserved.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.complex_instrument_underlying = ProtoField.new("Complex Instrument Underlying", "cboe.c1options.complexauction.pitch.v2.2.41.complexinstrumentunderlying", ftypes.STRING, nil, nil, nil, "Complex Instrument Underlying right padded with spaces.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.complex_leg = ProtoField.new("Complex Leg", "cboe.c1options.complexauction.pitch.v2.2.41.complexleg", ftypes.STRING, nil, nil, nil, "Repeating leg definition group inside the Complex Instrument Definition Expanded message. Repeats Leg Count times.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.composite_market_bid_price = ProtoField.new("Composite Market Bid Price", "cboe.c1options.complexauction.pitch.v2.2.41.compositemarketbidprice", ftypes.DOUBLE, nil, nil, nil, "Not used for Complex series. Will contain zero value.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.composite_market_offer_price = ProtoField.new("Composite Market Offer Price", "cboe.c1options.complexauction.pitch.v2.2.41.compositemarketofferprice", ftypes.DOUBLE, nil, nil, nil, "Not used for complex series. Will contain zero value.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.customer_indicator = ProtoField.new("Customer Indicator", "cboe.c1options.complexauction.pitch.v2.2.41.customerindicator", ftypes.STRING, nil, nil, nil, "N = Non-Customer, C = Customer.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.epoch_time_utc = ProtoField.new("Epoch Time", "cboe.c1options.complexauction.pitch.v2.2.41.epochtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "C1 Options Only. Number of whole seconds since the Epoch (midnight January 1, 1970 UTC).")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.epoch_time = ProtoField.new("Epoch Time", "cboe.c1options.complexauction.pitch.v2.2.41.epochtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "C1 Options Only. Number of whole seconds since the Epoch (midnight January 1, 1970 UTC).")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.execution_id = ProtoField.new("Execution Id", "cboe.c1options.complexauction.pitch.v2.2.41.executionid", ftypes.UINT64, nil, nil, nil, "Day specific identifier assigned to this execution.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.feed_symbol = ProtoField.new("Feed Symbol", "cboe.c1options.complexauction.pitch.v2.2.41.feedsymbol", ftypes.STRING, nil, nil, nil, "Symbol right padded with spaces.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.indicative_price = ProtoField.new("Indicative Price", "cboe.c1options.complexauction.pitch.v2.2.41.indicativeprice", ftypes.DOUBLE, nil, nil, nil, "SNBBO Collared Volume Maximizing Imbalance Minimizing Price computed on combined Auction-Only and Continuous Book (if any).")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.leg_count = ProtoField.new("Leg Count", "cboe.c1options.complexauction.pitch.v2.2.41.legcount", ftypes.UINT8, nil, nil, nil, "The number of legs in the complex instrument. The maximum number of legs is 16.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.leg_ratio = ProtoField.new("Leg Ratio", "cboe.c1options.complexauction.pitch.v2.2.41.legratio", ftypes.INT32, nil, nil, nil, "Leg ratio (positive for buy-side, negative for sell-side). For options this is the number of contracts, for equities this is the number of shares.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.leg_security_type = ProtoField.new("Leg Security Type", "cboe.c1options.complexauction.pitch.v2.2.41.legsecuritytype", ftypes.STRING, nil, nil, nil, "O = Leg is an Option instrument, E = Leg is an Equity instrument.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.leg_symbol = ProtoField.new("Leg Symbol", "cboe.c1options.complexauction.pitch.v2.2.41.legsymbol", ftypes.STRING, nil, nil, nil, "Option or Equity Symbol of leg, right padded with spaces.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.length = ProtoField.new("Length", "cboe.c1options.complexauction.pitch.v2.2.41.length", ftypes.UINT16, nil, nil, nil, "Length of entire block of messages. Includes this header and Message Count messages to follow")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.message_count = ProtoField.new("Message Count", "cboe.c1options.complexauction.pitch.v2.2.41.messagecount", ftypes.UINT8, nil, nil, nil, "Number of messages to follow this header")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.message_length = ProtoField.new("Message Length", "cboe.c1options.complexauction.pitch.v2.2.41.messagelength", ftypes.UINT8, nil, nil, nil, "Current Pitch message length")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.message_type = ProtoField.new("Message Type", "cboe.c1options.complexauction.pitch.v2.2.41.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.midnight_reference_utc = ProtoField.new("Midnight Reference", "cboe.c1options.complexauction.pitch.v2.2.41.midnightreference.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Midnight Eastern Time reference time for subsequent Time messages, expressed as number of whole seconds since the Epoch (Midnight January 1, 1970 UTC).")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.midnight_reference = ProtoField.new("Midnight Reference", "cboe.c1options.complexauction.pitch.v2.2.41.midnightreference", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Midnight Eastern Time reference time for subsequent Time messages, expressed as number of whole seconds since the Epoch (Midnight January 1, 1970 UTC).")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.opening_condition = ProtoField.new("Opening Condition", "cboe.c1options.complexauction.pitch.v2.2.41.openingcondition", ftypes.STRING, nil, nil, nil, "Not used for Complex series. Will contain zero value.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.options_auction_update_auction_type = ProtoField.new("Options Auction Update Auction Type", "cboe.c1options.complexauction.pitch.v2.2.41.optionsauctionupdateauctiontype", ftypes.STRING, nil, nil, nil, "G = GTH Opening (C1 Only), O = RTH Opening (C1 Only), H = Halt Re-Opening.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.osi_symbol = ProtoField.new("Osi Symbol", "cboe.c1options.complexauction.pitch.v2.2.41.osisymbol", ftypes.STRING, nil, nil, nil, "OSI Symbol.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.participant_id = ProtoField.new("Participant Id", "cboe.c1options.complexauction.pitch.v2.2.41.participantid", ftypes.STRING, nil, nil, nil, "Executing Broker (optional) of firm attributed to this quote.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.price = ProtoField.new("Price", "cboe.c1options.complexauction.pitch.v2.2.41.price", ftypes.DOUBLE, nil, nil, nil, "Auction price. The price field will be populated for all Auctions on EDGX Options, and for Complex SAM Auctions on C1. This field will reflect the auction start price for SPX and SPXW Complex AIMs on C1. For all other Complex AIMs on C1, this field will be set to zero. This field will be set to zero for COA on C1, C2, and BZX.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.quantity = ProtoField.new("Quantity", "cboe.c1options.complexauction.pitch.v2.2.41.quantity", ftypes.UINT32, nil, nil, nil, "Instrument quantity.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.reference_price = ProtoField.new("Reference Price", "cboe.c1options.complexauction.pitch.v2.2.41.referenceprice", ftypes.DOUBLE, nil, nil, nil, "Not used for complex series. Will contain zero value.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.sell_contracts = ProtoField.new("Sell Contracts", "cboe.c1options.complexauction.pitch.v2.2.41.sellcontracts", ftypes.UINT32, nil, nil, nil, "Cumulative Sell interest at the Indicative Price.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.sequence = ProtoField.new("Sequence", "cboe.c1options.complexauction.pitch.v2.2.41.sequence", ftypes.UINT32, nil, nil, nil, "Sequence Number of the first message to follow this header")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.side = ProtoField.new("Side", "cboe.c1options.complexauction.pitch.v2.2.41.side", ftypes.STRING, nil, nil, nil, "B = Buy, S = Sell.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.symbol_condition = ProtoField.new("Symbol Condition", "cboe.c1options.complexauction.pitch.v2.2.41.symbolcondition", ftypes.STRING, nil, nil, nil, "N = Normal, C = Closing Only.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.time = ProtoField.new("Time", "cboe.c1options.complexauction.pitch.v2.2.41.time", ftypes.UINT32, nil, nil, nil, "Number of whole seconds elapsed since the start of the current Eastern Time calendar day, derived by converting the current Eastern wall clock time (HH:MM:SS) to seconds. On Daylight Saving Time transition days, Time reflects wall clock seconds and does not adjust for the UTC offset change.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.time_offset = ProtoField.new("Time Offset", "cboe.c1options.complexauction.pitch.v2.2.41.timeoffset", ftypes.UINT32, nil, nil, nil, "Nanosecond offset from last unit timestamp.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.trade_date = ProtoField.new("Trade Date", "cboe.c1options.complexauction.pitch.v2.2.41.tradedate", ftypes.UINT32, nil, nil, nil, "Current Trade Date.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.underlying = ProtoField.new("Underlying", "cboe.c1options.complexauction.pitch.v2.2.41.underlying", ftypes.STRING, nil, nil, nil, "Symbol of underlying equity right padded with spaces. All spaces if not available or not applicable.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.unit = ProtoField.new("Unit", "cboe.c1options.complexauction.pitch.v2.2.41.unit", ftypes.UINT8, nil, nil, nil, "Unit that applies to messages included in this header")

-- Cboe C1Options ComplexAuction Pitch 2.2.41 Framing
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.message = ProtoField.new("Message", "cboe.c1options.complexauction.pitch.v2.2.41.message", ftypes.STRING)
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.message_header = ProtoField.new("Message Header", "cboe.c1options.complexauction.pitch.v2.2.41.messageheader", ftypes.STRING)
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.packet = ProtoField.new("Packet", "cboe.c1options.complexauction.pitch.v2.2.41.packet", ftypes.STRING, nil, nil, nil, "Pitch Udp Packet")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.packet_header = ProtoField.new("Packet Header", "cboe.c1options.complexauction.pitch.v2.2.41.packetheader", ftypes.STRING)

-- Cboe C1Options ComplexAuction 2.2.41 Application Messages
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.auction_cancel_message = ProtoField.new("Auction Cancel Message", "cboe.c1options.complexauction.pitch.v2.2.41.auctioncancelmessage", ftypes.STRING, nil, nil, nil, "Auction Cancel messages are used to disseminate the cancellation of an earlier Auction Notification message as a result of a user cancellation of the original complex auction, a user modification request to change the complex auction price or increase the original complex auction quantity, a fading of the NBBO or to cancel any remaining complex auction quantity from the original Auction Notification following the complex auction termination. A user request to modify the complex auction price or to increase the original complex auction quantity will result in a cancellation of the complex auction followed by a new Auction Notification message. Auction Cancel messages will not be issued for complex auction quantity decrements.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.auction_notification_message = ProtoField.new("Auction Notification Message", "cboe.c1options.complexauction.pitch.v2.2.41.auctionnotificationmessage", ftypes.STRING, nil, nil, nil, "Auction Notification messages are used to disseminate order details of a complex auction. Auctions will be available for a defined period of time known as the exposure period.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.auction_summary_message = ProtoField.new("Auction Summary Message", "cboe.c1options.complexauction.pitch.v2.2.41.auctionsummarymessage", ftypes.STRING, nil, nil, nil, "Auction Summary messages are used to disseminate the results of the Opening and Re-Opening process of a complex instrument. An Opening or Re-Opening Auction Summary message for each complex instrument is sent at the conclusion of the Opening or Re-Opening process and represents the Cboe opening price. Refer to the Cboe Options Complex Book Process specification for more information.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.auction_trade_message = ProtoField.new("Auction Trade Message", "cboe.c1options.complexauction.pitch.v2.2.41.auctiontrademessage", ftypes.STRING, nil, nil, nil, "Auction Trade messages are used to disseminate executions resulting from a complex auction.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.complex_instrument_definition_expanded_message = ProtoField.new("Complex Instrument Definition Expanded Message", "cboe.c1options.complexauction.pitch.v2.2.41.complexinstrumentdefinitionexpandedmessage", ftypes.STRING, nil, nil, nil, "A Complex Instrument Definition Expanded message represents a complex instrument that is available to place orders. This message is unsequenced (sequence = 0) and is sent just prior to every Auction Notification message. Complex Instrument Definition Expanded messages will also be sent in a continuous loop through the day at variable rates as bandwidth allows. The Time offset field should be ignored on Complex Instrument Definition Expanded messages. The Complex Instrument Definition Expanded message will contain two or more repeating groups of leg definitions. There is a limit of 16 leg definitions.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.end_of_session_message = ProtoField.new("End Of Session Message", "cboe.c1options.complexauction.pitch.v2.2.41.endofsessionmessage", ftypes.STRING, nil, nil, nil, "The End of Session message is sent for each unit when the unit shuts down. No more auction messages will be delivered for this unit, but heartbeats from the unit may be received.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.options_auction_update_message = ProtoField.new("Options Auction Update Message", "cboe.c1options.complexauction.pitch.v2.2.41.optionsauctionupdatemessage", ftypes.STRING, nil, nil, nil, "Options Auction Update messages are used to disseminate price and size information during the Opening and Re-Opening (halt) process for complex instruments. The Options Auction Update messages are sent every five seconds during an opening period. Refer to the Cboe Options Complex Book Process specification for more information.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.symbol_mapping_message = ProtoField.new("Symbol Mapping Message", "cboe.c1options.complexauction.pitch.v2.2.41.symbolmappingmessage", ftypes.STRING, nil, nil, nil, "A Symbol Mapping message is used to map the 6 character simple instrument multicast feed symbol field to an OSI symbol and Underlying. These messages are not sequenced (sequence = 0) and are sent continuously through the day at variable rates as bandwidth allows.")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.time_message = ProtoField.new("Time Message", "cboe.c1options.complexauction.pitch.v2.2.41.timemessage", ftypes.STRING, nil, nil, nil, "A Time message is immediately generated and sent when there is a PITCH event for a given clock second. If there is no PITCH event for a given clock second, then no Time message is sent for that second. All subsequent time offset fields for the same unit will use the new Time value as the base until another Time message is received for the same unit. On C1 only, the Time message will also include the Epoch Time field, which is the current time represented as the number of whole seconds since the Epoch (midnight January 1, 1970).")
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.time_reference_message = ProtoField.new("Time Reference Message", "cboe.c1options.complexauction.pitch.v2.2.41.timereferencemessage", ftypes.STRING, nil, nil, nil, "C1 Options Only. The Time Reference message is used to provide a midnight reference point for recipients of the feed. It is sent whenever the system starts up and when the system crosses a midnight boundary. All subsequent Time messages for the same unit will use the last Midnight Reference until another Time Reference message is received for that unit. The Time Reference message includes the Trade Date, so most other sequenced messages will not include that information. Time Reference messages will be included in a spin response.")

-- Cboe C1Options ComplexAuction Pitch 2.2.41 Generated Fields
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.complex_leg_index = ProtoField.new("Complex Leg Index", "cboe.c1options.complexauction.pitch.v2.2.41.complexlegindex", ftypes.UINT16)
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.message_index = ProtoField.new("Message Index", "cboe.c1options.complexauction.pitch.v2.2.41.messageindex", ftypes.UINT16)
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "cboe.c1options.complexauction.pitch.v2.2.41.messagesequencenumber", ftypes.UINT64)
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.auction_end_time = ProtoField.new("Auction End Time", "cboe.c1options.complexauction.pitch.v2.2.41.auctionendtime", ftypes.UINT64)
omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.timestamp = ProtoField.new("Timestamp", "cboe.c1options.complexauction.pitch.v2.2.41.timestamp", ftypes.UINT64)

-----------------------------------------------------------------------
-- Cboe C1Options ComplexAuction Pitch 2.2.41 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "DateTime Local", 2 },
  { 3, "DateTime Utc", 3 },
  { 4, "DateTime America/New York", 4 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
cboe_c1options_complexauction_pitch_v2_2_41.timestamp_format = 3

-- Offset of the source's zone from utc in seconds, as the reader states it
cboe_c1options_complexauction_pitch_v2_2_41.zone_offset = 0


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Cboe C1Options ComplexAuction Pitch 2.2.41 Element Dissection Options
show.application_messages = true
show.repeating_groups = true
show.structs = true
show.headers = true
show.indexes = true
show.sequences = true

-- Register Cboe C1Options ComplexAuction Pitch 2.2.41 Show Options
omi_cboe_c1options_complexauction_pitch_v2_2_41.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_cboe_c1options_complexauction_pitch_v2_2_41.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_cboe_c1options_complexauction_pitch_v2_2_41.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_cboe_c1options_complexauction_pitch_v2_2_41.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_cboe_c1options_complexauction_pitch_v2_2_41.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_cboe_c1options_complexauction_pitch_v2_2_41.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_cboe_c1options_complexauction_pitch_v2_2_41.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)
omi_cboe_c1options_complexauction_pitch_v2_2_41.prefs.zone_offset = Pref.string("America/New York Utc Offset", "", "Offset of America/New York from Utc, as +HH:MM. This protocol names that zone and not its offset: stated here, a time kept on its clock reads as an instant, and an instant reads on its clock")

-- Handle changed preferences
function omi_cboe_c1options_complexauction_pitch_v2_2_41.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_cboe_c1options_complexauction_pitch_v2_2_41.prefs.show_application_messages then
    show.application_messages = omi_cboe_c1options_complexauction_pitch_v2_2_41.prefs.show_application_messages
  end
  if show.headers ~= omi_cboe_c1options_complexauction_pitch_v2_2_41.prefs.show_headers then
    show.headers = omi_cboe_c1options_complexauction_pitch_v2_2_41.prefs.show_headers
  end
  if show.repeating_groups ~= omi_cboe_c1options_complexauction_pitch_v2_2_41.prefs.show_repeating_groups then
    show.repeating_groups = omi_cboe_c1options_complexauction_pitch_v2_2_41.prefs.show_repeating_groups
  end
  if show.structs ~= omi_cboe_c1options_complexauction_pitch_v2_2_41.prefs.show_structs then
    show.structs = omi_cboe_c1options_complexauction_pitch_v2_2_41.prefs.show_structs
  end
  if show.indexes ~= omi_cboe_c1options_complexauction_pitch_v2_2_41.prefs.show_indexes then
    show.indexes = omi_cboe_c1options_complexauction_pitch_v2_2_41.prefs.show_indexes
  end
  if show.sequences ~= omi_cboe_c1options_complexauction_pitch_v2_2_41.prefs.show_sequences then
    show.sequences = omi_cboe_c1options_complexauction_pitch_v2_2_41.prefs.show_sequences
  end
  if cboe_c1options_complexauction_pitch_v2_2_41.timestamp_format ~= omi_cboe_c1options_complexauction_pitch_v2_2_41.prefs.timestamp_format then
    cboe_c1options_complexauction_pitch_v2_2_41.timestamp_format = omi_cboe_c1options_complexauction_pitch_v2_2_41.prefs.timestamp_format
  end
  local sign, hours, minutes = string.match(omi_cboe_c1options_complexauction_pitch_v2_2_41.prefs.zone_offset, "^%s*([+-]?)(%d%d?):?(%d?%d?)%s*$")

  cboe_c1options_complexauction_pitch_v2_2_41.zone_offset = 0

  if hours then
    cboe_c1options_complexauction_pitch_v2_2_41.zone_offset = tonumber(hours) * 3600 + (tonumber(minutes) or 0) * 60
  end

  if sign == "-" then
    cboe_c1options_complexauction_pitch_v2_2_41.zone_offset = -cboe_c1options_complexauction_pitch_v2_2_41.zone_offset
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
cboe_c1options_complexauction_pitch_v2_2_41.conversation = {}
cboe_c1options_complexauction_pitch_v2_2_41.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
cboe_c1options_complexauction_pitch_v2_2_41.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
cboe_c1options_complexauction_pitch_v2_2_41.conversation.data = function(packet)
  local key = cboe_c1options_complexauction_pitch_v2_2_41.conversation.key(packet)
  local data = cboe_c1options_complexauction_pitch_v2_2_41.conversation.flows[key]
  if data == nil then
    data = { midnight_reference = { last = nil, frames = {} }, time = { last = nil, frames = {} } }
    cboe_c1options_complexauction_pitch_v2_2_41.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
cboe_c1options_complexauction_pitch_v2_2_41.conversation.current = nil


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
-- Cboe C1Options ComplexAuction Pitch 2.2.41 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Auction End Offset: Nanosecond offset from last timestamp.

cboe_c1options_complexauction_pitch_v2_2_41.auction_end_offset = {}

-- Size: Auction End Offset
cboe_c1options_complexauction_pitch_v2_2_41.auction_end_offset.size = 4

-- Parse: Auction End Offset
cboe_c1options_complexauction_pitch_v2_2_41.auction_end_offset.parse = TvbRange.le_uint

-- Display: Auction End Offset
cboe_c1options_complexauction_pitch_v2_2_41.auction_end_offset.display = function(value)
  return "Auction End Offset: "..value
end

-- Dissect: Auction End Offset
cboe_c1options_complexauction_pitch_v2_2_41.auction_end_offset.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.auction_end_offset.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexauction_pitch_v2_2_41.auction_end_offset.parse(range)
  local display = cboe_c1options_complexauction_pitch_v2_2_41.auction_end_offset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.auction_end_offset, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Id: Day specific identifier assigned to this auction.

cboe_c1options_complexauction_pitch_v2_2_41.auction_id = {}

-- Size: Auction Id
cboe_c1options_complexauction_pitch_v2_2_41.auction_id.size = 8

-- Parse: Auction Id
cboe_c1options_complexauction_pitch_v2_2_41.auction_id.parse = TvbRange.le_uint64

-- Display: Auction Id
cboe_c1options_complexauction_pitch_v2_2_41.auction_id.display = function(value)
  return "Auction Id: "..value
end

-- Dissect: Auction Id
cboe_c1options_complexauction_pitch_v2_2_41.auction_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.auction_id.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexauction_pitch_v2_2_41.auction_id.parse(range)
  local display = cboe_c1options_complexauction_pitch_v2_2_41.auction_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.auction_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Notification Auction Type: C = Complex Order Auction (COA) (or Stop Complex Order Auction
-- (SCOA) effective TBD), S = Complex Solicitation Auction Mechanism, B = Complex AIM, O = COA All
-- or None.

cboe_c1options_complexauction_pitch_v2_2_41.auction_notification_auction_type = {}

-- Size: Auction Notification Auction Type
cboe_c1options_complexauction_pitch_v2_2_41.auction_notification_auction_type.size = 1

-- Parse: Auction Notification Auction Type
cboe_c1options_complexauction_pitch_v2_2_41.auction_notification_auction_type.parse = TvbRange.string

-- Display: Auction Notification Auction Type
cboe_c1options_complexauction_pitch_v2_2_41.auction_notification_auction_type.labels = {
  ["C"] = "Auction Notification Auction Type: Complex Order Auction Coa Or Stop Complex Order Auction Scoa Effective Tbd (C)",
  ["S"] = "Auction Notification Auction Type: Complex Solicitation Auction Mechanism (S)",
  ["B"] = "Auction Notification Auction Type: Complex Aim (B)",
  ["O"] = "Auction Notification Auction Type: Coa All Or None (O)",
}

cboe_c1options_complexauction_pitch_v2_2_41.auction_notification_auction_type.display = function(value)
  return cboe_c1options_complexauction_pitch_v2_2_41.auction_notification_auction_type.labels[value] or "Auction Notification Auction Type: Unknown("..value..")"
end

-- Dissect: Auction Notification Auction Type
cboe_c1options_complexauction_pitch_v2_2_41.auction_notification_auction_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.auction_notification_auction_type.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexauction_pitch_v2_2_41.auction_notification_auction_type.parse(range)
  local display = cboe_c1options_complexauction_pitch_v2_2_41.auction_notification_auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.auction_notification_auction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Only Price: Not used for complex series. Will contain zero value.

cboe_c1options_complexauction_pitch_v2_2_41.auction_only_price = {}

-- Size: Auction Only Price
cboe_c1options_complexauction_pitch_v2_2_41.auction_only_price.size = 8

-- Parse: Auction Only Price
cboe_c1options_complexauction_pitch_v2_2_41.auction_only_price.parse = TvbRange.le_int64

-- Display: Auction Only Price
cboe_c1options_complexauction_pitch_v2_2_41.auction_only_price.display = function(value)
  return "Auction Only Price: "..value
end

-- Translate: Auction Only Price
cboe_c1options_complexauction_pitch_v2_2_41.auction_only_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Auction Only Price
cboe_c1options_complexauction_pitch_v2_2_41.auction_only_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.auction_only_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_complexauction_pitch_v2_2_41.auction_only_price.parse(range)
  local value = cboe_c1options_complexauction_pitch_v2_2_41.auction_only_price.translate(raw)
  local display = cboe_c1options_complexauction_pitch_v2_2_41.auction_only_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.auction_only_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Summary Auction Type: G = GTH Opening (C1 Only), O = RTH Opening (C1 Only), H = Halt
-- Re-Opening.

cboe_c1options_complexauction_pitch_v2_2_41.auction_summary_auction_type = {}

-- Size: Auction Summary Auction Type
cboe_c1options_complexauction_pitch_v2_2_41.auction_summary_auction_type.size = 1

-- Parse: Auction Summary Auction Type
cboe_c1options_complexauction_pitch_v2_2_41.auction_summary_auction_type.parse = TvbRange.string

-- Display: Auction Summary Auction Type
cboe_c1options_complexauction_pitch_v2_2_41.auction_summary_auction_type.labels = {
  ["G"] = "Auction Summary Auction Type: Gth Opening (G)",
  ["O"] = "Auction Summary Auction Type: Rth Opening (O)",
  ["H"] = "Auction Summary Auction Type: Halt Re Opening (H)",
}

cboe_c1options_complexauction_pitch_v2_2_41.auction_summary_auction_type.display = function(value)
  return cboe_c1options_complexauction_pitch_v2_2_41.auction_summary_auction_type.labels[value] or "Auction Summary Auction Type: Unknown("..value..")"
end

-- Dissect: Auction Summary Auction Type
cboe_c1options_complexauction_pitch_v2_2_41.auction_summary_auction_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.auction_summary_auction_type.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexauction_pitch_v2_2_41.auction_summary_auction_type.parse(range)
  local display = cboe_c1options_complexauction_pitch_v2_2_41.auction_summary_auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.auction_summary_auction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Contracts: Cumulative Buy interest at the Indicative Price.

cboe_c1options_complexauction_pitch_v2_2_41.buy_contracts = {}

-- Size: Buy Contracts
cboe_c1options_complexauction_pitch_v2_2_41.buy_contracts.size = 4

-- Parse: Buy Contracts
cboe_c1options_complexauction_pitch_v2_2_41.buy_contracts.parse = TvbRange.le_uint

-- Display: Buy Contracts
cboe_c1options_complexauction_pitch_v2_2_41.buy_contracts.display = function(value)
  return "Buy Contracts: "..value
end

-- Dissect: Buy Contracts
cboe_c1options_complexauction_pitch_v2_2_41.buy_contracts.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.buy_contracts.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexauction_pitch_v2_2_41.buy_contracts.parse(range)
  local display = cboe_c1options_complexauction_pitch_v2_2_41.buy_contracts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.buy_contracts, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Id: Optional user specified value attributed to this quote.

cboe_c1options_complexauction_pitch_v2_2_41.client_id = {}

-- Size: Client Id
cboe_c1options_complexauction_pitch_v2_2_41.client_id.size = 4

-- Display: Client Id
cboe_c1options_complexauction_pitch_v2_2_41.client_id.display = function(value)
  return "Client Id: "..value
end

-- Dissect: Client Id
cboe_c1options_complexauction_pitch_v2_2_41.client_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.client_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_complexauction_pitch_v2_2_41.client_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.client_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Complex Instrument Id Long: Complex Instrument right padded with spaces.

cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_id_long = {}

-- Size: Complex Instrument Id Long
cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_id_long.size = 8

-- Display: Complex Instrument Id Long
cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_id_long.display = function(value)
  return "Complex Instrument Id Long: "..value
end

-- Dissect: Complex Instrument Id Long
cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_id_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_id_long.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_id_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.complex_instrument_id_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Complex Instrument Id Short: Complex Instrument Id right padded with spaces.

cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_id_short = {}

-- Size: Complex Instrument Id Short
cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_id_short.size = 6

-- Display: Complex Instrument Id Short
cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_id_short.display = function(value)
  return "Complex Instrument Id Short: "..value
end

-- Dissect: Complex Instrument Id Short
cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_id_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_id_short.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_id_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.complex_instrument_id_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Complex Instrument Type: 4 character field; each field describes a characteristic. Character 1:
-- Complex Option Type. O = All legs are options, E = One leg is an equity leg. Characters 2-4:
-- Reserved.

cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_type = {}

-- Size: Complex Instrument Type
cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_type.size = 4

-- Display: Complex Instrument Type
cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_type.display = function(value)
  return "Complex Instrument Type: "..value
end

-- Dissect: Complex Instrument Type
cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.complex_instrument_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Complex Instrument Underlying: Complex Instrument Underlying right padded with spaces.

cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_underlying = {}

-- Size: Complex Instrument Underlying
cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_underlying.size = 8

-- Display: Complex Instrument Underlying
cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_underlying.display = function(value)
  return "Complex Instrument Underlying: "..value
end

-- Dissect: Complex Instrument Underlying
cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_underlying.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_underlying.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_underlying.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.complex_instrument_underlying, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Composite Market Bid Price: Not used for Complex series. Will contain zero value.

cboe_c1options_complexauction_pitch_v2_2_41.composite_market_bid_price = {}

-- Size: Composite Market Bid Price
cboe_c1options_complexauction_pitch_v2_2_41.composite_market_bid_price.size = 8

-- Parse: Composite Market Bid Price
cboe_c1options_complexauction_pitch_v2_2_41.composite_market_bid_price.parse = TvbRange.le_int64

-- Display: Composite Market Bid Price
cboe_c1options_complexauction_pitch_v2_2_41.composite_market_bid_price.display = function(value)
  return "Composite Market Bid Price: "..value
end

-- Translate: Composite Market Bid Price
cboe_c1options_complexauction_pitch_v2_2_41.composite_market_bid_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Composite Market Bid Price
cboe_c1options_complexauction_pitch_v2_2_41.composite_market_bid_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.composite_market_bid_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_complexauction_pitch_v2_2_41.composite_market_bid_price.parse(range)
  local value = cboe_c1options_complexauction_pitch_v2_2_41.composite_market_bid_price.translate(raw)
  local display = cboe_c1options_complexauction_pitch_v2_2_41.composite_market_bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.composite_market_bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Composite Market Offer Price: Not used for complex series. Will contain zero value.

cboe_c1options_complexauction_pitch_v2_2_41.composite_market_offer_price = {}

-- Size: Composite Market Offer Price
cboe_c1options_complexauction_pitch_v2_2_41.composite_market_offer_price.size = 8

-- Parse: Composite Market Offer Price
cboe_c1options_complexauction_pitch_v2_2_41.composite_market_offer_price.parse = TvbRange.le_int64

-- Display: Composite Market Offer Price
cboe_c1options_complexauction_pitch_v2_2_41.composite_market_offer_price.display = function(value)
  return "Composite Market Offer Price: "..value
end

-- Translate: Composite Market Offer Price
cboe_c1options_complexauction_pitch_v2_2_41.composite_market_offer_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Composite Market Offer Price
cboe_c1options_complexauction_pitch_v2_2_41.composite_market_offer_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.composite_market_offer_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_complexauction_pitch_v2_2_41.composite_market_offer_price.parse(range)
  local value = cboe_c1options_complexauction_pitch_v2_2_41.composite_market_offer_price.translate(raw)
  local display = cboe_c1options_complexauction_pitch_v2_2_41.composite_market_offer_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.composite_market_offer_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Customer Indicator: N = Non-Customer, C = Customer.

cboe_c1options_complexauction_pitch_v2_2_41.customer_indicator = {}

-- Size: Customer Indicator
cboe_c1options_complexauction_pitch_v2_2_41.customer_indicator.size = 1

-- Parse: Customer Indicator
cboe_c1options_complexauction_pitch_v2_2_41.customer_indicator.parse = TvbRange.string

-- Display: Customer Indicator
cboe_c1options_complexauction_pitch_v2_2_41.customer_indicator.labels = {
  ["N"] = "Customer Indicator: Non Customer (N)",
  ["C"] = "Customer Indicator: Customer (C)",
}

cboe_c1options_complexauction_pitch_v2_2_41.customer_indicator.display = function(value)
  return cboe_c1options_complexauction_pitch_v2_2_41.customer_indicator.labels[value] or "Customer Indicator: Unknown("..value..")"
end

-- Dissect: Customer Indicator
cboe_c1options_complexauction_pitch_v2_2_41.customer_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.customer_indicator.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexauction_pitch_v2_2_41.customer_indicator.parse(range)
  local display = cboe_c1options_complexauction_pitch_v2_2_41.customer_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.customer_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Epoch Time: C1 Options Only. Number of whole seconds since the Epoch (midnight January 1, 1970
-- UTC).

cboe_c1options_complexauction_pitch_v2_2_41.epoch_time = {}

-- Size: Epoch Time
cboe_c1options_complexauction_pitch_v2_2_41.epoch_time.size = 4

-- Parse: Epoch Time
cboe_c1options_complexauction_pitch_v2_2_41.epoch_time.parse = TvbRange.le_uint

-- Dissect: Epoch Time
cboe_c1options_complexauction_pitch_v2_2_41.epoch_time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.epoch_time.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexauction_pitch_v2_2_41.epoch_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.epoch_time
  if cboe_c1options_complexauction_pitch_v2_2_41.timestamp_format == 3 then field = omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.epoch_time_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Execution Id: Day specific identifier assigned to this execution.

cboe_c1options_complexauction_pitch_v2_2_41.execution_id = {}

-- Size: Execution Id
cboe_c1options_complexauction_pitch_v2_2_41.execution_id.size = 8

-- Parse: Execution Id
cboe_c1options_complexauction_pitch_v2_2_41.execution_id.parse = TvbRange.le_uint64

-- Display: Execution Id
cboe_c1options_complexauction_pitch_v2_2_41.execution_id.display = function(value)
  return "Execution Id: "..value
end

-- Dissect: Execution Id
cboe_c1options_complexauction_pitch_v2_2_41.execution_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.execution_id.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexauction_pitch_v2_2_41.execution_id.parse(range)
  local display = cboe_c1options_complexauction_pitch_v2_2_41.execution_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.execution_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Feed Symbol: Symbol right padded with spaces.

cboe_c1options_complexauction_pitch_v2_2_41.feed_symbol = {}

-- Size: Feed Symbol
cboe_c1options_complexauction_pitch_v2_2_41.feed_symbol.size = 6

-- Display: Feed Symbol
cboe_c1options_complexauction_pitch_v2_2_41.feed_symbol.display = function(value)
  return "Feed Symbol: "..value
end

-- Dissect: Feed Symbol
cboe_c1options_complexauction_pitch_v2_2_41.feed_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.feed_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_complexauction_pitch_v2_2_41.feed_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.feed_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Indicative Price: SNBBO Collared Volume Maximizing Imbalance Minimizing Price computed on
-- combined Auction-Only and Continuous Book (if any).

cboe_c1options_complexauction_pitch_v2_2_41.indicative_price = {}

-- Size: Indicative Price
cboe_c1options_complexauction_pitch_v2_2_41.indicative_price.size = 8

-- Parse: Indicative Price
cboe_c1options_complexauction_pitch_v2_2_41.indicative_price.parse = TvbRange.le_int64

-- Display: Indicative Price
cboe_c1options_complexauction_pitch_v2_2_41.indicative_price.display = function(value)
  return "Indicative Price: "..value
end

-- Translate: Indicative Price
cboe_c1options_complexauction_pitch_v2_2_41.indicative_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Indicative Price
cboe_c1options_complexauction_pitch_v2_2_41.indicative_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.indicative_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_complexauction_pitch_v2_2_41.indicative_price.parse(range)
  local value = cboe_c1options_complexauction_pitch_v2_2_41.indicative_price.translate(raw)
  local display = cboe_c1options_complexauction_pitch_v2_2_41.indicative_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.indicative_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Count: The number of legs in the complex instrument. The maximum number of legs is 16.

cboe_c1options_complexauction_pitch_v2_2_41.leg_count = {}

-- Size: Leg Count
cboe_c1options_complexauction_pitch_v2_2_41.leg_count.size = 1

-- Parse: Leg Count
cboe_c1options_complexauction_pitch_v2_2_41.leg_count.parse = TvbRange.uint

-- Display: Leg Count
cboe_c1options_complexauction_pitch_v2_2_41.leg_count.display = function(value)
  return "Leg Count: "..value
end

-- Dissect: Leg Count
cboe_c1options_complexauction_pitch_v2_2_41.leg_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.leg_count.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexauction_pitch_v2_2_41.leg_count.parse(range)
  local display = cboe_c1options_complexauction_pitch_v2_2_41.leg_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.leg_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Ratio: Leg ratio (positive for buy-side, negative for sell-side). For options this is the
-- number of contracts, for equities this is the number of shares.

cboe_c1options_complexauction_pitch_v2_2_41.leg_ratio = {}

-- Size: Leg Ratio
cboe_c1options_complexauction_pitch_v2_2_41.leg_ratio.size = 4

-- Parse: Leg Ratio
cboe_c1options_complexauction_pitch_v2_2_41.leg_ratio.parse = TvbRange.le_int

-- Display: Leg Ratio
cboe_c1options_complexauction_pitch_v2_2_41.leg_ratio.display = function(value)
  return "Leg Ratio: "..value
end

-- Dissect: Leg Ratio
cboe_c1options_complexauction_pitch_v2_2_41.leg_ratio.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.leg_ratio.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexauction_pitch_v2_2_41.leg_ratio.parse(range)
  local display = cboe_c1options_complexauction_pitch_v2_2_41.leg_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.leg_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Security Type: O = Leg is an Option instrument, E = Leg is an Equity instrument.

cboe_c1options_complexauction_pitch_v2_2_41.leg_security_type = {}

-- Size: Leg Security Type
cboe_c1options_complexauction_pitch_v2_2_41.leg_security_type.size = 1

-- Parse: Leg Security Type
cboe_c1options_complexauction_pitch_v2_2_41.leg_security_type.parse = TvbRange.string

-- Display: Leg Security Type
cboe_c1options_complexauction_pitch_v2_2_41.leg_security_type.labels = {
  ["O"] = "Leg Security Type: Leg Is An Option Instrument (O)",
  ["E"] = "Leg Security Type: Leg Is An Equity Instrument (E)",
}

cboe_c1options_complexauction_pitch_v2_2_41.leg_security_type.display = function(value)
  return cboe_c1options_complexauction_pitch_v2_2_41.leg_security_type.labels[value] or "Leg Security Type: Unknown("..value..")"
end

-- Dissect: Leg Security Type
cboe_c1options_complexauction_pitch_v2_2_41.leg_security_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.leg_security_type.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexauction_pitch_v2_2_41.leg_security_type.parse(range)
  local display = cboe_c1options_complexauction_pitch_v2_2_41.leg_security_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.leg_security_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Symbol: Option or Equity Symbol of leg, right padded with spaces.

cboe_c1options_complexauction_pitch_v2_2_41.leg_symbol = {}

-- Size: Leg Symbol
cboe_c1options_complexauction_pitch_v2_2_41.leg_symbol.size = 8

-- Display: Leg Symbol
cboe_c1options_complexauction_pitch_v2_2_41.leg_symbol.display = function(value)
  return "Leg Symbol: "..value
end

-- Dissect: Leg Symbol
cboe_c1options_complexauction_pitch_v2_2_41.leg_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.leg_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_complexauction_pitch_v2_2_41.leg_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.leg_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Length: Length of entire block of messages. Includes this header and Message Count messages to
-- follow

cboe_c1options_complexauction_pitch_v2_2_41.length = {}

-- Size: Length
cboe_c1options_complexauction_pitch_v2_2_41.length.size = 2

-- Parse: Length
cboe_c1options_complexauction_pitch_v2_2_41.length.parse = TvbRange.le_uint

-- Display: Length
cboe_c1options_complexauction_pitch_v2_2_41.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
cboe_c1options_complexauction_pitch_v2_2_41.length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.length.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexauction_pitch_v2_2_41.length.parse(range)
  local display = cboe_c1options_complexauction_pitch_v2_2_41.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

cboe_c1options_complexauction_pitch_v2_2_41.message_count = {}

-- Size: Message Count
cboe_c1options_complexauction_pitch_v2_2_41.message_count.size = 1

-- Parse: Message Count
cboe_c1options_complexauction_pitch_v2_2_41.message_count.parse = TvbRange.uint

-- Display: Message Count
cboe_c1options_complexauction_pitch_v2_2_41.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
cboe_c1options_complexauction_pitch_v2_2_41.message_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.message_count.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexauction_pitch_v2_2_41.message_count.parse(range)
  local display = cboe_c1options_complexauction_pitch_v2_2_41.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Current Pitch message length

cboe_c1options_complexauction_pitch_v2_2_41.message_length = {}

-- Size: Message Length
cboe_c1options_complexauction_pitch_v2_2_41.message_length.size = 1

-- Parse: Message Length
cboe_c1options_complexauction_pitch_v2_2_41.message_length.parse = TvbRange.uint

-- Display: Message Length
cboe_c1options_complexauction_pitch_v2_2_41.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
cboe_c1options_complexauction_pitch_v2_2_41.message_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.message_length.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexauction_pitch_v2_2_41.message_length.parse(range)
  local display = cboe_c1options_complexauction_pitch_v2_2_41.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

cboe_c1options_complexauction_pitch_v2_2_41.message_type = {}

-- Size: Message Type
cboe_c1options_complexauction_pitch_v2_2_41.message_type.size = 1

-- Parse: Message Type
cboe_c1options_complexauction_pitch_v2_2_41.message_type.parse = TvbRange.uint

-- Display: Message Type
cboe_c1options_complexauction_pitch_v2_2_41.message_type.display = function(value)
  if value == 0xB1 then
    return "Message Type: Time Reference Message (0xB1)"
  end
  if value == 0x20 then
    return "Message Type: Time Message (0x20)"
  end
  if value == 0x9A then
    return "Message Type: Complex Instrument Definition Expanded Message (0x9A)"
  end
  if value == 0x2E then
    return "Message Type: Symbol Mapping Message (0x2E)"
  end
  if value == 0xAD then
    return "Message Type: Auction Notification Message (0xAD)"
  end
  if value == 0xAE then
    return "Message Type: Auction Cancel Message (0xAE)"
  end
  if value == 0xAF then
    return "Message Type: Auction Trade Message (0xAF)"
  end
  if value == 0xD1 then
    return "Message Type: Options Auction Update Message (0xD1)"
  end
  if value == 0x96 then
    return "Message Type: Auction Summary Message (0x96)"
  end
  if value == 0x2D then
    return "Message Type: End Of Session Message (0x2D)"
  end

  return "Message Type: Unknown("..string.format("0x%02X", value)..")"
end

-- Dissect: Message Type
cboe_c1options_complexauction_pitch_v2_2_41.message_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.message_type.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexauction_pitch_v2_2_41.message_type.parse(range)
  local display = cboe_c1options_complexauction_pitch_v2_2_41.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Midnight Reference: Midnight Eastern Time reference time for subsequent Time messages, expressed
-- as number of whole seconds since the Epoch (Midnight January 1, 1970 UTC).

cboe_c1options_complexauction_pitch_v2_2_41.midnight_reference = {}

-- Size: Midnight Reference
cboe_c1options_complexauction_pitch_v2_2_41.midnight_reference.size = 4

-- Parse: Midnight Reference
cboe_c1options_complexauction_pitch_v2_2_41.midnight_reference.parse = TvbRange.le_uint

-- Store: Midnight Reference
cboe_c1options_complexauction_pitch_v2_2_41.midnight_reference.current = nil

-- Generated: Midnight Reference
cboe_c1options_complexauction_pitch_v2_2_41.midnight_reference.generated = function(value, range, packet, parent)
  -- The preference picks the field declared in its time base
  local field = omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.midnight_reference
  if cboe_c1options_complexauction_pitch_v2_2_41.timestamp_format == 3 then field = omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.midnight_reference_utc end
  local midnight_reference = tree.add(parent, field, range, NSTime.new(value, 0))
  tree.set_generated(midnight_reference)
end

-- Dissect: Midnight Reference
cboe_c1options_complexauction_pitch_v2_2_41.midnight_reference.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.midnight_reference.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexauction_pitch_v2_2_41.midnight_reference.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.midnight_reference
  if cboe_c1options_complexauction_pitch_v2_2_41.timestamp_format == 3 then field = omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.midnight_reference_utc end

  local seconds = value

  -- Read on America/New York's clock: the instant moved by the offset the reader states for it
  if cboe_c1options_complexauction_pitch_v2_2_41.timestamp_format == 4 and cboe_c1options_complexauction_pitch_v2_2_41.zone_offset ~= 0 then
    local clock = seconds + cboe_c1options_complexauction_pitch_v2_2_41.zone_offset
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Midnight Reference: "..os.date("!%Y-%m-%d %H:%M:%S", clock).." America/New York")
    return offset + length, value
  end

  tree.add(parent, field, range, NSTime.new(seconds, 0))

  return offset + length, value
end

-- ***********************************************************************
-- Opening Condition: Not used for Complex series. Will contain zero value.

cboe_c1options_complexauction_pitch_v2_2_41.opening_condition = {}

-- Size: Opening Condition
cboe_c1options_complexauction_pitch_v2_2_41.opening_condition.size = 1

-- Parse: Opening Condition
cboe_c1options_complexauction_pitch_v2_2_41.opening_condition.parse = TvbRange.string

-- Display: Opening Condition
cboe_c1options_complexauction_pitch_v2_2_41.opening_condition.display = function(value)
  return "Opening Condition: "..value
end

-- Dissect: Opening Condition
cboe_c1options_complexauction_pitch_v2_2_41.opening_condition.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.opening_condition.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexauction_pitch_v2_2_41.opening_condition.parse(range)
  local display = cboe_c1options_complexauction_pitch_v2_2_41.opening_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.opening_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Options Auction Update Auction Type: G = GTH Opening (C1 Only), O = RTH Opening (C1 Only), H =
-- Halt Re-Opening.

cboe_c1options_complexauction_pitch_v2_2_41.options_auction_update_auction_type = {}

-- Size: Options Auction Update Auction Type
cboe_c1options_complexauction_pitch_v2_2_41.options_auction_update_auction_type.size = 1

-- Parse: Options Auction Update Auction Type
cboe_c1options_complexauction_pitch_v2_2_41.options_auction_update_auction_type.parse = TvbRange.string

-- Display: Options Auction Update Auction Type
cboe_c1options_complexauction_pitch_v2_2_41.options_auction_update_auction_type.labels = {
  ["G"] = "Options Auction Update Auction Type: Gth Opening (G)",
  ["O"] = "Options Auction Update Auction Type: Rth Opening (O)",
  ["H"] = "Options Auction Update Auction Type: Halt Re Opening (H)",
}

cboe_c1options_complexauction_pitch_v2_2_41.options_auction_update_auction_type.display = function(value)
  return cboe_c1options_complexauction_pitch_v2_2_41.options_auction_update_auction_type.labels[value] or "Options Auction Update Auction Type: Unknown("..value..")"
end

-- Dissect: Options Auction Update Auction Type
cboe_c1options_complexauction_pitch_v2_2_41.options_auction_update_auction_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.options_auction_update_auction_type.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexauction_pitch_v2_2_41.options_auction_update_auction_type.parse(range)
  local display = cboe_c1options_complexauction_pitch_v2_2_41.options_auction_update_auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.options_auction_update_auction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Osi Symbol: OSI Symbol.

cboe_c1options_complexauction_pitch_v2_2_41.osi_symbol = {}

-- Size: Osi Symbol
cboe_c1options_complexauction_pitch_v2_2_41.osi_symbol.size = 21

-- Display: Osi Symbol
cboe_c1options_complexauction_pitch_v2_2_41.osi_symbol.display = function(value)
  return "Osi Symbol: "..value
end

-- Dissect: Osi Symbol
cboe_c1options_complexauction_pitch_v2_2_41.osi_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.osi_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_complexauction_pitch_v2_2_41.osi_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.osi_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Id: Executing Broker (optional) of firm attributed to this quote.

cboe_c1options_complexauction_pitch_v2_2_41.participant_id = {}

-- Size: Participant Id
cboe_c1options_complexauction_pitch_v2_2_41.participant_id.size = 4

-- Display: Participant Id
cboe_c1options_complexauction_pitch_v2_2_41.participant_id.display = function(value)
  return "Participant Id: "..value
end

-- Dissect: Participant Id
cboe_c1options_complexauction_pitch_v2_2_41.participant_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.participant_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_complexauction_pitch_v2_2_41.participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Auction price. The price field will be populated for all Auctions on EDGX Options, and for
-- Complex SAM Auctions on C1. This field will reflect the auction start price for SPX and SPXW
-- Complex AIMs on C1. For all other Complex AIMs on C1, this field will be set to zero. This field
-- will be set to zero for COA on C1, C2, and BZX.

cboe_c1options_complexauction_pitch_v2_2_41.price = {}

-- Size: Price
cboe_c1options_complexauction_pitch_v2_2_41.price.size = 8

-- Parse: Price
cboe_c1options_complexauction_pitch_v2_2_41.price.parse = TvbRange.le_int64

-- Display: Price
cboe_c1options_complexauction_pitch_v2_2_41.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
cboe_c1options_complexauction_pitch_v2_2_41.price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Price
cboe_c1options_complexauction_pitch_v2_2_41.price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_complexauction_pitch_v2_2_41.price.parse(range)
  local value = cboe_c1options_complexauction_pitch_v2_2_41.price.translate(raw)
  local display = cboe_c1options_complexauction_pitch_v2_2_41.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity: Instrument quantity.

cboe_c1options_complexauction_pitch_v2_2_41.quantity = {}

-- Size: Quantity
cboe_c1options_complexauction_pitch_v2_2_41.quantity.size = 4

-- Parse: Quantity
cboe_c1options_complexauction_pitch_v2_2_41.quantity.parse = TvbRange.le_uint

-- Display: Quantity
cboe_c1options_complexauction_pitch_v2_2_41.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
cboe_c1options_complexauction_pitch_v2_2_41.quantity.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.quantity.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexauction_pitch_v2_2_41.quantity.parse(range)
  local display = cboe_c1options_complexauction_pitch_v2_2_41.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Price: Not used for complex series. Will contain zero value.

cboe_c1options_complexauction_pitch_v2_2_41.reference_price = {}

-- Size: Reference Price
cboe_c1options_complexauction_pitch_v2_2_41.reference_price.size = 8

-- Parse: Reference Price
cboe_c1options_complexauction_pitch_v2_2_41.reference_price.parse = TvbRange.le_uint64

-- Display: Reference Price
cboe_c1options_complexauction_pitch_v2_2_41.reference_price.display = function(value)
  return "Reference Price: "..value
end

-- Translate: Reference Price
cboe_c1options_complexauction_pitch_v2_2_41.reference_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Reference Price
cboe_c1options_complexauction_pitch_v2_2_41.reference_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.reference_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_complexauction_pitch_v2_2_41.reference_price.parse(range)
  local value = cboe_c1options_complexauction_pitch_v2_2_41.reference_price.translate(raw)
  local display = cboe_c1options_complexauction_pitch_v2_2_41.reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sell Contracts: Cumulative Sell interest at the Indicative Price.

cboe_c1options_complexauction_pitch_v2_2_41.sell_contracts = {}

-- Size: Sell Contracts
cboe_c1options_complexauction_pitch_v2_2_41.sell_contracts.size = 4

-- Parse: Sell Contracts
cboe_c1options_complexauction_pitch_v2_2_41.sell_contracts.parse = TvbRange.le_uint

-- Display: Sell Contracts
cboe_c1options_complexauction_pitch_v2_2_41.sell_contracts.display = function(value)
  return "Sell Contracts: "..value
end

-- Dissect: Sell Contracts
cboe_c1options_complexauction_pitch_v2_2_41.sell_contracts.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.sell_contracts.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexauction_pitch_v2_2_41.sell_contracts.parse(range)
  local display = cboe_c1options_complexauction_pitch_v2_2_41.sell_contracts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.sell_contracts, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence: Sequence Number of the first message to follow this header

cboe_c1options_complexauction_pitch_v2_2_41.sequence = {}

-- Size: Sequence
cboe_c1options_complexauction_pitch_v2_2_41.sequence.size = 4

-- Parse: Sequence
cboe_c1options_complexauction_pitch_v2_2_41.sequence.parse = TvbRange.le_uint

-- Display: Sequence
cboe_c1options_complexauction_pitch_v2_2_41.sequence.display = function(value)
  return "Sequence: "..value
end

-- Dissect: Sequence
cboe_c1options_complexauction_pitch_v2_2_41.sequence.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.sequence.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexauction_pitch_v2_2_41.sequence.parse(range)
  local display = cboe_c1options_complexauction_pitch_v2_2_41.sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: B = Buy, S = Sell.

cboe_c1options_complexauction_pitch_v2_2_41.side = {}

-- Size: Side
cboe_c1options_complexauction_pitch_v2_2_41.side.size = 1

-- Parse: Side
cboe_c1options_complexauction_pitch_v2_2_41.side.parse = TvbRange.string

-- Display: Side
cboe_c1options_complexauction_pitch_v2_2_41.side.labels = {
  ["B"] = "Side: Buy (B)",
  ["S"] = "Side: Sell (S)",
}

cboe_c1options_complexauction_pitch_v2_2_41.side.display = function(value)
  return cboe_c1options_complexauction_pitch_v2_2_41.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
cboe_c1options_complexauction_pitch_v2_2_41.side.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.side.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexauction_pitch_v2_2_41.side.parse(range)
  local display = cboe_c1options_complexauction_pitch_v2_2_41.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Condition: N = Normal, C = Closing Only.

cboe_c1options_complexauction_pitch_v2_2_41.symbol_condition = {}

-- Size: Symbol Condition
cboe_c1options_complexauction_pitch_v2_2_41.symbol_condition.size = 1

-- Parse: Symbol Condition
cboe_c1options_complexauction_pitch_v2_2_41.symbol_condition.parse = TvbRange.string

-- Display: Symbol Condition
cboe_c1options_complexauction_pitch_v2_2_41.symbol_condition.labels = {
  ["N"] = "Symbol Condition: Normal (N)",
  ["C"] = "Symbol Condition: Closing Only (C)",
}

cboe_c1options_complexauction_pitch_v2_2_41.symbol_condition.display = function(value)
  return cboe_c1options_complexauction_pitch_v2_2_41.symbol_condition.labels[value] or "Symbol Condition: Unknown("..value..")"
end

-- Dissect: Symbol Condition
cboe_c1options_complexauction_pitch_v2_2_41.symbol_condition.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.symbol_condition.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexauction_pitch_v2_2_41.symbol_condition.parse(range)
  local display = cboe_c1options_complexauction_pitch_v2_2_41.symbol_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.symbol_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time: Number of whole seconds elapsed since the start of the current Eastern Time calendar day,
-- derived by converting the current Eastern wall clock time (HH:MM:SS) to seconds. On Daylight
-- Saving Time transition days, Time reflects wall clock seconds and does not adjust for the UTC
-- offset change.

cboe_c1options_complexauction_pitch_v2_2_41.time = {}

-- Size: Time
cboe_c1options_complexauction_pitch_v2_2_41.time.size = 4

-- Parse: Time
cboe_c1options_complexauction_pitch_v2_2_41.time.parse = TvbRange.le_uint

-- Store: Time
cboe_c1options_complexauction_pitch_v2_2_41.time.current = nil

-- Generated: Time
cboe_c1options_complexauction_pitch_v2_2_41.time.generated = function(value, range, packet, parent)
  local display = cboe_c1options_complexauction_pitch_v2_2_41.time.display(value)
  local time = tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.time, range, value, display)
  tree.set_generated(time)
end

-- Display: Time
cboe_c1options_complexauction_pitch_v2_2_41.time.display = function(value)
  return "Time: "..value
end

-- Dissect: Time
cboe_c1options_complexauction_pitch_v2_2_41.time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.time.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexauction_pitch_v2_2_41.time.parse(range)
  local display = cboe_c1options_complexauction_pitch_v2_2_41.time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time Offset: Nanosecond offset from last unit timestamp.

cboe_c1options_complexauction_pitch_v2_2_41.time_offset = {}

-- Size: Time Offset
cboe_c1options_complexauction_pitch_v2_2_41.time_offset.size = 4

-- Parse: Time Offset
cboe_c1options_complexauction_pitch_v2_2_41.time_offset.parse = TvbRange.le_uint

-- Display: Time Offset
cboe_c1options_complexauction_pitch_v2_2_41.time_offset.display = function(value)
  return "Time Offset: "..value
end

-- Dissect: Time Offset
cboe_c1options_complexauction_pitch_v2_2_41.time_offset.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.time_offset.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexauction_pitch_v2_2_41.time_offset.parse(range)
  local display = cboe_c1options_complexauction_pitch_v2_2_41.time_offset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.time_offset, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Date: Current Trade Date.

cboe_c1options_complexauction_pitch_v2_2_41.trade_date = {}

-- Size: Trade Date
cboe_c1options_complexauction_pitch_v2_2_41.trade_date.size = 4

-- Parse: Trade Date
cboe_c1options_complexauction_pitch_v2_2_41.trade_date.parse = TvbRange.le_uint

-- Display: Trade Date
cboe_c1options_complexauction_pitch_v2_2_41.trade_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Trade Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Trade Date
cboe_c1options_complexauction_pitch_v2_2_41.trade_date.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.trade_date.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexauction_pitch_v2_2_41.trade_date.parse(range)
  local display = cboe_c1options_complexauction_pitch_v2_2_41.trade_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.trade_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying: Symbol of underlying equity right padded with spaces. All spaces if not available or
-- not applicable.

cboe_c1options_complexauction_pitch_v2_2_41.underlying = {}

-- Size: Underlying
cboe_c1options_complexauction_pitch_v2_2_41.underlying.size = 8

-- Display: Underlying
cboe_c1options_complexauction_pitch_v2_2_41.underlying.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying: No Value"
  end

  return "Underlying: "..value
end

-- Dissect: Underlying
cboe_c1options_complexauction_pitch_v2_2_41.underlying.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.underlying.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_complexauction_pitch_v2_2_41.underlying.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Underlying: No Value"
  end

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.underlying, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unit: Unit that applies to messages included in this header

cboe_c1options_complexauction_pitch_v2_2_41.unit = {}

-- Size: Unit
cboe_c1options_complexauction_pitch_v2_2_41.unit.size = 1

-- Parse: Unit
cboe_c1options_complexauction_pitch_v2_2_41.unit.parse = TvbRange.uint

-- Display: Unit
cboe_c1options_complexauction_pitch_v2_2_41.unit.display = function(value)
  return "Unit: "..value
end

-- Dissect: Unit
cboe_c1options_complexauction_pitch_v2_2_41.unit.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.unit.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexauction_pitch_v2_2_41.unit.parse(range)
  local display = cboe_c1options_complexauction_pitch_v2_2_41.unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.unit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction End Time

cboe_c1options_complexauction_pitch_v2_2_41.auction_end_time = {}

-- Translate: Auction End Time
cboe_c1options_complexauction_pitch_v2_2_41.auction_end_time.translate = function(auction_end_offset, stored_midnight_reference, stored_time)
  return (UInt64.new(stored_midnight_reference) + stored_time) * 1000000000 + auction_end_offset
end

-- Display: Auction End Time
cboe_c1options_complexauction_pitch_v2_2_41.auction_end_time.display = function(auction_end_offset, stored_midnight_reference, stored_time)
  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_midnight_reference + stored_time + math.floor(auction_end_offset / 1000000000)
  local fraction = auction_end_offset % 1000000000

  local format = cboe_c1options_complexauction_pitch_v2_2_41.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Auction End Time: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Auction End Time
cboe_c1options_complexauction_pitch_v2_2_41.auction_end_time.composite = function(buffer, offset, stored_midnight_reference, stored_time, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.auction_end_offset.size
  local range = buffer(offset, length)
  local auction_end_offset = range:le_uint()
  local value = cboe_c1options_complexauction_pitch_v2_2_41.auction_end_time.translate(auction_end_offset, stored_midnight_reference, stored_time)
  local display = cboe_c1options_complexauction_pitch_v2_2_41.auction_end_time.display(auction_end_offset, stored_midnight_reference, stored_time)
  parent = tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.auction_end_time, range, value, display)

  cboe_c1options_complexauction_pitch_v2_2_41.time.generated(stored_time, range, packet, parent)

  display = cboe_c1options_complexauction_pitch_v2_2_41.auction_end_offset.display(auction_end_offset)
  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.auction_end_offset, range, auction_end_offset, display)

  return offset + length, value
end

-- Dissect: Auction End Time
cboe_c1options_complexauction_pitch_v2_2_41.auction_end_time.dissect = function(buffer, offset, packet, parent)
  local stored_midnight_reference = cboe_c1options_complexauction_pitch_v2_2_41.midnight_reference.current
  local stored_time = cboe_c1options_complexauction_pitch_v2_2_41.time.current

  if stored_midnight_reference ~= nil and stored_time ~= nil then
    return cboe_c1options_complexauction_pitch_v2_2_41.auction_end_time.composite(buffer, offset, stored_midnight_reference, stored_time, packet, parent)
  end

  return cboe_c1options_complexauction_pitch_v2_2_41.auction_end_offset.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Timestamp

cboe_c1options_complexauction_pitch_v2_2_41.timestamp = {}

-- Translate: Timestamp
cboe_c1options_complexauction_pitch_v2_2_41.timestamp.translate = function(time_offset, stored_midnight_reference, stored_time)
  return (UInt64.new(stored_midnight_reference) + stored_time) * 1000000000 + time_offset
end

-- Display: Timestamp
cboe_c1options_complexauction_pitch_v2_2_41.timestamp.display = function(time_offset, stored_midnight_reference, stored_time)
  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_midnight_reference + stored_time + math.floor(time_offset / 1000000000)
  local fraction = time_offset % 1000000000

  local format = cboe_c1options_complexauction_pitch_v2_2_41.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Timestamp: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
cboe_c1options_complexauction_pitch_v2_2_41.timestamp.composite = function(buffer, offset, stored_midnight_reference, stored_time, packet, parent)
  local length = cboe_c1options_complexauction_pitch_v2_2_41.time_offset.size
  local range = buffer(offset, length)
  local time_offset = range:le_uint()
  local value = cboe_c1options_complexauction_pitch_v2_2_41.timestamp.translate(time_offset, stored_midnight_reference, stored_time)
  local display = cboe_c1options_complexauction_pitch_v2_2_41.timestamp.display(time_offset, stored_midnight_reference, stored_time)
  parent = tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.timestamp, range, value, display)

  cboe_c1options_complexauction_pitch_v2_2_41.time.generated(stored_time, range, packet, parent)

  display = cboe_c1options_complexauction_pitch_v2_2_41.time_offset.display(time_offset)
  tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.time_offset, range, time_offset, display)

  return offset + length, value
end

-- Dissect: Timestamp
cboe_c1options_complexauction_pitch_v2_2_41.timestamp.dissect = function(buffer, offset, packet, parent)
  local stored_midnight_reference = cboe_c1options_complexauction_pitch_v2_2_41.midnight_reference.current
  local stored_time = cboe_c1options_complexauction_pitch_v2_2_41.time.current

  if stored_midnight_reference ~= nil and stored_time ~= nil then
    return cboe_c1options_complexauction_pitch_v2_2_41.timestamp.composite(buffer, offset, stored_midnight_reference, stored_time, packet, parent)
  end

  return cboe_c1options_complexauction_pitch_v2_2_41.time_offset.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Cboe C1Options ComplexAuction Pitch 2.2.41
-----------------------------------------------------------------------

-- ***********************************************************************
-- End Of Session Message: The End of Session message is sent for each unit when the unit shuts
-- down. No more auction messages will be delivered for this unit, but heartbeats from the unit may
-- be received.

cboe_c1options_complexauction_pitch_v2_2_41.end_of_session_message = {}

-- Size: End Of Session Message
cboe_c1options_complexauction_pitch_v2_2_41.end_of_session_message.size =
  cboe_c1options_complexauction_pitch_v2_2_41.time_offset.size

-- Display: End Of Session Message
cboe_c1options_complexauction_pitch_v2_2_41.end_of_session_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Session Message
cboe_c1options_complexauction_pitch_v2_2_41.end_of_session_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_complexauction_pitch_v2_2_41.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Session Message
cboe_c1options_complexauction_pitch_v2_2_41.end_of_session_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.end_of_session_message, buffer(offset, 0))
    local index = cboe_c1options_complexauction_pitch_v2_2_41.end_of_session_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_complexauction_pitch_v2_2_41.end_of_session_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_complexauction_pitch_v2_2_41.end_of_session_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Summary Message: Auction Summary messages are used to disseminate the results of the
-- Opening and Re-Opening process of a complex instrument. An Opening or Re-Opening Auction Summary
-- message for each complex instrument is sent at the conclusion of the Opening or Re-Opening
-- process and represents the Cboe opening price. Refer to the Cboe Options Complex Book Process
-- specification for more information.

cboe_c1options_complexauction_pitch_v2_2_41.auction_summary_message = {}

-- Size: Auction Summary Message
cboe_c1options_complexauction_pitch_v2_2_41.auction_summary_message.size =
  cboe_c1options_complexauction_pitch_v2_2_41.time_offset.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_id_long.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.auction_summary_auction_type.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.price.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.quantity.size

-- Display: Auction Summary Message
cboe_c1options_complexauction_pitch_v2_2_41.auction_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Summary Message
cboe_c1options_complexauction_pitch_v2_2_41.auction_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_complexauction_pitch_v2_2_41.timestamp.dissect(buffer, index, packet, parent)

  -- Complex Instrument Id Long: Printable ASCII
  index, complex_instrument_id_long = cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_id_long.dissect(buffer, index, packet, parent)

  -- Auction Summary Auction Type: Alphanumeric
  index, auction_summary_auction_type = cboe_c1options_complexauction_pitch_v2_2_41.auction_summary_auction_type.dissect(buffer, index, packet, parent)

  -- Price: Binary Signed Long Price
  index, price = cboe_c1options_complexauction_pitch_v2_2_41.price.dissect(buffer, index, packet, parent)

  -- Quantity: Binary
  index, quantity = cboe_c1options_complexauction_pitch_v2_2_41.quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Summary Message
cboe_c1options_complexauction_pitch_v2_2_41.auction_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.auction_summary_message, buffer(offset, 0))
    local index = cboe_c1options_complexauction_pitch_v2_2_41.auction_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_complexauction_pitch_v2_2_41.auction_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_complexauction_pitch_v2_2_41.auction_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Options Auction Update Message: Options Auction Update messages are used to disseminate price and
-- size information during the Opening and Re-Opening (halt) process for complex instruments. The
-- Options Auction Update messages are sent every five seconds during an opening period. Refer to
-- the Cboe Options Complex Book Process specification for more information.

cboe_c1options_complexauction_pitch_v2_2_41.options_auction_update_message = {}

-- Size: Options Auction Update Message
cboe_c1options_complexauction_pitch_v2_2_41.options_auction_update_message.size =
  cboe_c1options_complexauction_pitch_v2_2_41.time_offset.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_id_long.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.options_auction_update_auction_type.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.reference_price.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.buy_contracts.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.sell_contracts.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.indicative_price.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.auction_only_price.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.opening_condition.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.composite_market_bid_price.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.composite_market_offer_price.size

-- Display: Options Auction Update Message
cboe_c1options_complexauction_pitch_v2_2_41.options_auction_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Options Auction Update Message
cboe_c1options_complexauction_pitch_v2_2_41.options_auction_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_complexauction_pitch_v2_2_41.timestamp.dissect(buffer, index, packet, parent)

  -- Complex Instrument Id Long: Printable ASCII
  index, complex_instrument_id_long = cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_id_long.dissect(buffer, index, packet, parent)

  -- Options Auction Update Auction Type: Alphanumeric
  index, options_auction_update_auction_type = cboe_c1options_complexauction_pitch_v2_2_41.options_auction_update_auction_type.dissect(buffer, index, packet, parent)

  -- Reference Price: Binary Long Price
  index, reference_price = cboe_c1options_complexauction_pitch_v2_2_41.reference_price.dissect(buffer, index, packet, parent)

  -- Buy Contracts: Binary
  index, buy_contracts = cboe_c1options_complexauction_pitch_v2_2_41.buy_contracts.dissect(buffer, index, packet, parent)

  -- Sell Contracts: Binary
  index, sell_contracts = cboe_c1options_complexauction_pitch_v2_2_41.sell_contracts.dissect(buffer, index, packet, parent)

  -- Indicative Price: Binary Signed Long Price
  index, indicative_price = cboe_c1options_complexauction_pitch_v2_2_41.indicative_price.dissect(buffer, index, packet, parent)

  -- Auction Only Price: Binary Signed Long Price
  index, auction_only_price = cboe_c1options_complexauction_pitch_v2_2_41.auction_only_price.dissect(buffer, index, packet, parent)

  -- Opening Condition: Alphanumeric
  index, opening_condition = cboe_c1options_complexauction_pitch_v2_2_41.opening_condition.dissect(buffer, index, packet, parent)

  -- Composite Market Bid Price: Binary Signed Long Price
  index, composite_market_bid_price = cboe_c1options_complexauction_pitch_v2_2_41.composite_market_bid_price.dissect(buffer, index, packet, parent)

  -- Composite Market Offer Price: Binary Signed Long Price
  index, composite_market_offer_price = cboe_c1options_complexauction_pitch_v2_2_41.composite_market_offer_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Options Auction Update Message
cboe_c1options_complexauction_pitch_v2_2_41.options_auction_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.options_auction_update_message, buffer(offset, 0))
    local index = cboe_c1options_complexauction_pitch_v2_2_41.options_auction_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_complexauction_pitch_v2_2_41.options_auction_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_complexauction_pitch_v2_2_41.options_auction_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Trade Message: Auction Trade messages are used to disseminate executions resulting from a
-- complex auction.

cboe_c1options_complexauction_pitch_v2_2_41.auction_trade_message = {}

-- Size: Auction Trade Message
cboe_c1options_complexauction_pitch_v2_2_41.auction_trade_message.size =
  cboe_c1options_complexauction_pitch_v2_2_41.time_offset.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.auction_id.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.execution_id.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.price.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.quantity.size

-- Display: Auction Trade Message
cboe_c1options_complexauction_pitch_v2_2_41.auction_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Trade Message
cboe_c1options_complexauction_pitch_v2_2_41.auction_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_complexauction_pitch_v2_2_41.timestamp.dissect(buffer, index, packet, parent)

  -- Auction Id: Binary
  index, auction_id = cboe_c1options_complexauction_pitch_v2_2_41.auction_id.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_c1options_complexauction_pitch_v2_2_41.execution_id.dissect(buffer, index, packet, parent)

  -- Price: Binary Signed Long Price
  index, price = cboe_c1options_complexauction_pitch_v2_2_41.price.dissect(buffer, index, packet, parent)

  -- Quantity: Binary
  index, quantity = cboe_c1options_complexauction_pitch_v2_2_41.quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Trade Message
cboe_c1options_complexauction_pitch_v2_2_41.auction_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.auction_trade_message, buffer(offset, 0))
    local index = cboe_c1options_complexauction_pitch_v2_2_41.auction_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_complexauction_pitch_v2_2_41.auction_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_complexauction_pitch_v2_2_41.auction_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Cancel Message: Auction Cancel messages are used to disseminate the cancellation of an
-- earlier Auction Notification message as a result of a user cancellation of the original complex
-- auction, a user modification request to change the complex auction price or increase the original
-- complex auction quantity, a fading of the NBBO or to cancel any remaining complex auction
-- quantity from the original Auction Notification following the complex auction termination. A user
-- request to modify the complex auction price or to increase the original complex auction quantity
-- will result in a cancellation of the complex auction followed by a new Auction Notification
-- message. Auction Cancel messages will not be issued for complex auction quantity decrements.

cboe_c1options_complexauction_pitch_v2_2_41.auction_cancel_message = {}

-- Size: Auction Cancel Message
cboe_c1options_complexauction_pitch_v2_2_41.auction_cancel_message.size =
  cboe_c1options_complexauction_pitch_v2_2_41.time_offset.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.auction_id.size

-- Display: Auction Cancel Message
cboe_c1options_complexauction_pitch_v2_2_41.auction_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Cancel Message
cboe_c1options_complexauction_pitch_v2_2_41.auction_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_complexauction_pitch_v2_2_41.timestamp.dissect(buffer, index, packet, parent)

  -- Auction Id: Binary
  index, auction_id = cboe_c1options_complexauction_pitch_v2_2_41.auction_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Cancel Message
cboe_c1options_complexauction_pitch_v2_2_41.auction_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.auction_cancel_message, buffer(offset, 0))
    local index = cboe_c1options_complexauction_pitch_v2_2_41.auction_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_complexauction_pitch_v2_2_41.auction_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_complexauction_pitch_v2_2_41.auction_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Notification Message: Auction Notification messages are used to disseminate order details
-- of a complex auction. Auctions will be available for a defined period of time known as the
-- exposure period.

cboe_c1options_complexauction_pitch_v2_2_41.auction_notification_message = {}

-- Size: Auction Notification Message
cboe_c1options_complexauction_pitch_v2_2_41.auction_notification_message.size =
  cboe_c1options_complexauction_pitch_v2_2_41.time_offset.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_id_short.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.auction_id.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.auction_notification_auction_type.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.side.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.price.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.quantity.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.customer_indicator.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.participant_id.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.auction_end_offset.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.client_id.size

-- Display: Auction Notification Message
cboe_c1options_complexauction_pitch_v2_2_41.auction_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Notification Message
cboe_c1options_complexauction_pitch_v2_2_41.auction_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_complexauction_pitch_v2_2_41.timestamp.dissect(buffer, index, packet, parent)

  -- Complex Instrument Id Short: Printable ASCII
  index, complex_instrument_id_short = cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_id_short.dissect(buffer, index, packet, parent)

  -- Auction Id: Binary
  index, auction_id = cboe_c1options_complexauction_pitch_v2_2_41.auction_id.dissect(buffer, index, packet, parent)

  -- Auction Notification Auction Type: Alphanumeric
  index, auction_notification_auction_type = cboe_c1options_complexauction_pitch_v2_2_41.auction_notification_auction_type.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = cboe_c1options_complexauction_pitch_v2_2_41.side.dissect(buffer, index, packet, parent)

  -- Price: Binary Signed Long Price
  index, price = cboe_c1options_complexauction_pitch_v2_2_41.price.dissect(buffer, index, packet, parent)

  -- Quantity: Binary
  index, quantity = cboe_c1options_complexauction_pitch_v2_2_41.quantity.dissect(buffer, index, packet, parent)

  -- Customer Indicator: Alphanumeric
  index, customer_indicator = cboe_c1options_complexauction_pitch_v2_2_41.customer_indicator.dissect(buffer, index, packet, parent)

  -- Participant Id: Alphanumeric
  index, participant_id = cboe_c1options_complexauction_pitch_v2_2_41.participant_id.dissect(buffer, index, packet, parent)

  -- Auction End Offset: Binary
  index, auction_end_offset = cboe_c1options_complexauction_pitch_v2_2_41.auction_end_time.dissect(buffer, index, packet, parent)

  -- Client Id: Alphanumeric
  index, client_id = cboe_c1options_complexauction_pitch_v2_2_41.client_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Notification Message
cboe_c1options_complexauction_pitch_v2_2_41.auction_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.auction_notification_message, buffer(offset, 0))
    local index = cboe_c1options_complexauction_pitch_v2_2_41.auction_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_complexauction_pitch_v2_2_41.auction_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_complexauction_pitch_v2_2_41.auction_notification_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Symbol Mapping Message: A Symbol Mapping message is used to map the 6 character simple instrument
-- multicast feed symbol field to an OSI symbol and Underlying. These messages are not sequenced
-- (sequence = 0) and are sent continuously through the day at variable rates as bandwidth allows.

cboe_c1options_complexauction_pitch_v2_2_41.symbol_mapping_message = {}

-- Size: Symbol Mapping Message
cboe_c1options_complexauction_pitch_v2_2_41.symbol_mapping_message.size =
  cboe_c1options_complexauction_pitch_v2_2_41.feed_symbol.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.osi_symbol.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.symbol_condition.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.underlying.size

-- Display: Symbol Mapping Message
cboe_c1options_complexauction_pitch_v2_2_41.symbol_mapping_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Mapping Message
cboe_c1options_complexauction_pitch_v2_2_41.symbol_mapping_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Feed Symbol: Printable ASCII
  index, feed_symbol = cboe_c1options_complexauction_pitch_v2_2_41.feed_symbol.dissect(buffer, index, packet, parent)

  -- Osi Symbol: Printable ASCII
  index, osi_symbol = cboe_c1options_complexauction_pitch_v2_2_41.osi_symbol.dissect(buffer, index, packet, parent)

  -- Symbol Condition: Alphanumeric
  index, symbol_condition = cboe_c1options_complexauction_pitch_v2_2_41.symbol_condition.dissect(buffer, index, packet, parent)

  -- Underlying: Alphanumeric
  index, underlying = cboe_c1options_complexauction_pitch_v2_2_41.underlying.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Mapping Message
cboe_c1options_complexauction_pitch_v2_2_41.symbol_mapping_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.symbol_mapping_message, buffer(offset, 0))
    local index = cboe_c1options_complexauction_pitch_v2_2_41.symbol_mapping_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_complexauction_pitch_v2_2_41.symbol_mapping_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_complexauction_pitch_v2_2_41.symbol_mapping_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Leg: Repeating leg definition group inside the Complex Instrument Definition Expanded
-- message. Repeats Leg Count times.

cboe_c1options_complexauction_pitch_v2_2_41.complex_leg = {}

-- Size: Complex Leg
cboe_c1options_complexauction_pitch_v2_2_41.complex_leg.size =
  cboe_c1options_complexauction_pitch_v2_2_41.leg_symbol.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.leg_ratio.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.leg_security_type.size

-- Display: Complex Leg
cboe_c1options_complexauction_pitch_v2_2_41.complex_leg.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Leg
cboe_c1options_complexauction_pitch_v2_2_41.complex_leg.fields = function(buffer, offset, packet, parent, complex_leg_index)
  local index = offset

  -- Implicit Complex Leg Index
  if complex_leg_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.complex_leg_index, complex_leg_index)
    tree.set_generated(iteration)
  end

  -- Leg Symbol: Printable ASCII
  index, leg_symbol = cboe_c1options_complexauction_pitch_v2_2_41.leg_symbol.dissect(buffer, index, packet, parent)

  -- Leg Ratio: Signed Binary
  index, leg_ratio = cboe_c1options_complexauction_pitch_v2_2_41.leg_ratio.dissect(buffer, index, packet, parent)

  -- Leg Security Type: Alphanumeric
  index, leg_security_type = cboe_c1options_complexauction_pitch_v2_2_41.leg_security_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Complex Leg
cboe_c1options_complexauction_pitch_v2_2_41.complex_leg.dissect = function(buffer, offset, packet, parent, complex_leg_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.complex_leg, buffer(offset, 0))
    local index = cboe_c1options_complexauction_pitch_v2_2_41.complex_leg.fields(buffer, offset, packet, parent, complex_leg_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_complexauction_pitch_v2_2_41.complex_leg.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_complexauction_pitch_v2_2_41.complex_leg.fields(buffer, offset, packet, parent, complex_leg_index)
  end
end

-- ***********************************************************************
-- Complex Instrument Definition Expanded Message: A Complex Instrument Definition Expanded message
-- represents a complex instrument that is available to place orders. This message is unsequenced
-- (sequence = 0) and is sent just prior to every Auction Notification message. Complex Instrument
-- Definition Expanded messages will also be sent in a continuous loop through the day at variable
-- rates as bandwidth allows. The Time offset field should be ignored on Complex Instrument
-- Definition Expanded messages. The Complex Instrument Definition Expanded message will contain two
-- or more repeating groups of leg definitions. There is a limit of 16 leg definitions.

cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_definition_expanded_message = {}

-- Calculate size of: Complex Instrument Definition Expanded Message
cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_definition_expanded_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_c1options_complexauction_pitch_v2_2_41.time_offset.size

  index = index + cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_id_short.size

  index = index + cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_underlying.size

  index = index + cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_type.size

  index = index + cboe_c1options_complexauction_pitch_v2_2_41.leg_count.size

  -- Calculate field size from count
  local complex_leg_count = buffer(offset + index - 1, 1):uint()
  index = index + complex_leg_count * 13

  return index
end

-- Display: Complex Instrument Definition Expanded Message
cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_definition_expanded_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Instrument Definition Expanded Message
cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_definition_expanded_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_complexauction_pitch_v2_2_41.timestamp.dissect(buffer, index, packet, parent)

  -- Complex Instrument Id Short: Printable ASCII
  index, complex_instrument_id_short = cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_id_short.dissect(buffer, index, packet, parent)

  -- Complex Instrument Underlying: Printable ASCII
  index, complex_instrument_underlying = cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_underlying.dissect(buffer, index, packet, parent)

  -- Complex Instrument Type: Alphanumeric
  index, complex_instrument_type = cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_type.dissect(buffer, index, packet, parent)

  -- Leg Count: Binary
  index, leg_count = cboe_c1options_complexauction_pitch_v2_2_41.leg_count.dissect(buffer, index, packet, parent)

  -- Repeating: Complex Leg
  for complex_leg_index = 1, leg_count do
    index, complex_leg = cboe_c1options_complexauction_pitch_v2_2_41.complex_leg.dissect(buffer, index, packet, parent, complex_leg_index)
  end

  return index
end

-- Dissect: Complex Instrument Definition Expanded Message
cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_definition_expanded_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.complex_instrument_definition_expanded_message, buffer(offset, 0))
    local index = cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_definition_expanded_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_definition_expanded_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_definition_expanded_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Time Message: A Time message is immediately generated and sent when there is a PITCH event for a
-- given clock second. If there is no PITCH event for a given clock second, then no Time message is
-- sent for that second. All subsequent time offset fields for the same unit will use the new Time
-- value as the base until another Time message is received for the same unit. On C1 only, the Time
-- message will also include the Epoch Time field, which is the current time represented as the
-- number of whole seconds since the Epoch (midnight January 1, 1970).

cboe_c1options_complexauction_pitch_v2_2_41.time_message = {}

-- Size: Time Message
cboe_c1options_complexauction_pitch_v2_2_41.time_message.size =
  cboe_c1options_complexauction_pitch_v2_2_41.time.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.epoch_time.size

-- Display: Time Message
cboe_c1options_complexauction_pitch_v2_2_41.time_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Time Message
cboe_c1options_complexauction_pitch_v2_2_41.time_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: Binary
  index, time = cboe_c1options_complexauction_pitch_v2_2_41.time.dissect(buffer, index, packet, parent)

  -- Store Time Value
  cboe_c1options_complexauction_pitch_v2_2_41.time.current = time

  if not packet.visited then
    cboe_c1options_complexauction_pitch_v2_2_41.conversation.current.time.last = time
  end

  -- Epoch Time: Binary
  index, epoch_time = cboe_c1options_complexauction_pitch_v2_2_41.epoch_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Time Message
cboe_c1options_complexauction_pitch_v2_2_41.time_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.time_message, buffer(offset, 0))
    local index = cboe_c1options_complexauction_pitch_v2_2_41.time_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_complexauction_pitch_v2_2_41.time_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_complexauction_pitch_v2_2_41.time_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Time Reference Message: C1 Options Only. The Time Reference message is used to provide a midnight
-- reference point for recipients of the feed. It is sent whenever the system starts up and when the
-- system crosses a midnight boundary. All subsequent Time messages for the same unit will use the
-- last Midnight Reference until another Time Reference message is received for that unit. The Time
-- Reference message includes the Trade Date, so most other sequenced messages will not include that
-- information. Time Reference messages will be included in a spin response.

cboe_c1options_complexauction_pitch_v2_2_41.time_reference_message = {}

-- Size: Time Reference Message
cboe_c1options_complexauction_pitch_v2_2_41.time_reference_message.size =
  cboe_c1options_complexauction_pitch_v2_2_41.midnight_reference.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.time.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.time_offset.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.trade_date.size

-- Display: Time Reference Message
cboe_c1options_complexauction_pitch_v2_2_41.time_reference_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Time Reference Message
cboe_c1options_complexauction_pitch_v2_2_41.time_reference_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Midnight Reference: Binary
  index, midnight_reference = cboe_c1options_complexauction_pitch_v2_2_41.midnight_reference.dissect(buffer, index, packet, parent)

  -- Store Midnight Reference Value
  cboe_c1options_complexauction_pitch_v2_2_41.midnight_reference.current = midnight_reference

  if not packet.visited then
    cboe_c1options_complexauction_pitch_v2_2_41.conversation.current.midnight_reference.last = midnight_reference
  end

  -- Time: Binary
  index, time = cboe_c1options_complexauction_pitch_v2_2_41.time.dissect(buffer, index, packet, parent)

  -- Store Time Value
  cboe_c1options_complexauction_pitch_v2_2_41.time.current = time

  if not packet.visited then
    cboe_c1options_complexauction_pitch_v2_2_41.conversation.current.time.last = time
  end

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_complexauction_pitch_v2_2_41.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Binary Date
  index, trade_date = cboe_c1options_complexauction_pitch_v2_2_41.trade_date.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Time Reference Message
cboe_c1options_complexauction_pitch_v2_2_41.time_reference_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.time_reference_message, buffer(offset, 0))
    local index = cboe_c1options_complexauction_pitch_v2_2_41.time_reference_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_complexauction_pitch_v2_2_41.time_reference_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_complexauction_pitch_v2_2_41.time_reference_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

cboe_c1options_complexauction_pitch_v2_2_41.payload = {}

-- Dissect: Payload
cboe_c1options_complexauction_pitch_v2_2_41.payload.dissect = function(buffer, offset, packet, parent, message_type)
  -- Dissect Time Reference Message
  if message_type == 0xB1 then
    return cboe_c1options_complexauction_pitch_v2_2_41.time_reference_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Time Message
  if message_type == 0x20 then
    return cboe_c1options_complexauction_pitch_v2_2_41.time_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Complex Instrument Definition Expanded Message
  if message_type == 0x9A then
    return cboe_c1options_complexauction_pitch_v2_2_41.complex_instrument_definition_expanded_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Symbol Mapping Message
  if message_type == 0x2E then
    return cboe_c1options_complexauction_pitch_v2_2_41.symbol_mapping_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Notification Message
  if message_type == 0xAD then
    return cboe_c1options_complexauction_pitch_v2_2_41.auction_notification_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Cancel Message
  if message_type == 0xAE then
    return cboe_c1options_complexauction_pitch_v2_2_41.auction_cancel_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Trade Message
  if message_type == 0xAF then
    return cboe_c1options_complexauction_pitch_v2_2_41.auction_trade_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Options Auction Update Message
  if message_type == 0xD1 then
    return cboe_c1options_complexauction_pitch_v2_2_41.options_auction_update_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Summary Message
  if message_type == 0x96 then
    return cboe_c1options_complexauction_pitch_v2_2_41.auction_summary_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect End Of Session Message
  if message_type == 0x2D then
    return cboe_c1options_complexauction_pitch_v2_2_41.end_of_session_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header

cboe_c1options_complexauction_pitch_v2_2_41.message_header = {}

-- Size: Message Header
cboe_c1options_complexauction_pitch_v2_2_41.message_header.size =
  cboe_c1options_complexauction_pitch_v2_2_41.message_length.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.message_type.size

-- Display: Message Header
cboe_c1options_complexauction_pitch_v2_2_41.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
cboe_c1options_complexauction_pitch_v2_2_41.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 1 Byte Unsigned Fixed Width Integer
  index, message_length = cboe_c1options_complexauction_pitch_v2_2_41.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 10 values
  index, message_type = cboe_c1options_complexauction_pitch_v2_2_41.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
cboe_c1options_complexauction_pitch_v2_2_41.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.message_header, buffer(offset, 0))
    local index = cboe_c1options_complexauction_pitch_v2_2_41.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_complexauction_pitch_v2_2_41.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_complexauction_pitch_v2_2_41.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message

cboe_c1options_complexauction_pitch_v2_2_41.message = {}

-- Read runtime size of: Message
cboe_c1options_complexauction_pitch_v2_2_41.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 1):uint()

  return message_length
end

-- Display: Message
cboe_c1options_complexauction_pitch_v2_2_41.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
cboe_c1options_complexauction_pitch_v2_2_41.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and cboe_c1options_complexauction_pitch_v2_2_41.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.message_sequence_number, UInt64.new(cboe_c1options_complexauction_pitch_v2_2_41.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = cboe_c1options_complexauction_pitch_v2_2_41.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):uint()

  -- Payload: Runtime Type with 10 branches
  index = cboe_c1options_complexauction_pitch_v2_2_41.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
cboe_c1options_complexauction_pitch_v2_2_41.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = cboe_c1options_complexauction_pitch_v2_2_41.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.message, buffer(offset, 0))
    local current = cboe_c1options_complexauction_pitch_v2_2_41.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = cboe_c1options_complexauction_pitch_v2_2_41.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_c1options_complexauction_pitch_v2_2_41.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- Heartbeat: Cboe Pitch heartbeat packet

cboe_c1options_complexauction_pitch_v2_2_41.heartbeat = {}

-- Display: Heartbeat
cboe_c1options_complexauction_pitch_v2_2_41.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
cboe_c1options_complexauction_pitch_v2_2_41.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = cboe_c1options_complexauction_pitch_v2_2_41.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

cboe_c1options_complexauction_pitch_v2_2_41.messages = {}

-- Dispatch: Messages
cboe_c1options_complexauction_pitch_v2_2_41.messages.dispatch = {
  [0] = cboe_c1options_complexauction_pitch_v2_2_41.heartbeat.dissect,
}

-- Dissect: Messages
cboe_c1options_complexauction_pitch_v2_2_41.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = cboe_c1options_complexauction_pitch_v2_2_41.messages.dispatch[message_count]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(offset, 1):uint()

    -- Message: Struct of 2 fields
    offset = cboe_c1options_complexauction_pitch_v2_2_41.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header

cboe_c1options_complexauction_pitch_v2_2_41.packet_header = {}

-- Size: Packet Header
cboe_c1options_complexauction_pitch_v2_2_41.packet_header.size =
  cboe_c1options_complexauction_pitch_v2_2_41.length.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.message_count.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.unit.size + 
  cboe_c1options_complexauction_pitch_v2_2_41.sequence.size

-- Display: Packet Header
cboe_c1options_complexauction_pitch_v2_2_41.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
cboe_c1options_complexauction_pitch_v2_2_41.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Length: 2 Byte Unsigned Fixed Width Integer
  index, length = cboe_c1options_complexauction_pitch_v2_2_41.length.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = cboe_c1options_complexauction_pitch_v2_2_41.message_count.dissect(buffer, index, packet, parent)

  -- Unit: 1 Byte Unsigned Fixed Width Integer
  index, unit = cboe_c1options_complexauction_pitch_v2_2_41.unit.dissect(buffer, index, packet, parent)

  -- Sequence: 4 Byte Unsigned Fixed Width Integer
  index, sequence = cboe_c1options_complexauction_pitch_v2_2_41.sequence.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  cboe_c1options_complexauction_pitch_v2_2_41.packet_sequence = sequence

  return index
end

-- Dissect: Packet Header
cboe_c1options_complexauction_pitch_v2_2_41.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41.fields.packet_header, buffer(offset, 0))
    local index = cboe_c1options_complexauction_pitch_v2_2_41.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_complexauction_pitch_v2_2_41.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_complexauction_pitch_v2_2_41.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Pitch Udp Packet

cboe_c1options_complexauction_pitch_v2_2_41.packet = {}

-- Verify required size of Udp packet
cboe_c1options_complexauction_pitch_v2_2_41.packet.requiredsize = function(buffer)
  return buffer:len() >= cboe_c1options_complexauction_pitch_v2_2_41.packet_header.size
end

-- Dissect Packet
cboe_c1options_complexauction_pitch_v2_2_41.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = cboe_c1options_complexauction_pitch_v2_2_41.conversation.data(packet)
  if not packet.visited then
    data.midnight_reference.frames[packet.number] = data.midnight_reference.last
    data.time.frames[packet.number] = data.time.last
    data.time.frames[packet.number] = data.time.last
  end
  cboe_c1options_complexauction_pitch_v2_2_41.midnight_reference.current = data.midnight_reference.frames[packet.number]
  cboe_c1options_complexauction_pitch_v2_2_41.time.current = data.time.frames[packet.number]
  cboe_c1options_complexauction_pitch_v2_2_41.time.current = data.time.frames[packet.number]
  cboe_c1options_complexauction_pitch_v2_2_41.conversation.current = data

  local index = 0

  -- Packet Header: Struct of 4 fields
  index, packet_header = cboe_c1options_complexauction_pitch_v2_2_41.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 6, 1):uint()

  -- Messages: Runtime Type with 2 branches
  index = cboe_c1options_complexauction_pitch_v2_2_41.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_cboe_c1options_complexauction_pitch_v2_2_41.init()
  cboe_c1options_complexauction_pitch_v2_2_41.midnight_reference.current = nil
  cboe_c1options_complexauction_pitch_v2_2_41.time.current = nil
  cboe_c1options_complexauction_pitch_v2_2_41.conversation.current = nil
  cboe_c1options_complexauction_pitch_v2_2_41.conversation.flows = {}
end

-- Dissector for Cboe C1Options ComplexAuction Pitch 2.2.41
function omi_cboe_c1options_complexauction_pitch_v2_2_41.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_cboe_c1options_complexauction_pitch_v2_2_41.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_cboe_c1options_complexauction_pitch_v2_2_41, buffer(), omi_cboe_c1options_complexauction_pitch_v2_2_41.description, "("..buffer:len().." Bytes)")
  return cboe_c1options_complexauction_pitch_v2_2_41.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Cboe C1Options ComplexAuction Pitch 2.2.41 (Udp)
local function omi_cboe_c1options_complexauction_pitch_v2_2_41_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cboe_c1options_complexauction_pitch_v2_2_41.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cboe_c1options_complexauction_pitch_v2_2_41
  omi_cboe_c1options_complexauction_pitch_v2_2_41.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Cboe C1Options ComplexAuction Pitch 2.2.41
omi_cboe_c1options_complexauction_pitch_v2_2_41:register_heuristic("udp", omi_cboe_c1options_complexauction_pitch_v2_2_41_udp_heuristic)

-- Register Cboe C1Options ComplexAuction Pitch 2.2.41 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_cboe_c1options_complexauction_pitch_v2_2_41)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Chicago Board Options Exchange
--   Version: 2.2.41
--   Date: Wednesday, April 1, 2026
--   Specification: US_OPTIONS_COMPLEX_AUCTION_MULTICAST_PITCH_SPECIFICATION.pdf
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
