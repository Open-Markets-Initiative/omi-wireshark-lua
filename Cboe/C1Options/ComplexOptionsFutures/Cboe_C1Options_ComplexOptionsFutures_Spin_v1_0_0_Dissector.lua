-----------------------------------------------------------------------
-- Cboe C1Options ComplexOptionsFutures Spin v1.0.0 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: Chicago Board Options Exchange
--   Version: 1.0.0
--   Publication: Wednesday, September 16, 2026
--   Model: Cboe.C1Options.ComplexOptionsFutures.Spin.v1.0.0
--   Specification: technical-specifications-cboe-titanium-u-s-options-complex-multicast-futures-options-order-type-pitch-specification.pdf
--
-- Script:
--   Compiler: 2.0
--   License: GPL-2.0-or-later
--   Authors: Omi Developers
--
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify.
--
-- This dissector code is contributed to The Open Markets Initiative under
-- the license noted above.
--   https://openmarketsinitiative.com
--
-- Copyright (c) 2026 Scaled Sources LLC.
--   https://www.scaledsources.com
--
-----------------------------------------------------------------------

-- Cboe C1Options ComplexOptionsFutures Spin 1.0.0 Protocol
local omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0 = Proto("Omi.Cboe.C1Options.ComplexOptionsFutures.Spin.v1.0.0", "Cboe C1Options ComplexOptionsFutures Spin 1.0.0")

-- Protocol table
local cboe_c1options_complexoptionsfutures_spin_v1_0_0 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Cboe C1Options ComplexOptionsFutures Spin 1.0.0 Fields
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.auction_only_price = ProtoField.new("Auction Only Price", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.auctiononlyprice", ftypes.DOUBLE, nil, nil, nil, "Not used for complex series. Will contain zero value.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.auction_type = ProtoField.new("Auction Type", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.auctiontype", ftypes.STRING, nil, nil, nil, "G=GTH Opening O=RTH Opening H=Halt Re-Opening")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.buy_contracts = ProtoField.new("Buy Contracts", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.buycontracts", ftypes.UINT32, nil, nil, nil, "Cumulative Buy interest at the Indicative Price.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.complex_instrument_id_long = ProtoField.new("Complex Instrument Id Long", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.complexinstrumentidlong", ftypes.STRING, nil, nil, nil, "Complex Instrument right padded with spaces.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.complex_instrument_id_short = ProtoField.new("Complex Instrument Id Short", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.complexinstrumentidshort", ftypes.STRING, nil, nil, nil, "Complex Instrument Id right padded with spaces.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.complex_instrument_type = ProtoField.new("Complex Instrument Type", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.complexinstrumenttype", ftypes.STRING, nil, nil, nil, "Complex Option Type F = One leg is a futures leg")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.complex_instrument_underlying = ProtoField.new("Complex Instrument Underlying", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.complexinstrumentunderlying", ftypes.STRING, nil, nil, nil, "Complex Instrument Underlying right padded with spaces.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.complex_leg = ProtoField.new("Complex Leg", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.complexleg", ftypes.STRING, nil, nil, nil, "The following fields repeat Leg Count times for multi-leg strategies. Leg Index is zero-based.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.complex_symbol_id = ProtoField.new("Complex Symbol Id", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.complexsymbolid", ftypes.STRING, nil, nil, nil, "Complex Symbol right padded with spaces.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.composite_market_bid_price = ProtoField.new("Composite Market Bid Price", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.compositemarketbidprice", ftypes.DOUBLE, nil, nil, nil, "Not used for Complex series. Will contain zero value.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.composite_market_offer_price = ProtoField.new("Composite Market Offer Price", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.compositemarketofferprice", ftypes.DOUBLE, nil, nil, nil, "Not used for complex series. Will contain zero value.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.epoch_time_utc = ProtoField.new("Epoch Time", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.epochtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Number of whole seconds since the Epoch (midnight January 1, 1970 UTC).")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.epoch_time = ProtoField.new("Epoch Time", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.epochtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Number of whole seconds since the Epoch (midnight January 1, 1970 UTC).")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.feed_symbol = ProtoField.new("Feed Symbol", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.feedsymbol", ftypes.STRING, nil, nil, nil, "Symbol right padded with spaces.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.filler = ProtoField.new("Filler", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.filler", ftypes.STRING, nil, nil, nil, "(space filled)")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.futures_leg_price = ProtoField.new("Futures Leg Price", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.futureslegprice", ftypes.DOUBLE)
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.futures_price_leg = ProtoField.new("Futures Price Leg", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.futurespriceleg", ftypes.STRING, nil, nil, nil, "The following fields repeat Futures Leg Price Count times. Futures Price Leg Index is zero-based.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.futures_price_leg_count = ProtoField.new("Futures Price Leg Count", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.futurespricelegcount", ftypes.UINT8, nil, nil, nil, "The number of futures leg prices. This must match the number of futures legs.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.gth_trading_status = ProtoField.new("Gth Trading Status", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.gthtradingstatus", ftypes.STRING, nil, nil, nil, "H=Halted Q=Quote-Only T=Trading")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.indicative_price = ProtoField.new("Indicative Price", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.indicativeprice", ftypes.DOUBLE, nil, nil, nil, "SNBBO Collared Volume Maximizing Imbalance Minimizing Price computed on combined Auction-Only and Continuous Book (if any). This is the price of the option legs only and does not include the futures leg price.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.instrument_count = ProtoField.new("Instrument Count", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.instrumentcount", ftypes.UINT32, nil, nil, nil, "Number of Symbol Mapping and Complex Instrument Definition (if applicable) messages which will be contained in this spin.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.instrument_definition_response_status = ProtoField.new("Instrument Definition Response Status", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.instrumentdefinitionresponsestatus", ftypes.STRING, nil, nil, nil, "Accepted or reason for reject.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.leg_count = ProtoField.new("Leg Count", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.legcount", ftypes.UINT8, nil, nil, nil, "The number of legs in the complex instrument. The maximum number of legs is 16.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.leg_index = ProtoField.new("Leg Index", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.legindex", ftypes.UINT8, nil, nil, nil, "The Leg Index the future price corresponds to. Leg Index is zero-based.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.leg_ratio = ProtoField.new("Leg Ratio", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.legratio", ftypes.INT32, nil, nil, nil, "Leg ratio (positive for buy-side, negative for sell-side). This is the number of contracts.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.leg_security_type = ProtoField.new("Leg Security Type", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.legsecuritytype", ftypes.STRING, nil, nil, nil, "O=Leg is an Option instrument F=Leg is an Futures instrument")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.leg_symbol = ProtoField.new("Leg Symbol", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.legsymbol", ftypes.STRING, nil, nil, nil, "Option or Futures Symbol of leg, right padded with spaces.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.length = ProtoField.new("Length", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.length", ftypes.UINT16, nil, nil, nil, "Length of entire block of messages. Includes this header and Message Count messages to follow")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.login_response_status = ProtoField.new("Login Response Status", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.loginresponsestatus", ftypes.STRING, nil, nil, nil, "Accepted or reason for reject.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.message_count = ProtoField.new("Message Count", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.messagecount", ftypes.UINT8, nil, nil, nil, "Number of messages to follow this header")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.message_length = ProtoField.new("Message Length", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.messagelength", ftypes.UINT8, nil, nil, nil, "Current Pitch message length")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.message_type = ProtoField.new("Message Type", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.opening_condition = ProtoField.new("Opening Condition", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.openingcondition", ftypes.STRING, nil, nil, nil, "Not used for Complex series. Will contain zero value.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.order_count = ProtoField.new("Order Count", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.ordercount", ftypes.UINT32, nil, nil, nil, "Always zero.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.order_id = ProtoField.new("Order Id", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.orderid", ftypes.UINT64, nil, nil, nil, "Day-specific identifier assigned to this order")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.osi_symbol = ProtoField.new("Osi Symbol", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.osisymbol", ftypes.STRING)
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.password = ProtoField.new("Password", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.password", ftypes.STRING, nil, nil, nil, "Password supplied by Cboe.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.quantity_long = ProtoField.new("Quantity Long", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.quantitylong", ftypes.UINT32, nil, nil, nil, "Instrument quantity added to the complex book (may be less than the number entered).")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.quantity_short = ProtoField.new("Quantity Short", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.quantityshort", ftypes.UINT16, nil, nil, nil, "Instrument quantity being added to the complex book (may be less than the number entered).")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.reference_price = ProtoField.new("Reference Price", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.referenceprice", ftypes.DOUBLE, nil, nil, nil, "Not used for complex series. Will contain zero value.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.reserved_1 = ProtoField.new("Reserved 1", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.reserved1", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.reserved_2 = ProtoField.new("Reserved 2", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.reserved2", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.reserved_3 = ProtoField.new("Reserved 3", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.reserved3", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.second_reserved_1 = ProtoField.new("Second Reserved 1", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.secondreserved1", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.sell_contracts = ProtoField.new("Sell Contracts", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.sellcontracts", ftypes.UINT32, nil, nil, nil, "Cumulative Sell interest at the Indicative Price.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.sequence = ProtoField.new("Sequence", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.sequence", ftypes.UINT32, nil, nil, nil, "Spin is available which is current through this sequence number.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.session_sub_id = ProtoField.new("Session Sub Id", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.sessionsubid", ftypes.STRING, nil, nil, nil, "SessionSubId supplied by Cboe.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.side_indicator = ProtoField.new("Side Indicator", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.sideindicator", ftypes.STRING, nil, nil, nil, "B = Buy Order S = Sell Order")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.signed_price_long = ProtoField.new("Signed Price Long", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.signedpricelong", ftypes.DOUBLE, nil, nil, nil, "The limit order price. This is the price of the option legs only and does not include the futures leg price.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.signed_price_short = ProtoField.new("Signed Price Short", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.signedpriceshort", ftypes.DOUBLE, nil, nil, nil, "The limit order price. This is the price of the option legs only and does not include the futures leg price.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.spin_response_status = ProtoField.new("Spin Response Status", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.spinresponsestatus", ftypes.STRING, nil, nil, nil, "Accepted or reason for reject. All non-A status codes should be interpreted as a reject.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.symbol_condition = ProtoField.new("Symbol Condition", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.symbolcondition", ftypes.STRING, nil, nil, nil, "N = Normal C = Closing Only")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.time = ProtoField.new("Time", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.time", ftypes.UINT32, nil, nil, nil, "Number of whole seconds from midnight Eastern Time")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.time_offset = ProtoField.new("Time Offset", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.timeoffset", ftypes.UINT32, nil, nil, nil, "Nanosecond offset from last unit timestamp.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.trading_status = ProtoField.new("Trading Status", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.tradingstatus", ftypes.STRING, nil, nil, nil, "H=Halted L=Curb Trading Q=Quote-Only T=RTH Trading")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.underlying = ProtoField.new("Underlying", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.underlying", ftypes.STRING, nil, nil, nil, "Symbol of underlying equity right padded with spaces. All spaces if not available or not applicable.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.unit = ProtoField.new("Unit", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.unit", ftypes.UINT8, nil, nil, nil, "Unit that applies to messages included in this header")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.username = ProtoField.new("Username", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.username", ftypes.STRING, nil, nil, nil, "Username supplied by Cboe.")

-- Cboe C1Options ComplexOptionsFutures Spin 1.0.0 Framing
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.message = ProtoField.new("Message", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.message", ftypes.STRING)
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.message_header = ProtoField.new("Message Header", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.messageheader", ftypes.STRING)
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.packet = ProtoField.new("Packet", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.packet", ftypes.STRING, nil, nil, nil, "Pitch Tcp Packet")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.packet_header = ProtoField.new("Packet Header", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.packetheader", ftypes.STRING)

-- Cboe C1Options ComplexOptionsFutures 1.0.0 Application Messages
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.add_order_long_message = ProtoField.new("Add Order Long Message", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.addorderlongmessage", ftypes.STRING, nil, nil, nil, "An Add Order message represents a newly accepted visible order on the Cboe complex book. It includes a day-specific Order Id assigned by Cboe to the complex order.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.add_order_short_message = ProtoField.new("Add Order Short Message", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.addordershortmessage", ftypes.STRING, nil, nil, nil, "An Add Order message represents a newly accepted visible order on the Cboe complex book. It includes a day-specific Order Id assigned by Cboe to the complex order.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.complex_options_futures_instrument_definition_message = ProtoField.new("Complex Options Futures Instrument Definition Message", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.complexoptionsfuturesinstrumentdefinitionmessage", ftypes.STRING, nil, nil, nil, "A Complex Options Futures Instrument Definition message represents a complex instrument that is available to place orders. It is sent as a sequenced message the first time a Complex Options Futures Instrument Definition message is sent for a symbol. These messages will also be sent continuously through the day as an unsequenced message (sequence = 0) at variable rates as bandwidth allows. The Time offset field should be ignored on an unsequenced Complex Options Futures Instrument Definition message. The Complex Options Futures Instrument Definition message will contain two or more repeating groups of leg definitions. There is a limit of 16 leg definitions, one of which is a futures leg.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.instrument_definition_finished_message = ProtoField.new("Instrument Definition Finished Message", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.instrumentdefinitionfinishedmessage", ftypes.BYTES, nil, nil, nil, "The Instrument Definition Finished message is sent to indicate that all Symbol Mapping and Complex Options Futures Instrument Definition messages for this unit have been sent. An Instrument Definition Finished message is only sent if an Instrument Definition Request was not rejected.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.instrument_definition_request_message = ProtoField.new("Instrument Definition Request Message", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.instrumentdefinitionrequestmessage", ftypes.STRING, nil, nil, nil, "The Instrument Definition Request message is used by a user's process to request transmission of this unit's Symbol Mappings and Complex Instrument Definitions. All Symbol Mapping messages will be sent before Complex Options Futures Instrument Definition messages.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.instrument_definition_response_message = ProtoField.new("Instrument Definition Response Message", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.instrumentdefinitionresponsemessage", ftypes.STRING, nil, nil, nil, "The Instrument Definition Response message is sent in response to a user's Instrument Definition Request message indicating whether a spin will be sent.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.login_message = ProtoField.new("Login Message", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.loginmessage", ftypes.STRING, nil, nil, nil, "The Login message is the first message sent to the Spin Server by a user's process after the connection to the Spin Server is established. Failure to login before sending any other message type will result in the connection being dropped by the Spin Server. The format of the Login message for the Spin Server is identical to that of the GRP.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.login_response_message = ProtoField.new("Login Response Message", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.loginresponsemessage", ftypes.STRING, nil, nil, nil, "The Login Response message is sent by the Spin Server to a user's process in response to a Login message. The status field is used to reflect an accepted login or the reason the session was not accepted. If login fails, the connection will be dropped after the Login Response message is sent.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.options_auction_update_message = ProtoField.new("Options Auction Update Message", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.optionsauctionupdatemessage", ftypes.STRING, nil, nil, nil, "Options Auction Update messages are used to disseminate price and size information during the Opening and Re-Opening (halt) process for complex instruments. The Options Auction Update messages are sent every 5 seconds during an opening period. Refer to the Cboe Options Complex Book Process specification for more information.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.spin_finished_message = ProtoField.new("Spin Finished Message", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.spinfinishedmessage", ftypes.STRING, nil, nil, nil, "The Spin Finished message is sent to indicate that all messages for the spin requested have been sent. A Spin Finished message is only sent if a Spin Request was not rejected. Upon receipt of a Spin Finished message, any buffered multicast messages should be applied to the customer's copy of the book to make it current.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.spin_image_available_message = ProtoField.new("Spin Image Available Message", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.spinimageavailablemessage", ftypes.STRING, nil, nil, nil, "The Spin Image Available message is sent once per second and indicates through what sequence number a spin is available.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.spin_request_message = ProtoField.new("Spin Request Message", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.spinrequestmessage", ftypes.STRING, nil, nil, nil, "The Spin Request message is used by a user's process to request transmission of a spin of the unit's order book.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.spin_response_message = ProtoField.new("Spin Response Message", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.spinresponsemessage", ftypes.STRING, nil, nil, nil, "The Spin Response message is sent in response to a user's Spin Request message indicating whether a spin will be sent.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.symbol_mapping_message = ProtoField.new("Symbol Mapping Message", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.symbolmappingmessage", ftypes.STRING, nil, nil, nil, "A Symbol Mapping message is used to map the 6 character multicast feed symbol field to an OSI symbol and Underlying. These messages are not sequenced (sequence = 0) and are sent continuously through the day at variable rates as bandwidth allows.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.time_message = ProtoField.new("Time Message", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.timemessage", ftypes.STRING, nil, nil, nil, "A Time message is immediately generated and sent when there is a PITCH event for a given clock second. If there is no PITCH event for a given clock second, then no Time message is sent for that second. The Time field is the number of seconds relative to midnight Eastern Time. All subsequent time offset fields for the same unit will use the new Time value as the base until another Time message is received for the same unit. The Time message will also include the Epoch Time field, which is the current time represented as the number of whole seconds since the Epoch (midnight January 1, 1970). A given trading day may span multiple calendar days. Market data recipients must prepare for a crossing of the midnight ET boundary. At such time, a new Time Reference message will be sent and the Time field in subsequent Time messages will reset to reflect the number of seconds from the most recent midnight ET time.")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.trading_status_message = ProtoField.new("Trading Status Message", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.tradingstatusmessage", ftypes.STRING, nil, nil, nil, "The Trading Status message is used to indicate the current trading status of a complex instrument. A Trading Status message will be sent whenever a complex instrument trading status changes. A Trading Status message will be sent for all complex instruments as they transition through various trading states. Starting at 7:30 a.m. ET, Cboe will send a Trading Status of Q once orders can be accepted for queuing in preparation for the RTH open. At or after 9:30 a.m. ET, Cboe will send a Trading Status of T as series are open for trading. Cboe will send a Trading Status of L as SPX or VIX series transition from RTH trading to Curb trading. A Trading Status message will also be sent: for a Regulatory Halt Q=Quotingperiod in any series where the underlying has experienced a Regulatory Halt as well as the T=Trading resumption for the same series. for instruments that are in a Q=Quoting period for auctions. The Trading Status field will be used to represent the status of the RTH (9:30 a.m. ET - 4:15 p.m. ET) and Curb sessions. The GTH Trading Status field will be used to represent the status of series that trade during the GTH session. The GTH session runs from 8:15 p.m. to 9:25 a.m. ET for SPX and VIX series.")

-- Cboe C1Options ComplexOptionsFutures Spin 1.0.0 Generated Fields
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.complex_leg_index = ProtoField.new("Complex Leg Index", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.complexlegindex", ftypes.UINT16)
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.futures_price_leg_index = ProtoField.new("Futures Price Leg Index", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.futurespricelegindex", ftypes.UINT16)
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.message_index = ProtoField.new("Message Index", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.messageindex", ftypes.UINT16)
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.timestamp = ProtoField.new("Timestamp", "cboe.c1options.complexoptionsfutures.spin.v1.0.0.timestamp", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.experts.length_too_small = ProtoExpert.new("cboe.c1options.complexoptionsfutures.spin.v1.0.0.lengthtoosmall", "Length too small to reach the end of its Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Cboe C1Options ComplexOptionsFutures Spin 1.0.0 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
cboe_c1options_complexoptionsfutures_spin_v1_0_0.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Cboe C1Options ComplexOptionsFutures Spin 1.0.0 Element Dissection Options
show.application_messages = true
show.repeating_groups = true
show.structs = true
show.headers = true
show.padding = false
show.indexes = true

-- Register Cboe C1Options ComplexOptionsFutures Spin 1.0.0 Show Options
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.prefs.show_application_messages then
    show.application_messages = omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.prefs.show_application_messages
  end
  if show.headers ~= omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.prefs.show_headers then
    show.headers = omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.prefs.show_headers
  end
  if show.padding ~= omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.prefs.show_padding then
    show.padding = omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.prefs.show_padding
  end
  if show.repeating_groups ~= omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.prefs.show_repeating_groups then
    show.repeating_groups = omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.prefs.show_repeating_groups
  end
  if show.structs ~= omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.prefs.show_structs then
    show.structs = omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.prefs.show_structs
  end
  if show.indexes ~= omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.prefs.show_indexes then
    show.indexes = omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.prefs.show_indexes
  end
  if cboe_c1options_complexoptionsfutures_spin_v1_0_0.timestamp_format ~= omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.prefs.timestamp_format then
    cboe_c1options_complexoptionsfutures_spin_v1_0_0.timestamp_format = omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.prefs.timestamp_format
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
cboe_c1options_complexoptionsfutures_spin_v1_0_0.conversation = {}
cboe_c1options_complexoptionsfutures_spin_v1_0_0.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
cboe_c1options_complexoptionsfutures_spin_v1_0_0.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
cboe_c1options_complexoptionsfutures_spin_v1_0_0.conversation.data = function(packet)
  local key = cboe_c1options_complexoptionsfutures_spin_v1_0_0.conversation.key(packet)
  local data = cboe_c1options_complexoptionsfutures_spin_v1_0_0.conversation.flows[key]
  if data == nil then
    data = { time = { last = nil, frames = {} } }
    cboe_c1options_complexoptionsfutures_spin_v1_0_0.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
cboe_c1options_complexoptionsfutures_spin_v1_0_0.conversation.current = nil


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
-- Cboe C1Options ComplexOptionsFutures Spin 1.0.0 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Auction Only Price: Not used for complex series. Will contain zero value.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.auction_only_price = {}

-- Size: Auction Only Price
cboe_c1options_complexoptionsfutures_spin_v1_0_0.auction_only_price.size = 8

-- Parse: Auction Only Price
cboe_c1options_complexoptionsfutures_spin_v1_0_0.auction_only_price.parse = TvbRange.le_int64

-- Display: Auction Only Price
cboe_c1options_complexoptionsfutures_spin_v1_0_0.auction_only_price.display = function(value)
  return "Auction Only Price: "..value
end

-- Translate: Auction Only Price
cboe_c1options_complexoptionsfutures_spin_v1_0_0.auction_only_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Auction Only Price
cboe_c1options_complexoptionsfutures_spin_v1_0_0.auction_only_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.auction_only_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_complexoptionsfutures_spin_v1_0_0.auction_only_price.parse(range)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.auction_only_price.translate(raw)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.auction_only_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.auction_only_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Type: G=GTH Opening O=RTH Opening H=Halt Re-Opening

cboe_c1options_complexoptionsfutures_spin_v1_0_0.auction_type = {}

-- Size: Auction Type
cboe_c1options_complexoptionsfutures_spin_v1_0_0.auction_type.size = 1

-- Parse: Auction Type
cboe_c1options_complexoptionsfutures_spin_v1_0_0.auction_type.parse = TvbRange.string

-- Display: Auction Type
cboe_c1options_complexoptionsfutures_spin_v1_0_0.auction_type.labels = {
  ["C"] = "Auction Type: Complex Auction Coa (C)",
  ["B"] = "Auction Type: Complex Aim (B)",
  ["G"] = "Auction Type: Gth Opening (G)",
  ["O"] = "Auction Type: Rth Opening (O)",
  ["H"] = "Auction Type: Halt Re Opening (H)",
}

cboe_c1options_complexoptionsfutures_spin_v1_0_0.auction_type.display = function(value)
  return cboe_c1options_complexoptionsfutures_spin_v1_0_0.auction_type.labels[value] or "Auction Type: Unknown("..value..")"
end

-- Dissect: Auction Type
cboe_c1options_complexoptionsfutures_spin_v1_0_0.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.auction_type.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.auction_type.parse(range)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.auction_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Buy Contracts: Cumulative Buy interest at the Indicative Price.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.buy_contracts = {}

-- Size: Buy Contracts
cboe_c1options_complexoptionsfutures_spin_v1_0_0.buy_contracts.size = 4

-- Parse: Buy Contracts
cboe_c1options_complexoptionsfutures_spin_v1_0_0.buy_contracts.parse = TvbRange.le_uint

-- Display: Buy Contracts
cboe_c1options_complexoptionsfutures_spin_v1_0_0.buy_contracts.display = function(value)
  return "Buy Contracts: "..value
end

-- Dissect: Buy Contracts
cboe_c1options_complexoptionsfutures_spin_v1_0_0.buy_contracts.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.buy_contracts.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.buy_contracts.parse(range)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.buy_contracts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.buy_contracts, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Complex Instrument Id Long: Complex Instrument right padded with spaces.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_id_long = {}

-- Size: Complex Instrument Id Long
cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_id_long.size = 8

-- Display: Complex Instrument Id Long
cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_id_long.display = function(value)
  return "Complex Instrument Id Long: "..value
end

-- Dissect: Complex Instrument Id Long
cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_id_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_id_long.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_id_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.complex_instrument_id_long, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Complex Instrument Id Short: Complex Instrument Id right padded with spaces.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_id_short = {}

-- Size: Complex Instrument Id Short
cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_id_short.size = 6

-- Display: Complex Instrument Id Short
cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_id_short.display = function(value)
  return "Complex Instrument Id Short: "..value
end

-- Dissect: Complex Instrument Id Short
cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_id_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_id_short.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_id_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.complex_instrument_id_short, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Complex Instrument Type: Complex Option Type F = One leg is a futures leg

cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_type = {}

-- Size: Complex Instrument Type
cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_type.size = 1

-- Parse: Complex Instrument Type
cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_type.parse = TvbRange.string

-- Display: Complex Instrument Type
cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_type.labels = {
  ["F"] = "Complex Instrument Type: One Leg Is A Futures Leg (F)",
}

cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_type.display = function(value)
  return cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_type.labels[value] or "Complex Instrument Type: Unknown("..value..")"
end

-- Dissect: Complex Instrument Type
cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_type.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_type.parse(range)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.complex_instrument_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Complex Instrument Underlying: Complex Instrument Underlying right padded with spaces.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_underlying = {}

-- Size: Complex Instrument Underlying
cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_underlying.size = 8

-- Display: Complex Instrument Underlying
cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_underlying.display = function(value)
  return "Complex Instrument Underlying: "..value
end

-- Dissect: Complex Instrument Underlying
cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_underlying.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_underlying.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_underlying.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.complex_instrument_underlying, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Complex Symbol Id: Complex Symbol right padded with spaces.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_symbol_id = {}

-- Size: Complex Symbol Id
cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_symbol_id.size = 6

-- Display: Complex Symbol Id
cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_symbol_id.display = function(value)
  return "Complex Symbol Id: "..value
end

-- Dissect: Complex Symbol Id
cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_symbol_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_symbol_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_symbol_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.complex_symbol_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Composite Market Bid Price: Not used for Complex series. Will contain zero value.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.composite_market_bid_price = {}

-- Size: Composite Market Bid Price
cboe_c1options_complexoptionsfutures_spin_v1_0_0.composite_market_bid_price.size = 8

-- Parse: Composite Market Bid Price
cboe_c1options_complexoptionsfutures_spin_v1_0_0.composite_market_bid_price.parse = TvbRange.le_int64

-- Display: Composite Market Bid Price
cboe_c1options_complexoptionsfutures_spin_v1_0_0.composite_market_bid_price.display = function(value)
  return "Composite Market Bid Price: "..value
end

-- Translate: Composite Market Bid Price
cboe_c1options_complexoptionsfutures_spin_v1_0_0.composite_market_bid_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Composite Market Bid Price
cboe_c1options_complexoptionsfutures_spin_v1_0_0.composite_market_bid_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.composite_market_bid_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_complexoptionsfutures_spin_v1_0_0.composite_market_bid_price.parse(range)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.composite_market_bid_price.translate(raw)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.composite_market_bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.composite_market_bid_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Composite Market Offer Price: Not used for complex series. Will contain zero value.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.composite_market_offer_price = {}

-- Size: Composite Market Offer Price
cboe_c1options_complexoptionsfutures_spin_v1_0_0.composite_market_offer_price.size = 8

-- Parse: Composite Market Offer Price
cboe_c1options_complexoptionsfutures_spin_v1_0_0.composite_market_offer_price.parse = TvbRange.le_int64

-- Display: Composite Market Offer Price
cboe_c1options_complexoptionsfutures_spin_v1_0_0.composite_market_offer_price.display = function(value)
  return "Composite Market Offer Price: "..value
end

-- Translate: Composite Market Offer Price
cboe_c1options_complexoptionsfutures_spin_v1_0_0.composite_market_offer_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Composite Market Offer Price
cboe_c1options_complexoptionsfutures_spin_v1_0_0.composite_market_offer_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.composite_market_offer_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_complexoptionsfutures_spin_v1_0_0.composite_market_offer_price.parse(range)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.composite_market_offer_price.translate(raw)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.composite_market_offer_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.composite_market_offer_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Epoch Time: Number of whole seconds since the Epoch (midnight January 1, 1970 UTC).

cboe_c1options_complexoptionsfutures_spin_v1_0_0.epoch_time = {}

-- Size: Epoch Time
cboe_c1options_complexoptionsfutures_spin_v1_0_0.epoch_time.size = 4

-- Parse: Epoch Time
cboe_c1options_complexoptionsfutures_spin_v1_0_0.epoch_time.parse = TvbRange.le_uint

-- Dissect: Epoch Time
cboe_c1options_complexoptionsfutures_spin_v1_0_0.epoch_time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.epoch_time.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.epoch_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.epoch_time
  if cboe_c1options_complexoptionsfutures_spin_v1_0_0.timestamp_format == 3 then field = omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.epoch_time_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Feed Symbol: Symbol right padded with spaces.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.feed_symbol = {}

-- Size: Feed Symbol
cboe_c1options_complexoptionsfutures_spin_v1_0_0.feed_symbol.size = 6

-- Display: Feed Symbol
cboe_c1options_complexoptionsfutures_spin_v1_0_0.feed_symbol.display = function(value)
  return "Feed Symbol: "..value
end

-- Dissect: Feed Symbol
cboe_c1options_complexoptionsfutures_spin_v1_0_0.feed_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.feed_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.feed_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.feed_symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler: (space filled)

cboe_c1options_complexoptionsfutures_spin_v1_0_0.filler = {}

-- Size: Filler
cboe_c1options_complexoptionsfutures_spin_v1_0_0.filler.size = 2

-- Display: Filler
cboe_c1options_complexoptionsfutures_spin_v1_0_0.filler.display = function(value)
  return "Filler: "..value
end

-- Dissect: Filler
cboe_c1options_complexoptionsfutures_spin_v1_0_0.filler.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.filler.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.filler.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.filler, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Futures Leg Price

cboe_c1options_complexoptionsfutures_spin_v1_0_0.futures_leg_price = {}

-- Size: Futures Leg Price
cboe_c1options_complexoptionsfutures_spin_v1_0_0.futures_leg_price.size = 8

-- Parse: Futures Leg Price
cboe_c1options_complexoptionsfutures_spin_v1_0_0.futures_leg_price.parse = TvbRange.le_int64

-- Display: Futures Leg Price
cboe_c1options_complexoptionsfutures_spin_v1_0_0.futures_leg_price.display = function(value)
  return "Futures Leg Price: "..value
end

-- Translate: Futures Leg Price
cboe_c1options_complexoptionsfutures_spin_v1_0_0.futures_leg_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Futures Leg Price
cboe_c1options_complexoptionsfutures_spin_v1_0_0.futures_leg_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.futures_leg_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_complexoptionsfutures_spin_v1_0_0.futures_leg_price.parse(range)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.futures_leg_price.translate(raw)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.futures_leg_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.futures_leg_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Futures Price Leg Count: The number of futures leg prices. This must match the number of futures
-- legs.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.futures_price_leg_count = {}

-- Size: Futures Price Leg Count
cboe_c1options_complexoptionsfutures_spin_v1_0_0.futures_price_leg_count.size = 1

-- Parse: Futures Price Leg Count
cboe_c1options_complexoptionsfutures_spin_v1_0_0.futures_price_leg_count.parse = TvbRange.uint

-- Display: Futures Price Leg Count
cboe_c1options_complexoptionsfutures_spin_v1_0_0.futures_price_leg_count.display = function(value)
  return "Futures Price Leg Count: "..value
end

-- Dissect: Futures Price Leg Count
cboe_c1options_complexoptionsfutures_spin_v1_0_0.futures_price_leg_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.futures_price_leg_count.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.futures_price_leg_count.parse(range)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.futures_price_leg_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.futures_price_leg_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Gth Trading Status: H=Halted Q=Quote-Only T=Trading

cboe_c1options_complexoptionsfutures_spin_v1_0_0.gth_trading_status = {}

-- Size: Gth Trading Status
cboe_c1options_complexoptionsfutures_spin_v1_0_0.gth_trading_status.size = 1

-- Parse: Gth Trading Status
cboe_c1options_complexoptionsfutures_spin_v1_0_0.gth_trading_status.parse = TvbRange.string

-- Display: Gth Trading Status
cboe_c1options_complexoptionsfutures_spin_v1_0_0.gth_trading_status.labels = {
  ["H"] = "Gth Trading Status: Halted (H)",
  ["Q"] = "Gth Trading Status: Quote Only (Q)",
  ["T"] = "Gth Trading Status: Trading (T)",
}

cboe_c1options_complexoptionsfutures_spin_v1_0_0.gth_trading_status.display = function(value)
  return cboe_c1options_complexoptionsfutures_spin_v1_0_0.gth_trading_status.labels[value] or "Gth Trading Status: Unknown("..value..")"
end

-- Dissect: Gth Trading Status
cboe_c1options_complexoptionsfutures_spin_v1_0_0.gth_trading_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.gth_trading_status.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.gth_trading_status.parse(range)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.gth_trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.gth_trading_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Indicative Price: SNBBO Collared Volume Maximizing Imbalance Minimizing Price computed on
-- combined Auction-Only and Continuous Book (if any). This is the price of the option legs only and
-- does not include the futures leg price.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.indicative_price = {}

-- Size: Indicative Price
cboe_c1options_complexoptionsfutures_spin_v1_0_0.indicative_price.size = 8

-- Parse: Indicative Price
cboe_c1options_complexoptionsfutures_spin_v1_0_0.indicative_price.parse = TvbRange.le_int64

-- Display: Indicative Price
cboe_c1options_complexoptionsfutures_spin_v1_0_0.indicative_price.display = function(value)
  return "Indicative Price: "..value
end

-- Translate: Indicative Price
cboe_c1options_complexoptionsfutures_spin_v1_0_0.indicative_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Indicative Price
cboe_c1options_complexoptionsfutures_spin_v1_0_0.indicative_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.indicative_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_complexoptionsfutures_spin_v1_0_0.indicative_price.parse(range)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.indicative_price.translate(raw)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.indicative_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.indicative_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Count: Number of Symbol Mapping and Complex Instrument Definition (if applicable)
-- messages which will be contained in this spin.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_count = {}

-- Size: Instrument Count
cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_count.size = 4

-- Parse: Instrument Count
cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_count.parse = TvbRange.le_uint

-- Display: Instrument Count
cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_count.display = function(value)
  return "Instrument Count: "..value
end

-- Dissect: Instrument Count
cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_count.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_count.parse(range)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.instrument_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Definition Response Status: Accepted or reason for reject.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_definition_response_status = {}

-- Size: Instrument Definition Response Status
cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_definition_response_status.size = 1

-- Parse: Instrument Definition Response Status
cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_definition_response_status.parse = TvbRange.string

-- Display: Instrument Definition Response Status
cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_definition_response_status.labels = {
  ["A"] = "Instrument Definition Response Status: Accepted (A)",
  ["O"] = "Instrument Definition Response Status: Out Of Range Sequence Must Be 0 (O)",
  ["S"] = "Instrument Definition Response Status: Spin Already In Progress Only One Spin Can Be Running At A Time (S)",
}

cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_definition_response_status.display = function(value)
  return cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_definition_response_status.labels[value] or "Instrument Definition Response Status: Unknown("..value..")"
end

-- Dissect: Instrument Definition Response Status
cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_definition_response_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_definition_response_status.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_definition_response_status.parse(range)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_definition_response_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.instrument_definition_response_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Count: The number of legs in the complex instrument. The maximum number of legs is 16.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_count = {}

-- Size: Leg Count
cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_count.size = 1

-- Parse: Leg Count
cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_count.parse = TvbRange.uint

-- Display: Leg Count
cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_count.display = function(value)
  return "Leg Count: "..value
end

-- Dissect: Leg Count
cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_count.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_count.parse(range)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.leg_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Index: The Leg Index the future price corresponds to. Leg Index is zero-based.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_index = {}

-- Size: Leg Index
cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_index.size = 1

-- Parse: Leg Index
cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_index.parse = TvbRange.uint

-- Display: Leg Index
cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_index.display = function(value)
  return "Leg Index: "..value
end

-- Dissect: Leg Index
cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_index.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_index.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_index.parse(range)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.leg_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Ratio: Leg ratio (positive for buy-side, negative for sell-side). This is the number of
-- contracts.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_ratio = {}

-- Size: Leg Ratio
cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_ratio.size = 4

-- Parse: Leg Ratio
cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_ratio.parse = TvbRange.le_int

-- Display: Leg Ratio
cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_ratio.display = function(value)
  return "Leg Ratio: "..value
end

-- Dissect: Leg Ratio
cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_ratio.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_ratio.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_ratio.parse(range)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.leg_ratio, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Security Type: O=Leg is an Option instrument F=Leg is an Futures instrument

cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_security_type = {}

-- Size: Leg Security Type
cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_security_type.size = 1

-- Parse: Leg Security Type
cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_security_type.parse = TvbRange.string

-- Display: Leg Security Type
cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_security_type.labels = {
  ["O"] = "Leg Security Type: Leg Is An Option Instrument (O)",
  ["F"] = "Leg Security Type: Leg Is An Futures Instrument (F)",
}

cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_security_type.display = function(value)
  return cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_security_type.labels[value] or "Leg Security Type: Unknown("..value..")"
end

-- Dissect: Leg Security Type
cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_security_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_security_type.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_security_type.parse(range)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_security_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.leg_security_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Symbol: Option or Futures Symbol of leg, right padded with spaces.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_symbol = {}

-- Size: Leg Symbol
cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_symbol.size = 6

-- Display: Leg Symbol
cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_symbol.display = function(value)
  return "Leg Symbol: "..value
end

-- Dissect: Leg Symbol
cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.leg_symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Length: Length of entire block of messages. Includes this header and Message Count messages to
-- follow

cboe_c1options_complexoptionsfutures_spin_v1_0_0.length = {}

-- Size: Length
cboe_c1options_complexoptionsfutures_spin_v1_0_0.length.size = 2

-- Parse: Length
cboe_c1options_complexoptionsfutures_spin_v1_0_0.length.parse = TvbRange.le_uint

-- Display: Length
cboe_c1options_complexoptionsfutures_spin_v1_0_0.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
cboe_c1options_complexoptionsfutures_spin_v1_0_0.length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.length.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.length.parse(range)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Login Response Status: Accepted or reason for reject.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.login_response_status = {}

-- Size: Login Response Status
cboe_c1options_complexoptionsfutures_spin_v1_0_0.login_response_status.size = 1

-- Parse: Login Response Status
cboe_c1options_complexoptionsfutures_spin_v1_0_0.login_response_status.parse = TvbRange.string

-- Display: Login Response Status
cboe_c1options_complexoptionsfutures_spin_v1_0_0.login_response_status.labels = {
  ["A"] = "Login Response Status: Login Accepted (A)",
  ["N"] = "Login Response Status: Not Authorized Invalid Username Password (N)",
  ["B"] = "Login Response Status: Session In Use (B)",
  ["S"] = "Login Response Status: Invalid Session (S)",
}

cboe_c1options_complexoptionsfutures_spin_v1_0_0.login_response_status.display = function(value)
  return cboe_c1options_complexoptionsfutures_spin_v1_0_0.login_response_status.labels[value] or "Login Response Status: Unknown("..value..")"
end

-- Dissect: Login Response Status
cboe_c1options_complexoptionsfutures_spin_v1_0_0.login_response_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.login_response_status.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.login_response_status.parse(range)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.login_response_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.login_response_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Count: Number of messages to follow this header

cboe_c1options_complexoptionsfutures_spin_v1_0_0.message_count = {}

-- Size: Message Count
cboe_c1options_complexoptionsfutures_spin_v1_0_0.message_count.size = 1

-- Parse: Message Count
cboe_c1options_complexoptionsfutures_spin_v1_0_0.message_count.parse = TvbRange.uint

-- Display: Message Count
cboe_c1options_complexoptionsfutures_spin_v1_0_0.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
cboe_c1options_complexoptionsfutures_spin_v1_0_0.message_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.message_count.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.message_count.parse(range)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.message_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Length: Current Pitch message length

cboe_c1options_complexoptionsfutures_spin_v1_0_0.message_length = {}

-- Size: Message Length
cboe_c1options_complexoptionsfutures_spin_v1_0_0.message_length.size = 1

-- Parse: Message Length
cboe_c1options_complexoptionsfutures_spin_v1_0_0.message_length.parse = TvbRange.uint

-- Display: Message Length
cboe_c1options_complexoptionsfutures_spin_v1_0_0.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
cboe_c1options_complexoptionsfutures_spin_v1_0_0.message_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.message_length.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.message_length.parse(range)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.message_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Type: Code identifying this message type

cboe_c1options_complexoptionsfutures_spin_v1_0_0.message_type = {}

-- Size: Message Type
cboe_c1options_complexoptionsfutures_spin_v1_0_0.message_type.size = 1

-- Parse: Message Type
cboe_c1options_complexoptionsfutures_spin_v1_0_0.message_type.parse = TvbRange.uint

-- Display: Message Type
cboe_c1options_complexoptionsfutures_spin_v1_0_0.message_type.display = function(value)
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
  if value == 0xFC then
    return "Message Type: Complex Options Futures Instrument Definition Message (0xFC)"
  end
  if value == 0x21 then
    return "Message Type: Add Order Long Message (0x21)"
  end
  if value == 0x22 then
    return "Message Type: Add Order Short Message (0x22)"
  end
  if value == 0x31 then
    return "Message Type: Trading Status Message (0x31)"
  end
  if value == 0xD1 then
    return "Message Type: Options Auction Update Message (0xD1)"
  end

  return "Message Type: Unknown("..string.format("0x%02X", value)..")"
end

-- Dissect: Message Type
cboe_c1options_complexoptionsfutures_spin_v1_0_0.message_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.message_type.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.message_type.parse(range)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Opening Condition: Not used for Complex series. Will contain zero value.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.opening_condition = {}

-- Size: Opening Condition
cboe_c1options_complexoptionsfutures_spin_v1_0_0.opening_condition.size = 1

-- Parse: Opening Condition
cboe_c1options_complexoptionsfutures_spin_v1_0_0.opening_condition.parse = TvbRange.string

-- Display: Opening Condition
cboe_c1options_complexoptionsfutures_spin_v1_0_0.opening_condition.display = function(value)
  return "Opening Condition: "..value
end

-- Dissect: Opening Condition
cboe_c1options_complexoptionsfutures_spin_v1_0_0.opening_condition.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.opening_condition.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.opening_condition.parse(range)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.opening_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.opening_condition, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Count: Always zero.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.order_count = {}

-- Size: Order Count
cboe_c1options_complexoptionsfutures_spin_v1_0_0.order_count.size = 4

-- Parse: Order Count
cboe_c1options_complexoptionsfutures_spin_v1_0_0.order_count.parse = TvbRange.le_uint

-- Display: Order Count
cboe_c1options_complexoptionsfutures_spin_v1_0_0.order_count.display = function(value)
  return "Order Count: "..value
end

-- Dissect: Order Count
cboe_c1options_complexoptionsfutures_spin_v1_0_0.order_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.order_count.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.order_count.parse(range)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.order_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.order_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Id: Day-specific identifier assigned to this order

cboe_c1options_complexoptionsfutures_spin_v1_0_0.order_id = {}

-- Size: Order Id
cboe_c1options_complexoptionsfutures_spin_v1_0_0.order_id.size = 8

-- Parse: Order Id
cboe_c1options_complexoptionsfutures_spin_v1_0_0.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
cboe_c1options_complexoptionsfutures_spin_v1_0_0.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
cboe_c1options_complexoptionsfutures_spin_v1_0_0.order_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.order_id.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.order_id.parse(range)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Osi Symbol

cboe_c1options_complexoptionsfutures_spin_v1_0_0.osi_symbol = {}

-- Size: Osi Symbol
cboe_c1options_complexoptionsfutures_spin_v1_0_0.osi_symbol.size = 21

-- Display: Osi Symbol
cboe_c1options_complexoptionsfutures_spin_v1_0_0.osi_symbol.display = function(value)
  return "Osi Symbol: "..value
end

-- Dissect: Osi Symbol
cboe_c1options_complexoptionsfutures_spin_v1_0_0.osi_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.osi_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.osi_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.osi_symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Password: Password supplied by Cboe.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.password = {}

-- Size: Password
cboe_c1options_complexoptionsfutures_spin_v1_0_0.password.size = 10

-- Display: Password
cboe_c1options_complexoptionsfutures_spin_v1_0_0.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
cboe_c1options_complexoptionsfutures_spin_v1_0_0.password.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.password, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity Long: Instrument quantity added to the complex book (may be less than the number
-- entered).

cboe_c1options_complexoptionsfutures_spin_v1_0_0.quantity_long = {}

-- Size: Quantity Long
cboe_c1options_complexoptionsfutures_spin_v1_0_0.quantity_long.size = 4

-- Parse: Quantity Long
cboe_c1options_complexoptionsfutures_spin_v1_0_0.quantity_long.parse = TvbRange.le_uint

-- Display: Quantity Long
cboe_c1options_complexoptionsfutures_spin_v1_0_0.quantity_long.display = function(value)
  return "Quantity Long: "..value
end

-- Dissect: Quantity Long
cboe_c1options_complexoptionsfutures_spin_v1_0_0.quantity_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.quantity_long.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.quantity_long.parse(range)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.quantity_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.quantity_long, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity Short: Instrument quantity being added to the complex book (may be less than the number
-- entered).

cboe_c1options_complexoptionsfutures_spin_v1_0_0.quantity_short = {}

-- Size: Quantity Short
cboe_c1options_complexoptionsfutures_spin_v1_0_0.quantity_short.size = 2

-- Parse: Quantity Short
cboe_c1options_complexoptionsfutures_spin_v1_0_0.quantity_short.parse = TvbRange.le_uint

-- Display: Quantity Short
cboe_c1options_complexoptionsfutures_spin_v1_0_0.quantity_short.display = function(value)
  return "Quantity Short: "..value
end

-- Dissect: Quantity Short
cboe_c1options_complexoptionsfutures_spin_v1_0_0.quantity_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.quantity_short.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.quantity_short.parse(range)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.quantity_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.quantity_short, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reference Price: Not used for complex series. Will contain zero value.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.reference_price = {}

-- Size: Reference Price
cboe_c1options_complexoptionsfutures_spin_v1_0_0.reference_price.size = 8

-- Parse: Reference Price
cboe_c1options_complexoptionsfutures_spin_v1_0_0.reference_price.parse = TvbRange.le_uint64

-- Display: Reference Price
cboe_c1options_complexoptionsfutures_spin_v1_0_0.reference_price.display = function(value)
  return "Reference Price: "..value
end

-- Translate: Reference Price
cboe_c1options_complexoptionsfutures_spin_v1_0_0.reference_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Reference Price
cboe_c1options_complexoptionsfutures_spin_v1_0_0.reference_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.reference_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_complexoptionsfutures_spin_v1_0_0.reference_price.parse(range)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.reference_price.translate(raw)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.reference_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 1: Reserved

cboe_c1options_complexoptionsfutures_spin_v1_0_0.reserved_1 = {}

-- Size: Reserved 1
cboe_c1options_complexoptionsfutures_spin_v1_0_0.reserved_1.size = 1

-- Parse: Reserved 1
cboe_c1options_complexoptionsfutures_spin_v1_0_0.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
cboe_c1options_complexoptionsfutures_spin_v1_0_0.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
cboe_c1options_complexoptionsfutures_spin_v1_0_0.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.reserved_1.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.reserved_1.parse(range):tohex(false, " ")
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 2: Reserved

cboe_c1options_complexoptionsfutures_spin_v1_0_0.reserved_2 = {}

-- Size: Reserved 2
cboe_c1options_complexoptionsfutures_spin_v1_0_0.reserved_2.size = 2

-- Parse: Reserved 2
cboe_c1options_complexoptionsfutures_spin_v1_0_0.reserved_2.parse = TvbRange.bytes

-- Display: Reserved 2
cboe_c1options_complexoptionsfutures_spin_v1_0_0.reserved_2.display = function(value)
  return "Reserved 2: "..value
end

-- Dissect: Reserved 2
cboe_c1options_complexoptionsfutures_spin_v1_0_0.reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.reserved_2.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.reserved_2.parse(range):tohex(false, " ")
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.reserved_2, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 3: Reserved

cboe_c1options_complexoptionsfutures_spin_v1_0_0.reserved_3 = {}

-- Size: Reserved 3
cboe_c1options_complexoptionsfutures_spin_v1_0_0.reserved_3.size = 3

-- Parse: Reserved 3
cboe_c1options_complexoptionsfutures_spin_v1_0_0.reserved_3.parse = TvbRange.bytes

-- Display: Reserved 3
cboe_c1options_complexoptionsfutures_spin_v1_0_0.reserved_3.display = function(value)
  return "Reserved 3: "..value
end

-- Dissect: Reserved 3
cboe_c1options_complexoptionsfutures_spin_v1_0_0.reserved_3.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.reserved_3.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.reserved_3.parse(range):tohex(false, " ")
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.reserved_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.reserved_3, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Second Reserved 1: Reserved

cboe_c1options_complexoptionsfutures_spin_v1_0_0.second_reserved_1 = {}

-- Size: Second Reserved 1
cboe_c1options_complexoptionsfutures_spin_v1_0_0.second_reserved_1.size = 1

-- Parse: Second Reserved 1
cboe_c1options_complexoptionsfutures_spin_v1_0_0.second_reserved_1.parse = TvbRange.bytes

-- Display: Second Reserved 1
cboe_c1options_complexoptionsfutures_spin_v1_0_0.second_reserved_1.display = function(value)
  return "Second Reserved 1: "..value
end

-- Dissect: Second Reserved 1
cboe_c1options_complexoptionsfutures_spin_v1_0_0.second_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.second_reserved_1.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.second_reserved_1.parse(range):tohex(false, " ")
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.second_reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.second_reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sell Contracts: Cumulative Sell interest at the Indicative Price.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.sell_contracts = {}

-- Size: Sell Contracts
cboe_c1options_complexoptionsfutures_spin_v1_0_0.sell_contracts.size = 4

-- Parse: Sell Contracts
cboe_c1options_complexoptionsfutures_spin_v1_0_0.sell_contracts.parse = TvbRange.le_uint

-- Display: Sell Contracts
cboe_c1options_complexoptionsfutures_spin_v1_0_0.sell_contracts.display = function(value)
  return "Sell Contracts: "..value
end

-- Dissect: Sell Contracts
cboe_c1options_complexoptionsfutures_spin_v1_0_0.sell_contracts.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.sell_contracts.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.sell_contracts.parse(range)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.sell_contracts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.sell_contracts, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequence: Spin is available which is current through this sequence number.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.sequence = {}

-- Size: Sequence
cboe_c1options_complexoptionsfutures_spin_v1_0_0.sequence.size = 4

-- Parse: Sequence
cboe_c1options_complexoptionsfutures_spin_v1_0_0.sequence.parse = TvbRange.le_uint

-- Display: Sequence
cboe_c1options_complexoptionsfutures_spin_v1_0_0.sequence.display = function(value)
  return "Sequence: "..value
end

-- Dissect: Sequence
cboe_c1options_complexoptionsfutures_spin_v1_0_0.sequence.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.sequence.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.sequence.parse(range)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.sequence, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Sub Id: SessionSubId supplied by Cboe.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.session_sub_id = {}

-- Size: Session Sub Id
cboe_c1options_complexoptionsfutures_spin_v1_0_0.session_sub_id.size = 4

-- Display: Session Sub Id
cboe_c1options_complexoptionsfutures_spin_v1_0_0.session_sub_id.display = function(value)
  return "Session Sub Id: "..value
end

-- Dissect: Session Sub Id
cboe_c1options_complexoptionsfutures_spin_v1_0_0.session_sub_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.session_sub_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.session_sub_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.session_sub_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side Indicator: B = Buy Order S = Sell Order

cboe_c1options_complexoptionsfutures_spin_v1_0_0.side_indicator = {}

-- Size: Side Indicator
cboe_c1options_complexoptionsfutures_spin_v1_0_0.side_indicator.size = 1

-- Parse: Side Indicator
cboe_c1options_complexoptionsfutures_spin_v1_0_0.side_indicator.parse = TvbRange.string

-- Display: Side Indicator
cboe_c1options_complexoptionsfutures_spin_v1_0_0.side_indicator.labels = {
  ["B"] = "Side Indicator: Buy Order (B)",
  ["S"] = "Side Indicator: Sell Order (S)",
}

cboe_c1options_complexoptionsfutures_spin_v1_0_0.side_indicator.display = function(value)
  return cboe_c1options_complexoptionsfutures_spin_v1_0_0.side_indicator.labels[value] or "Side Indicator: Unknown("..value..")"
end

-- Dissect: Side Indicator
cboe_c1options_complexoptionsfutures_spin_v1_0_0.side_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.side_indicator.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.side_indicator.parse(range)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.side_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.side_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Signed Price Long: The limit order price. This is the price of the option legs only and does not
-- include the futures leg price.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.signed_price_long = {}

-- Size: Signed Price Long
cboe_c1options_complexoptionsfutures_spin_v1_0_0.signed_price_long.size = 8

-- Parse: Signed Price Long
cboe_c1options_complexoptionsfutures_spin_v1_0_0.signed_price_long.parse = TvbRange.le_int64

-- Display: Signed Price Long
cboe_c1options_complexoptionsfutures_spin_v1_0_0.signed_price_long.display = function(value)
  return "Signed Price Long: "..value
end

-- Translate: Signed Price Long
cboe_c1options_complexoptionsfutures_spin_v1_0_0.signed_price_long.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Signed Price Long
cboe_c1options_complexoptionsfutures_spin_v1_0_0.signed_price_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.signed_price_long.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_complexoptionsfutures_spin_v1_0_0.signed_price_long.parse(range)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.signed_price_long.translate(raw)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.signed_price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.signed_price_long, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Signed Price Short: The limit order price. This is the price of the option legs only and does not
-- include the futures leg price.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.signed_price_short = {}

-- Size: Signed Price Short
cboe_c1options_complexoptionsfutures_spin_v1_0_0.signed_price_short.size = 2

-- Parse: Signed Price Short
cboe_c1options_complexoptionsfutures_spin_v1_0_0.signed_price_short.parse = TvbRange.le_int

-- Display: Signed Price Short
cboe_c1options_complexoptionsfutures_spin_v1_0_0.signed_price_short.display = function(value)
  return "Signed Price Short: "..value
end

-- Translate: Signed Price Short
cboe_c1options_complexoptionsfutures_spin_v1_0_0.signed_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Signed Price Short
cboe_c1options_complexoptionsfutures_spin_v1_0_0.signed_price_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.signed_price_short.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_complexoptionsfutures_spin_v1_0_0.signed_price_short.parse(range)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.signed_price_short.translate(raw)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.signed_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.signed_price_short, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Spin Response Status: Accepted or reason for reject. All non-A status codes should be interpreted
-- as a reject.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_response_status = {}

-- Size: Spin Response Status
cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_response_status.size = 1

-- Parse: Spin Response Status
cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_response_status.parse = TvbRange.string

-- Display: Spin Response Status
cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_response_status.labels = {
  ["A"] = "Spin Response Status: Accepted (A)",
  ["O"] = "Spin Response Status: Out Of Range Sequence Requested Is Greater Than Sequence Available By The Next Spin (O)",
  ["S"] = "Spin Response Status: Spin Already In Progress Only One Spin Can Be Running At A Time (S)",
}

cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_response_status.display = function(value)
  return cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_response_status.labels[value] or "Spin Response Status: Unknown("..value..")"
end

-- Dissect: Spin Response Status
cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_response_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_response_status.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_response_status.parse(range)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_response_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.spin_response_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol Condition: N = Normal C = Closing Only

cboe_c1options_complexoptionsfutures_spin_v1_0_0.symbol_condition = {}

-- Size: Symbol Condition
cboe_c1options_complexoptionsfutures_spin_v1_0_0.symbol_condition.size = 1

-- Parse: Symbol Condition
cboe_c1options_complexoptionsfutures_spin_v1_0_0.symbol_condition.parse = TvbRange.string

-- Display: Symbol Condition
cboe_c1options_complexoptionsfutures_spin_v1_0_0.symbol_condition.labels = {
  ["N"] = "Symbol Condition: Normal (N)",
  ["C"] = "Symbol Condition: Closing Only (C)",
}

cboe_c1options_complexoptionsfutures_spin_v1_0_0.symbol_condition.display = function(value)
  return cboe_c1options_complexoptionsfutures_spin_v1_0_0.symbol_condition.labels[value] or "Symbol Condition: Unknown("..value..")"
end

-- Dissect: Symbol Condition
cboe_c1options_complexoptionsfutures_spin_v1_0_0.symbol_condition.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.symbol_condition.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.symbol_condition.parse(range)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.symbol_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.symbol_condition, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time: Number of whole seconds from midnight Eastern Time

cboe_c1options_complexoptionsfutures_spin_v1_0_0.time = {}

-- Size: Time
cboe_c1options_complexoptionsfutures_spin_v1_0_0.time.size = 4

-- Parse: Time
cboe_c1options_complexoptionsfutures_spin_v1_0_0.time.parse = TvbRange.le_uint

-- Store: Time
cboe_c1options_complexoptionsfutures_spin_v1_0_0.time.current = nil

-- Generated: Time
cboe_c1options_complexoptionsfutures_spin_v1_0_0.time.generated = function(value, range, packet, parent)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.time.display(value)
  local time = tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.time, range, value, display)
  tree.set_generated(time)
end

-- Display: Time
cboe_c1options_complexoptionsfutures_spin_v1_0_0.time.display = function(value)
  return "Time: "..value
end

-- Dissect: Time
cboe_c1options_complexoptionsfutures_spin_v1_0_0.time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.time.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.time.parse(range)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time Offset: Nanosecond offset from last unit timestamp.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.time_offset = {}

-- Size: Time Offset
cboe_c1options_complexoptionsfutures_spin_v1_0_0.time_offset.size = 4

-- Parse: Time Offset
cboe_c1options_complexoptionsfutures_spin_v1_0_0.time_offset.parse = TvbRange.le_uint

-- Display: Time Offset
cboe_c1options_complexoptionsfutures_spin_v1_0_0.time_offset.display = function(value)
  return "Time Offset: "..value
end

-- Dissect: Time Offset
cboe_c1options_complexoptionsfutures_spin_v1_0_0.time_offset.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.time_offset.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.time_offset.parse(range)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.time_offset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.time_offset, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Status: H=Halted L=Curb Trading Q=Quote-Only T=RTH Trading

cboe_c1options_complexoptionsfutures_spin_v1_0_0.trading_status = {}

-- Size: Trading Status
cboe_c1options_complexoptionsfutures_spin_v1_0_0.trading_status.size = 1

-- Parse: Trading Status
cboe_c1options_complexoptionsfutures_spin_v1_0_0.trading_status.parse = TvbRange.string

-- Display: Trading Status
cboe_c1options_complexoptionsfutures_spin_v1_0_0.trading_status.labels = {
  ["H"] = "Trading Status: Halted (H)",
  ["L"] = "Trading Status: Curb Trading (L)",
  ["Q"] = "Trading Status: Quote Only (Q)",
  ["T"] = "Trading Status: Rth Trading (T)",
}

cboe_c1options_complexoptionsfutures_spin_v1_0_0.trading_status.display = function(value)
  return cboe_c1options_complexoptionsfutures_spin_v1_0_0.trading_status.labels[value] or "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
cboe_c1options_complexoptionsfutures_spin_v1_0_0.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.trading_status.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.trading_status.parse(range)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.trading_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying: Symbol of underlying equity right padded with spaces. All spaces if not available or
-- not applicable.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.underlying = {}

-- Size: Underlying
cboe_c1options_complexoptionsfutures_spin_v1_0_0.underlying.size = 8

-- Display: Underlying
cboe_c1options_complexoptionsfutures_spin_v1_0_0.underlying.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying: No Value"
  end

  return "Underlying: "..value
end

-- Dissect: Underlying
cboe_c1options_complexoptionsfutures_spin_v1_0_0.underlying.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.underlying.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.underlying.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Underlying: No Value"
  end

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.underlying, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Unit: Unit that applies to messages included in this header

cboe_c1options_complexoptionsfutures_spin_v1_0_0.unit = {}

-- Size: Unit
cboe_c1options_complexoptionsfutures_spin_v1_0_0.unit.size = 1

-- Parse: Unit
cboe_c1options_complexoptionsfutures_spin_v1_0_0.unit.parse = TvbRange.uint

-- Display: Unit
cboe_c1options_complexoptionsfutures_spin_v1_0_0.unit.display = function(value)
  return "Unit: "..value
end

-- Dissect: Unit
cboe_c1options_complexoptionsfutures_spin_v1_0_0.unit.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.unit.size
  local range = buffer(offset, length)
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.unit.parse(range)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.unit, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Username: Username supplied by Cboe.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.username = {}

-- Size: Username
cboe_c1options_complexoptionsfutures_spin_v1_0_0.username.size = 4

-- Display: Username
cboe_c1options_complexoptionsfutures_spin_v1_0_0.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
cboe_c1options_complexoptionsfutures_spin_v1_0_0.username.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.username, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Timestamp

cboe_c1options_complexoptionsfutures_spin_v1_0_0.timestamp = {}

-- Translate: Timestamp
cboe_c1options_complexoptionsfutures_spin_v1_0_0.timestamp.translate = function(time_offset, stored_time)
  return UInt64.new(stored_time) * 1000000000 + time_offset
end

-- Display: Timestamp
cboe_c1options_complexoptionsfutures_spin_v1_0_0.timestamp.display = function(time_offset, stored_time, packet)
  -- Raw display mode
  if cboe_c1options_complexoptionsfutures_spin_v1_0_0.timestamp_format == 0 then
    return "Timestamp: "..(stored_time * 1000000000 + time_offset)
  end

  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_time + math.floor(time_offset / 1000000000)
  local fraction = time_offset % 1000000000

  -- Full datetime mode (the day the frame that carried it settled on)
  if cboe_c1options_complexoptionsfutures_spin_v1_0_0.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      local format = cboe_c1options_complexoptionsfutures_spin_v1_0_0.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", fraction)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
cboe_c1options_complexoptionsfutures_spin_v1_0_0.timestamp.composite = function(buffer, offset, stored_time, packet, parent)
  local length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.time_offset.size
  local range = buffer(offset, length)
  local time_offset = range:le_uint()
  local value = cboe_c1options_complexoptionsfutures_spin_v1_0_0.timestamp.translate(time_offset, stored_time)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.timestamp.display(time_offset, stored_time, packet)
  parent = tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.timestamp, range, value, display)

  cboe_c1options_complexoptionsfutures_spin_v1_0_0.time.generated(stored_time, range, packet, parent)

  display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.time_offset.display(time_offset)
  tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.time_offset, range, time_offset, display)

  return offset + length, value
end

-- Dissect: Timestamp
cboe_c1options_complexoptionsfutures_spin_v1_0_0.timestamp.dissect = function(buffer, offset, packet, parent)
  if cboe_c1options_complexoptionsfutures_spin_v1_0_0.timestamp_format ~= 0 then
    local stored_time = cboe_c1options_complexoptionsfutures_spin_v1_0_0.time.current

    if stored_time ~= nil then
      return cboe_c1options_complexoptionsfutures_spin_v1_0_0.timestamp.composite(buffer, offset, stored_time, packet, parent)
    end
  end

  return cboe_c1options_complexoptionsfutures_spin_v1_0_0.time_offset.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Cboe C1Options ComplexOptionsFutures Spin 1.0.0
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Options Auction Update Message: Options Auction Update messages are used to disseminate price and
-- size information during the Opening and Re-Opening (halt) process for complex instruments. The
-- Options Auction Update messages are sent every 5 seconds during an opening period. Refer to the
-- Cboe Options Complex Book Process specification for more information.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.options_auction_update_message = {}

-- Size: Options Auction Update Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.options_auction_update_message.size =
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.time_offset.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_id_long.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.auction_type.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.reference_price.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.buy_contracts.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.sell_contracts.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.indicative_price.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.auction_only_price.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.opening_condition.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.composite_market_bid_price.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.composite_market_offer_price.size

-- Display: Options Auction Update Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.options_auction_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Options Auction Update Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.options_auction_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_complexoptionsfutures_spin_v1_0_0.timestamp.dissect(buffer, index, packet, parent)

  -- Complex Instrument Id Long: Printable ASCII
  index, complex_instrument_id_long = cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_id_long.dissect(buffer, index, packet, parent)

  -- Auction Type: Alphanumeric
  index, auction_type = cboe_c1options_complexoptionsfutures_spin_v1_0_0.auction_type.dissect(buffer, index, packet, parent)

  -- Reference Price: Binary Long Price
  index, reference_price = cboe_c1options_complexoptionsfutures_spin_v1_0_0.reference_price.dissect(buffer, index, packet, parent)

  -- Buy Contracts: Binary
  index, buy_contracts = cboe_c1options_complexoptionsfutures_spin_v1_0_0.buy_contracts.dissect(buffer, index, packet, parent)

  -- Sell Contracts: Binary
  index, sell_contracts = cboe_c1options_complexoptionsfutures_spin_v1_0_0.sell_contracts.dissect(buffer, index, packet, parent)

  -- Indicative Price: Binary Signed Long Price
  index, indicative_price = cboe_c1options_complexoptionsfutures_spin_v1_0_0.indicative_price.dissect(buffer, index, packet, parent)

  -- Auction Only Price: Binary Signed Long Price
  index, auction_only_price = cboe_c1options_complexoptionsfutures_spin_v1_0_0.auction_only_price.dissect(buffer, index, packet, parent)

  -- Opening Condition: Alphanumeric
  index, opening_condition = cboe_c1options_complexoptionsfutures_spin_v1_0_0.opening_condition.dissect(buffer, index, packet, parent)

  -- Composite Market Bid Price: Binary Signed Long Price
  index, composite_market_bid_price = cboe_c1options_complexoptionsfutures_spin_v1_0_0.composite_market_bid_price.dissect(buffer, index, packet, parent)

  -- Composite Market Offer Price: Binary Signed Long Price
  index, composite_market_offer_price = cboe_c1options_complexoptionsfutures_spin_v1_0_0.composite_market_offer_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Options Auction Update Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.options_auction_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.options_auction_update_message, buffer(offset, 0))
    local index = cboe_c1options_complexoptionsfutures_spin_v1_0_0.options_auction_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.options_auction_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_complexoptionsfutures_spin_v1_0_0.options_auction_update_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trading Status Message: The Trading Status message is used to indicate the current trading status
-- of a complex instrument. A Trading Status message will be sent whenever a complex instrument
-- trading status changes. A Trading Status message will be sent for all complex instruments as they
-- transition through various trading states. Starting at 7:30 a.m. ET, Cboe will send a Trading
-- Status of Q once orders can be accepted for queuing in preparation for the RTH open. At or after
-- 9:30 a.m. ET, Cboe will send a Trading Status of T as series are open for trading. Cboe will send
-- a Trading Status of L as SPX or VIX series transition from RTH trading to Curb trading. A Trading
-- Status message will also be sent: for a Regulatory Halt Q=Quotingperiod in any series where the
-- underlying has experienced a Regulatory Halt as well as the T=Trading resumption for the same
-- series. for instruments that are in a Q=Quoting period for auctions. The Trading Status field
-- will be used to represent the status of the RTH (9:30 a.m. ET - 4:15 p.m. ET) and Curb sessions.
-- The GTH Trading Status field will be used to represent the status of series that trade during the
-- GTH session. The GTH session runs from 8:15 p.m. to 9:25 a.m. ET for SPX and VIX series.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.trading_status_message = {}

-- Size: Trading Status Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.trading_status_message.size =
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.time_offset.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_symbol_id.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.reserved_2.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.trading_status.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.reserved_1.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.gth_trading_status.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.second_reserved_1.size

-- Display: Trading Status Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.trading_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Status Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.trading_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_complexoptionsfutures_spin_v1_0_0.timestamp.dissect(buffer, index, packet, parent)

  -- Complex Symbol Id: Printable ASCII
  index, complex_symbol_id = cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_symbol_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: Reserved
  if show.padding then
    index, reserved_2 = cboe_c1options_complexoptionsfutures_spin_v1_0_0.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_c1options_complexoptionsfutures_spin_v1_0_0.reserved_2.size
  end

  -- Trading Status: Alpha
  index, trading_status = cboe_c1options_complexoptionsfutures_spin_v1_0_0.trading_status.dissect(buffer, index, packet, parent)

  -- Reserved 1: Reserved
  if show.padding then
    index, reserved_1 = cboe_c1options_complexoptionsfutures_spin_v1_0_0.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_c1options_complexoptionsfutures_spin_v1_0_0.reserved_1.size
  end

  -- Gth Trading Status: Alpha
  index, gth_trading_status = cboe_c1options_complexoptionsfutures_spin_v1_0_0.gth_trading_status.dissect(buffer, index, packet, parent)

  -- Second Reserved 1: Reserved
  if show.padding then
    index, second_reserved_1 = cboe_c1options_complexoptionsfutures_spin_v1_0_0.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_c1options_complexoptionsfutures_spin_v1_0_0.second_reserved_1.size
  end

  return index
end

-- Dissect: Trading Status Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.trading_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.trading_status_message, buffer(offset, 0))
    local index = cboe_c1options_complexoptionsfutures_spin_v1_0_0.trading_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.trading_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_complexoptionsfutures_spin_v1_0_0.trading_status_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Add Order Short Message: An Add Order message represents a newly accepted visible order on the
-- Cboe complex book. It includes a day-specific Order Id assigned by Cboe to the complex order.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.add_order_short_message = {}

-- Size: Add Order Short Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.add_order_short_message.size =
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.time_offset.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.order_id.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.side_indicator.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.quantity_short.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_id_short.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.signed_price_short.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.reserved_1.size

-- Display: Add Order Short Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.add_order_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Short Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.add_order_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_complexoptionsfutures_spin_v1_0_0.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_c1options_complexoptionsfutures_spin_v1_0_0.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_c1options_complexoptionsfutures_spin_v1_0_0.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity Short: Binary
  index, quantity_short = cboe_c1options_complexoptionsfutures_spin_v1_0_0.quantity_short.dissect(buffer, index, packet, parent)

  -- Complex Instrument Id Short: Printable ASCII
  index, complex_instrument_id_short = cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_id_short.dissect(buffer, index, packet, parent)

  -- Signed Price Short: Binary Signed Short Price
  index, signed_price_short = cboe_c1options_complexoptionsfutures_spin_v1_0_0.signed_price_short.dissect(buffer, index, packet, parent)

  -- Reserved 1: Reserved
  if show.padding then
    index, reserved_1 = cboe_c1options_complexoptionsfutures_spin_v1_0_0.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_c1options_complexoptionsfutures_spin_v1_0_0.reserved_1.size
  end

  return index
end

-- Dissect: Add Order Short Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.add_order_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.add_order_short_message, buffer(offset, 0))
    local index = cboe_c1options_complexoptionsfutures_spin_v1_0_0.add_order_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.add_order_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_complexoptionsfutures_spin_v1_0_0.add_order_short_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Add Order Long Message: An Add Order message represents a newly accepted visible order on the
-- Cboe complex book. It includes a day-specific Order Id assigned by Cboe to the complex order.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.add_order_long_message = {}

-- Size: Add Order Long Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.add_order_long_message.size =
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.time_offset.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.order_id.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.side_indicator.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.quantity_long.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_id_short.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.signed_price_long.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.reserved_1.size

-- Display: Add Order Long Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.add_order_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Long Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.add_order_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_complexoptionsfutures_spin_v1_0_0.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_c1options_complexoptionsfutures_spin_v1_0_0.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_c1options_complexoptionsfutures_spin_v1_0_0.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity Long: Binary
  index, quantity_long = cboe_c1options_complexoptionsfutures_spin_v1_0_0.quantity_long.dissect(buffer, index, packet, parent)

  -- Complex Instrument Id Short: Printable ASCII
  index, complex_instrument_id_short = cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_id_short.dissect(buffer, index, packet, parent)

  -- Signed Price Long: Binary Signed Long Price
  index, signed_price_long = cboe_c1options_complexoptionsfutures_spin_v1_0_0.signed_price_long.dissect(buffer, index, packet, parent)

  -- Reserved 1: Reserved
  if show.padding then
    index, reserved_1 = cboe_c1options_complexoptionsfutures_spin_v1_0_0.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_c1options_complexoptionsfutures_spin_v1_0_0.reserved_1.size
  end

  return index
end

-- Dissect: Add Order Long Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.add_order_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.add_order_long_message, buffer(offset, 0))
    local index = cboe_c1options_complexoptionsfutures_spin_v1_0_0.add_order_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.add_order_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_complexoptionsfutures_spin_v1_0_0.add_order_long_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Futures Price Leg: The following fields repeat Futures Leg Price Count times. Futures Price Leg
-- Index is zero-based.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.futures_price_leg = {}

-- Size: Futures Price Leg
cboe_c1options_complexoptionsfutures_spin_v1_0_0.futures_price_leg.size =
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_index.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.futures_leg_price.size

-- Display: Futures Price Leg
cboe_c1options_complexoptionsfutures_spin_v1_0_0.futures_price_leg.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Futures Price Leg
cboe_c1options_complexoptionsfutures_spin_v1_0_0.futures_price_leg.fields = function(buffer, offset, packet, parent, futures_price_leg_index)
  local index = offset

  -- Implicit Futures Price Leg Index
  if futures_price_leg_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.futures_price_leg_index, futures_price_leg_index)
    tree.set_generated(iteration)
  end

  -- Leg Index: Binary
  index, leg_index = cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_index.dissect(buffer, index, packet, parent)

  -- Futures Leg Price: Binary Unsigned Price
  index, futures_leg_price = cboe_c1options_complexoptionsfutures_spin_v1_0_0.futures_leg_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Futures Price Leg
cboe_c1options_complexoptionsfutures_spin_v1_0_0.futures_price_leg.dissect = function(buffer, offset, packet, parent, futures_price_leg_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.futures_price_leg, buffer(offset, 0))
    local index = cboe_c1options_complexoptionsfutures_spin_v1_0_0.futures_price_leg.fields(buffer, offset, packet, parent, futures_price_leg_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.futures_price_leg.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_complexoptionsfutures_spin_v1_0_0.futures_price_leg.fields(buffer, offset, packet, parent, futures_price_leg_index)
  end
end

-----------------------------------------------------------------------
-- Complex Leg: The following fields repeat Leg Count times for multi-leg strategies. Leg Index is
-- zero-based.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_leg = {}

-- Size: Complex Leg
cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_leg.size =
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_symbol.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_ratio.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_security_type.size

-- Display: Complex Leg
cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_leg.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Leg
cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_leg.fields = function(buffer, offset, packet, parent, complex_leg_index)
  local index = offset

  -- Implicit Complex Leg Index
  if complex_leg_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.complex_leg_index, complex_leg_index)
    tree.set_generated(iteration)
  end

  -- Leg Symbol: Printable ASCII
  index, leg_symbol = cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_symbol.dissect(buffer, index, packet, parent)

  -- Leg Ratio: Signed Binary
  index, leg_ratio = cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_ratio.dissect(buffer, index, packet, parent)

  -- Leg Security Type: Alphanumeric
  index, leg_security_type = cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_security_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Complex Leg
cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_leg.dissect = function(buffer, offset, packet, parent, complex_leg_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.complex_leg, buffer(offset, 0))
    local index = cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_leg.fields(buffer, offset, packet, parent, complex_leg_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_leg.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_leg.fields(buffer, offset, packet, parent, complex_leg_index)
  end
end

-----------------------------------------------------------------------
-- Complex Options Futures Instrument Definition Message: A Complex Options Futures Instrument
-- Definition message represents a complex instrument that is available to place orders. It is sent
-- as a sequenced message the first time a Complex Options Futures Instrument Definition message is
-- sent for a symbol. These messages will also be sent continuously through the day as an
-- unsequenced message (sequence = 0) at variable rates as bandwidth allows. The Time offset field
-- should be ignored on an unsequenced Complex Options Futures Instrument Definition message. The
-- Complex Options Futures Instrument Definition message will contain two or more repeating groups
-- of leg definitions. There is a limit of 16 leg definitions, one of which is a futures leg.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_options_futures_instrument_definition_message = {}

-- Calculate size of: Complex Options Futures Instrument Definition Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_options_futures_instrument_definition_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_c1options_complexoptionsfutures_spin_v1_0_0.time_offset.size

  index = index + cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_id_short.size

  index = index + cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_underlying.size

  index = index + cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_type.size

  index = index + cboe_c1options_complexoptionsfutures_spin_v1_0_0.reserved_3.size

  index = index + cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_count.size

  index = index + cboe_c1options_complexoptionsfutures_spin_v1_0_0.futures_price_leg_count.size

  -- Calculate field size from count
  local complex_leg_count = buffer(offset + index - 2, 1):uint()
  index = index + complex_leg_count * 11

  -- Calculate field size from count
  local futures_price_leg_count = buffer(offset + 23, 1):uint()
  index = index + futures_price_leg_count * 9

  return index
end

-- Display: Complex Options Futures Instrument Definition Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_options_futures_instrument_definition_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Options Futures Instrument Definition Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_options_futures_instrument_definition_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_complexoptionsfutures_spin_v1_0_0.timestamp.dissect(buffer, index, packet, parent)

  -- Complex Instrument Id Short: Printable ASCII
  index, complex_instrument_id_short = cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_id_short.dissect(buffer, index, packet, parent)

  -- Complex Instrument Underlying: Printable ASCII
  index, complex_instrument_underlying = cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_underlying.dissect(buffer, index, packet, parent)

  -- Complex Instrument Type: Alphanumeric
  index, complex_instrument_type = cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_instrument_type.dissect(buffer, index, packet, parent)

  -- Reserved 3: Reserved
  if show.padding then
    index, reserved_3 = cboe_c1options_complexoptionsfutures_spin_v1_0_0.reserved_3.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_c1options_complexoptionsfutures_spin_v1_0_0.reserved_3.size
  end

  -- Leg Count: Binary
  index, leg_count = cboe_c1options_complexoptionsfutures_spin_v1_0_0.leg_count.dissect(buffer, index, packet, parent)

  -- Futures Price Leg Count: Binary
  index, futures_price_leg_count = cboe_c1options_complexoptionsfutures_spin_v1_0_0.futures_price_leg_count.dissect(buffer, index, packet, parent)

  -- Repeating: Complex Leg
  for complex_leg_index = 1, leg_count do
    index, complex_leg = cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_leg.dissect(buffer, index, packet, parent, complex_leg_index)
  end

  -- Repeating: Futures Price Leg
  for futures_price_leg_index = 1, futures_price_leg_count do
    index, futures_price_leg = cboe_c1options_complexoptionsfutures_spin_v1_0_0.futures_price_leg.dissect(buffer, index, packet, parent, futures_price_leg_index)
  end

  return index
end

-- Dissect: Complex Options Futures Instrument Definition Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_options_futures_instrument_definition_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.complex_options_futures_instrument_definition_message, buffer(offset, 0))
    local index = cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_options_futures_instrument_definition_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_options_futures_instrument_definition_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_options_futures_instrument_definition_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Symbol Mapping Message: A Symbol Mapping message is used to map the 6 character multicast feed
-- symbol field to an OSI symbol and Underlying. These messages are not sequenced (sequence = 0) and
-- are sent continuously through the day at variable rates as bandwidth allows.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.symbol_mapping_message = {}

-- Size: Symbol Mapping Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.symbol_mapping_message.size =
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.feed_symbol.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.osi_symbol.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.symbol_condition.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.underlying.size

-- Display: Symbol Mapping Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.symbol_mapping_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Mapping Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.symbol_mapping_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Feed Symbol: Printable ASCII
  index, feed_symbol = cboe_c1options_complexoptionsfutures_spin_v1_0_0.feed_symbol.dissect(buffer, index, packet, parent)

  -- Osi Symbol: Printable ASCII
  index, osi_symbol = cboe_c1options_complexoptionsfutures_spin_v1_0_0.osi_symbol.dissect(buffer, index, packet, parent)

  -- Symbol Condition: Alphanumeric
  index, symbol_condition = cboe_c1options_complexoptionsfutures_spin_v1_0_0.symbol_condition.dissect(buffer, index, packet, parent)

  -- Underlying: Alphanumeric
  index, underlying = cboe_c1options_complexoptionsfutures_spin_v1_0_0.underlying.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Mapping Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.symbol_mapping_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.symbol_mapping_message, buffer(offset, 0))
    local index = cboe_c1options_complexoptionsfutures_spin_v1_0_0.symbol_mapping_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.symbol_mapping_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_complexoptionsfutures_spin_v1_0_0.symbol_mapping_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Time Message: A Time message is immediately generated and sent when there is a PITCH event for a
-- given clock second. If there is no PITCH event for a given clock second, then no Time message is
-- sent for that second. The Time field is the number of seconds relative to midnight Eastern Time.
-- All subsequent time offset fields for the same unit will use the new Time value as the base until
-- another Time message is received for the same unit. The Time message will also include the Epoch
-- Time field, which is the current time represented as the number of whole seconds since the Epoch
-- (midnight January 1, 1970). A given trading day may span multiple calendar days. Market data
-- recipients must prepare for a crossing of the midnight ET boundary. At such time, a new Time
-- Reference message will be sent and the Time field in subsequent Time messages will reset to
-- reflect the number of seconds from the most recent midnight ET time.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.time_message = {}

-- Size: Time Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.time_message.size =
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.time.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.epoch_time.size

-- Display: Time Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.time_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Time Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.time_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: Binary
  index, time = cboe_c1options_complexoptionsfutures_spin_v1_0_0.time.dissect(buffer, index, packet, parent)

  -- Store Time Value
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.time.current = time

  if not packet.visited then
    cboe_c1options_complexoptionsfutures_spin_v1_0_0.conversation.current.time.last = time
  end

  -- Epoch Time: Binary
  index, epoch_time = cboe_c1options_complexoptionsfutures_spin_v1_0_0.epoch_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Time Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.time_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.time_message, buffer(offset, 0))
    local index = cboe_c1options_complexoptionsfutures_spin_v1_0_0.time_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.time_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_complexoptionsfutures_spin_v1_0_0.time_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Instrument Definition Finished Message: The Instrument Definition Finished message is sent to
-- indicate that all Symbol Mapping and Complex Options Futures Instrument Definition messages for
-- this unit have been sent. An Instrument Definition Finished message is only sent if an Instrument
-- Definition Request was not rejected.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_definition_finished_message = {}

-- Display: Instrument Definition Finished Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_definition_finished_message.display = function(packet, parent, length)
  return "Instrument Definition Finished Message"
end


-- Dissect: Instrument Definition Finished Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_definition_finished_message.dissect = function(buffer, offset, packet, parent)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_definition_finished_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Instrument Definition Response Message: The Instrument Definition Response message is sent in
-- response to a user's Instrument Definition Request message indicating whether a spin will be
-- sent.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_definition_response_message = {}

-- Size: Instrument Definition Response Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_definition_response_message.size =
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.sequence.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_count.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_definition_response_status.size

-- Display: Instrument Definition Response Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_definition_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Definition Response Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_definition_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence: Binary
  index, sequence = cboe_c1options_complexoptionsfutures_spin_v1_0_0.sequence.dissect(buffer, index, packet, parent)

  -- Instrument Count: Binary
  index, instrument_count = cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_count.dissect(buffer, index, packet, parent)

  -- Instrument Definition Response Status: Alphanumeric
  index, instrument_definition_response_status = cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_definition_response_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Definition Response Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_definition_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.instrument_definition_response_message, buffer(offset, 0))
    local index = cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_definition_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_definition_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_definition_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Instrument Definition Request Message: The Instrument Definition Request message is used by a
-- user's process to request transmission of this unit's Symbol Mappings and Complex Instrument
-- Definitions. All Symbol Mapping messages will be sent before Complex Options Futures Instrument
-- Definition messages.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_definition_request_message = {}

-- Size: Instrument Definition Request Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_definition_request_message.size =
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.sequence.size

-- Display: Instrument Definition Request Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_definition_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Definition Request Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_definition_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence: Binary
  index, sequence = cboe_c1options_complexoptionsfutures_spin_v1_0_0.sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Definition Request Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_definition_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.instrument_definition_request_message, buffer(offset, 0))
    local index = cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_definition_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_definition_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_definition_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Spin Finished Message: The Spin Finished message is sent to indicate that all messages for the
-- spin requested have been sent. A Spin Finished message is only sent if a Spin Request was not
-- rejected. Upon receipt of a Spin Finished message, any buffered multicast messages should be
-- applied to the customer's copy of the book to make it current.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_finished_message = {}

-- Size: Spin Finished Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_finished_message.size =
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.sequence.size

-- Display: Spin Finished Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_finished_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spin Finished Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_finished_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence: Binary
  index, sequence = cboe_c1options_complexoptionsfutures_spin_v1_0_0.sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spin Finished Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_finished_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.spin_finished_message, buffer(offset, 0))
    local index = cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_finished_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_finished_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_finished_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Spin Response Message: The Spin Response message is sent in response to a user's Spin Request
-- message indicating whether a spin will be sent.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_response_message = {}

-- Size: Spin Response Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_response_message.size =
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.sequence.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.order_count.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_response_status.size

-- Display: Spin Response Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spin Response Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence: Binary
  index, sequence = cboe_c1options_complexoptionsfutures_spin_v1_0_0.sequence.dissect(buffer, index, packet, parent)

  -- Order Count: Binary
  index, order_count = cboe_c1options_complexoptionsfutures_spin_v1_0_0.order_count.dissect(buffer, index, packet, parent)

  -- Spin Response Status: Alphanumeric
  index, spin_response_status = cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_response_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spin Response Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.spin_response_message, buffer(offset, 0))
    local index = cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Spin Request Message: The Spin Request message is used by a user's process to request
-- transmission of a spin of the unit's order book.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_request_message = {}

-- Size: Spin Request Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_request_message.size =
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.sequence.size

-- Display: Spin Request Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spin Request Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence: Binary
  index, sequence = cboe_c1options_complexoptionsfutures_spin_v1_0_0.sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spin Request Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.spin_request_message, buffer(offset, 0))
    local index = cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Spin Image Available Message: The Spin Image Available message is sent once per second and
-- indicates through what sequence number a spin is available.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_image_available_message = {}

-- Size: Spin Image Available Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_image_available_message.size =
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.sequence.size

-- Display: Spin Image Available Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_image_available_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spin Image Available Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_image_available_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence: Binary
  index, sequence = cboe_c1options_complexoptionsfutures_spin_v1_0_0.sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spin Image Available Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_image_available_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.spin_image_available_message, buffer(offset, 0))
    local index = cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_image_available_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_image_available_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_image_available_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Login Response Message: The Login Response message is sent by the Spin Server to a user's process
-- in response to a Login message. The status field is used to reflect an accepted login or the
-- reason the session was not accepted. If login fails, the connection will be dropped after the
-- Login Response message is sent.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.login_response_message = {}

-- Size: Login Response Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.login_response_message.size =
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.login_response_status.size

-- Display: Login Response Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.login_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Response Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.login_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Login Response Status: Alphanumeric
  index, login_response_status = cboe_c1options_complexoptionsfutures_spin_v1_0_0.login_response_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Response Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.login_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.login_response_message, buffer(offset, 0))
    local index = cboe_c1options_complexoptionsfutures_spin_v1_0_0.login_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.login_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_complexoptionsfutures_spin_v1_0_0.login_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Login Message: The Login message is the first message sent to the Spin Server by a user's process
-- after the connection to the Spin Server is established. Failure to login before sending any other
-- message type will result in the connection being dropped by the Spin Server. The format of the
-- Login message for the Spin Server is identical to that of the GRP.

cboe_c1options_complexoptionsfutures_spin_v1_0_0.login_message = {}

-- Size: Login Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.login_message.size =
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.session_sub_id.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.username.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.filler.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.password.size

-- Display: Login Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.login_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.login_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Sub Id: Alphanumeric
  index, session_sub_id = cboe_c1options_complexoptionsfutures_spin_v1_0_0.session_sub_id.dissect(buffer, index, packet, parent)

  -- Username: Alphanumeric
  index, username = cboe_c1options_complexoptionsfutures_spin_v1_0_0.username.dissect(buffer, index, packet, parent)

  -- Filler: Alphanumeric
  index, filler = cboe_c1options_complexoptionsfutures_spin_v1_0_0.filler.dissect(buffer, index, packet, parent)

  -- Password: Alphanumeric
  index, password = cboe_c1options_complexoptionsfutures_spin_v1_0_0.password.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.login_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.login_message, buffer(offset, 0))
    local index = cboe_c1options_complexoptionsfutures_spin_v1_0_0.login_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.login_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_complexoptionsfutures_spin_v1_0_0.login_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Payload: Branch

cboe_c1options_complexoptionsfutures_spin_v1_0_0.payload = {}

-- Dissect: Payload
cboe_c1options_complexoptionsfutures_spin_v1_0_0.payload.dissect = function(buffer, offset, packet, parent, message_type)
  -- Dissect Login Message
  if message_type == 0x01 then
    return cboe_c1options_complexoptionsfutures_spin_v1_0_0.login_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Login Response Message
  if message_type == 0x02 then
    return cboe_c1options_complexoptionsfutures_spin_v1_0_0.login_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Spin Image Available Message
  if message_type == 0x80 then
    return cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_image_available_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Spin Request Message
  if message_type == 0x81 then
    return cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Spin Response Message
  if message_type == 0x82 then
    return cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Spin Finished Message
  if message_type == 0x83 then
    return cboe_c1options_complexoptionsfutures_spin_v1_0_0.spin_finished_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Instrument Definition Request Message
  if message_type == 0x84 then
    return cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_definition_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Instrument Definition Response Message
  if message_type == 0x85 then
    return cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_definition_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Instrument Definition Finished Message
  if message_type == 0x86 then
    return cboe_c1options_complexoptionsfutures_spin_v1_0_0.instrument_definition_finished_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Time Message
  if message_type == 0x20 then
    return cboe_c1options_complexoptionsfutures_spin_v1_0_0.time_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Symbol Mapping Message
  if message_type == 0x2E then
    return cboe_c1options_complexoptionsfutures_spin_v1_0_0.symbol_mapping_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Complex Options Futures Instrument Definition Message
  if message_type == 0xFC then
    return cboe_c1options_complexoptionsfutures_spin_v1_0_0.complex_options_futures_instrument_definition_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Add Order Long Message
  if message_type == 0x21 then
    return cboe_c1options_complexoptionsfutures_spin_v1_0_0.add_order_long_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Add Order Short Message
  if message_type == 0x22 then
    return cboe_c1options_complexoptionsfutures_spin_v1_0_0.add_order_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trading Status Message
  if message_type == 0x31 then
    return cboe_c1options_complexoptionsfutures_spin_v1_0_0.trading_status_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Options Auction Update Message
  if message_type == 0xD1 then
    return cboe_c1options_complexoptionsfutures_spin_v1_0_0.options_auction_update_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Message Header

cboe_c1options_complexoptionsfutures_spin_v1_0_0.message_header = {}

-- Size: Message Header
cboe_c1options_complexoptionsfutures_spin_v1_0_0.message_header.size =
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.message_length.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.message_type.size

-- Display: Message Header
cboe_c1options_complexoptionsfutures_spin_v1_0_0.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
cboe_c1options_complexoptionsfutures_spin_v1_0_0.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 1 Byte Unsigned Fixed Width Integer
  index, message_length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 16 values
  index, message_type = cboe_c1options_complexoptionsfutures_spin_v1_0_0.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
cboe_c1options_complexoptionsfutures_spin_v1_0_0.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.message_header, buffer(offset, 0))
    local index = cboe_c1options_complexoptionsfutures_spin_v1_0_0.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_complexoptionsfutures_spin_v1_0_0.message_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message

cboe_c1options_complexoptionsfutures_spin_v1_0_0.message = {}

-- Read runtime size of: Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 1):uint()

  return message_length
end

-- Display: Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = cboe_c1options_complexoptionsfutures_spin_v1_0_0.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):uint()

  -- Payload: Runtime Type with 16 branches
  index = cboe_c1options_complexoptionsfutures_spin_v1_0_0.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
cboe_c1options_complexoptionsfutures_spin_v1_0_0.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = cboe_c1options_complexoptionsfutures_spin_v1_0_0.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.message, buffer(offset, 0))
    local current = cboe_c1options_complexoptionsfutures_spin_v1_0_0.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_c1options_complexoptionsfutures_spin_v1_0_0.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-----------------------------------------------------------------------
-- Heartbeat: Cboe Pitch heartbeat packet

cboe_c1options_complexoptionsfutures_spin_v1_0_0.heartbeat = {}

-- Display: Heartbeat
cboe_c1options_complexoptionsfutures_spin_v1_0_0.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
cboe_c1options_complexoptionsfutures_spin_v1_0_0.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Messages: Branch

cboe_c1options_complexoptionsfutures_spin_v1_0_0.messages = {}

-- Dispatch: Messages
cboe_c1options_complexoptionsfutures_spin_v1_0_0.messages.dispatch = {
  [0] = cboe_c1options_complexoptionsfutures_spin_v1_0_0.heartbeat.dissect,
}

-- Dissect: Messages
cboe_c1options_complexoptionsfutures_spin_v1_0_0.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = cboe_c1options_complexoptionsfutures_spin_v1_0_0.messages.dispatch[message_count]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(offset, 1):uint()

    -- Message: Struct of 2 fields
    offset = cboe_c1options_complexoptionsfutures_spin_v1_0_0.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-----------------------------------------------------------------------
-- Packet Header

cboe_c1options_complexoptionsfutures_spin_v1_0_0.packet_header = {}

-- Size: Packet Header
cboe_c1options_complexoptionsfutures_spin_v1_0_0.packet_header.size =
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.length.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.message_count.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.unit.size + 
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.sequence.size

-- Display: Packet Header
cboe_c1options_complexoptionsfutures_spin_v1_0_0.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
cboe_c1options_complexoptionsfutures_spin_v1_0_0.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Length: 2 Byte Unsigned Fixed Width Integer
  index, length = cboe_c1options_complexoptionsfutures_spin_v1_0_0.length.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = cboe_c1options_complexoptionsfutures_spin_v1_0_0.message_count.dissect(buffer, index, packet, parent)

  -- Unit: 1 Byte Unsigned Fixed Width Integer
  index, unit = cboe_c1options_complexoptionsfutures_spin_v1_0_0.unit.dissect(buffer, index, packet, parent)

  -- Sequence: Binary
  index, sequence = cboe_c1options_complexoptionsfutures_spin_v1_0_0.sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Packet Header
cboe_c1options_complexoptionsfutures_spin_v1_0_0.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.fields.packet_header, buffer(offset, 0))
    local index = cboe_c1options_complexoptionsfutures_spin_v1_0_0.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_complexoptionsfutures_spin_v1_0_0.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_complexoptionsfutures_spin_v1_0_0.packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Packet: Pitch Tcp Packet

cboe_c1options_complexoptionsfutures_spin_v1_0_0.packet = {}

-- Verify required size of Tcp packet
cboe_c1options_complexoptionsfutures_spin_v1_0_0.packet.requiredsize = function(buffer)
  return buffer:len() >= cboe_c1options_complexoptionsfutures_spin_v1_0_0.packet_header.size
end

-- Dissect Packet
cboe_c1options_complexoptionsfutures_spin_v1_0_0.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = cboe_c1options_complexoptionsfutures_spin_v1_0_0.conversation.data(packet)
  if not packet.visited then
    data.time.frames[packet.number] = data.time.last
  end
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.time.current = data.time.frames[packet.number]
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.conversation.current = data

  local index = 0

  -- Packet Header: Struct of 4 fields
  index, packet_header = cboe_c1options_complexoptionsfutures_spin_v1_0_0.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 6, 1):uint()

  -- Messages: Runtime Type with 2 branches
  index = cboe_c1options_complexoptionsfutures_spin_v1_0_0.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.init()
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.time.current = nil
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.conversation.current = nil
  cboe_c1options_complexoptionsfutures_spin_v1_0_0.conversation.flows = {}
end

-- Dissector for Cboe C1Options ComplexOptionsFutures Spin 1.0.0
function omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.name

  local length = buffer:len()
  local index = 0

  -- Dissect each message the segment carries
  while index < length do
    local remaining = length - index

    -- The message length lives in the header: wait for the header before reading it
    if remaining < cboe_c1options_complexoptionsfutures_spin_v1_0_0.packet_header.size then
      packet.desegment_offset = index
      packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
      return length
    end

    local size = buffer(index, 2):le_uint()
    -- Stop where the size cannot hold what it is read from: no message after it can be found
    if size < 8 then
      parent:add_proto_expert_info(omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.experts.length_too_small, "Packet of "..size.." bytes ends inside its Packet Header")
      return length
    end

    -- A message split across segments: ask TCP for exactly the bytes still missing
    if remaining < size then
      packet.desegment_offset = index
      packet.desegment_len = size - remaining
      return length
    end

    local protocol = tree.add(parent, omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0, buffer(index, size), omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.description, "("..size.." Bytes)")
    cboe_c1options_complexoptionsfutures_spin_v1_0_0.packet.dissect(buffer(index, size):tvb(), packet, protocol)
    tree.set_len(protocol, size)
    index = index + size
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Cboe C1Options ComplexOptionsFutures Spin 1.0.0 (Tcp)
local function omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cboe_c1options_complexoptionsfutures_spin_v1_0_0.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0
  omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Cboe C1Options ComplexOptionsFutures Spin 1.0.0
omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0:register_heuristic("tcp", omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0_tcp_heuristic)

-- Register Cboe C1Options ComplexOptionsFutures Spin 1.0.0 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_cboe_c1options_complexoptionsfutures_spin_v1_0_0)
