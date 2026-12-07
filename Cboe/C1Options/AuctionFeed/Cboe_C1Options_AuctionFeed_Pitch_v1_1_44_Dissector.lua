-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Cboe C1Options AuctionFeed Pitch 1.1.44 Protocol
local omi_cboe_c1options_auctionfeed_pitch_v1_1_44 = Proto("Omi.Cboe.C1Options.AuctionFeed.Pitch.v1.1.44", "Cboe C1Options AuctionFeed Pitch 1.1.44")

-- Protocol table
local cboe_c1options_auctionfeed_pitch_v1_1_44 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Cboe C1Options AuctionFeed Pitch 1.1.44 Fields
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.auction_end_offset = ProtoField.new("Auction End Offset", "cboe.c1options.auctionfeed.pitch.v1.1.44.auctionendoffset", ftypes.UINT32, nil, nil, nil, "Nanosecond offset from last timestamp.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.auction_id = ProtoField.new("Auction Id", "cboe.c1options.auctionfeed.pitch.v1.1.44.auctionid", ftypes.UINT64, nil, nil, nil, "Day specific identifier assigned to this auction.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.auction_only_price = ProtoField.new("Auction Only Price", "cboe.c1options.auctionfeed.pitch.v1.1.44.auctiononlyprice", ftypes.DOUBLE, nil, nil, nil, "Uncollared VMIM price computed on the queuing book only.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.auction_type = ProtoField.new("Auction Type", "cboe.c1options.auctionfeed.pitch.v1.1.44.auctiontype", ftypes.STRING, nil, nil, nil, "B = AIM, S = Solicitation Auction Mechanism, T = Step Up Mechanism (SUM), A = SUM All or None.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.buy_contracts = ProtoField.new("Buy Contracts", "cboe.c1options.auctionfeed.pitch.v1.1.44.buycontracts", ftypes.UINT32, nil, nil, nil, "Cumulative Buy contracts at the Reference Price and above.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.client_id = ProtoField.new("Client Id", "cboe.c1options.auctionfeed.pitch.v1.1.44.clientid", ftypes.STRING, nil, nil, nil, "Optional user specified value attributed to this quote.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.composite_market_bid_price = ProtoField.new("Composite Market Bid Price", "cboe.c1options.auctionfeed.pitch.v1.1.44.compositemarketbidprice", ftypes.DOUBLE, nil, nil, nil, "Bid Price of the prevailing Composite Market.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.composite_market_offer_price = ProtoField.new("Composite Market Offer Price", "cboe.c1options.auctionfeed.pitch.v1.1.44.compositemarketofferprice", ftypes.DOUBLE, nil, nil, nil, "Offer Price of the prevailing Composite Market.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.contracts = ProtoField.new("Contracts", "cboe.c1options.auctionfeed.pitch.v1.1.44.contracts", ftypes.UINT32, nil, nil, nil, "Number of contracts available in the auction.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.customer_indicator = ProtoField.new("Customer Indicator", "cboe.c1options.auctionfeed.pitch.v1.1.44.customerindicator", ftypes.STRING, nil, nil, nil, "N = Non-Customer, C = Customer.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.epoch_time_utc = ProtoField.new("Epoch Time", "cboe.c1options.auctionfeed.pitch.v1.1.44.epochtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "C1 Only. Number of whole seconds since the Epoch (midnight January 1, 1970 UTC).")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.epoch_time = ProtoField.new("Epoch Time", "cboe.c1options.auctionfeed.pitch.v1.1.44.epochtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "C1 Only. Number of whole seconds since the Epoch (midnight January 1, 1970 UTC).")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.execution_id = ProtoField.new("Execution Id", "cboe.c1options.auctionfeed.pitch.v1.1.44.executionid", ftypes.UINT64, nil, nil, nil, "Day specific identifier assigned to this execution.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.expanded_symbol = ProtoField.new("Expanded Symbol", "cboe.c1options.auctionfeed.pitch.v1.1.44.expandedsymbol", ftypes.STRING, nil, nil, nil, "Symbol right padded with spaces.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.feed_symbol = ProtoField.new("Feed Symbol", "cboe.c1options.auctionfeed.pitch.v1.1.44.feedsymbol", ftypes.STRING, nil, nil, nil, "Symbol right padded with spaces.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.indicative_price = ProtoField.new("Indicative Price", "cboe.c1options.auctionfeed.pitch.v1.1.44.indicativeprice", ftypes.DOUBLE, nil, nil, nil, "Collared VMIM price computed on the combined queueing book and the continuous book. Equal to Reference Price for options that do not have a GTH trading session.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.length = ProtoField.new("Length", "cboe.c1options.auctionfeed.pitch.v1.1.44.length", ftypes.UINT16, nil, nil, nil, "Length of entire block of messages. Includes this header and Message Count messages to follow")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.lower_strike_price = ProtoField.new("Lower Strike Price", "cboe.c1options.auctionfeed.pitch.v1.1.44.lowerstrikeprice", ftypes.DOUBLE, nil, nil, nil, "SOQ lower strike price.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.message_count = ProtoField.new("Message Count", "cboe.c1options.auctionfeed.pitch.v1.1.44.messagecount", ftypes.UINT8, nil, nil, nil, "Number of messages to follow this header")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.message_length = ProtoField.new("Message Length", "cboe.c1options.auctionfeed.pitch.v1.1.44.messagelength", ftypes.UINT8, nil, nil, nil, "Current Pitch message length")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.message_type = ProtoField.new("Message Type", "cboe.c1options.auctionfeed.pitch.v1.1.44.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.midnight_reference_utc = ProtoField.new("Midnight Reference", "cboe.c1options.auctionfeed.pitch.v1.1.44.midnightreference.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Midnight Eastern time reference time for subsequent Time messages, expressed as number of whole seconds since the Epoch (midnight January 1, 1970 UTC).")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.midnight_reference = ProtoField.new("Midnight Reference", "cboe.c1options.auctionfeed.pitch.v1.1.44.midnightreference", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Midnight Eastern time reference time for subsequent Time messages, expressed as number of whole seconds since the Epoch (midnight January 1, 1970 UTC).")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.multiplier = ProtoField.new("Multiplier", "cboe.c1options.auctionfeed.pitch.v1.1.44.multiplier", ftypes.DOUBLE, nil, nil, nil, "Width multiplier.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.opening_condition = ProtoField.new("Opening Condition", "cboe.c1options.auctionfeed.pitch.v1.1.44.openingcondition", ftypes.STRING, nil, nil, nil, "O = Would open, Q = Need quote to open, B = Need more buyers (C1 Only), S = Need more sellers (C1 Only), C = Crossed Composite Market.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.osi_symbol = ProtoField.new("Osi Symbol", "cboe.c1options.auctionfeed.pitch.v1.1.44.osisymbol", ftypes.STRING, nil, nil, nil, "OSI Symbol.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.participant_id = ProtoField.new("Participant Id", "cboe.c1options.auctionfeed.pitch.v1.1.44.participantid", ftypes.STRING, nil, nil, nil, "Executing Broker (optional) of firm attributed to this quote.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.price = ProtoField.new("Price", "cboe.c1options.auctionfeed.pitch.v1.1.44.price", ftypes.DOUBLE, nil, nil, nil, "For SUM this will reflect the NBBO price of the opposite side of the auction at the time of entry. For AIM on EDGX, Price will be the auction start price. For SPX/SPXW AIM on C1, Price will be the auction start price, otherwise 0. For SAM, this will reflect the limit price specified on the order.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.quantity = ProtoField.new("Quantity", "cboe.c1options.auctionfeed.pitch.v1.1.44.quantity", ftypes.UINT32, nil, nil, nil, "Cumulative number of contracts executed during the auction.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.reference_price = ProtoField.new("Reference Price", "cboe.c1options.auctionfeed.pitch.v1.1.44.referenceprice", ftypes.DOUBLE, nil, nil, nil, "Collared VMIM price computed on the queuing book only.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.sell_contracts = ProtoField.new("Sell Contracts", "cboe.c1options.auctionfeed.pitch.v1.1.44.sellcontracts", ftypes.UINT32, nil, nil, nil, "Cumulative Sell contracts at the Reference Price and below.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.sequence = ProtoField.new("Sequence", "cboe.c1options.auctionfeed.pitch.v1.1.44.sequence", ftypes.UINT32, nil, nil, nil, "Sequence Number of the first message to follow this header")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.side = ProtoField.new("Side", "cboe.c1options.auctionfeed.pitch.v1.1.44.side", ftypes.STRING, nil, nil, nil, "B = Buy Side, S = Sell Side.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.soq_identifier = ProtoField.new("Soq Identifier", "cboe.c1options.auctionfeed.pitch.v1.1.44.soqidentifier", ftypes.STRING, nil, nil, nil, "Dissemination symbol of the final SOQ right padded with spaces.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.symbol = ProtoField.new("Symbol", "cboe.c1options.auctionfeed.pitch.v1.1.44.symbol", ftypes.STRING, nil, nil, nil, "Symbol right padded with spaces.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.symbol_condition = ProtoField.new("Symbol Condition", "cboe.c1options.auctionfeed.pitch.v1.1.44.symbolcondition", ftypes.STRING, nil, nil, nil, "N = Normal, C = Closing Only.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.time = ProtoField.new("Time", "cboe.c1options.auctionfeed.pitch.v1.1.44.time", ftypes.UINT32, nil, nil, nil, "Number of whole seconds elapsed since the start of the current Eastern Time calendar day, derived by converting the current Eastern wall clock time (HH:MM:SS) to seconds.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.time_offset = ProtoField.new("Time Offset", "cboe.c1options.auctionfeed.pitch.v1.1.44.timeoffset", ftypes.UINT32, nil, nil, nil, "Nanosecond offset from last unit timestamp.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.trade_date = ProtoField.new("Trade Date", "cboe.c1options.auctionfeed.pitch.v1.1.44.tradedate", ftypes.UINT32, nil, nil, nil, "Current Trade Date.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.underlying = ProtoField.new("Underlying", "cboe.c1options.auctionfeed.pitch.v1.1.44.underlying", ftypes.STRING, nil, nil, nil, "Symbol of underlying instrument right padded with spaces.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.unit = ProtoField.new("Unit", "cboe.c1options.auctionfeed.pitch.v1.1.44.unit", ftypes.UINT8, nil, nil, nil, "Unit that applies to messages included in this header")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.upper_strike_price = ProtoField.new("Upper Strike Price", "cboe.c1options.auctionfeed.pitch.v1.1.44.upperstrikeprice", ftypes.DOUBLE, nil, nil, nil, "SOQ upper strike price.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.width_type = ProtoField.new("Width Type", "cboe.c1options.auctionfeed.pitch.v1.1.44.widthtype", ftypes.STRING, nil, nil, nil, "Q = Max Quote Width, R = Regular, V = Volatility.")

-- Cboe C1Options AuctionFeed Pitch 1.1.44 Framing
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.message = ProtoField.new("Message", "cboe.c1options.auctionfeed.pitch.v1.1.44.message", ftypes.STRING)
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.message_header = ProtoField.new("Message Header", "cboe.c1options.auctionfeed.pitch.v1.1.44.messageheader", ftypes.STRING)
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.packet = ProtoField.new("Packet", "cboe.c1options.auctionfeed.pitch.v1.1.44.packet", ftypes.STRING, nil, nil, nil, "Pitch Udp Packet")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.packet_header = ProtoField.new("Packet Header", "cboe.c1options.auctionfeed.pitch.v1.1.44.packetheader", ftypes.STRING)

-- Cboe C1Options AuctionFeed 1.1.44 Application Messages
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.auction_cancel_message = ProtoField.new("Auction Cancel Message", "cboe.c1options.auctionfeed.pitch.v1.1.44.auctioncancelmessage", ftypes.STRING, nil, nil, nil, "Auction Cancel messages are used to disseminate the cancellation of an earlier Auction Notification message as a result of a user cancellation of the original order, a user modification request to change the price or increase the original order quantity, or a fading of the NBBO. A user request to modify the order price or to increase the original order quantity will result in a cancellation of the auction followed by a new Auction Notification message. Auction Cancel messages will not be issued for order quantity decrements.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.auction_notification_message = ProtoField.new("Auction Notification Message", "cboe.c1options.auctionfeed.pitch.v1.1.44.auctionnotificationmessage", ftypes.STRING, nil, nil, nil, "Auction Notification messages are used to disseminate order details of an auction. Auctions will be available for a defined period of time known as the exposure period.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.auction_summary_message = ProtoField.new("Auction Summary Message", "cboe.c1options.auctionfeed.pitch.v1.1.44.auctionsummarymessage", ftypes.STRING, nil, nil, nil, "Auction Summary messages are used to disseminate the results of the Opening and Re-Opening process. An Opening or Re-Opening Auction Summary message for each symbol is sent at the conclusion of the Opening or Re-Opening process and represents the Cboe opening price.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.auction_trade_message = ProtoField.new("Auction Trade Message", "cboe.c1options.auctionfeed.pitch.v1.1.44.auctiontrademessage", ftypes.STRING, nil, nil, nil, "Auction Trade messages are used to disseminate executions resulting from an options auction.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.constituent_symbol_mapping_message = ProtoField.new("Constituent Symbol Mapping Message", "cboe.c1options.auctionfeed.pitch.v1.1.44.constituentsymbolmappingmessage", ftypes.STRING, nil, nil, nil, "C1 Options Only. The Constituent Symbol Mapping message is used to communicate which options series (if any) are Constituent Series in a Volatility Settlement Special Opening Quote (SOQ). The message is identical to the Symbol Mapping message with the addition of the SOQ Identifier field, which is set to the CSMi symbol on which the final settlement SOQ value is disseminated. The Constituent Symbol Mapping message is sent as an unsequenced message with one message sent for each Constituent Series in a continuous loop as bandwidth allows.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.end_of_session_message = ProtoField.new("End Of Session Message", "cboe.c1options.auctionfeed.pitch.v1.1.44.endofsessionmessage", ftypes.STRING, nil, nil, nil, "The End of Session message is sent for each unit when the unit shuts down. No more auction messages will be delivered for this unit, but heartbeats from the unit may be received.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.options_auction_update_message = ProtoField.new("Options Auction Update Message", "cboe.c1options.auctionfeed.pitch.v1.1.44.optionsauctionupdatemessage", ftypes.STRING, nil, nil, nil, "Options Auction Update messages are used to disseminate price and size information and Composite Market bid and offer prices during Opening and Re-Opening (halt) auctions on the Cboe Options Exchange. Options Auction Update messages are sent every five seconds during an opening period provided that one of the field values has changed. When no values have changed, a message is sent once every 60 seconds.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.soq_strike_range_update_message = ProtoField.new("Soq Strike Range Update Message", "cboe.c1options.auctionfeed.pitch.v1.1.44.soqstrikerangeupdatemessage", ftypes.STRING, nil, nil, nil, "C1 Options Only. The SOQ Strike Range Update message is only available on the C1 Exchange. This message disseminates the minimum and maximum strike prices of the strike price range used to calculate the Special Opening Quote (SOQ) on a Volatility Settlement date. In the event that multiple distinct SOQ calculations occur on the same day, the applicable SOQ is differentiated by the SOQ Identifier field, which is set to the CSMi symbol on which the final settlement SOQ value is disseminated.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.symbol_mapping_message = ProtoField.new("Symbol Mapping Message", "cboe.c1options.auctionfeed.pitch.v1.1.44.symbolmappingmessage", ftypes.STRING, nil, nil, nil, "A Symbol Mapping message is used to map the 6 character multicast feed symbol field to an OSI symbol. These messages are sent continuously through the day at variable rates as bandwidth allows. Members who consume the Options Auction feed will be able to receive the full list of symbols in approximately 30 minutes.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.time_message = ProtoField.new("Time Message", "cboe.c1options.auctionfeed.pitch.v1.1.44.timemessage", ftypes.STRING, nil, nil, nil, "A Time message is immediately generated and sent when there is an Auction event for a given clock second. If there is no Auction event for a given clock second, then no Time message is sent for that second. All subsequent time offset fields for the same unit will use the new Time value as the base until another Time message is received for the same unit.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.time_reference_message = ProtoField.new("Time Reference Message", "cboe.c1options.auctionfeed.pitch.v1.1.44.timereferencemessage", ftypes.STRING, nil, nil, nil, "C1 Options Only. The Time Reference message is used to provide a midnight reference point for recipients of the feed. It is sent whenever the system starts up and when the system crosses a midnight boundary. All subsequent Time messages for the same unit will use the last Midnight Reference until another Time Reference message is received for that unit. The Time Reference message includes the Trade Date, so most other sequenced messages will not include that information. Time Reference messages will be included in a spin response.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.unit_clear_message = ProtoField.new("Unit Clear Message", "cboe.c1options.auctionfeed.pitch.v1.1.44.unitclearmessage", ftypes.STRING, nil, nil, nil, "The Unit Clear message instructs feed recipients to clear all orders for the Cboe book in the unit specified in the Sequenced Unit Header. This message will be sent at startup each day. It would also be distributed in certain recovery events such as a data center fail-over.")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.width_update_message = ProtoField.new("Width Update Message", "cboe.c1options.auctionfeed.pitch.v1.1.44.widthupdatemessage", ftypes.STRING, nil, nil, nil, "The Width Update message is used to communicate opening quote width multiplier. This message will be sent in the event that the exchange decides to change the quote width multiplier on a per underlying basis.")

-- Cboe C1Options AuctionFeed Pitch 1.1.44 Generated Fields
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.message_index = ProtoField.new("Message Index", "cboe.c1options.auctionfeed.pitch.v1.1.44.messageindex", ftypes.UINT16)
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "cboe.c1options.auctionfeed.pitch.v1.1.44.messagesequencenumber", ftypes.UINT64)
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.auction_end_time = ProtoField.new("Auction End Time", "cboe.c1options.auctionfeed.pitch.v1.1.44.auctionendtime", ftypes.UINT64)
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.timestamp = ProtoField.new("Timestamp", "cboe.c1options.auctionfeed.pitch.v1.1.44.timestamp", ftypes.UINT64)

-----------------------------------------------------------------------
-- Cboe C1Options AuctionFeed Pitch 1.1.44 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "DateTime Local", 2 },
  { 3, "DateTime Utc", 3 },
  { 4, "DateTime America/New York", 4 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
cboe_c1options_auctionfeed_pitch_v1_1_44.timestamp_format = 3

-- Offset of the source's zone from utc in seconds, as the reader states it
cboe_c1options_auctionfeed_pitch_v1_1_44.zone_offset = 0


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Cboe C1Options AuctionFeed Pitch 1.1.44 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.indexes = true
show.sequences = true

-- Register Cboe C1Options AuctionFeed Pitch 1.1.44 Show Options
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_cboe_c1options_auctionfeed_pitch_v1_1_44.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)
omi_cboe_c1options_auctionfeed_pitch_v1_1_44.prefs.zone_offset = Pref.string("America/New York Utc Offset", "", "Offset of America/New York from Utc, as +HH:MM. This protocol names that zone and not its offset: stated here, a time kept on its clock reads as an instant, and an instant reads on its clock")

-- Handle changed preferences
function omi_cboe_c1options_auctionfeed_pitch_v1_1_44.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_cboe_c1options_auctionfeed_pitch_v1_1_44.prefs.show_application_messages then
    show.application_messages = omi_cboe_c1options_auctionfeed_pitch_v1_1_44.prefs.show_application_messages
  end
  if show.headers ~= omi_cboe_c1options_auctionfeed_pitch_v1_1_44.prefs.show_headers then
    show.headers = omi_cboe_c1options_auctionfeed_pitch_v1_1_44.prefs.show_headers
  end
  if show.structs ~= omi_cboe_c1options_auctionfeed_pitch_v1_1_44.prefs.show_structs then
    show.structs = omi_cboe_c1options_auctionfeed_pitch_v1_1_44.prefs.show_structs
  end
  if show.indexes ~= omi_cboe_c1options_auctionfeed_pitch_v1_1_44.prefs.show_indexes then
    show.indexes = omi_cboe_c1options_auctionfeed_pitch_v1_1_44.prefs.show_indexes
  end
  if show.sequences ~= omi_cboe_c1options_auctionfeed_pitch_v1_1_44.prefs.show_sequences then
    show.sequences = omi_cboe_c1options_auctionfeed_pitch_v1_1_44.prefs.show_sequences
  end
  if cboe_c1options_auctionfeed_pitch_v1_1_44.timestamp_format ~= omi_cboe_c1options_auctionfeed_pitch_v1_1_44.prefs.timestamp_format then
    cboe_c1options_auctionfeed_pitch_v1_1_44.timestamp_format = omi_cboe_c1options_auctionfeed_pitch_v1_1_44.prefs.timestamp_format
  end
  local sign, hours, minutes = string.match(omi_cboe_c1options_auctionfeed_pitch_v1_1_44.prefs.zone_offset, "^%s*([+-]?)(%d%d?):?(%d?%d?)%s*$")

  cboe_c1options_auctionfeed_pitch_v1_1_44.zone_offset = 0

  if hours then
    cboe_c1options_auctionfeed_pitch_v1_1_44.zone_offset = tonumber(hours) * 3600 + (tonumber(minutes) or 0) * 60
  end

  if sign == "-" then
    cboe_c1options_auctionfeed_pitch_v1_1_44.zone_offset = -cboe_c1options_auctionfeed_pitch_v1_1_44.zone_offset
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
cboe_c1options_auctionfeed_pitch_v1_1_44.conversation = {}
cboe_c1options_auctionfeed_pitch_v1_1_44.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
cboe_c1options_auctionfeed_pitch_v1_1_44.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
cboe_c1options_auctionfeed_pitch_v1_1_44.conversation.data = function(packet)
  local key = cboe_c1options_auctionfeed_pitch_v1_1_44.conversation.key(packet)
  local data = cboe_c1options_auctionfeed_pitch_v1_1_44.conversation.flows[key]
  if data == nil then
    data = { midnight_reference = { last = nil, frames = {} }, time = { last = nil, frames = {} } }
    cboe_c1options_auctionfeed_pitch_v1_1_44.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
cboe_c1options_auctionfeed_pitch_v1_1_44.conversation.current = nil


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
-- Cboe C1Options AuctionFeed Pitch 1.1.44 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Auction End Offset: Nanosecond offset from last timestamp.

cboe_c1options_auctionfeed_pitch_v1_1_44.auction_end_offset = {}

-- Size: Auction End Offset
cboe_c1options_auctionfeed_pitch_v1_1_44.auction_end_offset.size = 4

-- Parse: Auction End Offset
cboe_c1options_auctionfeed_pitch_v1_1_44.auction_end_offset.parse = TvbRange.le_uint

-- Display: Auction End Offset
cboe_c1options_auctionfeed_pitch_v1_1_44.auction_end_offset.display = function(value)
  return "Auction End Offset: "..value
end

-- Dissect: Auction End Offset
cboe_c1options_auctionfeed_pitch_v1_1_44.auction_end_offset.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.auction_end_offset.size
  local range = buffer(offset, length)
  local value = cboe_c1options_auctionfeed_pitch_v1_1_44.auction_end_offset.parse(range)
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.auction_end_offset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.auction_end_offset, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Id: Day specific identifier assigned to this auction.

cboe_c1options_auctionfeed_pitch_v1_1_44.auction_id = {}

-- Size: Auction Id
cboe_c1options_auctionfeed_pitch_v1_1_44.auction_id.size = 8

-- Parse: Auction Id
cboe_c1options_auctionfeed_pitch_v1_1_44.auction_id.parse = TvbRange.le_uint64

-- Display: Auction Id
cboe_c1options_auctionfeed_pitch_v1_1_44.auction_id.display = function(value)
  return "Auction Id: "..value
end

-- Dissect: Auction Id
cboe_c1options_auctionfeed_pitch_v1_1_44.auction_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.auction_id.size
  local range = buffer(offset, length)
  local value = cboe_c1options_auctionfeed_pitch_v1_1_44.auction_id.parse(range)
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.auction_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.auction_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Only Price: Uncollared VMIM price computed on the queuing book only.

cboe_c1options_auctionfeed_pitch_v1_1_44.auction_only_price = {}

-- Size: Auction Only Price
cboe_c1options_auctionfeed_pitch_v1_1_44.auction_only_price.size = 8

-- Parse: Auction Only Price
cboe_c1options_auctionfeed_pitch_v1_1_44.auction_only_price.parse = TvbRange.le_uint64

-- Display: Auction Only Price
cboe_c1options_auctionfeed_pitch_v1_1_44.auction_only_price.display = function(value)
  return "Auction Only Price: "..value
end

-- Translate: Auction Only Price
cboe_c1options_auctionfeed_pitch_v1_1_44.auction_only_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Auction Only Price
cboe_c1options_auctionfeed_pitch_v1_1_44.auction_only_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.auction_only_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_auctionfeed_pitch_v1_1_44.auction_only_price.parse(range)
  local value = cboe_c1options_auctionfeed_pitch_v1_1_44.auction_only_price.translate(raw)
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.auction_only_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.auction_only_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Type: B = AIM, S = Solicitation Auction Mechanism, T = Step Up Mechanism (SUM), A = SUM
-- All or None.

cboe_c1options_auctionfeed_pitch_v1_1_44.auction_type = {}

-- Size: Auction Type
cboe_c1options_auctionfeed_pitch_v1_1_44.auction_type.size = 1

-- Parse: Auction Type
cboe_c1options_auctionfeed_pitch_v1_1_44.auction_type.parse = TvbRange.string

-- Display: Auction Type
cboe_c1options_auctionfeed_pitch_v1_1_44.auction_type.labels = {
  ["B"] = "Auction Type: Aim (B)",
  ["S"] = "Auction Type: Solicitation Auction Mechanism (S)",
  ["T"] = "Auction Type: Step Up Mechanism Sum (T)",
  ["A"] = "Auction Type: Sum All Or None (A)",
  ["G"] = "Auction Type: Gth Opening (G)",
  ["O"] = "Auction Type: Rth Opening (O)",
  ["H"] = "Auction Type: Halt Re Opening (H)",
  ["V"] = "Auction Type: Volatility Opening (V)",
}

cboe_c1options_auctionfeed_pitch_v1_1_44.auction_type.display = function(value)
  return cboe_c1options_auctionfeed_pitch_v1_1_44.auction_type.labels[value] or "Auction Type: Unknown("..value..")"
end

-- Dissect: Auction Type
cboe_c1options_auctionfeed_pitch_v1_1_44.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.auction_type.size
  local range = buffer(offset, length)
  local value = cboe_c1options_auctionfeed_pitch_v1_1_44.auction_type.parse(range)
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.auction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Contracts: Cumulative Buy contracts at the Reference Price and above.

cboe_c1options_auctionfeed_pitch_v1_1_44.buy_contracts = {}

-- Size: Buy Contracts
cboe_c1options_auctionfeed_pitch_v1_1_44.buy_contracts.size = 4

-- Parse: Buy Contracts
cboe_c1options_auctionfeed_pitch_v1_1_44.buy_contracts.parse = TvbRange.le_uint

-- Display: Buy Contracts
cboe_c1options_auctionfeed_pitch_v1_1_44.buy_contracts.display = function(value)
  return "Buy Contracts: "..value
end

-- Dissect: Buy Contracts
cboe_c1options_auctionfeed_pitch_v1_1_44.buy_contracts.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.buy_contracts.size
  local range = buffer(offset, length)
  local value = cboe_c1options_auctionfeed_pitch_v1_1_44.buy_contracts.parse(range)
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.buy_contracts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.buy_contracts, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Id: Optional user specified value attributed to this quote.

cboe_c1options_auctionfeed_pitch_v1_1_44.client_id = {}

-- Size: Client Id
cboe_c1options_auctionfeed_pitch_v1_1_44.client_id.size = 4

-- Display: Client Id
cboe_c1options_auctionfeed_pitch_v1_1_44.client_id.display = function(value)
  return "Client Id: "..value
end

-- Dissect: Client Id
cboe_c1options_auctionfeed_pitch_v1_1_44.client_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.client_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.client_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.client_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Composite Market Bid Price: Bid Price of the prevailing Composite Market.

cboe_c1options_auctionfeed_pitch_v1_1_44.composite_market_bid_price = {}

-- Size: Composite Market Bid Price
cboe_c1options_auctionfeed_pitch_v1_1_44.composite_market_bid_price.size = 8

-- Parse: Composite Market Bid Price
cboe_c1options_auctionfeed_pitch_v1_1_44.composite_market_bid_price.parse = TvbRange.le_uint64

-- Display: Composite Market Bid Price
cboe_c1options_auctionfeed_pitch_v1_1_44.composite_market_bid_price.display = function(value)
  return "Composite Market Bid Price: "..value
end

-- Translate: Composite Market Bid Price
cboe_c1options_auctionfeed_pitch_v1_1_44.composite_market_bid_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Composite Market Bid Price
cboe_c1options_auctionfeed_pitch_v1_1_44.composite_market_bid_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.composite_market_bid_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_auctionfeed_pitch_v1_1_44.composite_market_bid_price.parse(range)
  local value = cboe_c1options_auctionfeed_pitch_v1_1_44.composite_market_bid_price.translate(raw)
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.composite_market_bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.composite_market_bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Composite Market Offer Price: Offer Price of the prevailing Composite Market.

cboe_c1options_auctionfeed_pitch_v1_1_44.composite_market_offer_price = {}

-- Size: Composite Market Offer Price
cboe_c1options_auctionfeed_pitch_v1_1_44.composite_market_offer_price.size = 8

-- Parse: Composite Market Offer Price
cboe_c1options_auctionfeed_pitch_v1_1_44.composite_market_offer_price.parse = TvbRange.le_uint64

-- Display: Composite Market Offer Price
cboe_c1options_auctionfeed_pitch_v1_1_44.composite_market_offer_price.display = function(value)
  return "Composite Market Offer Price: "..value
end

-- Translate: Composite Market Offer Price
cboe_c1options_auctionfeed_pitch_v1_1_44.composite_market_offer_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Composite Market Offer Price
cboe_c1options_auctionfeed_pitch_v1_1_44.composite_market_offer_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.composite_market_offer_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_auctionfeed_pitch_v1_1_44.composite_market_offer_price.parse(range)
  local value = cboe_c1options_auctionfeed_pitch_v1_1_44.composite_market_offer_price.translate(raw)
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.composite_market_offer_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.composite_market_offer_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contracts: Number of contracts available in the auction.

cboe_c1options_auctionfeed_pitch_v1_1_44.contracts = {}

-- Size: Contracts
cboe_c1options_auctionfeed_pitch_v1_1_44.contracts.size = 4

-- Parse: Contracts
cboe_c1options_auctionfeed_pitch_v1_1_44.contracts.parse = TvbRange.le_uint

-- Display: Contracts
cboe_c1options_auctionfeed_pitch_v1_1_44.contracts.display = function(value)
  return "Contracts: "..value
end

-- Dissect: Contracts
cboe_c1options_auctionfeed_pitch_v1_1_44.contracts.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.contracts.size
  local range = buffer(offset, length)
  local value = cboe_c1options_auctionfeed_pitch_v1_1_44.contracts.parse(range)
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.contracts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.contracts, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Customer Indicator: N = Non-Customer, C = Customer.

cboe_c1options_auctionfeed_pitch_v1_1_44.customer_indicator = {}

-- Size: Customer Indicator
cboe_c1options_auctionfeed_pitch_v1_1_44.customer_indicator.size = 1

-- Parse: Customer Indicator
cboe_c1options_auctionfeed_pitch_v1_1_44.customer_indicator.parse = TvbRange.string

-- Display: Customer Indicator
cboe_c1options_auctionfeed_pitch_v1_1_44.customer_indicator.labels = {
  ["N"] = "Customer Indicator: Non Customer (N)",
  ["C"] = "Customer Indicator: Customer (C)",
}

cboe_c1options_auctionfeed_pitch_v1_1_44.customer_indicator.display = function(value)
  return cboe_c1options_auctionfeed_pitch_v1_1_44.customer_indicator.labels[value] or "Customer Indicator: Unknown("..value..")"
end

-- Dissect: Customer Indicator
cboe_c1options_auctionfeed_pitch_v1_1_44.customer_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.customer_indicator.size
  local range = buffer(offset, length)
  local value = cboe_c1options_auctionfeed_pitch_v1_1_44.customer_indicator.parse(range)
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.customer_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.customer_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Epoch Time: C1 Only. Number of whole seconds since the Epoch (midnight January 1, 1970 UTC).

cboe_c1options_auctionfeed_pitch_v1_1_44.epoch_time = {}

-- Size: Epoch Time
cboe_c1options_auctionfeed_pitch_v1_1_44.epoch_time.size = 4

-- Parse: Epoch Time
cboe_c1options_auctionfeed_pitch_v1_1_44.epoch_time.parse = TvbRange.le_uint

-- Dissect: Epoch Time
cboe_c1options_auctionfeed_pitch_v1_1_44.epoch_time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.epoch_time.size
  local range = buffer(offset, length)
  local value = cboe_c1options_auctionfeed_pitch_v1_1_44.epoch_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.epoch_time
  if cboe_c1options_auctionfeed_pitch_v1_1_44.timestamp_format == 3 then field = omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.epoch_time_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Execution Id: Day specific identifier assigned to this execution.

cboe_c1options_auctionfeed_pitch_v1_1_44.execution_id = {}

-- Size: Execution Id
cboe_c1options_auctionfeed_pitch_v1_1_44.execution_id.size = 8

-- Parse: Execution Id
cboe_c1options_auctionfeed_pitch_v1_1_44.execution_id.parse = TvbRange.le_uint64

-- Display: Execution Id
cboe_c1options_auctionfeed_pitch_v1_1_44.execution_id.display = function(value)
  return "Execution Id: "..value
end

-- Dissect: Execution Id
cboe_c1options_auctionfeed_pitch_v1_1_44.execution_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.execution_id.size
  local range = buffer(offset, length)
  local value = cboe_c1options_auctionfeed_pitch_v1_1_44.execution_id.parse(range)
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.execution_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.execution_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expanded Symbol: Symbol right padded with spaces.

cboe_c1options_auctionfeed_pitch_v1_1_44.expanded_symbol = {}

-- Size: Expanded Symbol
cboe_c1options_auctionfeed_pitch_v1_1_44.expanded_symbol.size = 8

-- Display: Expanded Symbol
cboe_c1options_auctionfeed_pitch_v1_1_44.expanded_symbol.display = function(value)
  return "Expanded Symbol: "..value
end

-- Dissect: Expanded Symbol
cboe_c1options_auctionfeed_pitch_v1_1_44.expanded_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.expanded_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.expanded_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.expanded_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Feed Symbol: Symbol right padded with spaces.

cboe_c1options_auctionfeed_pitch_v1_1_44.feed_symbol = {}

-- Size: Feed Symbol
cboe_c1options_auctionfeed_pitch_v1_1_44.feed_symbol.size = 6

-- Display: Feed Symbol
cboe_c1options_auctionfeed_pitch_v1_1_44.feed_symbol.display = function(value)
  return "Feed Symbol: "..value
end

-- Dissect: Feed Symbol
cboe_c1options_auctionfeed_pitch_v1_1_44.feed_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.feed_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.feed_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.feed_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Indicative Price: Collared VMIM price computed on the combined queueing book and the continuous
-- book. Equal to Reference Price for options that do not have a GTH trading session.

cboe_c1options_auctionfeed_pitch_v1_1_44.indicative_price = {}

-- Size: Indicative Price
cboe_c1options_auctionfeed_pitch_v1_1_44.indicative_price.size = 8

-- Parse: Indicative Price
cboe_c1options_auctionfeed_pitch_v1_1_44.indicative_price.parse = TvbRange.le_uint64

-- Display: Indicative Price
cboe_c1options_auctionfeed_pitch_v1_1_44.indicative_price.display = function(value)
  return "Indicative Price: "..value
end

-- Translate: Indicative Price
cboe_c1options_auctionfeed_pitch_v1_1_44.indicative_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Indicative Price
cboe_c1options_auctionfeed_pitch_v1_1_44.indicative_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.indicative_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_auctionfeed_pitch_v1_1_44.indicative_price.parse(range)
  local value = cboe_c1options_auctionfeed_pitch_v1_1_44.indicative_price.translate(raw)
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.indicative_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.indicative_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Length: Length of entire block of messages. Includes this header and Message Count messages to
-- follow

cboe_c1options_auctionfeed_pitch_v1_1_44.length = {}

-- Size: Length
cboe_c1options_auctionfeed_pitch_v1_1_44.length.size = 2

-- Parse: Length
cboe_c1options_auctionfeed_pitch_v1_1_44.length.parse = TvbRange.le_uint

-- Display: Length
cboe_c1options_auctionfeed_pitch_v1_1_44.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
cboe_c1options_auctionfeed_pitch_v1_1_44.length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.length.size
  local range = buffer(offset, length)
  local value = cboe_c1options_auctionfeed_pitch_v1_1_44.length.parse(range)
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lower Strike Price: SOQ lower strike price.

cboe_c1options_auctionfeed_pitch_v1_1_44.lower_strike_price = {}

-- Size: Lower Strike Price
cboe_c1options_auctionfeed_pitch_v1_1_44.lower_strike_price.size = 8

-- Parse: Lower Strike Price
cboe_c1options_auctionfeed_pitch_v1_1_44.lower_strike_price.parse = TvbRange.le_uint64

-- Display: Lower Strike Price
cboe_c1options_auctionfeed_pitch_v1_1_44.lower_strike_price.display = function(value)
  return "Lower Strike Price: "..value
end

-- Translate: Lower Strike Price
cboe_c1options_auctionfeed_pitch_v1_1_44.lower_strike_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Lower Strike Price
cboe_c1options_auctionfeed_pitch_v1_1_44.lower_strike_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.lower_strike_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_auctionfeed_pitch_v1_1_44.lower_strike_price.parse(range)
  local value = cboe_c1options_auctionfeed_pitch_v1_1_44.lower_strike_price.translate(raw)
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.lower_strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.lower_strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

cboe_c1options_auctionfeed_pitch_v1_1_44.message_count = {}

-- Size: Message Count
cboe_c1options_auctionfeed_pitch_v1_1_44.message_count.size = 1

-- Parse: Message Count
cboe_c1options_auctionfeed_pitch_v1_1_44.message_count.parse = TvbRange.uint

-- Display: Message Count
cboe_c1options_auctionfeed_pitch_v1_1_44.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
cboe_c1options_auctionfeed_pitch_v1_1_44.message_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.message_count.size
  local range = buffer(offset, length)
  local value = cboe_c1options_auctionfeed_pitch_v1_1_44.message_count.parse(range)
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Current Pitch message length

cboe_c1options_auctionfeed_pitch_v1_1_44.message_length = {}

-- Size: Message Length
cboe_c1options_auctionfeed_pitch_v1_1_44.message_length.size = 1

-- Parse: Message Length
cboe_c1options_auctionfeed_pitch_v1_1_44.message_length.parse = TvbRange.uint

-- Display: Message Length
cboe_c1options_auctionfeed_pitch_v1_1_44.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
cboe_c1options_auctionfeed_pitch_v1_1_44.message_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.message_length.size
  local range = buffer(offset, length)
  local value = cboe_c1options_auctionfeed_pitch_v1_1_44.message_length.parse(range)
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

cboe_c1options_auctionfeed_pitch_v1_1_44.message_type = {}

-- Size: Message Type
cboe_c1options_auctionfeed_pitch_v1_1_44.message_type.size = 1

-- Parse: Message Type
cboe_c1options_auctionfeed_pitch_v1_1_44.message_type.parse = TvbRange.uint

-- Display: Message Type
cboe_c1options_auctionfeed_pitch_v1_1_44.message_type.display = function(value)
  if value == 0xB1 then
    return "Message Type: Time Reference Message (0xB1)"
  end
  if value == 0x20 then
    return "Message Type: Time Message (0x20)"
  end
  if value == 0x97 then
    return "Message Type: Unit Clear Message (0x97)"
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
  if value == 0xD2 then
    return "Message Type: Width Update Message (0xD2)"
  end
  if value == 0x2E then
    return "Message Type: Symbol Mapping Message (0x2E)"
  end
  if value == 0x2D then
    return "Message Type: End Of Session Message (0x2D)"
  end
  if value == 0x9D then
    return "Message Type: Soq Strike Range Update Message (0x9D)"
  end
  if value == 0x9E then
    return "Message Type: Constituent Symbol Mapping Message (0x9E)"
  end

  return "Message Type: Unknown("..string.format("0x%02X", value)..")"
end

-- Dissect: Message Type
cboe_c1options_auctionfeed_pitch_v1_1_44.message_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.message_type.size
  local range = buffer(offset, length)
  local value = cboe_c1options_auctionfeed_pitch_v1_1_44.message_type.parse(range)
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Midnight Reference: Midnight Eastern time reference time for subsequent Time messages, expressed
-- as number of whole seconds since the Epoch (midnight January 1, 1970 UTC).

cboe_c1options_auctionfeed_pitch_v1_1_44.midnight_reference = {}

-- Size: Midnight Reference
cboe_c1options_auctionfeed_pitch_v1_1_44.midnight_reference.size = 4

-- Parse: Midnight Reference
cboe_c1options_auctionfeed_pitch_v1_1_44.midnight_reference.parse = TvbRange.le_uint

-- Store: Midnight Reference
cboe_c1options_auctionfeed_pitch_v1_1_44.midnight_reference.current = nil

-- Generated: Midnight Reference
cboe_c1options_auctionfeed_pitch_v1_1_44.midnight_reference.generated = function(value, range, packet, parent)
  -- The preference picks the field declared in its time base
  local field = omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.midnight_reference
  if cboe_c1options_auctionfeed_pitch_v1_1_44.timestamp_format == 3 then field = omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.midnight_reference_utc end
  local midnight_reference = tree.add(parent, field, range, NSTime.new(value, 0))
  tree.set_generated(midnight_reference)
end

-- Dissect: Midnight Reference
cboe_c1options_auctionfeed_pitch_v1_1_44.midnight_reference.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.midnight_reference.size
  local range = buffer(offset, length)
  local value = cboe_c1options_auctionfeed_pitch_v1_1_44.midnight_reference.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.midnight_reference
  if cboe_c1options_auctionfeed_pitch_v1_1_44.timestamp_format == 3 then field = omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.midnight_reference_utc end

  local seconds = value

  -- Read on America/New York's clock: the instant moved by the offset the reader states for it
  if cboe_c1options_auctionfeed_pitch_v1_1_44.timestamp_format == 4 and cboe_c1options_auctionfeed_pitch_v1_1_44.zone_offset ~= 0 then
    local clock = seconds + cboe_c1options_auctionfeed_pitch_v1_1_44.zone_offset
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Midnight Reference: "..os.date("!%Y-%m-%d %H:%M:%S", clock).." America/New York")
    return offset + length, value
  end

  tree.add(parent, field, range, NSTime.new(seconds, 0))

  return offset + length, value
end

-- ***********************************************************************
-- Multiplier: Width multiplier.

cboe_c1options_auctionfeed_pitch_v1_1_44.multiplier = {}

-- Size: Multiplier
cboe_c1options_auctionfeed_pitch_v1_1_44.multiplier.size = 4

-- Parse: Multiplier
cboe_c1options_auctionfeed_pitch_v1_1_44.multiplier.parse = TvbRange.le_uint

-- Display: Multiplier
cboe_c1options_auctionfeed_pitch_v1_1_44.multiplier.display = function(value)
  return "Multiplier: "..value
end

-- Translate: Multiplier
cboe_c1options_auctionfeed_pitch_v1_1_44.multiplier.translate = function(raw)
  return raw/10
end

-- Dissect: Multiplier
cboe_c1options_auctionfeed_pitch_v1_1_44.multiplier.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.multiplier.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_auctionfeed_pitch_v1_1_44.multiplier.parse(range)
  local value = cboe_c1options_auctionfeed_pitch_v1_1_44.multiplier.translate(raw)
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.multiplier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Opening Condition: O = Would open, Q = Need quote to open, B = Need more buyers (C1 Only), S =
-- Need more sellers (C1 Only), C = Crossed Composite Market.

cboe_c1options_auctionfeed_pitch_v1_1_44.opening_condition = {}

-- Size: Opening Condition
cboe_c1options_auctionfeed_pitch_v1_1_44.opening_condition.size = 1

-- Parse: Opening Condition
cboe_c1options_auctionfeed_pitch_v1_1_44.opening_condition.parse = TvbRange.string

-- Display: Opening Condition
cboe_c1options_auctionfeed_pitch_v1_1_44.opening_condition.labels = {
  ["O"] = "Opening Condition: Would Open (O)",
  ["Q"] = "Opening Condition: Need Quote To Open (Q)",
  ["B"] = "Opening Condition: Need More Buyers (B)",
  ["S"] = "Opening Condition: Need More Sellers (S)",
  ["C"] = "Opening Condition: Crossed Composite Market (C)",
}

cboe_c1options_auctionfeed_pitch_v1_1_44.opening_condition.display = function(value)
  return cboe_c1options_auctionfeed_pitch_v1_1_44.opening_condition.labels[value] or "Opening Condition: Unknown("..value..")"
end

-- Dissect: Opening Condition
cboe_c1options_auctionfeed_pitch_v1_1_44.opening_condition.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.opening_condition.size
  local range = buffer(offset, length)
  local value = cboe_c1options_auctionfeed_pitch_v1_1_44.opening_condition.parse(range)
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.opening_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.opening_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Osi Symbol: OSI Symbol.

cboe_c1options_auctionfeed_pitch_v1_1_44.osi_symbol = {}

-- Size: Osi Symbol
cboe_c1options_auctionfeed_pitch_v1_1_44.osi_symbol.size = 21

-- Display: Osi Symbol
cboe_c1options_auctionfeed_pitch_v1_1_44.osi_symbol.display = function(value)
  return "Osi Symbol: "..value
end

-- Dissect: Osi Symbol
cboe_c1options_auctionfeed_pitch_v1_1_44.osi_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.osi_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.osi_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.osi_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Id: Executing Broker (optional) of firm attributed to this quote.

cboe_c1options_auctionfeed_pitch_v1_1_44.participant_id = {}

-- Size: Participant Id
cboe_c1options_auctionfeed_pitch_v1_1_44.participant_id.size = 4

-- Display: Participant Id
cboe_c1options_auctionfeed_pitch_v1_1_44.participant_id.display = function(value)
  return "Participant Id: "..value
end

-- Dissect: Participant Id
cboe_c1options_auctionfeed_pitch_v1_1_44.participant_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.participant_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: For SUM this will reflect the NBBO price of the opposite side of the auction at the time
-- of entry. For AIM on EDGX, Price will be the auction start price. For SPX/SPXW AIM on C1, Price
-- will be the auction start price, otherwise 0. For SAM, this will reflect the limit price
-- specified on the order.

cboe_c1options_auctionfeed_pitch_v1_1_44.price = {}

-- Size: Price
cboe_c1options_auctionfeed_pitch_v1_1_44.price.size = 8

-- Parse: Price
cboe_c1options_auctionfeed_pitch_v1_1_44.price.parse = TvbRange.le_uint64

-- Display: Price
cboe_c1options_auctionfeed_pitch_v1_1_44.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
cboe_c1options_auctionfeed_pitch_v1_1_44.price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Price
cboe_c1options_auctionfeed_pitch_v1_1_44.price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_auctionfeed_pitch_v1_1_44.price.parse(range)
  local value = cboe_c1options_auctionfeed_pitch_v1_1_44.price.translate(raw)
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity: Cumulative number of contracts executed during the auction.

cboe_c1options_auctionfeed_pitch_v1_1_44.quantity = {}

-- Size: Quantity
cboe_c1options_auctionfeed_pitch_v1_1_44.quantity.size = 4

-- Parse: Quantity
cboe_c1options_auctionfeed_pitch_v1_1_44.quantity.parse = TvbRange.le_uint

-- Display: Quantity
cboe_c1options_auctionfeed_pitch_v1_1_44.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
cboe_c1options_auctionfeed_pitch_v1_1_44.quantity.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.quantity.size
  local range = buffer(offset, length)
  local value = cboe_c1options_auctionfeed_pitch_v1_1_44.quantity.parse(range)
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Price: Collared VMIM price computed on the queuing book only.

cboe_c1options_auctionfeed_pitch_v1_1_44.reference_price = {}

-- Size: Reference Price
cboe_c1options_auctionfeed_pitch_v1_1_44.reference_price.size = 8

-- Parse: Reference Price
cboe_c1options_auctionfeed_pitch_v1_1_44.reference_price.parse = TvbRange.le_uint64

-- Display: Reference Price
cboe_c1options_auctionfeed_pitch_v1_1_44.reference_price.display = function(value)
  return "Reference Price: "..value
end

-- Translate: Reference Price
cboe_c1options_auctionfeed_pitch_v1_1_44.reference_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Reference Price
cboe_c1options_auctionfeed_pitch_v1_1_44.reference_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.reference_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_auctionfeed_pitch_v1_1_44.reference_price.parse(range)
  local value = cboe_c1options_auctionfeed_pitch_v1_1_44.reference_price.translate(raw)
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sell Contracts: Cumulative Sell contracts at the Reference Price and below.

cboe_c1options_auctionfeed_pitch_v1_1_44.sell_contracts = {}

-- Size: Sell Contracts
cboe_c1options_auctionfeed_pitch_v1_1_44.sell_contracts.size = 4

-- Parse: Sell Contracts
cboe_c1options_auctionfeed_pitch_v1_1_44.sell_contracts.parse = TvbRange.le_uint

-- Display: Sell Contracts
cboe_c1options_auctionfeed_pitch_v1_1_44.sell_contracts.display = function(value)
  return "Sell Contracts: "..value
end

-- Dissect: Sell Contracts
cboe_c1options_auctionfeed_pitch_v1_1_44.sell_contracts.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.sell_contracts.size
  local range = buffer(offset, length)
  local value = cboe_c1options_auctionfeed_pitch_v1_1_44.sell_contracts.parse(range)
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.sell_contracts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.sell_contracts, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence: Sequence Number of the first message to follow this header

cboe_c1options_auctionfeed_pitch_v1_1_44.sequence = {}

-- Size: Sequence
cboe_c1options_auctionfeed_pitch_v1_1_44.sequence.size = 4

-- Parse: Sequence
cboe_c1options_auctionfeed_pitch_v1_1_44.sequence.parse = TvbRange.le_uint

-- Display: Sequence
cboe_c1options_auctionfeed_pitch_v1_1_44.sequence.display = function(value)
  return "Sequence: "..value
end

-- Dissect: Sequence
cboe_c1options_auctionfeed_pitch_v1_1_44.sequence.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.sequence.size
  local range = buffer(offset, length)
  local value = cboe_c1options_auctionfeed_pitch_v1_1_44.sequence.parse(range)
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: B = Buy Side, S = Sell Side.

cboe_c1options_auctionfeed_pitch_v1_1_44.side = {}

-- Size: Side
cboe_c1options_auctionfeed_pitch_v1_1_44.side.size = 1

-- Parse: Side
cboe_c1options_auctionfeed_pitch_v1_1_44.side.parse = TvbRange.string

-- Display: Side
cboe_c1options_auctionfeed_pitch_v1_1_44.side.labels = {
  ["B"] = "Side: Buy Side (B)",
  ["S"] = "Side: Sell Side (S)",
}

cboe_c1options_auctionfeed_pitch_v1_1_44.side.display = function(value)
  return cboe_c1options_auctionfeed_pitch_v1_1_44.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
cboe_c1options_auctionfeed_pitch_v1_1_44.side.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.side.size
  local range = buffer(offset, length)
  local value = cboe_c1options_auctionfeed_pitch_v1_1_44.side.parse(range)
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Soq Identifier: Dissemination symbol of the final SOQ right padded with spaces.

cboe_c1options_auctionfeed_pitch_v1_1_44.soq_identifier = {}

-- Size: Soq Identifier
cboe_c1options_auctionfeed_pitch_v1_1_44.soq_identifier.size = 20

-- Display: Soq Identifier
cboe_c1options_auctionfeed_pitch_v1_1_44.soq_identifier.display = function(value)
  return "Soq Identifier: "..value
end

-- Dissect: Soq Identifier
cboe_c1options_auctionfeed_pitch_v1_1_44.soq_identifier.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.soq_identifier.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.soq_identifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.soq_identifier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Symbol right padded with spaces.

cboe_c1options_auctionfeed_pitch_v1_1_44.symbol = {}

-- Size: Symbol
cboe_c1options_auctionfeed_pitch_v1_1_44.symbol.size = 6

-- Display: Symbol
cboe_c1options_auctionfeed_pitch_v1_1_44.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
cboe_c1options_auctionfeed_pitch_v1_1_44.symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Condition: N = Normal, C = Closing Only.

cboe_c1options_auctionfeed_pitch_v1_1_44.symbol_condition = {}

-- Size: Symbol Condition
cboe_c1options_auctionfeed_pitch_v1_1_44.symbol_condition.size = 1

-- Parse: Symbol Condition
cboe_c1options_auctionfeed_pitch_v1_1_44.symbol_condition.parse = TvbRange.string

-- Display: Symbol Condition
cboe_c1options_auctionfeed_pitch_v1_1_44.symbol_condition.labels = {
  ["N"] = "Symbol Condition: Normal (N)",
  ["C"] = "Symbol Condition: Closing Only (C)",
}

cboe_c1options_auctionfeed_pitch_v1_1_44.symbol_condition.display = function(value)
  return cboe_c1options_auctionfeed_pitch_v1_1_44.symbol_condition.labels[value] or "Symbol Condition: Unknown("..value..")"
end

-- Dissect: Symbol Condition
cboe_c1options_auctionfeed_pitch_v1_1_44.symbol_condition.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.symbol_condition.size
  local range = buffer(offset, length)
  local value = cboe_c1options_auctionfeed_pitch_v1_1_44.symbol_condition.parse(range)
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.symbol_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.symbol_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time: Number of whole seconds elapsed since the start of the current Eastern Time calendar day,
-- derived by converting the current Eastern wall clock time (HH:MM:SS) to seconds.

cboe_c1options_auctionfeed_pitch_v1_1_44.time = {}

-- Size: Time
cboe_c1options_auctionfeed_pitch_v1_1_44.time.size = 4

-- Parse: Time
cboe_c1options_auctionfeed_pitch_v1_1_44.time.parse = TvbRange.le_uint

-- Store: Time
cboe_c1options_auctionfeed_pitch_v1_1_44.time.current = nil

-- Generated: Time
cboe_c1options_auctionfeed_pitch_v1_1_44.time.generated = function(value, range, packet, parent)
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.time.display(value)
  local time = tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.time, range, value, display)
  tree.set_generated(time)
end

-- Display: Time
cboe_c1options_auctionfeed_pitch_v1_1_44.time.display = function(value)
  return "Time: "..value
end

-- Dissect: Time
cboe_c1options_auctionfeed_pitch_v1_1_44.time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.time.size
  local range = buffer(offset, length)
  local value = cboe_c1options_auctionfeed_pitch_v1_1_44.time.parse(range)
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time Offset: Nanosecond offset from last unit timestamp.

cboe_c1options_auctionfeed_pitch_v1_1_44.time_offset = {}

-- Size: Time Offset
cboe_c1options_auctionfeed_pitch_v1_1_44.time_offset.size = 4

-- Parse: Time Offset
cboe_c1options_auctionfeed_pitch_v1_1_44.time_offset.parse = TvbRange.le_uint

-- Display: Time Offset
cboe_c1options_auctionfeed_pitch_v1_1_44.time_offset.display = function(value)
  return "Time Offset: "..value
end

-- Dissect: Time Offset
cboe_c1options_auctionfeed_pitch_v1_1_44.time_offset.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.time_offset.size
  local range = buffer(offset, length)
  local value = cboe_c1options_auctionfeed_pitch_v1_1_44.time_offset.parse(range)
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.time_offset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.time_offset, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Date: Current Trade Date.

cboe_c1options_auctionfeed_pitch_v1_1_44.trade_date = {}

-- Size: Trade Date
cboe_c1options_auctionfeed_pitch_v1_1_44.trade_date.size = 4

-- Parse: Trade Date
cboe_c1options_auctionfeed_pitch_v1_1_44.trade_date.parse = TvbRange.le_uint

-- Display: Trade Date
cboe_c1options_auctionfeed_pitch_v1_1_44.trade_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Trade Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Trade Date
cboe_c1options_auctionfeed_pitch_v1_1_44.trade_date.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.trade_date.size
  local range = buffer(offset, length)
  local value = cboe_c1options_auctionfeed_pitch_v1_1_44.trade_date.parse(range)
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.trade_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.trade_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying: Symbol of underlying instrument right padded with spaces.

cboe_c1options_auctionfeed_pitch_v1_1_44.underlying = {}

-- Size: Underlying
cboe_c1options_auctionfeed_pitch_v1_1_44.underlying.size = 8

-- Display: Underlying
cboe_c1options_auctionfeed_pitch_v1_1_44.underlying.display = function(value)
  return "Underlying: "..value
end

-- Dissect: Underlying
cboe_c1options_auctionfeed_pitch_v1_1_44.underlying.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.underlying.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.underlying.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.underlying, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unit: Unit that applies to messages included in this header

cboe_c1options_auctionfeed_pitch_v1_1_44.unit = {}

-- Size: Unit
cboe_c1options_auctionfeed_pitch_v1_1_44.unit.size = 1

-- Parse: Unit
cboe_c1options_auctionfeed_pitch_v1_1_44.unit.parse = TvbRange.uint

-- Display: Unit
cboe_c1options_auctionfeed_pitch_v1_1_44.unit.display = function(value)
  return "Unit: "..value
end

-- Dissect: Unit
cboe_c1options_auctionfeed_pitch_v1_1_44.unit.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.unit.size
  local range = buffer(offset, length)
  local value = cboe_c1options_auctionfeed_pitch_v1_1_44.unit.parse(range)
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.unit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Upper Strike Price: SOQ upper strike price.

cboe_c1options_auctionfeed_pitch_v1_1_44.upper_strike_price = {}

-- Size: Upper Strike Price
cboe_c1options_auctionfeed_pitch_v1_1_44.upper_strike_price.size = 8

-- Parse: Upper Strike Price
cboe_c1options_auctionfeed_pitch_v1_1_44.upper_strike_price.parse = TvbRange.le_uint64

-- Display: Upper Strike Price
cboe_c1options_auctionfeed_pitch_v1_1_44.upper_strike_price.display = function(value)
  return "Upper Strike Price: "..value
end

-- Translate: Upper Strike Price
cboe_c1options_auctionfeed_pitch_v1_1_44.upper_strike_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Upper Strike Price
cboe_c1options_auctionfeed_pitch_v1_1_44.upper_strike_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.upper_strike_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_auctionfeed_pitch_v1_1_44.upper_strike_price.parse(range)
  local value = cboe_c1options_auctionfeed_pitch_v1_1_44.upper_strike_price.translate(raw)
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.upper_strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.upper_strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Width Type: Q = Max Quote Width, R = Regular, V = Volatility.

cboe_c1options_auctionfeed_pitch_v1_1_44.width_type = {}

-- Size: Width Type
cboe_c1options_auctionfeed_pitch_v1_1_44.width_type.size = 1

-- Parse: Width Type
cboe_c1options_auctionfeed_pitch_v1_1_44.width_type.parse = TvbRange.string

-- Display: Width Type
cboe_c1options_auctionfeed_pitch_v1_1_44.width_type.labels = {
  ["Q"] = "Width Type: Max Quote Width (Q)",
  ["R"] = "Width Type: Regular (R)",
  ["V"] = "Width Type: Volatility (V)",
}

cboe_c1options_auctionfeed_pitch_v1_1_44.width_type.display = function(value)
  return cboe_c1options_auctionfeed_pitch_v1_1_44.width_type.labels[value] or "Width Type: Unknown("..value..")"
end

-- Dissect: Width Type
cboe_c1options_auctionfeed_pitch_v1_1_44.width_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.width_type.size
  local range = buffer(offset, length)
  local value = cboe_c1options_auctionfeed_pitch_v1_1_44.width_type.parse(range)
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.width_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.width_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction End Time

cboe_c1options_auctionfeed_pitch_v1_1_44.auction_end_time = {}

-- Translate: Auction End Time
cboe_c1options_auctionfeed_pitch_v1_1_44.auction_end_time.translate = function(auction_end_offset, stored_midnight_reference, stored_time)
  return (UInt64.new(stored_midnight_reference) + stored_time) * 1000000000 + auction_end_offset
end

-- Display: Auction End Time
cboe_c1options_auctionfeed_pitch_v1_1_44.auction_end_time.display = function(auction_end_offset, stored_midnight_reference, stored_time)
  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_midnight_reference + stored_time + math.floor(auction_end_offset / 1000000000)
  local fraction = auction_end_offset % 1000000000

  local format = cboe_c1options_auctionfeed_pitch_v1_1_44.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Auction End Time: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Auction End Time
cboe_c1options_auctionfeed_pitch_v1_1_44.auction_end_time.composite = function(buffer, offset, stored_midnight_reference, stored_time, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.auction_end_offset.size
  local range = buffer(offset, length)
  local auction_end_offset = range:le_uint()
  local value = cboe_c1options_auctionfeed_pitch_v1_1_44.auction_end_time.translate(auction_end_offset, stored_midnight_reference, stored_time)
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.auction_end_time.display(auction_end_offset, stored_midnight_reference, stored_time)
  parent = tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.auction_end_time, range, value, display)

  cboe_c1options_auctionfeed_pitch_v1_1_44.time.generated(stored_time, range, packet, parent)

  display = cboe_c1options_auctionfeed_pitch_v1_1_44.auction_end_offset.display(auction_end_offset)
  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.auction_end_offset, range, auction_end_offset, display)

  return offset + length, value
end

-- Dissect: Auction End Time
cboe_c1options_auctionfeed_pitch_v1_1_44.auction_end_time.dissect = function(buffer, offset, packet, parent)
  local stored_midnight_reference = cboe_c1options_auctionfeed_pitch_v1_1_44.midnight_reference.current
  local stored_time = cboe_c1options_auctionfeed_pitch_v1_1_44.time.current

  if stored_midnight_reference ~= nil and stored_time ~= nil then
    return cboe_c1options_auctionfeed_pitch_v1_1_44.auction_end_time.composite(buffer, offset, stored_midnight_reference, stored_time, packet, parent)
  end

  return cboe_c1options_auctionfeed_pitch_v1_1_44.auction_end_offset.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Timestamp

cboe_c1options_auctionfeed_pitch_v1_1_44.timestamp = {}

-- Translate: Timestamp
cboe_c1options_auctionfeed_pitch_v1_1_44.timestamp.translate = function(time_offset, stored_midnight_reference, stored_time)
  return (UInt64.new(stored_midnight_reference) + stored_time) * 1000000000 + time_offset
end

-- Display: Timestamp
cboe_c1options_auctionfeed_pitch_v1_1_44.timestamp.display = function(time_offset, stored_midnight_reference, stored_time)
  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_midnight_reference + stored_time + math.floor(time_offset / 1000000000)
  local fraction = time_offset % 1000000000

  local format = cboe_c1options_auctionfeed_pitch_v1_1_44.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Timestamp: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
cboe_c1options_auctionfeed_pitch_v1_1_44.timestamp.composite = function(buffer, offset, stored_midnight_reference, stored_time, packet, parent)
  local length = cboe_c1options_auctionfeed_pitch_v1_1_44.time_offset.size
  local range = buffer(offset, length)
  local time_offset = range:le_uint()
  local value = cboe_c1options_auctionfeed_pitch_v1_1_44.timestamp.translate(time_offset, stored_midnight_reference, stored_time)
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.timestamp.display(time_offset, stored_midnight_reference, stored_time)
  parent = tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.timestamp, range, value, display)

  cboe_c1options_auctionfeed_pitch_v1_1_44.time.generated(stored_time, range, packet, parent)

  display = cboe_c1options_auctionfeed_pitch_v1_1_44.time_offset.display(time_offset)
  tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.time_offset, range, time_offset, display)

  return offset + length, value
end

-- Dissect: Timestamp
cboe_c1options_auctionfeed_pitch_v1_1_44.timestamp.dissect = function(buffer, offset, packet, parent)
  local stored_midnight_reference = cboe_c1options_auctionfeed_pitch_v1_1_44.midnight_reference.current
  local stored_time = cboe_c1options_auctionfeed_pitch_v1_1_44.time.current

  if stored_midnight_reference ~= nil and stored_time ~= nil then
    return cboe_c1options_auctionfeed_pitch_v1_1_44.timestamp.composite(buffer, offset, stored_midnight_reference, stored_time, packet, parent)
  end

  return cboe_c1options_auctionfeed_pitch_v1_1_44.time_offset.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Cboe C1Options AuctionFeed Pitch 1.1.44
-----------------------------------------------------------------------

-- ***********************************************************************
-- Constituent Symbol Mapping Message: C1 Options Only. The Constituent Symbol Mapping message is
-- used to communicate which options series (if any) are Constituent Series in a Volatility
-- Settlement Special Opening Quote (SOQ). The message is identical to the Symbol Mapping message
-- with the addition of the SOQ Identifier field, which is set to the CSMi symbol on which the final
-- settlement SOQ value is disseminated. The Constituent Symbol Mapping message is sent as an
-- unsequenced message with one message sent for each Constituent Series in a continuous loop as
-- bandwidth allows.

cboe_c1options_auctionfeed_pitch_v1_1_44.constituent_symbol_mapping_message = {}

-- Size: Constituent Symbol Mapping Message
cboe_c1options_auctionfeed_pitch_v1_1_44.constituent_symbol_mapping_message.size =
  cboe_c1options_auctionfeed_pitch_v1_1_44.feed_symbol.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.osi_symbol.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.symbol_condition.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.underlying.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.soq_identifier.size

-- Display: Constituent Symbol Mapping Message
cboe_c1options_auctionfeed_pitch_v1_1_44.constituent_symbol_mapping_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Constituent Symbol Mapping Message
cboe_c1options_auctionfeed_pitch_v1_1_44.constituent_symbol_mapping_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Feed Symbol: Printable ASCII
  index, feed_symbol = cboe_c1options_auctionfeed_pitch_v1_1_44.feed_symbol.dissect(buffer, index, packet, parent)

  -- Osi Symbol: Printable ASCII
  index, osi_symbol = cboe_c1options_auctionfeed_pitch_v1_1_44.osi_symbol.dissect(buffer, index, packet, parent)

  -- Symbol Condition: Alphanumeric
  index, symbol_condition = cboe_c1options_auctionfeed_pitch_v1_1_44.symbol_condition.dissect(buffer, index, packet, parent)

  -- Underlying: Alphanumeric
  index, underlying = cboe_c1options_auctionfeed_pitch_v1_1_44.underlying.dissect(buffer, index, packet, parent)

  -- Soq Identifier: Printable ASCII
  index, soq_identifier = cboe_c1options_auctionfeed_pitch_v1_1_44.soq_identifier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Constituent Symbol Mapping Message
cboe_c1options_auctionfeed_pitch_v1_1_44.constituent_symbol_mapping_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.constituent_symbol_mapping_message, buffer(offset, 0))
    local index = cboe_c1options_auctionfeed_pitch_v1_1_44.constituent_symbol_mapping_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_auctionfeed_pitch_v1_1_44.constituent_symbol_mapping_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_auctionfeed_pitch_v1_1_44.constituent_symbol_mapping_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Soq Strike Range Update Message: C1 Options Only. The SOQ Strike Range Update message is only
-- available on the C1 Exchange. This message disseminates the minimum and maximum strike prices of
-- the strike price range used to calculate the Special Opening Quote (SOQ) on a Volatility
-- Settlement date. In the event that multiple distinct SOQ calculations occur on the same day, the
-- applicable SOQ is differentiated by the SOQ Identifier field, which is set to the CSMi symbol on
-- which the final settlement SOQ value is disseminated.

cboe_c1options_auctionfeed_pitch_v1_1_44.soq_strike_range_update_message = {}

-- Size: Soq Strike Range Update Message
cboe_c1options_auctionfeed_pitch_v1_1_44.soq_strike_range_update_message.size =
  cboe_c1options_auctionfeed_pitch_v1_1_44.time_offset.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.soq_identifier.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.lower_strike_price.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.upper_strike_price.size

-- Display: Soq Strike Range Update Message
cboe_c1options_auctionfeed_pitch_v1_1_44.soq_strike_range_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Soq Strike Range Update Message
cboe_c1options_auctionfeed_pitch_v1_1_44.soq_strike_range_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_auctionfeed_pitch_v1_1_44.timestamp.dissect(buffer, index, packet, parent)

  -- Soq Identifier: Printable ASCII
  index, soq_identifier = cboe_c1options_auctionfeed_pitch_v1_1_44.soq_identifier.dissect(buffer, index, packet, parent)

  -- Lower Strike Price: Binary Long Price
  index, lower_strike_price = cboe_c1options_auctionfeed_pitch_v1_1_44.lower_strike_price.dissect(buffer, index, packet, parent)

  -- Upper Strike Price: Binary Long Price
  index, upper_strike_price = cboe_c1options_auctionfeed_pitch_v1_1_44.upper_strike_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Soq Strike Range Update Message
cboe_c1options_auctionfeed_pitch_v1_1_44.soq_strike_range_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.soq_strike_range_update_message, buffer(offset, 0))
    local index = cboe_c1options_auctionfeed_pitch_v1_1_44.soq_strike_range_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_auctionfeed_pitch_v1_1_44.soq_strike_range_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_auctionfeed_pitch_v1_1_44.soq_strike_range_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Session Message: The End of Session message is sent for each unit when the unit shuts
-- down. No more auction messages will be delivered for this unit, but heartbeats from the unit may
-- be received.

cboe_c1options_auctionfeed_pitch_v1_1_44.end_of_session_message = {}

-- Size: End Of Session Message
cboe_c1options_auctionfeed_pitch_v1_1_44.end_of_session_message.size =
  cboe_c1options_auctionfeed_pitch_v1_1_44.time_offset.size

-- Display: End Of Session Message
cboe_c1options_auctionfeed_pitch_v1_1_44.end_of_session_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Session Message
cboe_c1options_auctionfeed_pitch_v1_1_44.end_of_session_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_auctionfeed_pitch_v1_1_44.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Session Message
cboe_c1options_auctionfeed_pitch_v1_1_44.end_of_session_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.end_of_session_message, buffer(offset, 0))
    local index = cboe_c1options_auctionfeed_pitch_v1_1_44.end_of_session_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_auctionfeed_pitch_v1_1_44.end_of_session_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_auctionfeed_pitch_v1_1_44.end_of_session_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Symbol Mapping Message: A Symbol Mapping message is used to map the 6 character multicast feed
-- symbol field to an OSI symbol. These messages are sent continuously through the day at variable
-- rates as bandwidth allows. Members who consume the Options Auction feed will be able to receive
-- the full list of symbols in approximately 30 minutes.

cboe_c1options_auctionfeed_pitch_v1_1_44.symbol_mapping_message = {}

-- Size: Symbol Mapping Message
cboe_c1options_auctionfeed_pitch_v1_1_44.symbol_mapping_message.size =
  cboe_c1options_auctionfeed_pitch_v1_1_44.feed_symbol.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.osi_symbol.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.symbol_condition.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.underlying.size

-- Display: Symbol Mapping Message
cboe_c1options_auctionfeed_pitch_v1_1_44.symbol_mapping_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Mapping Message
cboe_c1options_auctionfeed_pitch_v1_1_44.symbol_mapping_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Feed Symbol: Printable ASCII
  index, feed_symbol = cboe_c1options_auctionfeed_pitch_v1_1_44.feed_symbol.dissect(buffer, index, packet, parent)

  -- Osi Symbol: Printable ASCII
  index, osi_symbol = cboe_c1options_auctionfeed_pitch_v1_1_44.osi_symbol.dissect(buffer, index, packet, parent)

  -- Symbol Condition: Alphanumeric
  index, symbol_condition = cboe_c1options_auctionfeed_pitch_v1_1_44.symbol_condition.dissect(buffer, index, packet, parent)

  -- Underlying: Alphanumeric
  index, underlying = cboe_c1options_auctionfeed_pitch_v1_1_44.underlying.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Mapping Message
cboe_c1options_auctionfeed_pitch_v1_1_44.symbol_mapping_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.symbol_mapping_message, buffer(offset, 0))
    local index = cboe_c1options_auctionfeed_pitch_v1_1_44.symbol_mapping_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_auctionfeed_pitch_v1_1_44.symbol_mapping_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_auctionfeed_pitch_v1_1_44.symbol_mapping_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Width Update Message: The Width Update message is used to communicate opening quote width
-- multiplier. This message will be sent in the event that the exchange decides to change the quote
-- width multiplier on a per underlying basis.

cboe_c1options_auctionfeed_pitch_v1_1_44.width_update_message = {}

-- Size: Width Update Message
cboe_c1options_auctionfeed_pitch_v1_1_44.width_update_message.size =
  cboe_c1options_auctionfeed_pitch_v1_1_44.time_offset.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.underlying.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.width_type.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.multiplier.size

-- Display: Width Update Message
cboe_c1options_auctionfeed_pitch_v1_1_44.width_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Width Update Message
cboe_c1options_auctionfeed_pitch_v1_1_44.width_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_auctionfeed_pitch_v1_1_44.timestamp.dissect(buffer, index, packet, parent)

  -- Underlying: Alphanumeric
  index, underlying = cboe_c1options_auctionfeed_pitch_v1_1_44.underlying.dissect(buffer, index, packet, parent)

  -- Width Type: Alphanumeric
  index, width_type = cboe_c1options_auctionfeed_pitch_v1_1_44.width_type.dissect(buffer, index, packet, parent)

  -- Multiplier: Multiplier
  index, multiplier = cboe_c1options_auctionfeed_pitch_v1_1_44.multiplier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Width Update Message
cboe_c1options_auctionfeed_pitch_v1_1_44.width_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.width_update_message, buffer(offset, 0))
    local index = cboe_c1options_auctionfeed_pitch_v1_1_44.width_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_auctionfeed_pitch_v1_1_44.width_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_auctionfeed_pitch_v1_1_44.width_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Summary Message: Auction Summary messages are used to disseminate the results of the
-- Opening and Re-Opening process. An Opening or Re-Opening Auction Summary message for each symbol
-- is sent at the conclusion of the Opening or Re-Opening process and represents the Cboe opening
-- price.

cboe_c1options_auctionfeed_pitch_v1_1_44.auction_summary_message = {}

-- Size: Auction Summary Message
cboe_c1options_auctionfeed_pitch_v1_1_44.auction_summary_message.size =
  cboe_c1options_auctionfeed_pitch_v1_1_44.time_offset.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.expanded_symbol.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.auction_type.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.price.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.quantity.size

-- Display: Auction Summary Message
cboe_c1options_auctionfeed_pitch_v1_1_44.auction_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Summary Message
cboe_c1options_auctionfeed_pitch_v1_1_44.auction_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_auctionfeed_pitch_v1_1_44.timestamp.dissect(buffer, index, packet, parent)

  -- Expanded Symbol: Printable ASCII
  index, expanded_symbol = cboe_c1options_auctionfeed_pitch_v1_1_44.expanded_symbol.dissect(buffer, index, packet, parent)

  -- Auction Type: Alphanumeric
  index, auction_type = cboe_c1options_auctionfeed_pitch_v1_1_44.auction_type.dissect(buffer, index, packet, parent)

  -- Price: Binary Long Price
  index, price = cboe_c1options_auctionfeed_pitch_v1_1_44.price.dissect(buffer, index, packet, parent)

  -- Quantity: Binary
  index, quantity = cboe_c1options_auctionfeed_pitch_v1_1_44.quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Summary Message
cboe_c1options_auctionfeed_pitch_v1_1_44.auction_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.auction_summary_message, buffer(offset, 0))
    local index = cboe_c1options_auctionfeed_pitch_v1_1_44.auction_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_auctionfeed_pitch_v1_1_44.auction_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_auctionfeed_pitch_v1_1_44.auction_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Options Auction Update Message: Options Auction Update messages are used to disseminate price and
-- size information and Composite Market bid and offer prices during Opening and Re-Opening (halt)
-- auctions on the Cboe Options Exchange. Options Auction Update messages are sent every five
-- seconds during an opening period provided that one of the field values has changed. When no
-- values have changed, a message is sent once every 60 seconds.

cboe_c1options_auctionfeed_pitch_v1_1_44.options_auction_update_message = {}

-- Size: Options Auction Update Message
cboe_c1options_auctionfeed_pitch_v1_1_44.options_auction_update_message.size =
  cboe_c1options_auctionfeed_pitch_v1_1_44.time_offset.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.expanded_symbol.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.auction_type.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.reference_price.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.buy_contracts.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.sell_contracts.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.indicative_price.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.auction_only_price.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.opening_condition.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.composite_market_bid_price.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.composite_market_offer_price.size

-- Display: Options Auction Update Message
cboe_c1options_auctionfeed_pitch_v1_1_44.options_auction_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Options Auction Update Message
cboe_c1options_auctionfeed_pitch_v1_1_44.options_auction_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_auctionfeed_pitch_v1_1_44.timestamp.dissect(buffer, index, packet, parent)

  -- Expanded Symbol: Printable ASCII
  index, expanded_symbol = cboe_c1options_auctionfeed_pitch_v1_1_44.expanded_symbol.dissect(buffer, index, packet, parent)

  -- Auction Type: Alphanumeric
  index, auction_type = cboe_c1options_auctionfeed_pitch_v1_1_44.auction_type.dissect(buffer, index, packet, parent)

  -- Reference Price: Binary Long Price
  index, reference_price = cboe_c1options_auctionfeed_pitch_v1_1_44.reference_price.dissect(buffer, index, packet, parent)

  -- Buy Contracts: Binary
  index, buy_contracts = cboe_c1options_auctionfeed_pitch_v1_1_44.buy_contracts.dissect(buffer, index, packet, parent)

  -- Sell Contracts: Binary
  index, sell_contracts = cboe_c1options_auctionfeed_pitch_v1_1_44.sell_contracts.dissect(buffer, index, packet, parent)

  -- Indicative Price: Binary Long Price
  index, indicative_price = cboe_c1options_auctionfeed_pitch_v1_1_44.indicative_price.dissect(buffer, index, packet, parent)

  -- Auction Only Price: Binary Long Price
  index, auction_only_price = cboe_c1options_auctionfeed_pitch_v1_1_44.auction_only_price.dissect(buffer, index, packet, parent)

  -- Opening Condition: Alphanumeric
  index, opening_condition = cboe_c1options_auctionfeed_pitch_v1_1_44.opening_condition.dissect(buffer, index, packet, parent)

  -- Composite Market Bid Price: Binary Long Price
  index, composite_market_bid_price = cboe_c1options_auctionfeed_pitch_v1_1_44.composite_market_bid_price.dissect(buffer, index, packet, parent)

  -- Composite Market Offer Price: Binary Long Price
  index, composite_market_offer_price = cboe_c1options_auctionfeed_pitch_v1_1_44.composite_market_offer_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Options Auction Update Message
cboe_c1options_auctionfeed_pitch_v1_1_44.options_auction_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.options_auction_update_message, buffer(offset, 0))
    local index = cboe_c1options_auctionfeed_pitch_v1_1_44.options_auction_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_auctionfeed_pitch_v1_1_44.options_auction_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_auctionfeed_pitch_v1_1_44.options_auction_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Trade Message: Auction Trade messages are used to disseminate executions resulting from
-- an options auction.

cboe_c1options_auctionfeed_pitch_v1_1_44.auction_trade_message = {}

-- Size: Auction Trade Message
cboe_c1options_auctionfeed_pitch_v1_1_44.auction_trade_message.size =
  cboe_c1options_auctionfeed_pitch_v1_1_44.time_offset.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.auction_id.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.execution_id.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.price.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.contracts.size

-- Display: Auction Trade Message
cboe_c1options_auctionfeed_pitch_v1_1_44.auction_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Trade Message
cboe_c1options_auctionfeed_pitch_v1_1_44.auction_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_auctionfeed_pitch_v1_1_44.timestamp.dissect(buffer, index, packet, parent)

  -- Auction Id: Binary
  index, auction_id = cboe_c1options_auctionfeed_pitch_v1_1_44.auction_id.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_c1options_auctionfeed_pitch_v1_1_44.execution_id.dissect(buffer, index, packet, parent)

  -- Price: Binary Long Price
  index, price = cboe_c1options_auctionfeed_pitch_v1_1_44.price.dissect(buffer, index, packet, parent)

  -- Contracts: Binary
  index, contracts = cboe_c1options_auctionfeed_pitch_v1_1_44.contracts.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Trade Message
cboe_c1options_auctionfeed_pitch_v1_1_44.auction_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.auction_trade_message, buffer(offset, 0))
    local index = cboe_c1options_auctionfeed_pitch_v1_1_44.auction_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_auctionfeed_pitch_v1_1_44.auction_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_auctionfeed_pitch_v1_1_44.auction_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Cancel Message: Auction Cancel messages are used to disseminate the cancellation of an
-- earlier Auction Notification message as a result of a user cancellation of the original order, a
-- user modification request to change the price or increase the original order quantity, or a
-- fading of the NBBO. A user request to modify the order price or to increase the original order
-- quantity will result in a cancellation of the auction followed by a new Auction Notification
-- message. Auction Cancel messages will not be issued for order quantity decrements.

cboe_c1options_auctionfeed_pitch_v1_1_44.auction_cancel_message = {}

-- Size: Auction Cancel Message
cboe_c1options_auctionfeed_pitch_v1_1_44.auction_cancel_message.size =
  cboe_c1options_auctionfeed_pitch_v1_1_44.time_offset.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.auction_id.size

-- Display: Auction Cancel Message
cboe_c1options_auctionfeed_pitch_v1_1_44.auction_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Cancel Message
cboe_c1options_auctionfeed_pitch_v1_1_44.auction_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_auctionfeed_pitch_v1_1_44.timestamp.dissect(buffer, index, packet, parent)

  -- Auction Id: Binary
  index, auction_id = cboe_c1options_auctionfeed_pitch_v1_1_44.auction_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Cancel Message
cboe_c1options_auctionfeed_pitch_v1_1_44.auction_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.auction_cancel_message, buffer(offset, 0))
    local index = cboe_c1options_auctionfeed_pitch_v1_1_44.auction_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_auctionfeed_pitch_v1_1_44.auction_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_auctionfeed_pitch_v1_1_44.auction_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Notification Message: Auction Notification messages are used to disseminate order details
-- of an auction. Auctions will be available for a defined period of time known as the exposure
-- period.

cboe_c1options_auctionfeed_pitch_v1_1_44.auction_notification_message = {}

-- Size: Auction Notification Message
cboe_c1options_auctionfeed_pitch_v1_1_44.auction_notification_message.size =
  cboe_c1options_auctionfeed_pitch_v1_1_44.time_offset.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.symbol.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.auction_id.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.auction_type.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.side.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.price.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.contracts.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.customer_indicator.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.participant_id.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.auction_end_offset.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.client_id.size

-- Display: Auction Notification Message
cboe_c1options_auctionfeed_pitch_v1_1_44.auction_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Notification Message
cboe_c1options_auctionfeed_pitch_v1_1_44.auction_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_auctionfeed_pitch_v1_1_44.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_c1options_auctionfeed_pitch_v1_1_44.symbol.dissect(buffer, index, packet, parent)

  -- Auction Id: Binary
  index, auction_id = cboe_c1options_auctionfeed_pitch_v1_1_44.auction_id.dissect(buffer, index, packet, parent)

  -- Auction Type: Alphanumeric
  index, auction_type = cboe_c1options_auctionfeed_pitch_v1_1_44.auction_type.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = cboe_c1options_auctionfeed_pitch_v1_1_44.side.dissect(buffer, index, packet, parent)

  -- Price: Binary Long Price
  index, price = cboe_c1options_auctionfeed_pitch_v1_1_44.price.dissect(buffer, index, packet, parent)

  -- Contracts: Binary
  index, contracts = cboe_c1options_auctionfeed_pitch_v1_1_44.contracts.dissect(buffer, index, packet, parent)

  -- Customer Indicator: Alphanumeric
  index, customer_indicator = cboe_c1options_auctionfeed_pitch_v1_1_44.customer_indicator.dissect(buffer, index, packet, parent)

  -- Participant Id: Alphanumeric
  index, participant_id = cboe_c1options_auctionfeed_pitch_v1_1_44.participant_id.dissect(buffer, index, packet, parent)

  -- Auction End Offset: Binary
  index, auction_end_offset = cboe_c1options_auctionfeed_pitch_v1_1_44.auction_end_time.dissect(buffer, index, packet, parent)

  -- Client Id: Alphanumeric
  index, client_id = cboe_c1options_auctionfeed_pitch_v1_1_44.client_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Notification Message
cboe_c1options_auctionfeed_pitch_v1_1_44.auction_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.auction_notification_message, buffer(offset, 0))
    local index = cboe_c1options_auctionfeed_pitch_v1_1_44.auction_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_auctionfeed_pitch_v1_1_44.auction_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_auctionfeed_pitch_v1_1_44.auction_notification_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Unit Clear Message: The Unit Clear message instructs feed recipients to clear all orders for the
-- Cboe book in the unit specified in the Sequenced Unit Header. This message will be sent at
-- startup each day. It would also be distributed in certain recovery events such as a data center
-- fail-over.

cboe_c1options_auctionfeed_pitch_v1_1_44.unit_clear_message = {}

-- Size: Unit Clear Message
cboe_c1options_auctionfeed_pitch_v1_1_44.unit_clear_message.size =
  cboe_c1options_auctionfeed_pitch_v1_1_44.time_offset.size

-- Display: Unit Clear Message
cboe_c1options_auctionfeed_pitch_v1_1_44.unit_clear_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unit Clear Message
cboe_c1options_auctionfeed_pitch_v1_1_44.unit_clear_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_auctionfeed_pitch_v1_1_44.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Unit Clear Message
cboe_c1options_auctionfeed_pitch_v1_1_44.unit_clear_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.unit_clear_message, buffer(offset, 0))
    local index = cboe_c1options_auctionfeed_pitch_v1_1_44.unit_clear_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_auctionfeed_pitch_v1_1_44.unit_clear_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_auctionfeed_pitch_v1_1_44.unit_clear_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Time Message: A Time message is immediately generated and sent when there is an Auction event for
-- a given clock second. If there is no Auction event for a given clock second, then no Time message
-- is sent for that second. All subsequent time offset fields for the same unit will use the new
-- Time value as the base until another Time message is received for the same unit.

cboe_c1options_auctionfeed_pitch_v1_1_44.time_message = {}

-- Size: Time Message
cboe_c1options_auctionfeed_pitch_v1_1_44.time_message.size =
  cboe_c1options_auctionfeed_pitch_v1_1_44.time.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.epoch_time.size

-- Display: Time Message
cboe_c1options_auctionfeed_pitch_v1_1_44.time_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Time Message
cboe_c1options_auctionfeed_pitch_v1_1_44.time_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: Binary
  index, time = cboe_c1options_auctionfeed_pitch_v1_1_44.time.dissect(buffer, index, packet, parent)

  -- Store Time Value
  cboe_c1options_auctionfeed_pitch_v1_1_44.time.current = time

  if not packet.visited then
    cboe_c1options_auctionfeed_pitch_v1_1_44.conversation.current.time.last = time
  end

  -- Epoch Time: Binary
  index, epoch_time = cboe_c1options_auctionfeed_pitch_v1_1_44.epoch_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Time Message
cboe_c1options_auctionfeed_pitch_v1_1_44.time_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.time_message, buffer(offset, 0))
    local index = cboe_c1options_auctionfeed_pitch_v1_1_44.time_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_auctionfeed_pitch_v1_1_44.time_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_auctionfeed_pitch_v1_1_44.time_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Time Reference Message: C1 Options Only. The Time Reference message is used to provide a midnight
-- reference point for recipients of the feed. It is sent whenever the system starts up and when the
-- system crosses a midnight boundary. All subsequent Time messages for the same unit will use the
-- last Midnight Reference until another Time Reference message is received for that unit. The Time
-- Reference message includes the Trade Date, so most other sequenced messages will not include that
-- information. Time Reference messages will be included in a spin response.

cboe_c1options_auctionfeed_pitch_v1_1_44.time_reference_message = {}

-- Size: Time Reference Message
cboe_c1options_auctionfeed_pitch_v1_1_44.time_reference_message.size =
  cboe_c1options_auctionfeed_pitch_v1_1_44.midnight_reference.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.time.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.time_offset.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.trade_date.size

-- Display: Time Reference Message
cboe_c1options_auctionfeed_pitch_v1_1_44.time_reference_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Time Reference Message
cboe_c1options_auctionfeed_pitch_v1_1_44.time_reference_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Midnight Reference: Binary
  index, midnight_reference = cboe_c1options_auctionfeed_pitch_v1_1_44.midnight_reference.dissect(buffer, index, packet, parent)

  -- Store Midnight Reference Value
  cboe_c1options_auctionfeed_pitch_v1_1_44.midnight_reference.current = midnight_reference

  if not packet.visited then
    cboe_c1options_auctionfeed_pitch_v1_1_44.conversation.current.midnight_reference.last = midnight_reference
  end

  -- Time: Binary
  index, time = cboe_c1options_auctionfeed_pitch_v1_1_44.time.dissect(buffer, index, packet, parent)

  -- Store Time Value
  cboe_c1options_auctionfeed_pitch_v1_1_44.time.current = time

  if not packet.visited then
    cboe_c1options_auctionfeed_pitch_v1_1_44.conversation.current.time.last = time
  end

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_auctionfeed_pitch_v1_1_44.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Binary Date
  index, trade_date = cboe_c1options_auctionfeed_pitch_v1_1_44.trade_date.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Time Reference Message
cboe_c1options_auctionfeed_pitch_v1_1_44.time_reference_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.time_reference_message, buffer(offset, 0))
    local index = cboe_c1options_auctionfeed_pitch_v1_1_44.time_reference_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_auctionfeed_pitch_v1_1_44.time_reference_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_auctionfeed_pitch_v1_1_44.time_reference_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

cboe_c1options_auctionfeed_pitch_v1_1_44.payload = {}

-- Dissect: Payload
cboe_c1options_auctionfeed_pitch_v1_1_44.payload.dissect = function(buffer, offset, packet, parent, message_type)
  -- Dissect Time Reference Message
  if message_type == 0xB1 then
    return cboe_c1options_auctionfeed_pitch_v1_1_44.time_reference_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Time Message
  if message_type == 0x20 then
    return cboe_c1options_auctionfeed_pitch_v1_1_44.time_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Unit Clear Message
  if message_type == 0x97 then
    return cboe_c1options_auctionfeed_pitch_v1_1_44.unit_clear_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Notification Message
  if message_type == 0xAD then
    return cboe_c1options_auctionfeed_pitch_v1_1_44.auction_notification_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Cancel Message
  if message_type == 0xAE then
    return cboe_c1options_auctionfeed_pitch_v1_1_44.auction_cancel_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Trade Message
  if message_type == 0xAF then
    return cboe_c1options_auctionfeed_pitch_v1_1_44.auction_trade_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Options Auction Update Message
  if message_type == 0xD1 then
    return cboe_c1options_auctionfeed_pitch_v1_1_44.options_auction_update_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Summary Message
  if message_type == 0x96 then
    return cboe_c1options_auctionfeed_pitch_v1_1_44.auction_summary_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Width Update Message
  if message_type == 0xD2 then
    return cboe_c1options_auctionfeed_pitch_v1_1_44.width_update_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Symbol Mapping Message
  if message_type == 0x2E then
    return cboe_c1options_auctionfeed_pitch_v1_1_44.symbol_mapping_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect End Of Session Message
  if message_type == 0x2D then
    return cboe_c1options_auctionfeed_pitch_v1_1_44.end_of_session_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Soq Strike Range Update Message
  if message_type == 0x9D then
    return cboe_c1options_auctionfeed_pitch_v1_1_44.soq_strike_range_update_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Constituent Symbol Mapping Message
  if message_type == 0x9E then
    return cboe_c1options_auctionfeed_pitch_v1_1_44.constituent_symbol_mapping_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header

cboe_c1options_auctionfeed_pitch_v1_1_44.message_header = {}

-- Size: Message Header
cboe_c1options_auctionfeed_pitch_v1_1_44.message_header.size =
  cboe_c1options_auctionfeed_pitch_v1_1_44.message_length.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.message_type.size

-- Display: Message Header
cboe_c1options_auctionfeed_pitch_v1_1_44.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
cboe_c1options_auctionfeed_pitch_v1_1_44.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 1 Byte Unsigned Fixed Width Integer
  index, message_length = cboe_c1options_auctionfeed_pitch_v1_1_44.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 13 values
  index, message_type = cboe_c1options_auctionfeed_pitch_v1_1_44.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
cboe_c1options_auctionfeed_pitch_v1_1_44.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.message_header, buffer(offset, 0))
    local index = cboe_c1options_auctionfeed_pitch_v1_1_44.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_auctionfeed_pitch_v1_1_44.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_auctionfeed_pitch_v1_1_44.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message

cboe_c1options_auctionfeed_pitch_v1_1_44.message = {}

-- Read runtime size of: Message
cboe_c1options_auctionfeed_pitch_v1_1_44.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 1):uint()

  return message_length
end

-- Display: Message
cboe_c1options_auctionfeed_pitch_v1_1_44.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
cboe_c1options_auctionfeed_pitch_v1_1_44.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and cboe_c1options_auctionfeed_pitch_v1_1_44.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.message_sequence_number, UInt64.new(cboe_c1options_auctionfeed_pitch_v1_1_44.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = cboe_c1options_auctionfeed_pitch_v1_1_44.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):uint()

  -- Payload: Runtime Type with 13 branches
  index = cboe_c1options_auctionfeed_pitch_v1_1_44.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
cboe_c1options_auctionfeed_pitch_v1_1_44.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = cboe_c1options_auctionfeed_pitch_v1_1_44.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.message, buffer(offset, 0))
    local current = cboe_c1options_auctionfeed_pitch_v1_1_44.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = cboe_c1options_auctionfeed_pitch_v1_1_44.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_c1options_auctionfeed_pitch_v1_1_44.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- Heartbeat: Cboe Pitch heartbeat packet

cboe_c1options_auctionfeed_pitch_v1_1_44.heartbeat = {}

-- Display: Heartbeat
cboe_c1options_auctionfeed_pitch_v1_1_44.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
cboe_c1options_auctionfeed_pitch_v1_1_44.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = cboe_c1options_auctionfeed_pitch_v1_1_44.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

cboe_c1options_auctionfeed_pitch_v1_1_44.messages = {}

-- Dispatch: Messages
cboe_c1options_auctionfeed_pitch_v1_1_44.messages.dispatch = {
  [0] = cboe_c1options_auctionfeed_pitch_v1_1_44.heartbeat.dissect,
}

-- Dissect: Messages
cboe_c1options_auctionfeed_pitch_v1_1_44.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = cboe_c1options_auctionfeed_pitch_v1_1_44.messages.dispatch[message_count]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(offset, 1):uint()

    -- Message: Struct of 2 fields
    offset = cboe_c1options_auctionfeed_pitch_v1_1_44.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header

cboe_c1options_auctionfeed_pitch_v1_1_44.packet_header = {}

-- Size: Packet Header
cboe_c1options_auctionfeed_pitch_v1_1_44.packet_header.size =
  cboe_c1options_auctionfeed_pitch_v1_1_44.length.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.message_count.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.unit.size + 
  cboe_c1options_auctionfeed_pitch_v1_1_44.sequence.size

-- Display: Packet Header
cboe_c1options_auctionfeed_pitch_v1_1_44.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
cboe_c1options_auctionfeed_pitch_v1_1_44.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Length: 2 Byte Unsigned Fixed Width Integer
  index, length = cboe_c1options_auctionfeed_pitch_v1_1_44.length.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = cboe_c1options_auctionfeed_pitch_v1_1_44.message_count.dissect(buffer, index, packet, parent)

  -- Unit: 1 Byte Unsigned Fixed Width Integer
  index, unit = cboe_c1options_auctionfeed_pitch_v1_1_44.unit.dissect(buffer, index, packet, parent)

  -- Sequence: 4 Byte Unsigned Fixed Width Integer
  index, sequence = cboe_c1options_auctionfeed_pitch_v1_1_44.sequence.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  cboe_c1options_auctionfeed_pitch_v1_1_44.packet_sequence = sequence

  return index
end

-- Dissect: Packet Header
cboe_c1options_auctionfeed_pitch_v1_1_44.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44.fields.packet_header, buffer(offset, 0))
    local index = cboe_c1options_auctionfeed_pitch_v1_1_44.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_auctionfeed_pitch_v1_1_44.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_auctionfeed_pitch_v1_1_44.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Pitch Udp Packet

cboe_c1options_auctionfeed_pitch_v1_1_44.packet = {}

-- Verify required size of Udp packet
cboe_c1options_auctionfeed_pitch_v1_1_44.packet.requiredsize = function(buffer)
  return buffer:len() >= cboe_c1options_auctionfeed_pitch_v1_1_44.packet_header.size
end

-- Dissect Packet
cboe_c1options_auctionfeed_pitch_v1_1_44.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = cboe_c1options_auctionfeed_pitch_v1_1_44.conversation.data(packet)
  if not packet.visited then
    data.midnight_reference.frames[packet.number] = data.midnight_reference.last
    data.time.frames[packet.number] = data.time.last
    data.time.frames[packet.number] = data.time.last
  end
  cboe_c1options_auctionfeed_pitch_v1_1_44.midnight_reference.current = data.midnight_reference.frames[packet.number]
  cboe_c1options_auctionfeed_pitch_v1_1_44.time.current = data.time.frames[packet.number]
  cboe_c1options_auctionfeed_pitch_v1_1_44.time.current = data.time.frames[packet.number]
  cboe_c1options_auctionfeed_pitch_v1_1_44.conversation.current = data

  local index = 0

  -- Packet Header: Struct of 4 fields
  index, packet_header = cboe_c1options_auctionfeed_pitch_v1_1_44.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 6, 1):uint()

  -- Messages: Runtime Type with 2 branches
  index = cboe_c1options_auctionfeed_pitch_v1_1_44.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_cboe_c1options_auctionfeed_pitch_v1_1_44.init()
  cboe_c1options_auctionfeed_pitch_v1_1_44.midnight_reference.current = nil
  cboe_c1options_auctionfeed_pitch_v1_1_44.time.current = nil
  cboe_c1options_auctionfeed_pitch_v1_1_44.conversation.current = nil
  cboe_c1options_auctionfeed_pitch_v1_1_44.conversation.flows = {}
end

-- Dissector for Cboe C1Options AuctionFeed Pitch 1.1.44
function omi_cboe_c1options_auctionfeed_pitch_v1_1_44.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_cboe_c1options_auctionfeed_pitch_v1_1_44.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_cboe_c1options_auctionfeed_pitch_v1_1_44, buffer(), omi_cboe_c1options_auctionfeed_pitch_v1_1_44.description, "("..buffer:len().." Bytes)")
  return cboe_c1options_auctionfeed_pitch_v1_1_44.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Cboe C1Options AuctionFeed Pitch 1.1.44 (Udp)
local function omi_cboe_c1options_auctionfeed_pitch_v1_1_44_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cboe_c1options_auctionfeed_pitch_v1_1_44.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cboe_c1options_auctionfeed_pitch_v1_1_44
  omi_cboe_c1options_auctionfeed_pitch_v1_1_44.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Cboe C1Options AuctionFeed Pitch 1.1.44
omi_cboe_c1options_auctionfeed_pitch_v1_1_44:register_heuristic("udp", omi_cboe_c1options_auctionfeed_pitch_v1_1_44_udp_heuristic)

-- Register Cboe C1Options AuctionFeed Pitch 1.1.44 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_cboe_c1options_auctionfeed_pitch_v1_1_44)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Chicago Board Options Exchange
--   Version: 1.1.44
--   Since: 1.1.43
--   Date: Thursday, September 17, 2026
--   Specification: technical-specifications-cboe-titanium-us-options-auction-feed-specification.pdf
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
