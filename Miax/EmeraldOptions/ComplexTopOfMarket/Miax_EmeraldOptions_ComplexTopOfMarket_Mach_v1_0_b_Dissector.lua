-----------------------------------------------------------------------
-- Miax EmeraldOptions ComplexTopOfMarket Mach v1.0.b Lua Wireshark Dissector
--
-- Protocol:
--   Organization: Miami International Holdings
--   Version: 1.0.b
--   Publication: Friday, October 16, 2026
--   Model: Miax.EmeraldOptions.ComplexTopOfMarket.Mach.v1.0.b
--   Specification: Complex_Top_Of_Market_Feed_cToM_v1.0b.pdf
--   Specification: MIAX Emerald MIAX MACH Protocol v1_2e_re.pdf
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

-- Miax EmeraldOptions ComplexTopOfMarket Mach 1.0.b Protocol
local omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b = Proto("Omi.Miax.EmeraldOptions.ComplexTopOfMarket.Mach.v1.0.b", "Miax EmeraldOptions ComplexTopOfMarket Mach 1.0.b")

-- Protocol table
local miax_emeraldoptions_complextopofmarket_mach_v1_0_b = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Miax EmeraldOptions ComplexTopOfMarket Mach 1.0.b Fields
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.active_on_emerald = ProtoField.new("Active On Emerald", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.activeonemerald", ftypes.STRING, nil, nil, nil, "Indicates if this symbol is tradable on MIAX in the current session")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.application_message = ProtoField.new("Application Message", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.applicationmessage", ftypes.STRING)
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.application_protocol = ProtoField.new("Application Protocol", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.applicationprotocol", ftypes.STRING, nil, nil, nil, "Eg: MEI1.0 (right padded with spaces)")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.bid_condition = ProtoField.new("Bid Condition", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.bidcondition", ftypes.STRING, nil, nil, nil, "Top of Strategy Market Quote Conditions")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.bid_price_long = ProtoField.new("Bid Price Long", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.bidpricelong", ftypes.DOUBLE, nil, nil, nil, "Emerald Best Bid net price.")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.bid_price_short = ProtoField.new("Bid Price Short", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.bidpriceshort", ftypes.DOUBLE, nil, nil, nil, "Emerald Best Bid net price.")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.bid_priority_customer_size_long = ProtoField.new("Bid Priority Customer Size Long", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.bidprioritycustomersizelong", ftypes.UINT32, nil, nil, nil, "Aggregate size of Priority Customer contracts at Emerald Best Bid Price for the Complex Strategy")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.bid_priority_customer_size_short = ProtoField.new("Bid Priority Customer Size Short", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.bidprioritycustomersizeshort", ftypes.UINT16, nil, nil, nil, "The aggregate size of Priority Customer contracts at Emerald Best Bid Price for the Complex Strategy")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.bid_size_long = ProtoField.new("Bid Size Long", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.bidsizelong", ftypes.UINT32, nil, nil, nil, "Aggregate size at Emerald Best Bid Net Price")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.bid_size_short = ProtoField.new("Bid Size Short", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.bidsizeshort", ftypes.UINT16, nil, nil, nil, "Aggregate size at Emerald Best Bid Net Price")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.c_to_m_version = ProtoField.new("C To M Version", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.ctomversion", ftypes.STRING, nil, nil, nil, "Eg: CTOM01.00")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.call_or_put = ProtoField.new("Call Or Put", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.callorput", ftypes.STRING, nil, nil, nil, "Option Type")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.closing_time = ProtoField.new("Closing Time", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.closingtime", ftypes.STRING, nil, nil, nil, "Expressed in HH:MM:SS format. Eg: 16:15:00")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.computer_id = ProtoField.new("Computer Id", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.computerid", ftypes.STRING, nil, nil, nil, "ID issued by MIAX during initial setup")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.condition = ProtoField.new("Condition", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.condition", ftypes.STRING, nil, nil, nil, "Top of Strategy Market Quote Conditions")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.emerald_bbo_posting_increment_indicator = ProtoField.new("Emerald Bbo Posting Increment Indicator", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.emeraldbbopostingincrementindicator", ftypes.STRING, nil, nil, nil, "This is the Minimum Price Variation as agreed to by the Options industry (penny pilot program) and as published by Emerald")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.end_sequence_number = ProtoField.new("End Sequence Number", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.endsequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the last packet to be retransmitted")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.event_reason = ProtoField.new("Event Reason", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.eventreason", ftypes.STRING, nil, nil, nil, "Event Reason value")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.expected_event_time_nano_seconds_part = ProtoField.new("Expected Event Time Nano Seconds Part", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.expectedeventtimenanosecondspart", ftypes.UINT32, nil, nil, nil, "Nano-seconds portion of the expected time of the event. Specifies number of nano-seconds since the seconds specified in \"Expected Event Time Seconds\" field.")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.expected_event_time_seconds_part_utc = ProtoField.new("Expected Event Time Seconds Part", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.expectedeventtimesecondspart.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Seconds portion of the expected time of the event. Always use in conjunction with the Nano-seconds part field.")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.expected_event_time_seconds_part = ProtoField.new("Expected Event Time Seconds Part", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.expectedeventtimesecondspart", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Seconds portion of the expected time of the event. Always use in conjunction with the Nano-seconds part field.")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.expiration_date = ProtoField.new("Expiration Date", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.expirationdate", ftypes.STRING, nil, nil, nil, "Expiration date of the option in YYYYMMDD format")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.goodbye_reason = ProtoField.new("Goodbye Reason", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.goodbyereason", ftypes.STRING, nil, nil, nil, "Reason")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.highest_sequence_number = ProtoField.new("Highest Sequence Number", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.highestsequencenumber", ftypes.UINT64, nil, nil, nil, "The highest sequence number that the server currently has for the client")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.leg_definition = ProtoField.new("Leg Definition", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.legdefinition", ftypes.STRING, nil, nil, nil, "Complex Strategy Number of Legs")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.leg_product_id = ProtoField.new("Leg Product Id", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.legproductid", ftypes.UINT32, nil, nil, nil, "Product ID of this individual leg, 0 for a stock leg")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.leg_ratio_qty = ProtoField.new("Leg Ratio Qty", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.legratioqty", ftypes.UINT16, nil, nil, nil, "The ratio of this individual leg.")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.leg_side = ProtoField.new("Leg Side", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.legside", ftypes.STRING, nil, nil, nil, "The side of this individual leg")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.liquidity_acceptance_increment_indicator = ProtoField.new("Liquidity Acceptance Increment Indicator", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.liquidityacceptanceincrementindicator", ftypes.STRING, nil, nil, nil, "This is the Minimum Price Variation for Quote/Order acceptance as per Emerald rules")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.login_status = ProtoField.new("Login Status", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.loginstatus", ftypes.STRING)
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.logout_reason = ProtoField.new("Logout Reason", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.logoutreason", ftypes.STRING, nil, nil, nil, "Reason")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.logout_text = ProtoField.new("Logout Text", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.logouttext", ftypes.STRING, nil, nil, nil, "Free form human readable text to provide more details beyond the reasons mentioned above")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.long_term_option = ProtoField.new("Long Term Option", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.longtermoption", ftypes.STRING, nil, nil, nil, "Long Term Option value")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.message_type = ProtoField.new("Message Type", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.nanoseconds = ProtoField.new("Nanoseconds", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.nanoseconds", ftypes.UINT32, nil, nil, nil, "Time at which this product is added/updated on Emerald system today.")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.net_price = ProtoField.new("Net Price", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.netprice", ftypes.DOUBLE, nil, nil, nil, "The net transaction price of the complex package.")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.number_of_legs = ProtoField.new("Number Of Legs", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.numberoflegs", ftypes.UINT8, nil, nil, nil, "Number of Legs. Variable from 2 to 8")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.offer_condition = ProtoField.new("Offer Condition", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.offercondition", ftypes.STRING, nil, nil, nil, "Top of Strategy Market Quote Conditions")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.offer_price_long = ProtoField.new("Offer Price Long", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.offerpricelong", ftypes.DOUBLE, nil, nil, nil, "Emerald Best Offer net price.")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.offer_price_short = ProtoField.new("Offer Price Short", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.offerpriceshort", ftypes.DOUBLE, nil, nil, nil, "Emerald Best Offer net price.")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.offer_priority_customer_size_long = ProtoField.new("Offer Priority Customer Size Long", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.offerprioritycustomersizelong", ftypes.UINT32, nil, nil, nil, "Aggregate size of Priority Customer contracts at Emerald Best Offer Price for the Complex Strategy")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.offer_priority_customer_size_short = ProtoField.new("Offer Priority Customer Size Short", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.offerprioritycustomersizeshort", ftypes.UINT16, nil, nil, nil, "The aggregate size of Priority Customer contracts at Emerald Best Offer Price for the Complex Strategy")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.offer_size_long = ProtoField.new("Offer Size Long", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.offersizelong", ftypes.UINT32, nil, nil, nil, "Aggregate size at MIAX Best Bid Net Price")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.offer_size_short = ProtoField.new("Offer Size Short", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.offersizeshort", ftypes.UINT16, nil, nil, nil, "Aggregate size at Emerald Best Bid Net Price")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.opening_time = ProtoField.new("Opening Time", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.openingtime", ftypes.STRING, nil, nil, nil, "Expressed in HH:MM:SS format. Eg: 09:30:00")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.opening_underlying_market_code = ProtoField.new("Opening Underlying Market Code", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.openingunderlyingmarketcode", ftypes.STRING, nil, nil, nil, "Options opening will be triggered on receipt of Opening quote/trade from this Underlying market")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.packet_length = ProtoField.new("Packet Length", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.packetlength", ftypes.UINT16, nil, nil, nil, "Length of the packet, including the header and application data")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.packet_type = ProtoField.new("Packet Type", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.packettype", ftypes.UINT8, nil, nil, nil, "Mach protocol packet type")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.price_long = ProtoField.new("Price Long", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.pricelong", ftypes.DOUBLE, nil, nil, nil, "Emerald Best price at the time stated in Timestamp and side specified in Message Type. The net limit price for the strategy.")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.price_short = ProtoField.new("Price Short", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.priceshort", ftypes.DOUBLE, nil, nil, nil, "Emerald Best price at the time stated in Timestamp and side specified in Message Type. The net limit price for the strategy.")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.priority_customer_size_long = ProtoField.new("Priority Customer Size Long", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.prioritycustomersizelong", ftypes.UINT32, nil, nil, nil, "Aggregate size of Priority Customer contracts at Emerald Best Price for the Complex Strategy")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.priority_customer_size_short = ProtoField.new("Priority Customer Size Short", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.prioritycustomersizeshort", ftypes.UINT16, nil, nil, nil, "Aggregate size of Priority Customer contracts at Emerald Best Price for the Complex Strategy")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.priority_quote_width = ProtoField.new("Priority Quote Width", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.priorityquotewidth", ftypes.DOUBLE, nil, nil, nil, "Maximum allowable width for a quote for this Option during regular trading in order to be considered as Priority Quote. 0 when Priority Quote Width is not applicable.")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.product_id = ProtoField.new("Product Id", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.productid", ftypes.UINT32, nil, nil, nil, "Emerald Product ID mapped to a given option. It is assigned per trading session and is valid for that session.")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.refresh_message = ProtoField.new("Refresh Message", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.refreshmessage", ftypes.STRING, nil, nil, nil, "A Refresh Request from the firm or a Refresh Response from the exchange")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.refresh_message_type = ProtoField.new("Refresh Message Type", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.refreshmessagetype", ftypes.STRING, nil, nil, nil, "Identifies the data set the firm is requesting a refresh of.")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.requestedsequencenumber", ftypes.UINT64, nil, nil, nil, "Specifies client requested sequence number: next sequence number the client wants to receive upon connection, or 0 to start receiving only new messages without any replay of old messages")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.requested_session = ProtoField.new("Requested Session", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.requestedsession", ftypes.UINT8, nil, nil, nil, "Specifies the session the client would like to log into, or zero to log into the currently active session")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.reserved_1 = ProtoField.new("Reserved 1", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.reserved1", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.reserved_10 = ProtoField.new("Reserved 10", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.reserved10", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.reserved_16 = ProtoField.new("Reserved 16", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.reserved16", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.reserved_8 = ProtoField.new("Reserved 8", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.reserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.restricted_option = ProtoField.new("Restricted Option", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.restrictedoption", ftypes.STRING, nil, nil, nil, "Restricted Option value")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.seconds_utc = ProtoField.new("Seconds", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.seconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Seconds part of the time that applies to all messages that get disseminated until this message gets sent again.")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.seconds = ProtoField.new("Seconds", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.seconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Seconds part of the time that applies to all messages that get disseminated until this message gets sent again.")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.security_symbol = ProtoField.new("Security Symbol", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.securitysymbol", ftypes.STRING, nil, nil, nil, "Option Security Symbol")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.sequence_number = ProtoField.new("Sequence Number", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.sequencenumber", ftypes.UINT64, nil, nil, nil, "Original sequence number from the live feed.")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Server application can choose to use Sequenced data packets to send all messages that must be recoverable by the client in case of a connection loss")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.sequenced_message_type = ProtoField.new("Sequenced Message Type", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.sequencedmessagetype", ftypes.STRING, nil, nil, nil, "Message type of the application message the sequenced data packet carries")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.sesm_packet_length = ProtoField.new("Sesm Packet Length", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.sesmpacketlength", ftypes.UINT16, nil, nil, nil, "The length of rest of the packet")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.sesm_packet_type = ProtoField.new("Sesm Packet Type", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.sesmpackettype", ftypes.STRING, nil, nil, nil, "SesM protocol packet type")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.sesm_session_id = ProtoField.new("Sesm Session Id", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.sesmsessionid", ftypes.UINT8, nil, nil, nil, "The session ID of the session that is now logged into")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.sesm_version = ProtoField.new("Sesm Version", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.sesmversion", ftypes.STRING, nil, nil, nil, "1.1 (right padded with spaces)")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.session_id = ProtoField.new("Session Id", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.sessionid", ftypes.UINT32, nil, nil, nil, "Emerald assigned ID for the current trading session")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.session_number = ProtoField.new("Session Number", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.sessionnumber", ftypes.UINT8, nil, nil, nil, "The Session this packet was generated from")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.size_long = ProtoField.new("Size Long", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.sizelong", ftypes.UINT32, nil, nil, nil, "Aggregate size at Emerald Best Price at the time stated in Timestamp and side specified in Message Type")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.size_short = ProtoField.new("Size Short", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.sizeshort", ftypes.UINT16, nil, nil, nil, "Aggregate size at Emerald Best Price at the time stated in Timestamp and side specified in Message Type")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.start_sequence_number = ProtoField.new("Start Sequence Number", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.startsequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the first packet to be retransmitted")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.strategy_id = ProtoField.new("Strategy Id", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.strategyid", ftypes.UINT32, nil, nil, nil, "Emerald Strategy ID is assigned per trading day and is valid only for that day.")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.strike_price = ProtoField.new("Strike Price", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.strikeprice", ftypes.DOUBLE, nil, nil, nil, "Explicit strike price of the option. Refer to data types for field processing notes")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.system_status = ProtoField.new("System Status", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.systemstatus", ftypes.STRING, nil, nil, nil, "Current system status")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.test_text = ProtoField.new("Test Text", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.testtext", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.trade_condition = ProtoField.new("Trade Condition", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.tradecondition", ftypes.STRING, nil, nil, nil, "Trade Condition Type")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.trade_id = ProtoField.new("Trade Id", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.tradeid", ftypes.UINT32, nil, nil, nil, "Unique Complex Trade ID assigned to every trade.")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.trading_status = ProtoField.new("Trading Status", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.tradingstatus", ftypes.STRING, nil, nil, nil, "Trading Status value")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.underlying_symbol = ProtoField.new("Underlying Symbol", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.underlyingsymbol", ftypes.STRING, nil, nil, nil, "Stock Symbol for the option.")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "Each unsequenced data packet carries one unsequenced message from the higher-level protocol")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.unsequenced_message_type = ProtoField.new("Unsequenced Message Type", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.unsequencedmessagetype", ftypes.STRING, nil, nil, nil, "Request or response type of the refresh message the unsequenced data packet carries")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.update_reason = ProtoField.new("Update Reason", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.updatereason", ftypes.STRING, nil, nil, nil, "Update Reason value")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.username = ProtoField.new("Username", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.username", ftypes.STRING, nil, nil, nil, "Username issued by MIAX during initial setup")

-- Miax EmeraldOptions ComplexTopOfMarket Mach 1.0.b Framing
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.mach_message = ProtoField.new("Mach Message", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.machmessage", ftypes.STRING)
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.mach_packet_header = ProtoField.new("Mach Packet Header", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.machpacketheader", ftypes.STRING, nil, nil, nil, "Mach packet header (12 bytes)")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.sesm_packet_header = ProtoField.new("Sesm Packet Header", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.sesmpacketheader", ftypes.STRING)
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.sesm_tcp_packet = ProtoField.new("Sesm Tcp Packet", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.sesmtcppacket", ftypes.STRING)
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.tcp_packet = ProtoField.new("Tcp Packet", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.tcppacket", ftypes.STRING, nil, nil, nil, "SesM Packet")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.udp_packet = ProtoField.new("Udp Packet", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.udppacket", ftypes.STRING)

-- Miax EmeraldOptions ComplexTopOfMarket 1.0.b Session Messages
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.client_heartbeat = ProtoField.new("Client Heartbeat", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.clientheartbeat", ftypes.BYTES, nil, nil, nil, "The client should send a Client Heartbeat packet anytime more than 1 second passes where no data has been sent to the server")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.end_of_session = ProtoField.new("End Of Session", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.endofsession", ftypes.BYTES, nil, nil, nil, "Mach end of session")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.goodbye_packet = ProtoField.new("Goodbye Packet", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.goodbyepacket", ftypes.STRING, nil, nil, nil, "The server may send a GoodBye packet to inform the client a reason for termination of the connection just before it terminates the connection")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.heartbeat = ProtoField.new("Heartbeat", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.heartbeat", ftypes.BYTES, nil, nil, nil, "Mach heartbeat packet")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.login_request = ProtoField.new("Login Request", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.loginrequest", ftypes.STRING, nil, nil, nil, "The SesM client uses this packet to allow the server to authenticate the client and to convey to the server the last sequenced packet that the client received")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.login_response = ProtoField.new("Login Response", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.loginresponse", ftypes.STRING, nil, nil, nil, "The SesM server sends a Login response packet in response to a Login request packet from the client")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.logout_request = ProtoField.new("Logout Request", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.logoutrequest", ftypes.STRING, nil, nil, nil, "The client may send a Logout request packet to request the connection be terminated")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.retransmission_request = ProtoField.new("Retransmission Request", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.retransmissionrequest", ftypes.STRING, nil, nil, nil, "The SesM client uses this packet to request the server to retransmit a range of packets")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.server_heartbeat = ProtoField.new("Server Heartbeat", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.serverheartbeat", ftypes.BYTES, nil, nil, nil, "The server should send a Server Heartbeat packet anytime more than 1 second passes where no data has been sent to the client")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.sesm_end_of_session = ProtoField.new("Sesm End Of Session", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.sesmendofsession", ftypes.BYTES, nil, nil, nil, "The server will send an End of Session packet to denote that the current session is finished")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.start_of_session = ProtoField.new("Start Of Session", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.startofsession", ftypes.BYTES, nil, nil, nil, "Mach Start of session")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.synchronization_complete = ProtoField.new("Synchronization Complete", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.synchronizationcomplete", ftypes.BYTES, nil, nil, nil, "The server sends a Synchronization complete packet when it is done replaying all the old packets and is ready to start sending new packets")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.test_packet = ProtoField.new("Test Packet", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.testpacket", ftypes.STRING, nil, nil, nil, "A Test packet can be sent by either side of a SesM connection at anytime; Test packets are intended to provide human readable text that may aid in debugging problems")

-- Miax EmeraldOptions ComplexTopOfMarket 1.0.b Application Messages
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.complex_double_sided_top_of_market_best_bid_and_offer_compact_format_message = ProtoField.new("Complex Double Sided Top Of Market Best Bid And Offer Compact Format Message", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.complexdoublesidedtopofmarketbestbidandoffercompactformatmessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate both sides of the Emerald top of market for strategies (cEBBO) with low net price and small aggregate size.")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.complex_double_sided_top_of_market_best_bid_and_offer_wide_format_message = ProtoField.new("Complex Double Sided Top Of Market Best Bid And Offer Wide Format Message", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.complexdoublesidedtopofmarketbestbidandofferwideformatmessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate both sides of the Emerald top of market for strategies (cEBBO) with net prices or aggregate sizes which cannot be specified in the compact format.")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.complex_strategy_definition_message = ProtoField.new("Complex Strategy Definition Message", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.complexstrategydefinitionmessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate stock option strategies traded on MIAX for the current session.")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.complex_top_of_market_best_bid_or_offer_compact_format_bid_message = ProtoField.new("Complex Top Of Market Best Bid Or Offer Compact Format Bid Message", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.complextopofmarketbestbidoroffercompactformatbidmessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate each side of the Emerald Complex Top of Market for strategies with low Net Price and small aggregate Emerald Best Bid or Offer (MBBO) size. Emerald Complex Top of Market on Bid side.")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.complex_top_of_market_best_bid_or_offer_compact_format_offer_message = ProtoField.new("Complex Top Of Market Best Bid Or Offer Compact Format Offer Message", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.complextopofmarketbestbidoroffercompactformatoffermessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate each side of the Emerald Complex Top of Market for strategies with low Net Price and small aggregate Emerald Best Bid or Offer (MBBO) size. Emerald Complex Top of Market on Offer side.")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.complex_top_of_market_best_bid_or_offer_wide_format_bid_message = ProtoField.new("Complex Top Of Market Best Bid Or Offer Wide Format Bid Message", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.complextopofmarketbestbidorofferwideformatbidmessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate Emerald Complex Top of Market for strategies with high net price or large aggregate Emerald Best Bid or Offer (EBBO) size. Emerald Complex Top of Market on Bid side.")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.complex_top_of_market_best_bid_or_offer_wide_format_offer_message = ProtoField.new("Complex Top Of Market Best Bid Or Offer Wide Format Offer Message", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.complextopofmarketbestbidorofferwideformatoffermessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate Emerald Complex Top of Market for strategies with high net price or large aggregate Emerald Best Bid or Offer (EBBO) size. Emerald Complex Top of Market on Offer side.")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.end_of_refresh_notification_message = ProtoField.new("End Of Refresh Notification Message", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.endofrefreshnotificationmessage", ftypes.STRING, nil, nil, nil, "Sent by MIAX Emerald over the cToM Retransmission Interface (SesM Unsequenced Data Packet) when the refresh response is complete.")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.refresh_request_message = ProtoField.new("Refresh Request Message", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.refreshrequestmessage", ftypes.STRING, nil, nil, nil, "Sent by the firm over the cToM Retransmission Interface (SesM Unsequenced Data Packet) to request a Last Value Refresh of a particular data set identified by Refresh Message Type.")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.refresh_response_message = ProtoField.new("Refresh Response Message", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.refreshresponsemessage", ftypes.STRING, nil, nil, nil, "Sent by MIAX Emerald over the cToM Retransmission Interface (SesM Unsequenced Data Packet) carrying one Application Message that satisfies a previous Refresh Request.")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.simple_series_update_message = ProtoField.new("Simple Series Update Message", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.simpleseriesupdatemessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate all Option series traded on Emerald for the current session.")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.strategy_last_sale_message = ProtoField.new("Strategy Last Sale Message", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.strategylastsalemessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate Trades that are resulting from executions on Emerald during the current trading session.")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.system_state_message = ProtoField.new("System State Message", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.systemstatemessage", ftypes.STRING, nil, nil, nil, "This message format is used to notify the firms of the state changes of the system. This is a notification that applies to each Underlying group. Firms can use notifications as triggers in their system to ensure electronic synchronization of systems.")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.system_time_message = ProtoField.new("System Time Message", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.systemtimemessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate the \"seconds\" part of the timestamp that is applicable to all messages that are sent in the current second.")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.underlying_trading_status_notification_message = ProtoField.new("Underlying Trading Status Notification Message", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.underlyingtradingstatusnotificationmessage", ftypes.STRING, nil, nil, nil, "This message format will be used to notify firms of changes to the trading status of all the options of an underlying.")

-- Miax EmeraldOptions ComplexTopOfMarket Mach 1.0.b Generated Fields
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.leg_definition_index = ProtoField.new("Leg Definition Index", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.legdefinitionindex", ftypes.UINT16)
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.timestamp = ProtoField.new("Timestamp", "miax.emeraldoptions.complextopofmarket.mach.v1.0.b.timestamp", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.experts.undecoded = ProtoExpert.new("miax.emeraldoptions.complextopofmarket.mach.v1.0.b.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.experts.trailing_bytes = ProtoExpert.new("miax.emeraldoptions.complextopofmarket.mach.v1.0.b.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.experts.packet_length_too_small = ProtoExpert.new("miax.emeraldoptions.complextopofmarket.mach.v1.0.b.packetlengthtoosmall", "Packet Length too small to reach the end of its Mach Packet Header", expert.group.MALFORMED, expert.severity.ERROR)
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.experts.sesm_packet_length_too_small = ProtoExpert.new("miax.emeraldoptions.complextopofmarket.mach.v1.0.b.sesmpacketlengthtoosmall", "Sesm Packet Length too small to reach the end of its Sesm Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Miax EmeraldOptions ComplexTopOfMarket Mach 1.0.b Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "DateTime Local", 2 },
  { 3, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Miax EmeraldOptions ComplexTopOfMarket Mach 1.0.b Element Dissection Options
show.structs = true
show.application_messages = true
show.session_messages = true
show.repeating_groups = true
show.headers = true
show.padding = false
show.indexes = true

-- Register Miax EmeraldOptions ComplexTopOfMarket Mach 1.0.b Show Options
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.prefs.show_application_messages then
    show.application_messages = omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.prefs.show_application_messages
  end
  if show.headers ~= omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.prefs.show_headers then
    show.headers = omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.prefs.show_headers
  end
  if show.padding ~= omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.prefs.show_padding then
    show.padding = omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.prefs.show_padding
  end
  if show.repeating_groups ~= omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.prefs.show_repeating_groups then
    show.repeating_groups = omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.prefs.show_repeating_groups
  end
  if show.session_messages ~= omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.prefs.show_session_messages then
    show.session_messages = omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.prefs.show_session_messages
  end
  if show.structs ~= omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.prefs.show_structs then
    show.structs = omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.prefs.show_structs
  end
  if show.indexes ~= omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.prefs.show_indexes then
    show.indexes = omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.prefs.show_indexes
  end
  if miax_emeraldoptions_complextopofmarket_mach_v1_0_b.timestamp_format ~= omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.prefs.timestamp_format then
    miax_emeraldoptions_complextopofmarket_mach_v1_0_b.timestamp_format = omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.prefs.timestamp_format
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
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.conversation = {}
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end

-- Get/create our protocol's data record for the current packet's flow
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.conversation.data = function(packet)
  local key = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.conversation.key(packet)
  local data = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.conversation.flows[key]
  if data == nil then
    data = { seconds = { last = nil, frames = {} } }
    miax_emeraldoptions_complextopofmarket_mach_v1_0_b.conversation.flows[key] = data
  end
  return data
end

-- Handle to the current packet's conversation data
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.conversation.current = nil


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


-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Miax EmeraldOptions ComplexTopOfMarket Mach 1.0.b Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Active On Emerald: Indicates if this symbol is tradable on MIAX in the current session

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.active_on_emerald = {}

-- Size: Active On Emerald
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.active_on_emerald.size = 1

-- Parse: Active On Emerald
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.active_on_emerald.parse = TvbRange.string

-- Display: Active On Emerald
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.active_on_emerald.labels = {
  ["A"] = "Active On Emerald: Active (A)",
  ["I"] = "Active On Emerald: Inactive (I)",
}

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.active_on_emerald.display = function(value)
  return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.active_on_emerald.labels[value] or "Active On Emerald: Unknown("..value..")"
end

-- Dissect: Active On Emerald
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.active_on_emerald.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.active_on_emerald.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.active_on_emerald.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.active_on_emerald.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.active_on_emerald, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Application Protocol: Eg: MEI1.0 (right padded with spaces)

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.application_protocol = {}

-- Size: Application Protocol
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.application_protocol.size = 8

-- Display: Application Protocol
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.application_protocol.display = function(value)
  return "Application Protocol: "..value
end

-- Dissect: Application Protocol
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.application_protocol.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.application_protocol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.application_protocol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.application_protocol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Condition: Top of Strategy Market Quote Conditions

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_condition = {}

-- Size: Bid Condition
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_condition.size = 1

-- Parse: Bid Condition
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_condition.parse = TvbRange.string

-- Display: Bid Condition
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_condition.labels = {
  ["A"] = "Bid Condition: Regular (A)",
  ["T"] = "Bid Condition: Trading Halt (T)",
  ["W"] = "Bid Condition: Wide (W)",
  ["S"] = "Bid Condition: Simple Auction (S)",
  ["C"] = "Bid Condition: Complex Auction (C)",
  ["M"] = "Bid Condition: Simple Market Protection (M)",
  ["L"] = "Bid Condition: Leg Market Protection (L)",
}

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_condition.display = function(value)
  return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_condition.labels[value] or "Bid Condition: Unknown("..value..")"
end

-- Dissect: Bid Condition
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_condition.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_condition.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_condition.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.bid_condition, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Price Long: Emerald Best Bid net price.

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_price_long = {}

-- Size: Bid Price Long
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_price_long.size = 8

-- Parse: Bid Price Long
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_price_long.parse = TvbRange.le_int64

-- Display: Bid Price Long
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_price_long.display = function(value)
  return "Bid Price Long: "..value
end

-- Translate: Bid Price Long
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_price_long.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Bid Price Long
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_price_long.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_price_long.size
  local range = buffer(offset, length)
  local raw = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_price_long.parse(range)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_price_long.translate(raw)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.bid_price_long, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Price Short: Emerald Best Bid net price.

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_price_short = {}

-- Size: Bid Price Short
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_price_short.size = 2

-- Parse: Bid Price Short
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_price_short.parse = TvbRange.le_int

-- Display: Bid Price Short
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_price_short.display = function(value)
  return "Bid Price Short: "..value
end

-- Translate: Bid Price Short
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Bid Price Short
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_price_short.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_price_short.size
  local range = buffer(offset, length)
  local raw = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_price_short.parse(range)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_price_short.translate(raw)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.bid_price_short, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Priority Customer Size Long: Aggregate size of Priority Customer contracts at Emerald Best
-- Bid Price for the Complex Strategy

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_priority_customer_size_long = {}

-- Size: Bid Priority Customer Size Long
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_priority_customer_size_long.size = 4

-- Parse: Bid Priority Customer Size Long
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_priority_customer_size_long.parse = TvbRange.le_uint

-- Display: Bid Priority Customer Size Long
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_priority_customer_size_long.display = function(value)
  return "Bid Priority Customer Size Long: "..value
end

-- Dissect: Bid Priority Customer Size Long
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_priority_customer_size_long.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_priority_customer_size_long.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_priority_customer_size_long.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_priority_customer_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.bid_priority_customer_size_long, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Priority Customer Size Short: The aggregate size of Priority Customer contracts at Emerald
-- Best Bid Price for the Complex Strategy

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_priority_customer_size_short = {}

-- Size: Bid Priority Customer Size Short
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_priority_customer_size_short.size = 2

-- Parse: Bid Priority Customer Size Short
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_priority_customer_size_short.parse = TvbRange.le_uint

-- Display: Bid Priority Customer Size Short
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_priority_customer_size_short.display = function(value)
  return "Bid Priority Customer Size Short: "..value
end

-- Dissect: Bid Priority Customer Size Short
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_priority_customer_size_short.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_priority_customer_size_short.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_priority_customer_size_short.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_priority_customer_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.bid_priority_customer_size_short, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Size Long: Aggregate size at Emerald Best Bid Net Price

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_size_long = {}

-- Size: Bid Size Long
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_size_long.size = 4

-- Parse: Bid Size Long
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_size_long.parse = TvbRange.le_uint

-- Display: Bid Size Long
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_size_long.display = function(value)
  return "Bid Size Long: "..value
end

-- Dissect: Bid Size Long
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_size_long.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_size_long.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_size_long.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.bid_size_long, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Size Short: Aggregate size at Emerald Best Bid Net Price

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_size_short = {}

-- Size: Bid Size Short
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_size_short.size = 2

-- Parse: Bid Size Short
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_size_short.parse = TvbRange.le_uint

-- Display: Bid Size Short
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_size_short.display = function(value)
  return "Bid Size Short: "..value
end

-- Dissect: Bid Size Short
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_size_short.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_size_short.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_size_short.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.bid_size_short, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- C To M Version: Eg: CTOM01.00

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.c_to_m_version = {}

-- Size: C To M Version
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.c_to_m_version.size = 8

-- Display: C To M Version
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.c_to_m_version.display = function(value)
  return "C To M Version: "..value
end

-- Dissect: C To M Version
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.c_to_m_version.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.c_to_m_version.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.c_to_m_version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.c_to_m_version, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Call Or Put: Option Type

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.call_or_put = {}

-- Size: Call Or Put
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.call_or_put.size = 1

-- Parse: Call Or Put
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.call_or_put.parse = TvbRange.string

-- Display: Call Or Put
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.call_or_put.labels = {
  ["C"] = "Call Or Put: Call (C)",
  ["P"] = "Call Or Put: Put (P)",
}

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.call_or_put.display = function(value)
  return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.call_or_put.labels[value] or "Call Or Put: Unknown("..value..")"
end

-- Dissect: Call Or Put
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.call_or_put.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.call_or_put.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.call_or_put.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.call_or_put.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.call_or_put, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Closing Time: Expressed in HH:MM:SS format. Eg: 16:15:00

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.closing_time = {}

-- Size: Closing Time
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.closing_time.size = 8

-- Parse: Closing Time
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.closing_time.parse = TvbRange.string

-- Display: Closing Time
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.closing_time.display = function(value)
  return "Closing Time: "..value
end

-- Dissect: Closing Time
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.closing_time.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.closing_time.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.closing_time.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.closing_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.closing_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Computer Id: ID issued by MIAX during initial setup

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.computer_id = {}

-- Size: Computer Id
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.computer_id.size = 8

-- Display: Computer Id
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.computer_id.display = function(value)
  return "Computer Id: "..value
end

-- Dissect: Computer Id
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.computer_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.computer_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.computer_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.computer_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Condition: Top of Strategy Market Quote Conditions

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.condition = {}

-- Size: Condition
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.condition.size = 1

-- Parse: Condition
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.condition.parse = TvbRange.string

-- Display: Condition
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.condition.labels = {
  ["A"] = "Condition: Regular (A)",
  ["T"] = "Condition: Trading Halt (T)",
  ["W"] = "Condition: Wide (W)",
  ["S"] = "Condition: Simple Auction (S)",
  ["C"] = "Condition: Complex Auction (C)",
  ["M"] = "Condition: Simple Market Protection (M)",
  ["L"] = "Condition: Leg Market Protection (L)",
}

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.condition.display = function(value)
  return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.condition.labels[value] or "Condition: Unknown("..value..")"
end

-- Dissect: Condition
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.condition.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.condition.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.condition.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.condition, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Emerald Bbo Posting Increment Indicator: This is the Minimum Price Variation as agreed to by the
-- Options industry (penny pilot program) and as published by Emerald

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.emerald_bbo_posting_increment_indicator = {}

-- Size: Emerald Bbo Posting Increment Indicator
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.emerald_bbo_posting_increment_indicator.size = 1

-- Parse: Emerald Bbo Posting Increment Indicator
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.emerald_bbo_posting_increment_indicator.parse = TvbRange.string

-- Display: Emerald Bbo Posting Increment Indicator
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.emerald_bbo_posting_increment_indicator.labels = {
  ["P"] = "Emerald Bbo Posting Increment Indicator: Penny (P)",
  ["N"] = "Emerald Bbo Posting Increment Indicator: Penny Or Nickel (N)",
  ["D"] = "Emerald Bbo Posting Increment Indicator: Nickel Or Dime (D)",
}

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.emerald_bbo_posting_increment_indicator.display = function(value)
  return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.emerald_bbo_posting_increment_indicator.labels[value] or "Emerald Bbo Posting Increment Indicator: Unknown("..value..")"
end

-- Dissect: Emerald Bbo Posting Increment Indicator
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.emerald_bbo_posting_increment_indicator.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.emerald_bbo_posting_increment_indicator.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.emerald_bbo_posting_increment_indicator.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.emerald_bbo_posting_increment_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.emerald_bbo_posting_increment_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- End Sequence Number: Sequence number of the last packet to be retransmitted

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.end_sequence_number = {}

-- Size: End Sequence Number
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.end_sequence_number.size = 8

-- Parse: End Sequence Number
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.end_sequence_number.parse = TvbRange.le_uint64

-- Display: End Sequence Number
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.end_sequence_number.display = function(value)
  return "End Sequence Number: "..value
end

-- Dissect: End Sequence Number
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.end_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.end_sequence_number.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.end_sequence_number.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.end_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.end_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Event Reason: Event Reason value

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.event_reason = {}

-- Size: Event Reason
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.event_reason.size = 1

-- Parse: Event Reason
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.event_reason.parse = TvbRange.string

-- Display: Event Reason
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.event_reason.labels = {
  ["A"] = "Event Reason: Automatic (A)",
  ["M"] = "Event Reason: Manual (M)",
}

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.event_reason.display = function(value)
  return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.event_reason.labels[value] or "Event Reason: Unknown("..value..")"
end

-- Dissect: Event Reason
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.event_reason.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.event_reason.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.event_reason.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.event_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.event_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expected Event Time Nano Seconds Part: Nano-seconds portion of the expected time of the event.
-- Specifies number of nano-seconds since the seconds specified in "Expected Event Time Seconds"
-- field.

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.expected_event_time_nano_seconds_part = {}

-- Size: Expected Event Time Nano Seconds Part
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.expected_event_time_nano_seconds_part.size = 4

-- Parse: Expected Event Time Nano Seconds Part
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.expected_event_time_nano_seconds_part.parse = TvbRange.le_uint

-- Display: Expected Event Time Nano Seconds Part
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.expected_event_time_nano_seconds_part.display = function(value)
  return "Expected Event Time Nano Seconds Part: "..value
end

-- Dissect: Expected Event Time Nano Seconds Part
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.expected_event_time_nano_seconds_part.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.expected_event_time_nano_seconds_part.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.expected_event_time_nano_seconds_part.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.expected_event_time_nano_seconds_part.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.expected_event_time_nano_seconds_part, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expected Event Time Seconds Part: Seconds portion of the expected time of the event. Always use
-- in conjunction with the Nano-seconds part field.

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.expected_event_time_seconds_part = {}

-- Size: Expected Event Time Seconds Part
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.expected_event_time_seconds_part.size = 4

-- Parse: Expected Event Time Seconds Part
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.expected_event_time_seconds_part.parse = TvbRange.le_uint

-- Dissect: Expected Event Time Seconds Part
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.expected_event_time_seconds_part.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.expected_event_time_seconds_part.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.expected_event_time_seconds_part.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.expected_event_time_seconds_part
  if miax_emeraldoptions_complextopofmarket_mach_v1_0_b.timestamp_format == 3 then field = omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.expected_event_time_seconds_part_utc end

  if value == 0 then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Expected Event Time Seconds Part: Not Applicable")
    return offset + length, value
  end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expiration Date: Expiration date of the option in YYYYMMDD format

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.expiration_date = {}

-- Size: Expiration Date
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.expiration_date.size = 8

-- Display: Expiration Date
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.expiration_date.display = function(value)
  if #value < 8 then
    return "Expiration Date: "..value
  end

  return "Expiration Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Expiration Date
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.expiration_date.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.expiration_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.expiration_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.expiration_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Goodbye Reason: Reason

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.goodbye_reason = {}

-- Size: Goodbye Reason
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.goodbye_reason.size = 1

-- Parse: Goodbye Reason
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.goodbye_reason.parse = TvbRange.string

-- Display: Goodbye Reason
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.goodbye_reason.labels = {
  ["B"] = "Goodbye Reason: Bad Sesm Packet (B)",
  ["L"] = "Goodbye Reason: Timed Out Waiting For Login Packet (L)",
  ["A"] = "Goodbye Reason: Application Terminating Connection (A)",
}

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.goodbye_reason.display = function(value)
  return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.goodbye_reason.labels[value] or "Goodbye Reason: Unknown("..value..")"
end

-- Dissect: Goodbye Reason
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.goodbye_reason.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.goodbye_reason.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.goodbye_reason.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.goodbye_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.goodbye_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Highest Sequence Number: The highest sequence number that the server currently has for the client

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.highest_sequence_number = {}

-- Size: Highest Sequence Number
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.highest_sequence_number.size = 8

-- Parse: Highest Sequence Number
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.highest_sequence_number.parse = TvbRange.le_uint64

-- Display: Highest Sequence Number
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.highest_sequence_number.display = function(value)
  return "Highest Sequence Number: "..value
end

-- Dissect: Highest Sequence Number
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.highest_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.highest_sequence_number.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.highest_sequence_number.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.highest_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.highest_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Product Id: Product ID of this individual leg, 0 for a stock leg

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_product_id = {}

-- Size: Leg Product Id
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_product_id.size = 4

-- Parse: Leg Product Id
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_product_id.parse = TvbRange.le_uint

-- Display: Leg Product Id
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_product_id.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Leg Product Id: Stock Leg"
  end

  return "Leg Product Id: "..value
end

-- Dissect: Leg Product Id
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_product_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_product_id.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_product_id.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_product_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.leg_product_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Ratio Qty: The ratio of this individual leg.

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_ratio_qty = {}

-- Size: Leg Ratio Qty
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_ratio_qty.size = 2

-- Parse: Leg Ratio Qty
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_ratio_qty.parse = TvbRange.le_uint

-- Display: Leg Ratio Qty
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_ratio_qty.display = function(value)
  return "Leg Ratio Qty: "..value
end

-- Dissect: Leg Ratio Qty
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_ratio_qty.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_ratio_qty.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_ratio_qty.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_ratio_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.leg_ratio_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Side: The side of this individual leg

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_side = {}

-- Size: Leg Side
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_side.size = 1

-- Parse: Leg Side
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_side.parse = TvbRange.string

-- Display: Leg Side
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_side.labels = {
  ["B"] = "Leg Side: Bid (B)",
  ["A"] = "Leg Side: Ask (A)",
}

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_side.display = function(value)
  return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_side.labels[value] or "Leg Side: Unknown("..value..")"
end

-- Dissect: Leg Side
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_side.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_side.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_side.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.leg_side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Liquidity Acceptance Increment Indicator: This is the Minimum Price Variation for Quote/Order
-- acceptance as per Emerald rules

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.liquidity_acceptance_increment_indicator = {}

-- Size: Liquidity Acceptance Increment Indicator
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.liquidity_acceptance_increment_indicator.size = 1

-- Parse: Liquidity Acceptance Increment Indicator
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.liquidity_acceptance_increment_indicator.parse = TvbRange.string

-- Display: Liquidity Acceptance Increment Indicator
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.liquidity_acceptance_increment_indicator.labels = {
  ["P"] = "Liquidity Acceptance Increment Indicator: Penny (P)",
  ["N"] = "Liquidity Acceptance Increment Indicator: Penny Or Nickel (N)",
  ["D"] = "Liquidity Acceptance Increment Indicator: Nickel Or Dime (D)",
}

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.liquidity_acceptance_increment_indicator.display = function(value)
  return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.liquidity_acceptance_increment_indicator.labels[value] or "Liquidity Acceptance Increment Indicator: Unknown("..value..")"
end

-- Dissect: Liquidity Acceptance Increment Indicator
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.liquidity_acceptance_increment_indicator.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.liquidity_acceptance_increment_indicator.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.liquidity_acceptance_increment_indicator.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.liquidity_acceptance_increment_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.liquidity_acceptance_increment_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Login Status

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.login_status = {}

-- Size: Login Status
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.login_status.size = 1

-- Parse: Login Status
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.login_status.parse = TvbRange.string

-- Display: Login Status
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.login_status.display = function(value)
  if value == " " then
    return "Login Status: Login Successful (<whitespace>)"
  end
  if value == "X" then
    return "Login Status: Rejected (X)"
  end
  if value == "S" then
    return "Login Status: Requested Session Is Not Available (S)"
  end
  if value == "N" then
    return "Login Status: Invalid Start Sequence Number Requested (N)"
  end
  if value == "I" then
    return "Login Status: Incompatible Session Protocol Version (I)"
  end
  if value == "A" then
    return "Login Status: Incompatible Application Protocol Version (A)"
  end
  if value == "L" then
    return "Login Status: Request Rejected Because Client Already Logged In (L)"
  end

  return "Login Status: Unknown("..value..")"
end

-- Dissect: Login Status
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.login_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.login_status.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.login_status.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.login_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.login_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Logout Reason: Reason

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.logout_reason = {}

-- Size: Logout Reason
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.logout_reason.size = 1

-- Parse: Logout Reason
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.logout_reason.parse = TvbRange.string

-- Display: Logout Reason
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.logout_reason.display = function(value)
  if value == " " then
    return "Logout Reason: Graceful Logout (<whitespace>)"
  end
  if value == "B" then
    return "Logout Reason: Bad Sesm Packet (B)"
  end
  if value == "L" then
    return "Logout Reason: Timed Out Waiting For Login Packet (L)"
  end
  if value == "A" then
    return "Logout Reason: Application Terminating Connection (A)"
  end

  return "Logout Reason: Unknown("..value..")"
end

-- Dissect: Logout Reason
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.logout_reason.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.logout_reason.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.logout_reason.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.logout_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.logout_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Logout Text: Free form human readable text to provide more details beyond the reasons mentioned
-- above

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.logout_text = {}

-- Display: Logout Text
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.logout_text.display = function(value)
  return "Logout Text: "..value
end

-- Dissect runtime sized field: Logout Text
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.logout_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.logout_text.display(value, packet, parent, size)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.logout_text, range, value, display)

  return offset + size, value
end

-----------------------------------------------------------------------
-- Long Term Option: Long Term Option value

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.long_term_option = {}

-- Size: Long Term Option
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.long_term_option.size = 1

-- Parse: Long Term Option
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.long_term_option.parse = TvbRange.string

-- Display: Long Term Option
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.long_term_option.labels = {
  ["Y"] = "Long Term Option: Yes (Y)",
  ["N"] = "Long Term Option: No (N)",
}

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.long_term_option.display = function(value)
  return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.long_term_option.labels[value] or "Long Term Option: Unknown("..value..")"
end

-- Dissect: Long Term Option
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.long_term_option.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.long_term_option.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.long_term_option.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.long_term_option.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.long_term_option, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Type: Code identifying this message type

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.message_type = {}

-- Size: Message Type
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.message_type.size = 1

-- Parse: Message Type
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.message_type.parse = TvbRange.string

-- Display: Message Type
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.message_type.labels = {
  ["1"] = "Message Type: System Time Message (1)",
  ["P"] = "Message Type: Simple Series Update Message (P)",
  ["C"] = "Message Type: Complex Strategy Definition Message (C)",
  ["S"] = "Message Type: System State Message (S)",
  ["b"] = "Message Type: Complex Top Of Market Best Bid Or Offer Compact Format Bid Message (b)",
  ["o"] = "Message Type: Complex Top Of Market Best Bid Or Offer Compact Format Offer Message (o)",
  ["e"] = "Message Type: Complex Top Of Market Best Bid Or Offer Wide Format Bid Message (e)",
  ["f"] = "Message Type: Complex Top Of Market Best Bid Or Offer Wide Format Offer Message (f)",
  ["m"] = "Message Type: Complex Double Sided Top Of Market Best Bid And Offer Compact Format Message (m)",
  ["w"] = "Message Type: Complex Double Sided Top Of Market Best Bid And Offer Wide Format Message (w)",
  ["t"] = "Message Type: Strategy Last Sale Message (t)",
  ["H"] = "Message Type: Underlying Trading Status Notification Message (H)",
}

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.message_type.display = function(value)
  return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.message_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.message_type.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.message_type.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Nanoseconds: Time at which this product is added/updated on Emerald system today.

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.nanoseconds = {}

-- Size: Nanoseconds
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.nanoseconds.size = 4

-- Parse: Nanoseconds
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.nanoseconds.parse = TvbRange.le_uint

-- Display: Nanoseconds
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.nanoseconds.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.nanoseconds.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Net Price: The net transaction price of the complex package.

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.net_price = {}

-- Size: Net Price
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.net_price.size = 8

-- Parse: Net Price
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.net_price.parse = TvbRange.le_int64

-- Display: Net Price
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.net_price.display = function(value)
  return "Net Price: "..value
end

-- Translate: Net Price
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.net_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Net Price
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.net_price.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.net_price.size
  local range = buffer(offset, length)
  local raw = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.net_price.parse(range)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.net_price.translate(raw)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.net_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.net_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Legs: Number of Legs. Variable from 2 to 8

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.number_of_legs = {}

-- Size: Number Of Legs
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.number_of_legs.size = 1

-- Parse: Number Of Legs
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.number_of_legs.parse = TvbRange.uint

-- Display: Number Of Legs
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.number_of_legs.display = function(value)
  return "Number Of Legs: "..value
end

-- Dissect: Number Of Legs
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.number_of_legs.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.number_of_legs.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.number_of_legs.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.number_of_legs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.number_of_legs, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Offer Condition: Top of Strategy Market Quote Conditions

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_condition = {}

-- Size: Offer Condition
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_condition.size = 1

-- Parse: Offer Condition
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_condition.parse = TvbRange.string

-- Display: Offer Condition
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_condition.labels = {
  ["A"] = "Offer Condition: Regular (A)",
  ["T"] = "Offer Condition: Trading Halt (T)",
  ["W"] = "Offer Condition: Wide (W)",
  ["S"] = "Offer Condition: Simple Auction (S)",
  ["C"] = "Offer Condition: Complex Auction (C)",
  ["M"] = "Offer Condition: Simple Market Protection (M)",
  ["L"] = "Offer Condition: Leg Market Protection (L)",
}

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_condition.display = function(value)
  return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_condition.labels[value] or "Offer Condition: Unknown("..value..")"
end

-- Dissect: Offer Condition
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_condition.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_condition.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_condition.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.offer_condition, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Offer Price Long: Emerald Best Offer net price.

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_price_long = {}

-- Size: Offer Price Long
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_price_long.size = 8

-- Parse: Offer Price Long
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_price_long.parse = TvbRange.le_int64

-- Display: Offer Price Long
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_price_long.display = function(value)
  return "Offer Price Long: "..value
end

-- Translate: Offer Price Long
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_price_long.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Offer Price Long
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_price_long.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_price_long.size
  local range = buffer(offset, length)
  local raw = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_price_long.parse(range)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_price_long.translate(raw)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.offer_price_long, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Offer Price Short: Emerald Best Offer net price.

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_price_short = {}

-- Size: Offer Price Short
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_price_short.size = 2

-- Parse: Offer Price Short
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_price_short.parse = TvbRange.le_int

-- Display: Offer Price Short
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_price_short.display = function(value)
  return "Offer Price Short: "..value
end

-- Translate: Offer Price Short
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Offer Price Short
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_price_short.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_price_short.size
  local range = buffer(offset, length)
  local raw = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_price_short.parse(range)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_price_short.translate(raw)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.offer_price_short, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Offer Priority Customer Size Long: Aggregate size of Priority Customer contracts at Emerald Best
-- Offer Price for the Complex Strategy

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_priority_customer_size_long = {}

-- Size: Offer Priority Customer Size Long
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_priority_customer_size_long.size = 4

-- Parse: Offer Priority Customer Size Long
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_priority_customer_size_long.parse = TvbRange.le_uint

-- Display: Offer Priority Customer Size Long
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_priority_customer_size_long.display = function(value)
  return "Offer Priority Customer Size Long: "..value
end

-- Dissect: Offer Priority Customer Size Long
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_priority_customer_size_long.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_priority_customer_size_long.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_priority_customer_size_long.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_priority_customer_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.offer_priority_customer_size_long, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Offer Priority Customer Size Short: The aggregate size of Priority Customer contracts at Emerald
-- Best Offer Price for the Complex Strategy

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_priority_customer_size_short = {}

-- Size: Offer Priority Customer Size Short
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_priority_customer_size_short.size = 2

-- Parse: Offer Priority Customer Size Short
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_priority_customer_size_short.parse = TvbRange.le_uint

-- Display: Offer Priority Customer Size Short
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_priority_customer_size_short.display = function(value)
  return "Offer Priority Customer Size Short: "..value
end

-- Dissect: Offer Priority Customer Size Short
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_priority_customer_size_short.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_priority_customer_size_short.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_priority_customer_size_short.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_priority_customer_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.offer_priority_customer_size_short, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Offer Size Long: Aggregate size at MIAX Best Bid Net Price

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_size_long = {}

-- Size: Offer Size Long
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_size_long.size = 4

-- Parse: Offer Size Long
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_size_long.parse = TvbRange.le_uint

-- Display: Offer Size Long
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_size_long.display = function(value)
  return "Offer Size Long: "..value
end

-- Dissect: Offer Size Long
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_size_long.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_size_long.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_size_long.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.offer_size_long, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Offer Size Short: Aggregate size at Emerald Best Bid Net Price

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_size_short = {}

-- Size: Offer Size Short
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_size_short.size = 2

-- Parse: Offer Size Short
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_size_short.parse = TvbRange.le_uint

-- Display: Offer Size Short
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_size_short.display = function(value)
  return "Offer Size Short: "..value
end

-- Dissect: Offer Size Short
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_size_short.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_size_short.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_size_short.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.offer_size_short, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Opening Time: Expressed in HH:MM:SS format. Eg: 09:30:00

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.opening_time = {}

-- Size: Opening Time
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.opening_time.size = 8

-- Parse: Opening Time
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.opening_time.parse = TvbRange.string

-- Display: Opening Time
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.opening_time.display = function(value)
  return "Opening Time: "..value
end

-- Dissect: Opening Time
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.opening_time.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.opening_time.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.opening_time.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.opening_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.opening_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Opening Underlying Market Code: Options opening will be triggered on receipt of Opening
-- quote/trade from this Underlying market

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.opening_underlying_market_code = {}

-- Size: Opening Underlying Market Code
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.opening_underlying_market_code.size = 1

-- Parse: Opening Underlying Market Code
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.opening_underlying_market_code.parse = TvbRange.string

-- Display: Opening Underlying Market Code
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.opening_underlying_market_code.labels = {
  ["A"] = "Opening Underlying Market Code: Nyse Amex (A)",
  ["B"] = "Opening Underlying Market Code: Nasdaq Texas (B)",
  ["C"] = "Opening Underlying Market Code: National Stock Exchange (C)",
  ["D"] = "Opening Underlying Market Code: Finra Adf (D)",
  ["E"] = "Opening Underlying Market Code: Market Independent (E)",
  ["F"] = "Opening Underlying Market Code: Txse (F)",
  ["H"] = "Opening Underlying Market Code: Miax Pearl Equities (H)",
  ["I"] = "Opening Underlying Market Code: International Securities Exchange (I)",
  ["J"] = "Opening Underlying Market Code: Edga Exchange Inc (J)",
  ["K"] = "Opening Underlying Market Code: Edgx Exchange Inc (K)",
  ["L"] = "Opening Underlying Market Code: Ltse (L)",
  ["M"] = "Opening Underlying Market Code: Chicago Stock Exchange (M)",
  ["N"] = "Opening Underlying Market Code: Nyse Euronext (N)",
  ["P"] = "Opening Underlying Market Code: Nyse Arca Exchange (P)",
  ["Q"] = "Opening Underlying Market Code: Nasdaq Omx Via Utp Feed (Q)",
  ["T"] = "Opening Underlying Market Code: Nasdaq Omx Via Cta Feed (T)",
  ["U"] = "Opening Underlying Market Code: Memx (U)",
  ["V"] = "Opening Underlying Market Code: Iex (V)",
  ["W"] = "Opening Underlying Market Code: Cboe Stock Exchange Cbsx (W)",
  ["X"] = "Opening Underlying Market Code: Nasdaq Omx Phlx (X)",
  ["Y"] = "Opening Underlying Market Code: Bats Y Exchange Inc (Y)",
  ["Z"] = "Opening Underlying Market Code: Bats Exchange Inc (Z)",
}

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.opening_underlying_market_code.display = function(value)
  return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.opening_underlying_market_code.labels[value] or "Opening Underlying Market Code: Unknown("..value..")"
end

-- Dissect: Opening Underlying Market Code
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.opening_underlying_market_code.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.opening_underlying_market_code.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.opening_underlying_market_code.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.opening_underlying_market_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.opening_underlying_market_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Packet Length: Length of the packet, including the header and application data

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.packet_length = {}

-- Size: Packet Length
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.packet_length.size = 2

-- Parse: Packet Length
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.packet_length.parse = TvbRange.le_uint

-- Display: Packet Length
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.packet_length.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.packet_length.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.packet_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Packet Type: Mach protocol packet type

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.packet_type = {}

-- Size: Packet Type
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.packet_type.size = 1

-- Parse: Packet Type
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.packet_type.parse = TvbRange.uint

-- Display: Packet Type
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.packet_type.labels = {
  [0] = "Packet Type: Heartbeat (0)",
  [1] = "Packet Type: Start Of Session (1)",
  [2] = "Packet Type: End Of Session (2)",
  [3] = "Packet Type: Application Message (3)",
}

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.packet_type.display = function(value)
  return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Packet Type
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.packet_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.packet_type.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.packet_type.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.packet_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Long: Emerald Best price at the time stated in Timestamp and side specified in Message
-- Type. The net limit price for the strategy.

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.price_long = {}

-- Size: Price Long
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.price_long.size = 8

-- Parse: Price Long
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.price_long.parse = TvbRange.le_int64

-- Display: Price Long
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.price_long.display = function(value)
  return "Price Long: "..value
end

-- Translate: Price Long
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.price_long.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Price Long
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.price_long.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.price_long.size
  local range = buffer(offset, length)
  local raw = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.price_long.parse(range)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.price_long.translate(raw)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.price_long, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Short: Emerald Best price at the time stated in Timestamp and side specified in Message
-- Type. The net limit price for the strategy.

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.price_short = {}

-- Size: Price Short
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.price_short.size = 2

-- Parse: Price Short
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.price_short.parse = TvbRange.le_int

-- Display: Price Short
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.price_short.display = function(value)
  return "Price Short: "..value
end

-- Translate: Price Short
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Price Short
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.price_short.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.price_short.size
  local range = buffer(offset, length)
  local raw = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.price_short.parse(range)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.price_short.translate(raw)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.price_short, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Priority Customer Size Long: Aggregate size of Priority Customer contracts at Emerald Best Price
-- for the Complex Strategy

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.priority_customer_size_long = {}

-- Size: Priority Customer Size Long
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.priority_customer_size_long.size = 4

-- Parse: Priority Customer Size Long
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.priority_customer_size_long.parse = TvbRange.le_uint

-- Display: Priority Customer Size Long
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.priority_customer_size_long.display = function(value)
  return "Priority Customer Size Long: "..value
end

-- Dissect: Priority Customer Size Long
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.priority_customer_size_long.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.priority_customer_size_long.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.priority_customer_size_long.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.priority_customer_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.priority_customer_size_long, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Priority Customer Size Short: Aggregate size of Priority Customer contracts at Emerald Best Price
-- for the Complex Strategy

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.priority_customer_size_short = {}

-- Size: Priority Customer Size Short
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.priority_customer_size_short.size = 2

-- Parse: Priority Customer Size Short
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.priority_customer_size_short.parse = TvbRange.le_uint

-- Display: Priority Customer Size Short
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.priority_customer_size_short.display = function(value)
  return "Priority Customer Size Short: "..value
end

-- Dissect: Priority Customer Size Short
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.priority_customer_size_short.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.priority_customer_size_short.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.priority_customer_size_short.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.priority_customer_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.priority_customer_size_short, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Priority Quote Width: Maximum allowable width for a quote for this Option during regular trading
-- in order to be considered as Priority Quote. 0 when Priority Quote Width is not applicable.

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.priority_quote_width = {}

-- Size: Priority Quote Width
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.priority_quote_width.size = 4

-- Parse: Priority Quote Width
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.priority_quote_width.parse = TvbRange.le_uint

-- Display: Priority Quote Width
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.priority_quote_width.display = function(raw, value)
  -- Check null sentinel value
  if raw == 0 then
    return "Priority Quote Width: Not Applicable"
  end

  return "Priority Quote Width: "..value
end

-- Translate: Priority Quote Width
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.priority_quote_width.translate = function(raw)
  -- Check null sentinel value
  if raw == 0 then
    return 0/0
  end

  return raw/10000
end

-- Dissect: Priority Quote Width
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.priority_quote_width.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.priority_quote_width.size
  local range = buffer(offset, length)
  local raw = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.priority_quote_width.parse(range)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.priority_quote_width.translate(raw)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.priority_quote_width.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.priority_quote_width, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Product Id: Emerald Product ID mapped to a given option. It is assigned per trading session and
-- is valid for that session.

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.product_id = {}

-- Size: Product Id
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.product_id.size = 4

-- Parse: Product Id
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.product_id.parse = TvbRange.le_uint

-- Display: Product Id
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.product_id.display = function(value)
  return "Product Id: "..value
end

-- Dissect: Product Id
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.product_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.product_id.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.product_id.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.product_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.product_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Refresh Message Type: Identifies the data set the firm is requesting a refresh of.

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_message_type = {}

-- Size: Refresh Message Type
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_message_type.size = 1

-- Parse: Refresh Message Type
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_message_type.parse = TvbRange.string

-- Display: Refresh Message Type
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_message_type.labels = {
  ["P"] = "Refresh Message Type: Simple Series Update Refresh (P)",
  ["C"] = "Refresh Message Type: Complex Strategy Update Refresh (C)",
  ["T"] = "Refresh Message Type: Top Of Strategy Market Refresh (T)",
  ["U"] = "Refresh Message Type: Underlying Trading Status Refresh (U)",
  ["S"] = "Refresh Message Type: System State Refresh (S)",
}

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_message_type.display = function(value)
  return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_message_type.labels[value] or "Refresh Message Type: Unknown("..value..")"
end

-- Dissect: Refresh Message Type
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_message_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_message_type.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_message_type.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.refresh_message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Requested Sequence Number: Specifies client requested sequence number: next sequence number the
-- client wants to receive upon connection, or 0 to start receiving only new messages without any
-- replay of old messages

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.requested_sequence_number = {}

-- Size: Requested Sequence Number
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.requested_sequence_number.size = 8

-- Parse: Requested Sequence Number
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.requested_sequence_number.parse = TvbRange.le_uint64

-- Display: Requested Sequence Number
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.requested_sequence_number.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Requested Session: Specifies the session the client would like to log into, or zero to log into
-- the currently active session

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.requested_session = {}

-- Size: Requested Session
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.requested_session.size = 1

-- Parse: Requested Session
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.requested_session.parse = TvbRange.uint

-- Display: Requested Session
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.requested_session.display = function(value)
  return "Requested Session: "..value
end

-- Dissect: Requested Session
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.requested_session.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.requested_session.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.requested_session.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.requested_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.requested_session, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 1: Reserved for future use

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_1 = {}

-- Size: Reserved 1
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_1.size = 1

-- Parse: Reserved 1
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_1.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_1.parse(range):tohex(false, " ")
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 10: Reserved for future use

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_10 = {}

-- Size: Reserved 10
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_10.size = 10

-- Parse: Reserved 10
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_10.parse = TvbRange.bytes

-- Display: Reserved 10
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_10.display = function(value)
  return "Reserved 10: "..value
end

-- Dissect: Reserved 10
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_10.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_10.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_10.parse(range):tohex(false, " ")
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_10.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.reserved_10, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 16: Reserved for future use

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_16 = {}

-- Size: Reserved 16
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_16.size = 16

-- Parse: Reserved 16
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_16.parse = TvbRange.bytes

-- Display: Reserved 16
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_16.display = function(value)
  return "Reserved 16: "..value
end

-- Dissect: Reserved 16
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_16.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_16.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_16.parse(range):tohex(false, " ")
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_16.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.reserved_16, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 8: Reserved for future use

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_8 = {}

-- Size: Reserved 8
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_8.size = 8

-- Parse: Reserved 8
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_8.parse = TvbRange.bytes

-- Display: Reserved 8
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_8.display = function(value)
  return "Reserved 8: "..value
end

-- Dissect: Reserved 8
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_8.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_8.parse(range):tohex(false, " ")
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.reserved_8, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Restricted Option: Restricted Option value

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.restricted_option = {}

-- Size: Restricted Option
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.restricted_option.size = 1

-- Parse: Restricted Option
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.restricted_option.parse = TvbRange.string

-- Display: Restricted Option
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.restricted_option.labels = {
  ["Y"] = "Restricted Option: Yes (Y)",
  ["N"] = "Restricted Option: No (N)",
}

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.restricted_option.display = function(value)
  return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.restricted_option.labels[value] or "Restricted Option: Unknown("..value..")"
end

-- Dissect: Restricted Option
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.restricted_option.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.restricted_option.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.restricted_option.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.restricted_option.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.restricted_option, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Seconds: Seconds part of the time that applies to all messages that get disseminated until this
-- message gets sent again.

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.seconds = {}

-- Size: Seconds
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.seconds.size = 4

-- Parse: Seconds
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.seconds.parse = TvbRange.le_uint

-- Store: Seconds
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.seconds.current = nil

-- Generated: Seconds
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.seconds.generated = function(value, range, packet, parent)
  -- The preference picks the field declared in its time base
  local field = omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.seconds
  if miax_emeraldoptions_complextopofmarket_mach_v1_0_b.timestamp_format == 3 then field = omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.seconds_utc end
  local seconds = tree.add(parent, field, range, NSTime.new(value, 0))
  tree.set_generated(seconds)
end

-- Dissect: Seconds
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.seconds.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.seconds.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.seconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.seconds
  if miax_emeraldoptions_complextopofmarket_mach_v1_0_b.timestamp_format == 3 then field = omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.seconds_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Symbol: Option Security Symbol

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.security_symbol = {}

-- Size: Security Symbol
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.security_symbol.size = 6

-- Display: Security Symbol
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.security_symbol.display = function(value)
  return "Security Symbol: "..value
end

-- Dissect: Security Symbol
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.security_symbol.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.security_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.security_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.security_symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequence Number: Original sequence number from the live feed.

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sequence_number = {}

-- Size: Sequence Number
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sequence_number.size = 8

-- Parse: Sequence Number
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sequence_number.parse = TvbRange.le_uint64

-- Display: Sequence Number
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sequence_number.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sequence_number.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequenced Message Type: Message type of the application message the sequenced data packet carries

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sequenced_message_type = {}

-- Size: Sequenced Message Type
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sequenced_message_type.size = 1

-- Parse: Sequenced Message Type
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sequenced_message_type.parse = TvbRange.string

-- Display: Sequenced Message Type
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sequenced_message_type.display = function(value)
  return "Sequenced Message Type: "..value
end

-- Dissect: Sequenced Message Type
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sequenced_message_type.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sequenced_message_type.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.sequenced_message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sesm Packet Length: The length of rest of the packet

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_packet_length = {}

-- Size: Sesm Packet Length
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_packet_length.size = 2

-- Parse: Sesm Packet Length
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_packet_length.parse = TvbRange.le_uint

-- Display: Sesm Packet Length
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_packet_length.display = function(value)
  return "Sesm Packet Length: "..value
end

-- Dissect: Sesm Packet Length
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_packet_length.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_packet_length.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_packet_length.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.sesm_packet_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sesm Packet Type: SesM protocol packet type

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_packet_type = {}

-- Size: Sesm Packet Type
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_packet_type.size = 1

-- Parse: Sesm Packet Type
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_packet_type.parse = TvbRange.string

-- Display: Sesm Packet Type
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_packet_type.labels = {
  ["S"] = "Sesm Packet Type: Sequenced Data Packet (S)",
  ["U"] = "Sesm Packet Type: Unsequenced Data Packet (U)",
  ["L"] = "Sesm Packet Type: Login Request (L)",
  ["R"] = "Sesm Packet Type: Login Response (R)",
  ["C"] = "Sesm Packet Type: Synchronization Complete (C)",
  ["A"] = "Sesm Packet Type: Retransmission Request (A)",
  ["X"] = "Sesm Packet Type: Logout Request (X)",
  ["G"] = "Sesm Packet Type: Goodbye Packet (G)",
  ["E"] = "Sesm Packet Type: End Of Session (E)",
  ["0"] = "Sesm Packet Type: Server Heartbeat (0)",
  ["1"] = "Sesm Packet Type: Client Heartbeat (1)",
  ["T"] = "Sesm Packet Type: Test Packet (T)",
}

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_packet_type.display = function(value)
  return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_packet_type.labels[value] or "Sesm Packet Type: Unknown("..value..")"
end

-- Dissect: Sesm Packet Type
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_packet_type.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_packet_type.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.sesm_packet_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sesm Session Id: The session ID of the session that is now logged into

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_session_id = {}

-- Size: Sesm Session Id
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_session_id.size = 1

-- Parse: Sesm Session Id
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_session_id.parse = TvbRange.uint

-- Display: Sesm Session Id
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_session_id.display = function(value)
  return "Sesm Session Id: "..value
end

-- Dissect: Sesm Session Id
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_session_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_session_id.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_session_id.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.sesm_session_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sesm Version: 1.1 (right padded with spaces)

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_version = {}

-- Size: Sesm Version
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_version.size = 5

-- Display: Sesm Version
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_version.display = function(value)
  return "Sesm Version: "..value
end

-- Dissect: Sesm Version
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_version.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_version.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.sesm_version, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Id: Emerald assigned ID for the current trading session

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.session_id = {}

-- Size: Session Id
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.session_id.size = 4

-- Parse: Session Id
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.session_id.parse = TvbRange.le_uint

-- Display: Session Id
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.session_id.display = function(value)
  return "Session Id: "..value
end

-- Dissect: Session Id
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.session_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.session_id.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.session_id.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.session_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Number: The Session this packet was generated from

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.session_number = {}

-- Size: Session Number
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.session_number.size = 1

-- Parse: Session Number
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.session_number.parse = TvbRange.uint

-- Display: Session Number
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.session_number.display = function(value)
  return "Session Number: "..value
end

-- Dissect: Session Number
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.session_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.session_number.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.session_number.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.session_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.session_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Size Long: Aggregate size at Emerald Best Price at the time stated in Timestamp and side
-- specified in Message Type

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.size_long = {}

-- Size: Size Long
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.size_long.size = 4

-- Parse: Size Long
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.size_long.parse = TvbRange.le_uint

-- Display: Size Long
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.size_long.display = function(value)
  return "Size Long: "..value
end

-- Dissect: Size Long
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.size_long.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.size_long.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.size_long.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.size_long, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Size Short: Aggregate size at Emerald Best Price at the time stated in Timestamp and side
-- specified in Message Type

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.size_short = {}

-- Size: Size Short
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.size_short.size = 2

-- Parse: Size Short
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.size_short.parse = TvbRange.le_uint

-- Display: Size Short
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.size_short.display = function(value)
  return "Size Short: "..value
end

-- Dissect: Size Short
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.size_short.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.size_short.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.size_short.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.size_short, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Start Sequence Number: Sequence number of the first packet to be retransmitted

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.start_sequence_number = {}

-- Size: Start Sequence Number
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.start_sequence_number.size = 8

-- Parse: Start Sequence Number
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.start_sequence_number.parse = TvbRange.le_uint64

-- Display: Start Sequence Number
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.start_sequence_number.display = function(value)
  return "Start Sequence Number: "..value
end

-- Dissect: Start Sequence Number
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.start_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.start_sequence_number.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.start_sequence_number.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.start_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.start_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Strategy Id: Emerald Strategy ID is assigned per trading day and is valid only for that day.

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strategy_id = {}

-- Size: Strategy Id
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strategy_id.size = 4

-- Parse: Strategy Id
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strategy_id.parse = TvbRange.le_uint

-- Display: Strategy Id
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strategy_id.display = function(value)
  return "Strategy Id: "..value
end

-- Dissect: Strategy Id
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strategy_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strategy_id.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strategy_id.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strategy_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.strategy_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Strike Price: Explicit strike price of the option. Refer to data types for field processing notes

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strike_price = {}

-- Size: Strike Price
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strike_price.size = 4

-- Parse: Strike Price
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strike_price.parse = TvbRange.le_uint

-- Display: Strike Price
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Translate: Strike Price
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strike_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Strike Price
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strike_price.size
  local range = buffer(offset, length)
  local raw = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strike_price.parse(range)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strike_price.translate(raw)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.strike_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- System Status: Current system status

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.system_status = {}

-- Size: System Status
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.system_status.size = 1

-- Parse: System Status
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.system_status.parse = TvbRange.string

-- Display: System Status
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.system_status.labels = {
  ["S"] = "System Status: Start Of System Hours (S)",
  ["C"] = "System Status: End Of System Hours (C)",
  ["1"] = "System Status: Start Test Session (1)",
  ["2"] = "System Status: End Of Test Session (2)",
}

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.system_status.display = function(value)
  return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.system_status.labels[value] or "System Status: Unknown("..value..")"
end

-- Dissect: System Status
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.system_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.system_status.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.system_status.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.system_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.system_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Test Text: Free form human readable text

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.test_text = {}

-- Display: Test Text
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.test_text.display = function(value)
  return "Test Text: "..value
end

-- Dissect runtime sized field: Test Text
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.test_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.test_text.display(value, packet, parent, size)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.test_text, range, value, display)

  return offset + size, value
end

-----------------------------------------------------------------------
-- Trade Condition: Trade Condition Type

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.trade_condition = {}

-- Size: Trade Condition
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.trade_condition.size = 1

-- Parse: Trade Condition
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.trade_condition.parse = TvbRange.string

-- Display: Trade Condition
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.trade_condition.labels = {
  ["S"] = "Trade Condition: Complex Match (S)",
  ["L"] = "Trade Condition: Legged Match (L)",
}

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.trade_condition.display = function(value)
  return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.trade_condition.labels[value] or "Trade Condition: Unknown("..value..")"
end

-- Dissect: Trade Condition
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.trade_condition.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.trade_condition.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.trade_condition.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.trade_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.trade_condition, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Id: Unique Complex Trade ID assigned to every trade.

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.trade_id = {}

-- Size: Trade Id
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.trade_id.size = 4

-- Parse: Trade Id
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.trade_id.parse = TvbRange.le_uint

-- Display: Trade Id
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.trade_id.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.trade_id.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.trade_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Status: Trading Status value

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.trading_status = {}

-- Size: Trading Status
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.trading_status.size = 1

-- Parse: Trading Status
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.trading_status.parse = TvbRange.string

-- Display: Trading Status
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.trading_status.labels = {
  ["H"] = "Trading Status: Halted (H)",
  ["R"] = "Trading Status: Resumed (R)",
  ["O"] = "Trading Status: Opened (O)",
  ["C"] = "Trading Status: Closed (C)",
}

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.trading_status.display = function(value)
  return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.trading_status.labels[value] or "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.trading_status.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.trading_status.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.trading_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Symbol: Stock Symbol for the option.

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.underlying_symbol = {}

-- Size: Underlying Symbol
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.underlying_symbol.size = 11

-- Display: Underlying Symbol
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.underlying_symbol.display = function(value)
  return "Underlying Symbol: "..value
end

-- Dissect: Underlying Symbol
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.underlying_symbol.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.underlying_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.underlying_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.underlying_symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Unsequenced Message Type: Request or response type of the refresh message the unsequenced data
-- packet carries

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.unsequenced_message_type = {}

-- Size: Unsequenced Message Type
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.unsequenced_message_type.size = 1

-- Parse: Unsequenced Message Type
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.unsequenced_message_type.parse = TvbRange.string

-- Display: Unsequenced Message Type
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.unsequenced_message_type.labels = {
  ["E"] = "Unsequenced Message Type: End Of Refresh Notification Message (E)",
  ["R"] = "Unsequenced Message Type: Refresh (R)",
}

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.unsequenced_message_type.display = function(value)
  return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.unsequenced_message_type.labels[value] or "Unsequenced Message Type: Unknown("..value..")"
end

-- Dissect: Unsequenced Message Type
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.unsequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.unsequenced_message_type.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.unsequenced_message_type.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.unsequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.unsequenced_message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Update Reason: Update Reason value

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.update_reason = {}

-- Size: Update Reason
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.update_reason.size = 1

-- Parse: Update Reason
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.update_reason.parse = TvbRange.string

-- Display: Update Reason
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.update_reason.labels = {
  ["N"] = "Update Reason: New Strategy Created (N)",
  ["U"] = "Update Reason: Updated (U)",
}

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.update_reason.display = function(value)
  return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.update_reason.labels[value] or "Update Reason: Unknown("..value..")"
end

-- Dissect: Update Reason
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.update_reason.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.update_reason.size
  local range = buffer(offset, length)
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.update_reason.parse(range)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.update_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.update_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Username: Username issued by MIAX during initial setup

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.username = {}

-- Size: Username
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.username.size = 5

-- Display: Username
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.username.dissect = function(buffer, offset, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.username, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Timestamp

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.timestamp = {}

-- Translate: Timestamp
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.timestamp.translate = function(nanoseconds, stored_seconds)
  return UInt64.new(stored_seconds) * 1000000000 + nanoseconds
end

-- Display: Timestamp
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.timestamp.display = function(nanoseconds, stored_seconds)
  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_seconds + math.floor(nanoseconds / 1000000000)
  local fraction = nanoseconds % 1000000000

  local format = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Timestamp: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.timestamp.composite = function(buffer, offset, stored_seconds, packet, parent)
  local length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.nanoseconds.size
  local range = buffer(offset, length)
  local nanoseconds = range:le_uint()
  local value = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.timestamp.translate(nanoseconds, stored_seconds)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.timestamp.display(nanoseconds, stored_seconds, packet)
  parent = tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.timestamp, range, value, display)

  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.seconds.generated(stored_seconds, range, packet, parent)

  display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.nanoseconds.display(nanoseconds)
  tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.nanoseconds, range, nanoseconds, display)

  return offset + length, value
end

-- Dissect: Timestamp
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.timestamp.dissect = function(buffer, offset, packet, parent)
  if miax_emeraldoptions_complextopofmarket_mach_v1_0_b.timestamp_format ~= 0 then
    local stored_seconds = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.seconds.current

    if stored_seconds ~= nil then
      return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.timestamp.composite(buffer, offset, stored_seconds, packet, parent)
    end
  end

  return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.nanoseconds.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Miax EmeraldOptions ComplexTopOfMarket Mach 1.0.b
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Test Packet: A Test packet can be sent by either side of a SesM connection at anytime; Test
-- packets are intended to provide human readable text that may aid in debugging problems

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.test_packet = {}

-- Calculate size of: Test Packet
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.test_packet.size = function(buffer, offset)
  local index = 0

  -- Parse runtime size of: Test Text
  local sesm_packet_length = buffer(offset + index - 3, 2):le_uint()
  index = index + sesm_packet_length - 1

  return index
end

-- Display: Test Packet
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.test_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Test Packet
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.test_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 3, 2):le_uint()

  -- Runtime Size Of: Test Text
  local size_of_test_text = sesm_packet_length - 1

  -- Test Text: 0 Byte Ascii String
  index, test_text = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.test_text.dissect(buffer, index, packet, parent, size_of_test_text)

  return index
end

-- Dissect: Test Packet
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.test_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.test_packet, buffer(offset, 0))
    local index = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.test_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.test_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.test_packet.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Client Heartbeat: The client should send a Client Heartbeat packet anytime more than 1 second
-- passes where no data has been sent to the server

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.client_heartbeat = {}

-- Display: Client Heartbeat
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.client_heartbeat.display = function(packet, parent, length)
  return "Client Heartbeat"
end


-- Dissect: Client Heartbeat
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.client_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.client_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Server Heartbeat: The server should send a Server Heartbeat packet anytime more than 1 second
-- passes where no data has been sent to the client

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.server_heartbeat = {}

-- Display: Server Heartbeat
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.server_heartbeat.display = function(packet, parent, length)
  return "Server Heartbeat"
end


-- Dissect: Server Heartbeat
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.server_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.server_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Sesm End Of Session: The server will send an End of Session packet to denote that the current
-- session is finished

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_end_of_session = {}

-- Display: Sesm End Of Session
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_end_of_session.display = function(packet, parent, length)
  return "Sesm End Of Session"
end


-- Dissect: Sesm End Of Session
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Goodbye Packet: The server may send a GoodBye packet to inform the client a reason for
-- termination of the connection just before it terminates the connection

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.goodbye_packet = {}

-- Calculate size of: Goodbye Packet
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.goodbye_packet.size = function(buffer, offset)
  local index = 0

  index = index + miax_emeraldoptions_complextopofmarket_mach_v1_0_b.goodbye_reason.size

  -- Parse runtime size of: Logout Text
  local sesm_packet_length = buffer(offset + index - 4, 2):le_uint()
  index = index + sesm_packet_length - 2

  return index
end

-- Display: Goodbye Packet
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.goodbye_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Goodbye Packet
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.goodbye_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Goodbye Reason: 1 Byte Ascii String Enum with 3 values
  index, goodbye_reason = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.goodbye_reason.dissect(buffer, index, packet, parent)

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 3, 2):le_uint()

  -- Runtime Size Of: Logout Text
  local size_of_logout_text = sesm_packet_length - 2

  -- Logout Text: 0 Byte Ascii String
  index, logout_text = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.logout_text.dissect(buffer, index, packet, parent, size_of_logout_text)

  return index
end

-- Dissect: Goodbye Packet
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.goodbye_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.goodbye_packet, buffer(offset, 0))
    local index = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.goodbye_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.goodbye_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.goodbye_packet.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Logout Request: The client may send a Logout request packet to request the connection be
-- terminated

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.logout_request = {}

-- Calculate size of: Logout Request
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.logout_request.size = function(buffer, offset)
  local index = 0

  index = index + miax_emeraldoptions_complextopofmarket_mach_v1_0_b.logout_reason.size

  -- Parse runtime size of: Logout Text
  local sesm_packet_length = buffer(offset + index - 4, 2):le_uint()
  index = index + sesm_packet_length - 2

  return index
end

-- Display: Logout Request
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.logout_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logout Request
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.logout_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Logout Reason: 1 Byte Ascii String Enum with 4 values
  index, logout_reason = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.logout_reason.dissect(buffer, index, packet, parent)

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 3, 2):le_uint()

  -- Runtime Size Of: Logout Text
  local size_of_logout_text = sesm_packet_length - 2

  -- Logout Text: 0 Byte Ascii String
  index, logout_text = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.logout_text.dissect(buffer, index, packet, parent, size_of_logout_text)

  return index
end

-- Dissect: Logout Request
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.logout_request.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.logout_request, buffer(offset, 0))
    local index = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.logout_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.logout_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.logout_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Retransmission Request: The SesM client uses this packet to request the server to retransmit a
-- range of packets

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.retransmission_request = {}

-- Size: Retransmission Request
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.retransmission_request.size =
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.start_sequence_number.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.end_sequence_number.size

-- Display: Retransmission Request
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.retransmission_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retransmission Request
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.retransmission_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Start Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, start_sequence_number = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.start_sequence_number.dissect(buffer, index, packet, parent)

  -- End Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, end_sequence_number = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.end_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retransmission Request
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.retransmission_request.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.retransmission_request, buffer(offset, 0))
    local index = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.retransmission_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.retransmission_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.retransmission_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Synchronization Complete: The server sends a Synchronization complete packet when it is done
-- replaying all the old packets and is ready to start sending new packets

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.synchronization_complete = {}

-- Display: Synchronization Complete
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.synchronization_complete.display = function(packet, parent, length)
  return "Synchronization Complete"
end


-- Dissect: Synchronization Complete
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.synchronization_complete.dissect = function(buffer, offset, packet, parent)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.synchronization_complete.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Login Response: The SesM server sends a Login response packet in response to a Login request
-- packet from the client

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.login_response = {}

-- Size: Login Response
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.login_response.size =
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.login_status.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_session_id.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.highest_sequence_number.size

-- Display: Login Response
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.login_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Response
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.login_response.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Login Status: 1 Byte Ascii String Enum with 7 values
  index, login_status = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.login_status.dissect(buffer, index, packet, parent)

  -- Sesm Session Id: 1 Byte Unsigned Fixed Width Integer
  index, sesm_session_id = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_session_id.dissect(buffer, index, packet, parent)

  -- Highest Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, highest_sequence_number = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.highest_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Response
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.login_response.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.login_response, buffer(offset, 0))
    local index = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.login_response.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.login_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.login_response.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Login Request: The SesM client uses this packet to allow the server to authenticate the client
-- and to convey to the server the last sequenced packet that the client received

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.login_request = {}

-- Size: Login Request
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.login_request.size =
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_version.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.username.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.computer_id.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.application_protocol.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.requested_session.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.requested_sequence_number.size

-- Display: Login Request
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.login_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.login_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sesm Version: 5 Byte Ascii String
  index, sesm_version = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_version.dissect(buffer, index, packet, parent)

  -- Username: 5 Byte Ascii String
  index, username = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.username.dissect(buffer, index, packet, parent)

  -- Computer Id: 8 Byte Ascii String
  index, computer_id = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.computer_id.dissect(buffer, index, packet, parent)

  -- Application Protocol: 8 Byte Ascii String
  index, application_protocol = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.application_protocol.dissect(buffer, index, packet, parent)

  -- Requested Session: 1 Byte Unsigned Fixed Width Integer
  index, requested_session = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.requested_session.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, requested_sequence_number = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.login_request.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.login_request, buffer(offset, 0))
    local index = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.login_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.login_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.login_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Refresh Request Message: Sent by the firm over the cToM Retransmission Interface (SesM
-- Unsequenced Data Packet) to request a Last Value Refresh of a particular data set identified by
-- Refresh Message Type.

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_request_message = {}

-- Size: Refresh Request Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_request_message.size =
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_message_type.size

-- Display: Refresh Request Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Refresh Request Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Refresh Message Type: Alphanumeric
  index, refresh_message_type = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Refresh Request Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.refresh_request_message, buffer(offset, 0))
    local index = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Underlying Trading Status Notification Message: This message format will be used to notify firms
-- of changes to the trading status of all the options of an underlying.

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.underlying_trading_status_notification_message = {}

-- Size: Underlying Trading Status Notification Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.underlying_trading_status_notification_message.size =
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.nanoseconds.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.underlying_symbol.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.trading_status.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.event_reason.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.expected_event_time_seconds_part.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.expected_event_time_nano_seconds_part.size

-- Display: Underlying Trading Status Notification Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.underlying_trading_status_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Underlying Trading Status Notification Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.underlying_trading_status_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.timestamp.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Trading Status: Alphanumeric
  index, trading_status = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.trading_status.dissect(buffer, index, packet, parent)

  -- Event Reason: Alphanumeric
  index, event_reason = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.event_reason.dissect(buffer, index, packet, parent)

  -- Expected Event Time Seconds Part: SecTime
  index, expected_event_time_seconds_part = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.expected_event_time_seconds_part.dissect(buffer, index, packet, parent)

  -- Expected Event Time Nano Seconds Part: BinaryU
  index, expected_event_time_nano_seconds_part = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.expected_event_time_nano_seconds_part.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Underlying Trading Status Notification Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.underlying_trading_status_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.underlying_trading_status_notification_message, buffer(offset, 0))
    local index = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.underlying_trading_status_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.underlying_trading_status_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.underlying_trading_status_notification_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Strategy Last Sale Message: This is the message format that will be used to disseminate Trades
-- that are resulting from executions on Emerald during the current trading session.

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strategy_last_sale_message = {}

-- Size: Strategy Last Sale Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strategy_last_sale_message.size =
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.nanoseconds.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strategy_id.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.trade_id.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.net_price.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.size_long.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.trade_condition.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_16.size

-- Display: Strategy Last Sale Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strategy_last_sale_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Strategy Last Sale Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strategy_last_sale_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: BinaryU
  index, strategy_id = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strategy_id.dissect(buffer, index, packet, parent)

  -- Trade Id: BinaryU
  index, trade_id = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.trade_id.dissect(buffer, index, packet, parent)

  -- Net Price: BinaryPrc4S
  index, net_price = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.net_price.dissect(buffer, index, packet, parent)

  -- Size Long: BinaryU
  index, size_long = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.size_long.dissect(buffer, index, packet, parent)

  -- Trade Condition: Alphanumeric
  index, trade_condition = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.trade_condition.dissect(buffer, index, packet, parent)

  -- Reserved 16: Alphanumeric
  if show.padding then
    index, reserved_16 = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_16.size
  end

  return index
end

-- Dissect: Strategy Last Sale Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strategy_last_sale_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.strategy_last_sale_message, buffer(offset, 0))
    local index = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strategy_last_sale_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strategy_last_sale_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strategy_last_sale_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Complex Double Sided Top Of Market Best Bid And Offer Wide Format Message: This is the message
-- format that will be used to disseminate both sides of the Emerald top of market for strategies
-- (cEBBO) with net prices or aggregate sizes which cannot be specified in the compact format.

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_double_sided_top_of_market_best_bid_and_offer_wide_format_message = {}

-- Size: Complex Double Sided Top Of Market Best Bid And Offer Wide Format Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_double_sided_top_of_market_best_bid_and_offer_wide_format_message.size =
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.nanoseconds.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strategy_id.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_price_long.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_size_long.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_priority_customer_size_long.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_condition.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_price_long.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_size_long.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_priority_customer_size_long.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_condition.size

-- Display: Complex Double Sided Top Of Market Best Bid And Offer Wide Format Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_double_sided_top_of_market_best_bid_and_offer_wide_format_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Double Sided Top Of Market Best Bid And Offer Wide Format Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_double_sided_top_of_market_best_bid_and_offer_wide_format_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: BinaryU
  index, strategy_id = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strategy_id.dissect(buffer, index, packet, parent)

  -- Bid Price Long: BinaryPrc4S
  index, bid_price_long = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_price_long.dissect(buffer, index, packet, parent)

  -- Bid Size Long: BinaryU
  index, bid_size_long = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_size_long.dissect(buffer, index, packet, parent)

  -- Bid Priority Customer Size Long: BinaryU
  index, bid_priority_customer_size_long = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_priority_customer_size_long.dissect(buffer, index, packet, parent)

  -- Bid Condition: Alphanumeric
  index, bid_condition = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_condition.dissect(buffer, index, packet, parent)

  -- Offer Price Long: BinaryPrc4S
  index, offer_price_long = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_price_long.dissect(buffer, index, packet, parent)

  -- Offer Size Long: BinaryU
  index, offer_size_long = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_size_long.dissect(buffer, index, packet, parent)

  -- Offer Priority Customer Size Long: BinaryU
  index, offer_priority_customer_size_long = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_priority_customer_size_long.dissect(buffer, index, packet, parent)

  -- Offer Condition: Alphanumeric
  index, offer_condition = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Complex Double Sided Top Of Market Best Bid And Offer Wide Format Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_double_sided_top_of_market_best_bid_and_offer_wide_format_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.complex_double_sided_top_of_market_best_bid_and_offer_wide_format_message, buffer(offset, 0))
    local index = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_double_sided_top_of_market_best_bid_and_offer_wide_format_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_double_sided_top_of_market_best_bid_and_offer_wide_format_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_double_sided_top_of_market_best_bid_and_offer_wide_format_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Complex Double Sided Top Of Market Best Bid And Offer Compact Format Message: This is the message
-- format that will be used to disseminate both sides of the Emerald top of market for strategies
-- (cEBBO) with low net price and small aggregate size.

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_double_sided_top_of_market_best_bid_and_offer_compact_format_message = {}

-- Size: Complex Double Sided Top Of Market Best Bid And Offer Compact Format Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_double_sided_top_of_market_best_bid_and_offer_compact_format_message.size =
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.nanoseconds.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strategy_id.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_price_short.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_size_short.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_priority_customer_size_short.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_condition.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_price_short.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_size_short.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_priority_customer_size_short.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_condition.size

-- Display: Complex Double Sided Top Of Market Best Bid And Offer Compact Format Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_double_sided_top_of_market_best_bid_and_offer_compact_format_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Double Sided Top Of Market Best Bid And Offer Compact Format Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_double_sided_top_of_market_best_bid_and_offer_compact_format_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: BinaryU
  index, strategy_id = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strategy_id.dissect(buffer, index, packet, parent)

  -- Bid Price Short: BinaryPrc2S
  index, bid_price_short = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_price_short.dissect(buffer, index, packet, parent)

  -- Bid Size Short: BinaryU
  index, bid_size_short = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_size_short.dissect(buffer, index, packet, parent)

  -- Bid Priority Customer Size Short: BinaryU
  index, bid_priority_customer_size_short = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_priority_customer_size_short.dissect(buffer, index, packet, parent)

  -- Bid Condition: Alphanumeric
  index, bid_condition = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.bid_condition.dissect(buffer, index, packet, parent)

  -- Offer Price Short: BinaryPrc2S
  index, offer_price_short = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_price_short.dissect(buffer, index, packet, parent)

  -- Offer Size Short: BinaryU
  index, offer_size_short = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_size_short.dissect(buffer, index, packet, parent)

  -- Offer Priority Customer Size Short: BinaryU
  index, offer_priority_customer_size_short = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_priority_customer_size_short.dissect(buffer, index, packet, parent)

  -- Offer Condition: Alphanumeric
  index, offer_condition = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.offer_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Complex Double Sided Top Of Market Best Bid And Offer Compact Format Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_double_sided_top_of_market_best_bid_and_offer_compact_format_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.complex_double_sided_top_of_market_best_bid_and_offer_compact_format_message, buffer(offset, 0))
    local index = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_double_sided_top_of_market_best_bid_and_offer_compact_format_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_double_sided_top_of_market_best_bid_and_offer_compact_format_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_double_sided_top_of_market_best_bid_and_offer_compact_format_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Complex Top Of Market Best Bid Or Offer Wide Format Offer Message: This is the message format
-- that will be used to disseminate Emerald Complex Top of Market for strategies with high net price
-- or large aggregate Emerald Best Bid or Offer (EBBO) size. Emerald Complex Top of Market on Offer
-- side.

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_top_of_market_best_bid_or_offer_wide_format_offer_message = {}

-- Size: Complex Top Of Market Best Bid Or Offer Wide Format Offer Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_top_of_market_best_bid_or_offer_wide_format_offer_message.size =
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.nanoseconds.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strategy_id.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.price_long.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.size_long.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.priority_customer_size_long.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.condition.size

-- Display: Complex Top Of Market Best Bid Or Offer Wide Format Offer Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_top_of_market_best_bid_or_offer_wide_format_offer_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Top Of Market Best Bid Or Offer Wide Format Offer Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_top_of_market_best_bid_or_offer_wide_format_offer_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: BinaryU
  index, strategy_id = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strategy_id.dissect(buffer, index, packet, parent)

  -- Price Long: BinaryPrc4S
  index, price_long = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.price_long.dissect(buffer, index, packet, parent)

  -- Size Long: BinaryU
  index, size_long = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.size_long.dissect(buffer, index, packet, parent)

  -- Priority Customer Size Long: BinaryU
  index, priority_customer_size_long = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.priority_customer_size_long.dissect(buffer, index, packet, parent)

  -- Condition: Alphanumeric
  index, condition = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Complex Top Of Market Best Bid Or Offer Wide Format Offer Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_top_of_market_best_bid_or_offer_wide_format_offer_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.complex_top_of_market_best_bid_or_offer_wide_format_offer_message, buffer(offset, 0))
    local index = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_top_of_market_best_bid_or_offer_wide_format_offer_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_top_of_market_best_bid_or_offer_wide_format_offer_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_top_of_market_best_bid_or_offer_wide_format_offer_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Complex Top Of Market Best Bid Or Offer Wide Format Bid Message: This is the message format that
-- will be used to disseminate Emerald Complex Top of Market for strategies with high net price or
-- large aggregate Emerald Best Bid or Offer (EBBO) size. Emerald Complex Top of Market on Bid side.

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_top_of_market_best_bid_or_offer_wide_format_bid_message = {}

-- Size: Complex Top Of Market Best Bid Or Offer Wide Format Bid Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_top_of_market_best_bid_or_offer_wide_format_bid_message.size =
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.nanoseconds.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strategy_id.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.price_long.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.size_long.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.priority_customer_size_long.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.condition.size

-- Display: Complex Top Of Market Best Bid Or Offer Wide Format Bid Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_top_of_market_best_bid_or_offer_wide_format_bid_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Top Of Market Best Bid Or Offer Wide Format Bid Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_top_of_market_best_bid_or_offer_wide_format_bid_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: BinaryU
  index, strategy_id = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strategy_id.dissect(buffer, index, packet, parent)

  -- Price Long: BinaryPrc4S
  index, price_long = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.price_long.dissect(buffer, index, packet, parent)

  -- Size Long: BinaryU
  index, size_long = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.size_long.dissect(buffer, index, packet, parent)

  -- Priority Customer Size Long: BinaryU
  index, priority_customer_size_long = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.priority_customer_size_long.dissect(buffer, index, packet, parent)

  -- Condition: Alphanumeric
  index, condition = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Complex Top Of Market Best Bid Or Offer Wide Format Bid Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_top_of_market_best_bid_or_offer_wide_format_bid_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.complex_top_of_market_best_bid_or_offer_wide_format_bid_message, buffer(offset, 0))
    local index = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_top_of_market_best_bid_or_offer_wide_format_bid_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_top_of_market_best_bid_or_offer_wide_format_bid_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_top_of_market_best_bid_or_offer_wide_format_bid_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Complex Top Of Market Best Bid Or Offer Compact Format Offer Message: This is the message format
-- that will be used to disseminate each side of the Emerald Complex Top of Market for strategies
-- with low Net Price and small aggregate Emerald Best Bid or Offer (MBBO) size. Emerald Complex Top
-- of Market on Offer side.

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_top_of_market_best_bid_or_offer_compact_format_offer_message = {}

-- Size: Complex Top Of Market Best Bid Or Offer Compact Format Offer Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_top_of_market_best_bid_or_offer_compact_format_offer_message.size =
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.nanoseconds.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strategy_id.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.price_short.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.size_short.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.priority_customer_size_short.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.condition.size

-- Display: Complex Top Of Market Best Bid Or Offer Compact Format Offer Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_top_of_market_best_bid_or_offer_compact_format_offer_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Top Of Market Best Bid Or Offer Compact Format Offer Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_top_of_market_best_bid_or_offer_compact_format_offer_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: BinaryU
  index, strategy_id = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strategy_id.dissect(buffer, index, packet, parent)

  -- Price Short: BinaryPrc2S
  index, price_short = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.price_short.dissect(buffer, index, packet, parent)

  -- Size Short: BinaryU
  index, size_short = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.size_short.dissect(buffer, index, packet, parent)

  -- Priority Customer Size Short: BinaryU
  index, priority_customer_size_short = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.priority_customer_size_short.dissect(buffer, index, packet, parent)

  -- Condition: Alphanumeric
  index, condition = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Complex Top Of Market Best Bid Or Offer Compact Format Offer Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_top_of_market_best_bid_or_offer_compact_format_offer_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.complex_top_of_market_best_bid_or_offer_compact_format_offer_message, buffer(offset, 0))
    local index = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_top_of_market_best_bid_or_offer_compact_format_offer_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_top_of_market_best_bid_or_offer_compact_format_offer_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_top_of_market_best_bid_or_offer_compact_format_offer_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Complex Top Of Market Best Bid Or Offer Compact Format Bid Message: This is the message format
-- that will be used to disseminate each side of the Emerald Complex Top of Market for strategies
-- with low Net Price and small aggregate Emerald Best Bid or Offer (MBBO) size. Emerald Complex Top
-- of Market on Bid side.

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_top_of_market_best_bid_or_offer_compact_format_bid_message = {}

-- Size: Complex Top Of Market Best Bid Or Offer Compact Format Bid Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_top_of_market_best_bid_or_offer_compact_format_bid_message.size =
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.nanoseconds.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strategy_id.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.price_short.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.size_short.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.priority_customer_size_short.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.condition.size

-- Display: Complex Top Of Market Best Bid Or Offer Compact Format Bid Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_top_of_market_best_bid_or_offer_compact_format_bid_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Top Of Market Best Bid Or Offer Compact Format Bid Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_top_of_market_best_bid_or_offer_compact_format_bid_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: BinaryU
  index, strategy_id = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strategy_id.dissect(buffer, index, packet, parent)

  -- Price Short: BinaryPrc2S
  index, price_short = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.price_short.dissect(buffer, index, packet, parent)

  -- Size Short: BinaryU
  index, size_short = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.size_short.dissect(buffer, index, packet, parent)

  -- Priority Customer Size Short: BinaryU
  index, priority_customer_size_short = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.priority_customer_size_short.dissect(buffer, index, packet, parent)

  -- Condition: Alphanumeric
  index, condition = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Complex Top Of Market Best Bid Or Offer Compact Format Bid Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_top_of_market_best_bid_or_offer_compact_format_bid_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.complex_top_of_market_best_bid_or_offer_compact_format_bid_message, buffer(offset, 0))
    local index = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_top_of_market_best_bid_or_offer_compact_format_bid_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_top_of_market_best_bid_or_offer_compact_format_bid_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_top_of_market_best_bid_or_offer_compact_format_bid_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- System State Message: This message format is used to notify the firms of the state changes of the
-- system. This is a notification that applies to each Underlying group. Firms can use notifications
-- as triggers in their system to ensure electronic synchronization of systems.

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.system_state_message = {}

-- Size: System State Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.system_state_message.size =
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.nanoseconds.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.c_to_m_version.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.session_id.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.system_status.size

-- Display: System State Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.system_state_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System State Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.system_state_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.timestamp.dissect(buffer, index, packet, parent)

  -- C To M Version: Alphanumeric
  index, c_to_m_version = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.c_to_m_version.dissect(buffer, index, packet, parent)

  -- Session Id: BinaryU
  index, session_id = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.session_id.dissect(buffer, index, packet, parent)

  -- System Status: Alphanumeric
  index, system_status = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.system_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System State Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.system_state_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.system_state_message, buffer(offset, 0))
    local index = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.system_state_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.system_state_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.system_state_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Leg Definition: Complex Strategy Number of Legs

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_definition = {}

-- Size: Leg Definition
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_definition.size =
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_product_id.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_ratio_qty.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_side.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_8.size

-- Display: Leg Definition
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_definition.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Leg Definition
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_definition.fields = function(buffer, offset, packet, parent, leg_definition_index)
  local index = offset

  -- Implicit Leg Definition Index
  if leg_definition_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.leg_definition_index, leg_definition_index)
    tree.set_generated(iteration)
  end

  -- Leg Product Id: BinaryU
  index, leg_product_id = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_product_id.dissect(buffer, index, packet, parent)

  -- Leg Ratio Qty: BinaryU
  index, leg_ratio_qty = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_ratio_qty.dissect(buffer, index, packet, parent)

  -- Leg Side: Alphanumeric
  index, leg_side = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_side.dissect(buffer, index, packet, parent)

  -- Reserved 8: BinaryU
  if show.padding then
    index, reserved_8 = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_8.size
  end

  return index
end

-- Dissect: Leg Definition
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_definition.dissect = function(buffer, offset, packet, parent, leg_definition_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.leg_definition, buffer(offset, 0))
    local index = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_definition.fields(buffer, offset, packet, parent, leg_definition_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_definition.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_definition.fields(buffer, offset, packet, parent, leg_definition_index)
  end
end

-----------------------------------------------------------------------
-- Complex Strategy Definition Message: This is the message format that will be used to disseminate
-- stock option strategies traded on MIAX for the current session.

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_strategy_definition_message = {}

-- Calculate size of: Complex Strategy Definition Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_strategy_definition_message.size = function(buffer, offset)
  local index = 0

  index = index + miax_emeraldoptions_complextopofmarket_mach_v1_0_b.nanoseconds.size

  index = index + miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strategy_id.size

  index = index + miax_emeraldoptions_complextopofmarket_mach_v1_0_b.underlying_symbol.size

  index = index + miax_emeraldoptions_complextopofmarket_mach_v1_0_b.active_on_emerald.size

  index = index + miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_1.size

  index = index + miax_emeraldoptions_complextopofmarket_mach_v1_0_b.update_reason.size

  index = index + miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_10.size

  index = index + miax_emeraldoptions_complextopofmarket_mach_v1_0_b.number_of_legs.size

  -- Calculate field size from count
  local leg_definition_count = buffer(offset + index - 1, 1):uint()
  index = index + leg_definition_count * 15

  return index
end

-- Display: Complex Strategy Definition Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_strategy_definition_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Strategy Definition Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_strategy_definition_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: BinaryU
  index, strategy_id = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strategy_id.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Active On Emerald: Alphanumeric
  index, active_on_emerald = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.active_on_emerald.dissect(buffer, index, packet, parent)

  -- Reserved 1: BinaryU
  if show.padding then
    index, reserved_1 = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_1.size
  end

  -- Update Reason: Alphanumeric
  index, update_reason = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.update_reason.dissect(buffer, index, packet, parent)

  -- Reserved 10: BinaryU
  if show.padding then
    index, reserved_10 = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_10.dissect(buffer, index, packet, parent)
  else
    index = index + miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_10.size
  end

  -- Number Of Legs: BinaryU
  index, number_of_legs = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.number_of_legs.dissect(buffer, index, packet, parent)

  -- Repeating: Leg Definition
  for leg_definition_index = 1, number_of_legs do
    index, leg_definition = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.leg_definition.dissect(buffer, index, packet, parent, leg_definition_index)
  end

  return index
end

-- Dissect: Complex Strategy Definition Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_strategy_definition_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.complex_strategy_definition_message, buffer(offset, 0))
    local index = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_strategy_definition_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_strategy_definition_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_strategy_definition_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Simple Series Update Message: This is the message format that will be used to disseminate all
-- Option series traded on Emerald for the current session.

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.simple_series_update_message = {}

-- Size: Simple Series Update Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.simple_series_update_message.size =
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.nanoseconds.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.product_id.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.underlying_symbol.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.security_symbol.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.expiration_date.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strike_price.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.call_or_put.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.opening_time.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.closing_time.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.restricted_option.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.long_term_option.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.active_on_emerald.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.emerald_bbo_posting_increment_indicator.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.liquidity_acceptance_increment_indicator.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.opening_underlying_market_code.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.priority_quote_width.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_8.size

-- Display: Simple Series Update Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.simple_series_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Simple Series Update Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.simple_series_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.product_id.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Expiration Date: Alphanumeric
  index, expiration_date = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.expiration_date.dissect(buffer, index, packet, parent)

  -- Strike Price: BinaryPrc4U
  index, strike_price = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strike_price.dissect(buffer, index, packet, parent)

  -- Call Or Put: Alphanumeric
  index, call_or_put = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.call_or_put.dissect(buffer, index, packet, parent)

  -- Opening Time: Alphanumeric
  index, opening_time = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.opening_time.dissect(buffer, index, packet, parent)

  -- Closing Time: Alphanumeric
  index, closing_time = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.closing_time.dissect(buffer, index, packet, parent)

  -- Restricted Option: Alphanumeric
  index, restricted_option = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.restricted_option.dissect(buffer, index, packet, parent)

  -- Long Term Option: Alphanumeric
  index, long_term_option = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.long_term_option.dissect(buffer, index, packet, parent)

  -- Active On Emerald: Alphanumeric
  index, active_on_emerald = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.active_on_emerald.dissect(buffer, index, packet, parent)

  -- Emerald Bbo Posting Increment Indicator: Alphanumeric
  index, emerald_bbo_posting_increment_indicator = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.emerald_bbo_posting_increment_indicator.dissect(buffer, index, packet, parent)

  -- Liquidity Acceptance Increment Indicator: Alphanumeric
  index, liquidity_acceptance_increment_indicator = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.liquidity_acceptance_increment_indicator.dissect(buffer, index, packet, parent)

  -- Opening Underlying Market Code: Alphanumeric
  index, opening_underlying_market_code = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.opening_underlying_market_code.dissect(buffer, index, packet, parent)

  -- Priority Quote Width: BinaryPrc4U
  index, priority_quote_width = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.priority_quote_width.dissect(buffer, index, packet, parent)

  -- Reserved 8: BinaryU
  if show.padding then
    index, reserved_8 = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + miax_emeraldoptions_complextopofmarket_mach_v1_0_b.reserved_8.size
  end

  return index
end

-- Dissect: Simple Series Update Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.simple_series_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.simple_series_update_message, buffer(offset, 0))
    local index = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.simple_series_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.simple_series_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.simple_series_update_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- System Time Message: This is the message format that will be used to disseminate the "seconds"
-- part of the timestamp that is applicable to all messages that are sent in the current second.

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.system_time_message = {}

-- Size: System Time Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.system_time_message.size =
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.seconds.size

-- Display: System Time Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.system_time_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Time Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.system_time_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: SecTime
  index, seconds = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.seconds.dissect(buffer, index, packet, parent)

  -- Store Seconds Value
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.seconds.current = seconds

  if not packet.visited then
    miax_emeraldoptions_complextopofmarket_mach_v1_0_b.conversation.current.seconds.last = seconds
  end

  return index
end

-- Dissect: System Time Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.system_time_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.system_time_message, buffer(offset, 0))
    local index = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.system_time_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.system_time_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.system_time_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Data: Branch

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.data = {}

-- Dispatch: Data
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.data.dispatch = {
  ["1"] = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.system_time_message.dissect,
  ["P"] = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.simple_series_update_message.dissect,
  ["C"] = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_strategy_definition_message.dissect,
  ["S"] = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.system_state_message.dissect,
  ["b"] = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_top_of_market_best_bid_or_offer_compact_format_bid_message.dissect,
  ["o"] = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_top_of_market_best_bid_or_offer_compact_format_offer_message.dissect,
  ["e"] = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_top_of_market_best_bid_or_offer_wide_format_bid_message.dissect,
  ["f"] = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_top_of_market_best_bid_or_offer_wide_format_offer_message.dissect,
  ["m"] = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_double_sided_top_of_market_best_bid_and_offer_compact_format_message.dissect,
  ["w"] = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.complex_double_sided_top_of_market_best_bid_and_offer_wide_format_message.dissect,
  ["t"] = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.strategy_last_sale_message.dissect,
  ["H"] = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.underlying_trading_status_notification_message.dissect,
}

-- Dissect: Data
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.data.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.data.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Application Message

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.application_message = {}

-- Display: Application Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.application_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Application Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.application_message.fields = function(buffer, offset, packet, parent, size_of_application_message)
  local index = offset

  -- Message Type: 1 Byte Ascii String Enum with 12 values
  index, message_type = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.message_type.dissect(buffer, index, packet, parent)

  -- Data: Runtime Type with 12 branches
  index = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.data.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Application Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.application_message.dissect = function(buffer, offset, packet, parent, size_of_application_message)
  local index = offset + size_of_application_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.application_message, buffer(offset, 0))
    local decoded, failure = pcall(miax_emeraldoptions_complextopofmarket_mach_v1_0_b.application_message.fields, bounded, offset, packet, parent, size_of_application_message)
    if not decoded then
      undecoded(failure, parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.experts.undecoded, "Application Message does not decode within its "..size_of_application_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Application Message reads "..(failure - offset).." of its "..size_of_application_message.." bytes")
    end
    tree.set_len(parent, size_of_application_message)
    local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.application_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(miax_emeraldoptions_complextopofmarket_mach_v1_0_b.application_message.fields, bounded, offset, packet, parent, size_of_application_message)
    if not decoded then
      undecoded(failure, parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.experts.undecoded, "Application Message does not decode within its "..size_of_application_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Application Message reads "..(failure - offset).." of its "..size_of_application_message.." bytes")
    end

    return index
  end
end

-----------------------------------------------------------------------
-- Refresh Response Message: Sent by MIAX Emerald over the cToM Retransmission Interface (SesM
-- Unsequenced Data Packet) carrying one Application Message that satisfies a previous Refresh
-- Request.

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_response_message = {}

-- Calculate size of: Refresh Response Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_response_message.size = function(buffer, offset)
  local index = 0

  index = index + miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sequence_number.size

  -- Parse runtime size of: Application Message
  local sesm_packet_length = buffer(offset + index - 12, 2):le_uint()
  index = index + sesm_packet_length - 10

  return index
end

-- Display: Refresh Response Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Refresh Response Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: BinaryU
  index, sequence_number = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sequence_number.dissect(buffer, index, packet, parent)

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 4, 2):le_uint()

  -- Runtime Size Of: Application Message
  local size_of_application_message = sesm_packet_length - 10

  -- Application Message: Struct of 2 fields
  index, application_message = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.application_message.dissect(buffer, index, packet, parent, size_of_application_message)

  return index
end

-- Dissect: Refresh Response Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.refresh_response_message, buffer(offset, 0))
    local index = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Refresh Data: Branch

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_data = {}

-- Dissect: Refresh Data
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_data.dissect = function(buffer, offset, packet, parent, sesm_packet_length)
  -- Dissect Refresh Response Message
  if sesm_packet_length > 3 then
    return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Refresh Request Message
  if sesm_packet_length == 3 then
    return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_request_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Refresh Message: A Refresh Request from the firm or a Refresh Response from the exchange

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_message = {}

-- Calculate size of: Refresh Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_message.size = function(buffer, offset)
  local index = 0

  -- Calculate runtime size of Refresh Data field
  local refresh_data_offset = offset + index
  local refresh_data_type = buffer(refresh_data_offset - 4, 2):le_uint()
  index = index + miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_data.size(buffer, refresh_data_offset, refresh_data_type)

  return index
end

-- Display: Refresh Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Refresh Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 4, 2):le_uint()

  -- Refresh Data: Runtime Type with 2 branches
  index = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_data.dissect(buffer, index, packet, parent, sesm_packet_length)

  return index
end

-- Dissect: Refresh Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.refresh_message, buffer(offset, 0))
    local index = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    if length == 0 then
      parent:set_hidden(true)
    end
    local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- End Of Refresh Notification Message: Sent by MIAX Emerald over the cToM Retransmission Interface
-- (SesM Unsequenced Data Packet) when the refresh response is complete.

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.end_of_refresh_notification_message = {}

-- Size: End Of Refresh Notification Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.end_of_refresh_notification_message.size =
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_message_type.size

-- Display: End Of Refresh Notification Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.end_of_refresh_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Refresh Notification Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.end_of_refresh_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Refresh Message Type: Alphanumeric
  index, refresh_message_type = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Refresh Notification Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.end_of_refresh_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.end_of_refresh_notification_message, buffer(offset, 0))
    local index = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.end_of_refresh_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.end_of_refresh_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.end_of_refresh_notification_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Unsequenced Message: Branch

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.unsequenced_message = {}

-- Dispatch: Unsequenced Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.unsequenced_message.dispatch = {
  ["E"] = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.end_of_refresh_notification_message.dissect,
  ["R"] = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.refresh_message.dissect,
}

-- Dissect: Unsequenced Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.unsequenced_message.dissect = function(buffer, offset, packet, parent, unsequenced_message_type)
  local dissect = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.unsequenced_message.dispatch[unsequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Unsequenced Data Packet: Each unsequenced data packet carries one unsequenced message from the
-- higher-level protocol

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.unsequenced_data_packet = {}

-- Read runtime size of: Unsequenced Data Packet
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.unsequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 3, 2):le_uint()

  return sesm_packet_length - 1
end

-- Display: Unsequenced Data Packet
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.unsequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local index = offset

  -- Unsequenced Message Type: 1 Byte Ascii String Enum with 2 values
  index, unsequenced_message_type = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.unsequenced_message_type.dissect(buffer, index, packet, parent)

  -- Unsequenced Message: Runtime Type with 2 branches
  index = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.unsequenced_message.dissect(buffer, index, packet, parent, unsequenced_message_type)

  return index
end

-- Dissect: Unsequenced Data Packet
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local size_of_unsequenced_data_packet = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.unsequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_unsequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.unsequenced_data_packet, buffer(offset, 0))
    local current = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
    tree.set_len(parent, size_of_unsequenced_data_packet)
    local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.unsequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    miax_emeraldoptions_complextopofmarket_mach_v1_0_b.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)

    return index
  end
end

-----------------------------------------------------------------------
-- Sequenced Data Packet: The Server application can choose to use Sequenced data packets to send
-- all messages that must be recoverable by the client in case of a connection loss

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sequenced_data_packet = {}

-- Read runtime size of: Sequenced Data Packet
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 3, 2):le_uint()

  return sesm_packet_length - 1
end

-- Display: Sequenced Data Packet
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local index = offset

  -- Sequence Number: BinaryU
  index, sequence_number = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sequence_number.dissect(buffer, index, packet, parent)

  -- Sequenced Message Type: 1 Byte Ascii String
  index, sequenced_message_type = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sequenced_message_type.dissect(buffer, index, packet, parent)

  -- Sequenced Message
  index, sequenced_message = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sequenced_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequenced Data Packet
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local size_of_sequenced_data_packet = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_sequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.sequenced_data_packet, buffer(offset, 0))
    local current = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)
    tree.set_len(parent, size_of_sequenced_data_packet)
    local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)

    return index
  end
end

-----------------------------------------------------------------------
-- Sesm Payload: Branch

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_payload = {}

-- Dispatch: Sesm Payload
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_payload.dispatch = {
  ["S"] = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sequenced_data_packet.dissect,
  ["U"] = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.unsequenced_data_packet.dissect,
  ["L"] = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.login_request.dissect,
  ["R"] = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.login_response.dissect,
  ["C"] = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.synchronization_complete.dissect,
  ["A"] = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.retransmission_request.dissect,
  ["X"] = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.logout_request.dissect,
  ["G"] = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.goodbye_packet.dissect,
  ["E"] = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_end_of_session.dissect,
  ["0"] = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.server_heartbeat.dissect,
  ["1"] = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.client_heartbeat.dissect,
  ["T"] = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.test_packet.dissect,
}

-- Dissect: Sesm Payload
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_payload.dissect = function(buffer, offset, packet, parent, sesm_packet_type)
  local dissect = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_payload.dispatch[sesm_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Sesm Packet Header

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_packet_header = {}

-- Size: Sesm Packet Header
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_packet_header.size =
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_packet_length.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_packet_type.size

-- Display: Sesm Packet Header
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sesm Packet Header
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sesm Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, sesm_packet_length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_packet_length.dissect(buffer, index, packet, parent)

  -- Sesm Packet Type: 1 Byte Ascii String Enum with 12 values
  index, sesm_packet_type = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sesm Packet Header
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.sesm_packet_header, buffer(offset, 0))
    local index = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Sesm Tcp Packet

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_tcp_packet = {}

-- Display: Sesm Tcp Packet
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sesm Tcp Packet
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_sesm_tcp_packet)
  local index = offset

  -- Sesm Packet Header: Struct of 2 fields
  index, sesm_packet_header = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Sesm Packet Type
  local sesm_packet_type = buffer(index - 1, 1):string()

  -- Sesm Payload: Runtime Type with 12 branches
  index = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_payload.dissect(buffer, index, packet, parent, sesm_packet_type)

  return index
end

-- Dissect: Sesm Tcp Packet
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_sesm_tcp_packet)
  local index = offset + size_of_sesm_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.sesm_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_tcp_packet.fields, bounded, offset, packet, parent, size_of_sesm_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.experts.undecoded, "Sesm Tcp Packet does not decode within its "..size_of_sesm_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Sesm Tcp Packet reads "..(failure - offset).." of its "..size_of_sesm_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_sesm_tcp_packet)
    local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_tcp_packet.fields, bounded, offset, packet, parent, size_of_sesm_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.experts.undecoded, "Sesm Tcp Packet does not decode within its "..size_of_sesm_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Sesm Tcp Packet reads "..(failure - offset).." of its "..size_of_sesm_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Sesm Tcp Packet
local sesm_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_packet_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index, 2):le_uint() + 2

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-----------------------------------------------------------------------
-- Tcp Packet: SesM Packet

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.tcp_packet = {}

-- Verify required size of Tcp packet
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.tcp_packet.requiredsize = function(buffer)
  return buffer:len() >= miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_packet_header.size
end

-- Dissect Tcp Packet
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.tcp_packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.conversation.data(packet)
  if not packet.visited then
    data.seconds.frames[packet.number] = data.seconds.last
  end
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.seconds.current = data.seconds.frames[packet.number]
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.conversation.current = data

  local index = 0

  -- Dependency for Sesm Tcp Packet
  local end_of_payload = buffer:len()

  -- Sesm Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_sesm_tcp_packet = sesm_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_sesm_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.experts.sesm_packet_length_too_small, "Sesm Tcp Packet of "..size_of_sesm_tcp_packet.." bytes ends inside its Sesm Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_sesm_tcp_packet):tvb()
      index = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sesm_tcp_packet.dissect(frame, index, packet, parent, size_of_sesm_tcp_packet)
    else
      -- More bytes needed, so set packet information
      packet.desegment_offset = index
      packet.desegment_len = -(available)

      -- Claim the whole buffer: tcp keeps the bytes from desegment_offset for reassembly
      return end_of_payload
    end
  end

  return index
end

-----------------------------------------------------------------------
-- End Of Session: Mach end of session

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.end_of_session = {}

-- Display: End Of Session
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Start Of Session: Mach Start of session

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.start_of_session = {}

-- Display: Start Of Session
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.start_of_session.display = function(packet, parent, length)
  return "Start Of Session"
end


-- Dissect: Start Of Session
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.start_of_session.dissect = function(buffer, offset, packet, parent)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.start_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Heartbeat: Mach heartbeat packet

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.heartbeat = {}

-- Display: Heartbeat
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Payload: Branch

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.payload = {}

-- Dispatch: Payload
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.payload.dispatch = {
  [0] = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.heartbeat.dissect,
  [1] = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.start_of_session.dissect,
  [2] = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.end_of_session.dissect,
  [3] = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.application_message.dissect,
}

-- Dissect: Payload
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.payload.dissect = function(buffer, offset, packet, parent, packet_type)
  local dissect = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.payload.dispatch[packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Mach Packet Header: Mach packet header (12 bytes)

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.mach_packet_header = {}

-- Size: Mach Packet Header
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.mach_packet_header.size =
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sequence_number.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.packet_length.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.packet_type.size + 
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.session_number.size

-- Display: Mach Packet Header
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.mach_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mach Packet Header
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.mach_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: BinaryU
  index, sequence_number = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.sequence_number.dissect(buffer, index, packet, parent)

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.packet_length.dissect(buffer, index, packet, parent)

  -- Packet Type: 1 Byte Unsigned Fixed Width Integer Enum with 4 values
  index, packet_type = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.packet_type.dissect(buffer, index, packet, parent)

  -- Session Number: 1 Byte Unsigned Fixed Width Integer
  index, session_number = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.session_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mach Packet Header
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.mach_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.mach_packet_header, buffer(offset, 0))
    local index = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.mach_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.mach_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.mach_packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mach Message

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.mach_message = {}

-- Display: Mach Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.mach_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mach Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.mach_message.fields = function(buffer, offset, packet, parent, size_of_mach_message)
  local index = offset

  -- Mach Packet Header: Struct of 4 fields
  index, mach_packet_header = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.mach_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Packet Type
  local packet_type = buffer(index - 2, 1):uint()

  -- Payload: Runtime Type with 4 branches
  index = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.payload.dissect(buffer, index, packet, parent, packet_type)

  return index
end

-- Dissect: Mach Message
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.mach_message.dissect = function(buffer, offset, packet, parent, size_of_mach_message)
  local index = offset + size_of_mach_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.fields.mach_message, buffer(offset, 0))
    local decoded, failure = pcall(miax_emeraldoptions_complextopofmarket_mach_v1_0_b.mach_message.fields, bounded, offset, packet, parent, size_of_mach_message)
    if not decoded then
      undecoded(failure, parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.experts.undecoded, "Mach Message does not decode within its "..size_of_mach_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Mach Message reads "..(failure - offset).." of its "..size_of_mach_message.." bytes")
    end
    tree.set_len(parent, size_of_mach_message)
    local display = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.mach_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(miax_emeraldoptions_complextopofmarket_mach_v1_0_b.mach_message.fields, bounded, offset, packet, parent, size_of_mach_message)
    if not decoded then
      undecoded(failure, parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.experts.undecoded, "Mach Message does not decode within its "..size_of_mach_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Mach Message reads "..(failure - offset).." of its "..size_of_mach_message.." bytes")
    end

    return index
  end
end

-----------------------------------------------------------------------
-- Udp Packet

miax_emeraldoptions_complextopofmarket_mach_v1_0_b.udp_packet = {}

-- Verify required size of Udp packet
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.udp_packet.requiredsize = function(buffer)
  return buffer:len() >= miax_emeraldoptions_complextopofmarket_mach_v1_0_b.mach_packet_header.size
end

-- Dissect Udp Packet
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.udp_packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.conversation.data(packet)
  if not packet.visited then
    data.seconds.frames[packet.number] = data.seconds.last
  end
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.seconds.current = data.seconds.frames[packet.number]
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.conversation.current = data

  local index = 0

  -- Dependency for Mach Message
  local end_of_payload = buffer:len()

  -- Mach Message: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 8 + 2 > end_of_payload then
      parent:add_proto_expert_info(omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.experts.undecoded, "Packet Length runs past the end of the payload")
      break
    end

    -- Dependency element: Packet Length
    local packet_length = buffer(index + 8, 2):le_uint()

    -- Stop where the size cannot hold what it is read from
    if packet_length < 12 then
      parent:add_proto_expert_info(omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.experts.packet_length_too_small, "Mach Message of "..packet_length.." bytes ends inside its Mach Packet Header")
      break
    end

    -- Runtime Size Of: Mach Message
    index, mach_message = miax_emeraldoptions_complextopofmarket_mach_v1_0_b.mach_message.dissect(buffer, index, packet, parent, packet_length)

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
function omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.init()
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.seconds.current = nil
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.conversation.current = nil
  miax_emeraldoptions_complextopofmarket_mach_v1_0_b.conversation.flows = {}
end

-- Dissector for Miax EmeraldOptions ComplexTopOfMarket Mach 1.0.b
function omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.name

  if packet.port_type == 3 then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b, buffer(), omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.description, "("..buffer:len().." Bytes)")
    return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.udp_packet.dissect(buffer, packet, protocol)
  end

  if packet.port_type == 2 then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b, buffer(), omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.description, "("..buffer:len().." Bytes)")
    return miax_emeraldoptions_complextopofmarket_mach_v1_0_b.tcp_packet.dissect(buffer, packet, protocol)
  end
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Udp Packet: would its message dispatch accept this frame?
miax_emeraldoptions_complextopofmarket_mach_v1_0_b.udp_packet.fingerprint = function(buffer)
  if buffer:len() < 11 then
    return false
  end

  local packet_type = buffer(10, 1):uint()

  -- Heartbeat
  if packet_type == 0 then
    return true
  end

  -- Start Of Session
  if packet_type == 1 then
    return true
  end

  -- End Of Session
  if packet_type == 2 then
    return true
  end

  -- Application Message
  if packet_type == 3 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Miax EmeraldOptions ComplexTopOfMarket Mach 1.0.b (Udp)
local function omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not miax_emeraldoptions_complextopofmarket_mach_v1_0_b.udp_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this udp udp packet message dispatch
  if not miax_emeraldoptions_complextopofmarket_mach_v1_0_b.udp_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b
  omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Miax EmeraldOptions ComplexTopOfMarket Mach 1.0.b (Tcp)
local function omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not miax_emeraldoptions_complextopofmarket_mach_v1_0_b.tcp_packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b
  omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristics for Miax EmeraldOptions ComplexTopOfMarket Mach 1.0.b
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b:register_heuristic("udp", omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b_udp_heuristic)
omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b:register_heuristic("tcp", omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b_tcp_heuristic)

-- Register Miax EmeraldOptions ComplexTopOfMarket Mach 1.0.b for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b)

-- Register Miax EmeraldOptions ComplexTopOfMarket Mach 1.0.b for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_miax_emeraldoptions_complextopofmarket_mach_v1_0_b)
