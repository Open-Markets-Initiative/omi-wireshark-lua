-----------------------------------------------------------------------
-- Miax MiaxOptions Ais Mach v2.6.b Lua Wireshark Dissector
--
-- Protocol:
--   Organization: Miami International Holdings
--   Version: 2.6.b
--   Publication: Wednesday, October 14, 2026
--   Model: Miax.MiaxOptions.Ais.Mach.v2.6.b
--   Specification: Administrative_Information_Subscriber_Feed_AIS_v2.6b.pdf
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

-- Miax MiaxOptions Ais Mach 2.6.b Protocol
local omi_miax_miaxoptions_ais_mach_v2_6_b = Proto("Omi.Miax.MiaxOptions.Ais.Mach.v2.6.b", "Miax MiaxOptions Ais Mach 2.6.b")

-- Protocol table
local miax_miaxoptions_ais_mach_v2_6_b = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Miax MiaxOptions Ais Mach 2.6.b Fields
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.active_on_miax = ProtoField.new("Active On Miax", "miax.miaxoptions.ais.mach.v2.6.b.activeonmiax", ftypes.STRING, nil, nil, nil, "Indicates if this symbol is tradable on MIAX in the current session")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.ais_version = ProtoField.new("Ais Version", "miax.miaxoptions.ais.mach.v2.6.b.aisversion", ftypes.STRING, nil, nil, nil, "Eg: AIS2.0")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.application_message = ProtoField.new("Application Message", "miax.miaxoptions.ais.mach.v2.6.b.applicationmessage", ftypes.STRING)
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.application_protocol = ProtoField.new("Application Protocol", "miax.miaxoptions.ais.mach.v2.6.b.applicationprotocol", ftypes.STRING, nil, nil, nil, "Eg: MEI1.0 (right padded with spaces)")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.attributable_id = ProtoField.new("Attributable Id", "miax.miaxoptions.ais.mach.v2.6.b.attributableid", ftypes.STRING, nil, nil, nil, "MIAX assigned Attributable ID (Executing Broker MPID) of an Order. Otherwise, it is space filled.")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.call_or_put = ProtoField.new("Call Or Put", "miax.miaxoptions.ais.mach.v2.6.b.callorput", ftypes.STRING, nil, nil, nil, "Option Type")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.closing_time = ProtoField.new("Closing Time", "miax.miaxoptions.ais.mach.v2.6.b.closingtime", ftypes.STRING, nil, nil, nil, "Expressed in HH:MM:SS format. Eg: 16:15:00")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.computer_id = ProtoField.new("Computer Id", "miax.miaxoptions.ais.mach.v2.6.b.computerid", ftypes.STRING, nil, nil, nil, "ID issued by MIAX during initial setup")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.end_sequence_number = ProtoField.new("End Sequence Number", "miax.miaxoptions.ais.mach.v2.6.b.endsequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the last packet to be retransmitted")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.event_id = ProtoField.new("Event Id", "miax.miaxoptions.ais.mach.v2.6.b.eventid", ftypes.UINT32, nil, nil, nil, "When Event Type is 'O': always 0. When Event Type is 'L', 'R', or 'P': Unique Event ID for the current event.")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.event_reason = ProtoField.new("Event Reason", "miax.miaxoptions.ais.mach.v2.6.b.eventreason", ftypes.STRING, nil, nil, nil, "Event Reason value")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.event_type = ProtoField.new("Event Type", "miax.miaxoptions.ais.mach.v2.6.b.eventtype", ftypes.STRING, nil, nil, nil, "Type of Event")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.expected_event_time_nano_seconds_part = ProtoField.new("Expected Event Time Nano Seconds Part", "miax.miaxoptions.ais.mach.v2.6.b.expectedeventtimenanosecondspart", ftypes.UINT32, nil, nil, nil, "Nano-seconds portion of the expected time of the event. Specifies number of nano-seconds since the seconds specified in \"Expected Event Time Seconds\" field.")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.expected_event_time_seconds_part_utc = ProtoField.new("Expected Event Time Seconds Part", "miax.miaxoptions.ais.mach.v2.6.b.expectedeventtimesecondspart.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Seconds portion of the expected time of the event. Always use in conjunction with the Nano-seconds part field.")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.expected_event_time_seconds_part = ProtoField.new("Expected Event Time Seconds Part", "miax.miaxoptions.ais.mach.v2.6.b.expectedeventtimesecondspart", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Seconds portion of the expected time of the event. Always use in conjunction with the Nano-seconds part field.")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.expiration_date = ProtoField.new("Expiration Date", "miax.miaxoptions.ais.mach.v2.6.b.expirationdate", ftypes.STRING, nil, nil, nil, "Expiration date of the option in YYYYMMDD format")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.goodbye_reason = ProtoField.new("Goodbye Reason", "miax.miaxoptions.ais.mach.v2.6.b.goodbyereason", ftypes.STRING, nil, nil, nil, "Reason")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.highest_sequence_number = ProtoField.new("Highest Sequence Number", "miax.miaxoptions.ais.mach.v2.6.b.highestsequencenumber", ftypes.UINT64, nil, nil, nil, "The highest sequence number that the server currently has for the client")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.imbalance_quantity_signed = ProtoField.new("Imbalance Quantity Signed", "miax.miaxoptions.ais.mach.v2.6.b.imbalancequantitysigned", ftypes.INT32, nil, nil, nil, "When Event Type is 'C': Number of strategies on the Imbalance Side that cannot be matched. Other Even Types: 0 (zero)")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.imbalance_quantity_unsigned = ProtoField.new("Imbalance Quantity Unsigned", "miax.miaxoptions.ais.mach.v2.6.b.imbalancequantityunsigned", ftypes.UINT32, nil, nil, nil, "Number of contracts on the Imbalance Side that cannot be matched either at a price equal or better than the Theoretical Settlement Reference Price or at expected opening price.")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.imbalance_side = ProtoField.new("Imbalance Side", "miax.miaxoptions.ais.mach.v2.6.b.imbalanceside", ftypes.STRING, nil, nil, nil, "This is the side of the excess liquidity that is waiting to get matched. Please refer to Appendix C for details.")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.leg_definition = ProtoField.new("Leg Definition", "miax.miaxoptions.ais.mach.v2.6.b.legdefinition", ftypes.STRING, nil, nil, nil, "Complex Strategy Number of Legs")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.leg_ratio_qty = ProtoField.new("Leg Ratio Qty", "miax.miaxoptions.ais.mach.v2.6.b.legratioqty", ftypes.UINT16, nil, nil, nil, "The ratio of this individual leg. Number of option contracts or Number of stock shares for this leg is: LegRatioQty * OrderQty")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.leg_side = ProtoField.new("Leg Side", "miax.miaxoptions.ais.mach.v2.6.b.legside", ftypes.STRING, nil, nil, nil, "The side of this individual leg")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.liquidity_acceptance_increment_indicator = ProtoField.new("Liquidity Acceptance Increment Indicator", "miax.miaxoptions.ais.mach.v2.6.b.liquidityacceptanceincrementindicator", ftypes.STRING, nil, nil, nil, "This is the Minimum Price Variation for Quote/Order acceptance as per MIAX rules")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.login_status = ProtoField.new("Login Status", "miax.miaxoptions.ais.mach.v2.6.b.loginstatus", ftypes.STRING)
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.logout_reason = ProtoField.new("Logout Reason", "miax.miaxoptions.ais.mach.v2.6.b.logoutreason", ftypes.STRING, nil, nil, nil, "Reason")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.logout_text = ProtoField.new("Logout Text", "miax.miaxoptions.ais.mach.v2.6.b.logouttext", ftypes.STRING, nil, nil, nil, "Free form human readable text to provide more details beyond the reasons mentioned above")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.long_term_option = ProtoField.new("Long Term Option", "miax.miaxoptions.ais.mach.v2.6.b.longtermoption", ftypes.STRING, nil, nil, nil, "Long Term Option value")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.matched_quantity = ProtoField.new("Matched Quantity", "miax.miaxoptions.ais.mach.v2.6.b.matchedquantity", ftypes.UINT32, nil, nil, nil, "Number of strategies ready to be matched (both buyers and sellers already present).")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.mbb = ProtoField.new("Mbb", "miax.miaxoptions.ais.mach.v2.6.b.mbb", ftypes.DOUBLE, nil, nil, nil, "MIAX Best Quote Bid")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.mbo = ProtoField.new("Mbo", "miax.miaxoptions.ais.mach.v2.6.b.mbo", ftypes.DOUBLE, nil, nil, nil, "MIAX Best Quote Offer")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.message_type = ProtoField.new("Message Type", "miax.miaxoptions.ais.mach.v2.6.b.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.miax_bbo_posting_increment_indicator = ProtoField.new("Miax Bbo Posting Increment Indicator", "miax.miaxoptions.ais.mach.v2.6.b.miaxbbopostingincrementindicator", ftypes.STRING, nil, nil, nil, "This is the Minimum Price Variation as agreed to by the Options industry (penny pilot program) and as published by MIAX")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.must_fill_quantity = ProtoField.new("Must Fill Quantity", "miax.miaxoptions.ais.mach.v2.6.b.mustfillquantity", ftypes.UINT32, nil, nil, nil, "Number of unmatched contracts, on the provided Side, that must be matched at the price better than the Theoretical Settlement Reference Price.")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.nanoseconds = ProtoField.new("Nanoseconds", "miax.miaxoptions.ais.mach.v2.6.b.nanoseconds", ftypes.UINT32, nil, nil, nil, "Time at which this product is added/updated on MIAX system today.")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.non_sao_buy_quantity = ProtoField.new("Non Sao Buy Quantity", "miax.miaxoptions.ais.mach.v2.6.b.nonsaobuyquantity", ftypes.UINT32, nil, nil, nil, "All open non-SAO Buy liquidity priced equal to or better than the Theoretical Settlement Reference Price, including Market Orders")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.non_sao_sell_quantity = ProtoField.new("Non Sao Sell Quantity", "miax.miaxoptions.ais.mach.v2.6.b.nonsaosellquantity", ftypes.UINT32, nil, nil, nil, "All open non-SAO Sell liquidity priced equal to or better than the Theoretical Settlement Reference Price, including Market Orders")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.number_of_legs = ProtoField.new("Number Of Legs", "miax.miaxoptions.ais.mach.v2.6.b.numberoflegs", ftypes.UINT8, nil, nil, nil, "Number of Legs. Variable from 2 to 8")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.opening_condition = ProtoField.new("Opening Condition", "miax.miaxoptions.ais.mach.v2.6.b.openingcondition", ftypes.STRING, nil, nil, nil, "Current Opening Condition")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.opening_time = ProtoField.new("Opening Time", "miax.miaxoptions.ais.mach.v2.6.b.openingtime", ftypes.STRING, nil, nil, nil, "Expressed in HH:MM:SS format. Eg: 09:30:00")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.opening_underlying_market_code = ProtoField.new("Opening Underlying Market Code", "miax.miaxoptions.ais.mach.v2.6.b.openingunderlyingmarketcode", ftypes.STRING, nil, nil, nil, "Options opening will be triggered on receipt of Opening quote/trade from this Underlying market")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.option_state = ProtoField.new("Option State", "miax.miaxoptions.ais.mach.v2.6.b.optionstate", ftypes.STRING)
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.origin = ProtoField.new("Origin", "miax.miaxoptions.ais.mach.v2.6.b.origin", ftypes.STRING, nil, nil, nil, "Origin of either the single liquidity which initiated the event or origins of multiple liquidities which initiated the event if they are all of identical origin.")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.packet_length = ProtoField.new("Packet Length", "miax.miaxoptions.ais.mach.v2.6.b.packetlength", ftypes.UINT16, nil, nil, nil, "Length of the packet, including the header and application data")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.packet_type = ProtoField.new("Packet Type", "miax.miaxoptions.ais.mach.v2.6.b.packettype", ftypes.UINT8, nil, nil, nil, "Mach protocol packet type")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.price_long = ProtoField.new("Price Long", "miax.miaxoptions.ais.mach.v2.6.b.pricelong", ftypes.DOUBLE, nil, nil, nil, "The net limit price for the strategy. When Event Type is 'P': Auction Start Price not disseminated (will always be 0). Please refer to Appendix C for details.")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.price_short = ProtoField.new("Price Short", "miax.miaxoptions.ais.mach.v2.6.b.priceshort", ftypes.DOUBLE, nil, nil, nil, "Current price of the Event. When Event Type is 'P': Auction Start Price not disseminated (will always be 0). Please refer to Appendix C for details.")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.prior_day_reference_price = ProtoField.new("Prior Day Reference Price", "miax.miaxoptions.ais.mach.v2.6.b.priordayreferenceprice", ftypes.DOUBLE, nil, nil, nil, "Reference Price of the option used for Index calculation at the end of the prior trading day")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.priority_quote_width = ProtoField.new("Priority Quote Width", "miax.miaxoptions.ais.mach.v2.6.b.priorityquotewidth", ftypes.DOUBLE, nil, nil, nil, "Maximum allowable width for a quote for this Option during regular trading in order to be considered as Priority Quote. 0 when Priority Quote Width is not applicable.")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.product_id = ProtoField.new("Product Id", "miax.miaxoptions.ais.mach.v2.6.b.productid", ftypes.UINT32, nil, nil, nil, "MIAX Product ID mapped to a given option. It is assigned per trading session and is valid for that session.")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.quantity_1 = ProtoField.new("Quantity 1", "miax.miaxoptions.ais.mach.v2.6.b.quantity1", ftypes.UINT32, nil, nil, nil, "When Event Type is 'O', 'L', 'R', or 'P': MatchQty - Number of contracts ready to be matched (both buyers and sellers already present). Other Event Types: 0 (zero). Please refer to Appendix C for details.")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.quantity_2 = ProtoField.new("Quantity 2", "miax.miaxoptions.ais.mach.v2.6.b.quantity2", ftypes.UINT32, nil, nil, nil, "When Event Type is 'O', 'L' or 'R': Routable Quantity. Number of contracts that may be routed. Other Event Types: 0 (zero). Please refer to Appendix C for details.")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.quantity_3 = ProtoField.new("Quantity 3", "miax.miaxoptions.ais.mach.v2.6.b.quantity3", ftypes.UINT32, nil, nil, nil, "When Event Type is 'O', 'L' or 'R': Imbalance Quantity. Number of contracts on the Imbalance Side that cannot be matched. Other Event Types: 0 (zero). Please refer to Appendix C for details.")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.quantity_4 = ProtoField.new("Quantity 4", "miax.miaxoptions.ais.mach.v2.6.b.quantity4", ftypes.UINT32, nil, nil, nil, "When Event Type is 'O', 'L' or 'R': Must Fill Quantity. Number of contracts, on the provided Side, that must be matched at the provided Price. These contracts are crossing the provided Price and MIAX is seeking liquidity for these contracts. Other Event Types: 0 (zero). Please refer to Appendix C for details.")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.refresh_message = ProtoField.new("Refresh Message", "miax.miaxoptions.ais.mach.v2.6.b.refreshmessage", ftypes.STRING, nil, nil, nil, "A Refresh Request from the firm or a Refresh Response from the exchange")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.refresh_message_type = ProtoField.new("Refresh Message Type", "miax.miaxoptions.ais.mach.v2.6.b.refreshmessagetype", ftypes.STRING, nil, nil, nil, "Identifies the data set the firm is requesting a refresh of.")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "miax.miaxoptions.ais.mach.v2.6.b.requestedsequencenumber", ftypes.UINT64, nil, nil, nil, "Specifies client requested sequence number: next sequence number the client wants to receive upon connection, or 0 to start receiving only new messages without any replay of old messages")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.requested_session = ProtoField.new("Requested Session", "miax.miaxoptions.ais.mach.v2.6.b.requestedsession", ftypes.UINT8, nil, nil, nil, "Specifies the session the client would like to log into, or zero to log into the currently active session")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.reserved_1 = ProtoField.new("Reserved 1", "miax.miaxoptions.ais.mach.v2.6.b.reserved1", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.reserved_10 = ProtoField.new("Reserved 10", "miax.miaxoptions.ais.mach.v2.6.b.reserved10", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.reserved_16 = ProtoField.new("Reserved 16", "miax.miaxoptions.ais.mach.v2.6.b.reserved16", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.reserved_7 = ProtoField.new("Reserved 7", "miax.miaxoptions.ais.mach.v2.6.b.reserved7", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.reserved_8 = ProtoField.new("Reserved 8", "miax.miaxoptions.ais.mach.v2.6.b.reserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.restricted_option = ProtoField.new("Restricted Option", "miax.miaxoptions.ais.mach.v2.6.b.restrictedoption", ftypes.STRING, nil, nil, nil, "Restricted Option value")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.sao_buy_quantity_1 = ProtoField.new("Sao Buy Quantity 1", "miax.miaxoptions.ais.mach.v2.6.b.saobuyquantity1", ftypes.UINT32, nil, nil, nil, "All open SAO Buy liquidity priced equal to or better than the Theoretical Settlement Reference Price, including Market Orders")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.sao_buy_quantity_2 = ProtoField.new("Sao Buy Quantity 2", "miax.miaxoptions.ais.mach.v2.6.b.saobuyquantity2", ftypes.UINT32, nil, nil, nil, "All open SAO Buy liquidity at all prices")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.sao_sell_quantity_1 = ProtoField.new("Sao Sell Quantity 1", "miax.miaxoptions.ais.mach.v2.6.b.saosellquantity1", ftypes.UINT32, nil, nil, nil, "All open SAO Sell liquidity priced equal to or better than the Theoretical Settlement Reference Price, including Market Orders")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.sao_sell_quantity_2 = ProtoField.new("Sao Sell Quantity 2", "miax.miaxoptions.ais.mach.v2.6.b.saosellquantity2", ftypes.UINT32, nil, nil, nil, "All open SAO Sell liquidity at all prices")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.seconds_utc = ProtoField.new("Seconds", "miax.miaxoptions.ais.mach.v2.6.b.seconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Seconds part of the time that applies to all messages that gets disseminated until this message gets sent again.")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.seconds = ProtoField.new("Seconds", "miax.miaxoptions.ais.mach.v2.6.b.seconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Seconds part of the time that applies to all messages that gets disseminated until this message gets sent again.")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.security_symbol = ProtoField.new("Security Symbol", "miax.miaxoptions.ais.mach.v2.6.b.securitysymbol", ftypes.STRING, nil, nil, nil, "Option Security Symbol")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.sequence_number = ProtoField.new("Sequence Number", "miax.miaxoptions.ais.mach.v2.6.b.sequencenumber", ftypes.UINT64, nil, nil, nil, "Original sequence number from the live feed.")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "miax.miaxoptions.ais.mach.v2.6.b.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Server application can choose to use Sequenced data packets to send all messages that must be recoverable by the client in case of a connection loss")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.sequenced_message_type = ProtoField.new("Sequenced Message Type", "miax.miaxoptions.ais.mach.v2.6.b.sequencedmessagetype", ftypes.STRING, nil, nil, nil, "Message type of the application message the sequenced data packet carries")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.sesm_packet_length = ProtoField.new("Sesm Packet Length", "miax.miaxoptions.ais.mach.v2.6.b.sesmpacketlength", ftypes.UINT16, nil, nil, nil, "The length of rest of the packet")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.sesm_packet_type = ProtoField.new("Sesm Packet Type", "miax.miaxoptions.ais.mach.v2.6.b.sesmpackettype", ftypes.STRING, nil, nil, nil, "SesM protocol packet type")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.sesm_session_id = ProtoField.new("Sesm Session Id", "miax.miaxoptions.ais.mach.v2.6.b.sesmsessionid", ftypes.UINT8, nil, nil, nil, "The session ID of the session that is now logged into")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.sesm_version = ProtoField.new("Sesm Version", "miax.miaxoptions.ais.mach.v2.6.b.sesmversion", ftypes.STRING, nil, nil, nil, "1.1 (right padded with spaces)")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.session_id = ProtoField.new("Session Id", "miax.miaxoptions.ais.mach.v2.6.b.sessionid", ftypes.UINT32, nil, nil, nil, "MIAX assigned ID for the current trading session")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.session_number = ProtoField.new("Session Number", "miax.miaxoptions.ais.mach.v2.6.b.sessionnumber", ftypes.UINT8, nil, nil, nil, "The Session this packet was generated from")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.settlement_reference_price = ProtoField.new("Settlement Reference Price", "miax.miaxoptions.ais.mach.v2.6.b.settlementreferenceprice", ftypes.DOUBLE, nil, nil, nil, "Current Settlement Reference Price (SRP) of the Option could be theoretical (TSRP) or final (FSRP)")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.settlement_reference_price_type = ProtoField.new("Settlement Reference Price Type", "miax.miaxoptions.ais.mach.v2.6.b.settlementreferencepricetype", ftypes.STRING, nil, nil, nil, "Type of the Settlement Reference Price")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.settlement_symbol = ProtoField.new("Settlement Symbol", "miax.miaxoptions.ais.mach.v2.6.b.settlementsymbol", ftypes.STRING)
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.side = ProtoField.new("Side", "miax.miaxoptions.ais.mach.v2.6.b.side", ftypes.STRING, nil, nil, nil, "Side. When Event Type is 'P': Agency side of the cPRIME order being auctioned")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.start_sequence_number = ProtoField.new("Start Sequence Number", "miax.miaxoptions.ais.mach.v2.6.b.startsequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the first packet to be retransmitted")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.strategy_id = ProtoField.new("Strategy Id", "miax.miaxoptions.ais.mach.v2.6.b.strategyid", ftypes.UINT32, nil, nil, nil, "MIAX Strategy ID is assigned per trading day and is valid only for that day.")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.strike_price = ProtoField.new("Strike Price", "miax.miaxoptions.ais.mach.v2.6.b.strikeprice", ftypes.DOUBLE, nil, nil, nil, "Explicit strike price of the option. Refer to data types for field processing notes")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.system_status = ProtoField.new("System Status", "miax.miaxoptions.ais.mach.v2.6.b.systemstatus", ftypes.STRING, nil, nil, nil, "Current system status")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.test_text = ProtoField.new("Test Text", "miax.miaxoptions.ais.mach.v2.6.b.testtext", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.theoretical_settlement_price = ProtoField.new("Theoretical Settlement Price", "miax.miaxoptions.ais.mach.v2.6.b.theoreticalsettlementprice", ftypes.DOUBLE)
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.total_buy_quantity = ProtoField.new("Total Buy Quantity", "miax.miaxoptions.ais.mach.v2.6.b.totalbuyquantity", ftypes.UINT32, nil, nil, nil, "Total SAO and non-SAO open Buy liquidity priced equal to or better than the Theoretical Settlement Reference Price, including Market Orders")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.total_sell_quantity = ProtoField.new("Total Sell Quantity", "miax.miaxoptions.ais.mach.v2.6.b.totalsellquantity", ftypes.UINT32, nil, nil, nil, "Total SAO and non-SAO open Sell liquidity priced equal to or better than the Theoretical Settlement Reference Price, including Market Orders")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.trading_status = ProtoField.new("Trading Status", "miax.miaxoptions.ais.mach.v2.6.b.tradingstatus", ftypes.STRING, nil, nil, nil, "Trading Status value")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.underlying_symbol = ProtoField.new("Underlying Symbol", "miax.miaxoptions.ais.mach.v2.6.b.underlyingsymbol", ftypes.STRING, nil, nil, nil, "Stock Symbol for the option.")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "miax.miaxoptions.ais.mach.v2.6.b.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "Each unsequenced data packet carries one unsequenced message from the higher-level protocol")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.unsequenced_message_type = ProtoField.new("Unsequenced Message Type", "miax.miaxoptions.ais.mach.v2.6.b.unsequencedmessagetype", ftypes.STRING, nil, nil, nil, "Request or response type of the refresh message the unsequenced data packet carries")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.update_reason = ProtoField.new("Update Reason", "miax.miaxoptions.ais.mach.v2.6.b.updatereason", ftypes.STRING, nil, nil, nil, "Update Reason value")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.username = ProtoField.new("Username", "miax.miaxoptions.ais.mach.v2.6.b.username", ftypes.STRING, nil, nil, nil, "Username issued by MIAX during initial setup")

-- Miax MiaxOptions Ais Mach 2.6.b Framing
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.mach_message = ProtoField.new("Mach Message", "miax.miaxoptions.ais.mach.v2.6.b.machmessage", ftypes.STRING)
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.mach_packet_header = ProtoField.new("Mach Packet Header", "miax.miaxoptions.ais.mach.v2.6.b.machpacketheader", ftypes.STRING, nil, nil, nil, "Mach packet header (12 bytes)")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.sesm_packet_header = ProtoField.new("Sesm Packet Header", "miax.miaxoptions.ais.mach.v2.6.b.sesmpacketheader", ftypes.STRING)
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.sesm_tcp_packet = ProtoField.new("Sesm Tcp Packet", "miax.miaxoptions.ais.mach.v2.6.b.sesmtcppacket", ftypes.STRING)
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.tcp_packet = ProtoField.new("Tcp Packet", "miax.miaxoptions.ais.mach.v2.6.b.tcppacket", ftypes.STRING, nil, nil, nil, "SesM Packet")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.udp_packet = ProtoField.new("Udp Packet", "miax.miaxoptions.ais.mach.v2.6.b.udppacket", ftypes.STRING)

-- Miax MiaxOptions Ais 2.6.b Session Messages
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.client_heartbeat = ProtoField.new("Client Heartbeat", "miax.miaxoptions.ais.mach.v2.6.b.clientheartbeat", ftypes.BYTES, nil, nil, nil, "The client should send a Client Heartbeat packet anytime more than 1 second passes where no data has been sent to the server")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.end_of_session = ProtoField.new("End Of Session", "miax.miaxoptions.ais.mach.v2.6.b.endofsession", ftypes.BYTES, nil, nil, nil, "Mach end of session")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.goodbye_packet = ProtoField.new("Goodbye Packet", "miax.miaxoptions.ais.mach.v2.6.b.goodbyepacket", ftypes.STRING, nil, nil, nil, "The server may send a GoodBye packet to inform the client a reason for termination of the connection just before it terminates the connection")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.heartbeat = ProtoField.new("Heartbeat", "miax.miaxoptions.ais.mach.v2.6.b.heartbeat", ftypes.BYTES, nil, nil, nil, "Mach heartbeat packet")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.login_request = ProtoField.new("Login Request", "miax.miaxoptions.ais.mach.v2.6.b.loginrequest", ftypes.STRING, nil, nil, nil, "The SesM client uses this packet to allow the server to authenticate the client and to convey to the server the last sequenced packet that the client received")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.login_response = ProtoField.new("Login Response", "miax.miaxoptions.ais.mach.v2.6.b.loginresponse", ftypes.STRING, nil, nil, nil, "The SesM server sends a Login response packet in response to a Login request packet from the client")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.logout_request = ProtoField.new("Logout Request", "miax.miaxoptions.ais.mach.v2.6.b.logoutrequest", ftypes.STRING, nil, nil, nil, "The client may send a Logout request packet to request the connection be terminated")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.retransmission_request = ProtoField.new("Retransmission Request", "miax.miaxoptions.ais.mach.v2.6.b.retransmissionrequest", ftypes.STRING, nil, nil, nil, "The SesM client uses this packet to request the server to retransmit a range of packets")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.server_heartbeat = ProtoField.new("Server Heartbeat", "miax.miaxoptions.ais.mach.v2.6.b.serverheartbeat", ftypes.BYTES, nil, nil, nil, "The server should send a Server Heartbeat packet anytime more than 1 second passes where no data has been sent to the client")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.sesm_end_of_session = ProtoField.new("Sesm End Of Session", "miax.miaxoptions.ais.mach.v2.6.b.sesmendofsession", ftypes.BYTES, nil, nil, nil, "The server will send an End of Session packet to denote that the current session is finished")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.start_of_session = ProtoField.new("Start Of Session", "miax.miaxoptions.ais.mach.v2.6.b.startofsession", ftypes.BYTES, nil, nil, nil, "Mach Start of session")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.synchronization_complete = ProtoField.new("Synchronization Complete", "miax.miaxoptions.ais.mach.v2.6.b.synchronizationcomplete", ftypes.BYTES, nil, nil, nil, "The server sends a Synchronization complete packet when it is done replaying all the old packets and is ready to start sending new packets")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.test_packet = ProtoField.new("Test Packet", "miax.miaxoptions.ais.mach.v2.6.b.testpacket", ftypes.STRING, nil, nil, nil, "A Test packet can be sent by either side of a SesM connection at anytime; Test packets are intended to provide human readable text that may aid in debugging problems")

-- Miax MiaxOptions Ais 2.6.b Application Messages
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.complex_liquidity_seeking_event_notification_message = ProtoField.new("Complex Liquidity Seeking Event Notification Message", "miax.miaxoptions.ais.mach.v2.6.b.complexliquidityseekingeventnotificationmessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate information each time a Liquidity seeking event (defined in Event Type field below) starts at MIAX")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.complex_strategy_definition_update_message = ProtoField.new("Complex Strategy Definition Update Message", "miax.miaxoptions.ais.mach.v2.6.b.complexstrategydefinitionupdatemessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate stock option strategies traded on MIAX for the current session.")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.end_of_refresh_notification_message = ProtoField.new("End Of Refresh Notification Message", "miax.miaxoptions.ais.mach.v2.6.b.endofrefreshnotificationmessage", ftypes.STRING, nil, nil, nil, "Sent by MIAX Options over the AIS Retransmission Interface (SesM Unsequenced Data Packet) when the refresh response is complete.")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.refresh_request_message = ProtoField.new("Refresh Request Message", "miax.miaxoptions.ais.mach.v2.6.b.refreshrequestmessage", ftypes.STRING, nil, nil, nil, "Sent by the firm over the AIS Retransmission Interface (SesM Unsequenced Data Packet) to request a Last Value Refresh of a particular data set identified by Refresh Message Type.")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.refresh_response_message = ProtoField.new("Refresh Response Message", "miax.miaxoptions.ais.mach.v2.6.b.refreshresponsemessage", ftypes.STRING, nil, nil, nil, "Sent by MIAX Options over the AIS Retransmission Interface (SesM Unsequenced Data Packet) carrying one Application Message that satisfies a previous Refresh Request.")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.simple_liquidity_seeking_event_notification_message = ProtoField.new("Simple Liquidity Seeking Event Notification Message", "miax.miaxoptions.ais.mach.v2.6.b.simpleliquidityseekingeventnotificationmessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate information each time a Liquidity seeking event (defined in Event Type field below) starts at MIAX.")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.simple_series_update_message = ProtoField.new("Simple Series Update Message", "miax.miaxoptions.ais.mach.v2.6.b.simpleseriesupdatemessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate all Option series traded on MIAX for the current session.")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.system_state_message = ProtoField.new("System State Message", "miax.miaxoptions.ais.mach.v2.6.b.systemstatemessage", ftypes.STRING, nil, nil, nil, "This message format is used to notify the firms of the state changes of the system. This is a notification that applies to each Underlying group. Firms can use notifications as triggers in their system to ensure electronic synchronization of systems.")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.system_time_message = ProtoField.new("System Time Message", "miax.miaxoptions.ais.mach.v2.6.b.systemtimemessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate the \"seconds\" part of the timestamp that is applicable to all messages that are sent in the current second.")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.theoretical_settlement_price_notification_message = ProtoField.new("Theoretical Settlement Price Notification Message", "miax.miaxoptions.ais.mach.v2.6.b.theoreticalsettlementpricenotificationmessage", ftypes.STRING, nil, nil, nil, "This message format will be used to notify firms of the Theoretical Settlement Price, on the settlement day, until the Final Settlement Price is determined.")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.theoretical_settlement_reference_price_notification_message = ProtoField.new("Theoretical Settlement Reference Price Notification Message", "miax.miaxoptions.ais.mach.v2.6.b.theoreticalsettlementreferencepricenotificationmessage", ftypes.STRING, nil, nil, nil, "This message format will be used to notify firms of the current state and Theoretical Settlement Reference Price (TSRP) or Final Settlement Reference Price (FSRP) of each option involved in settlement, on the settlement day, until the Final Settlement Price is determined.")
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.underlying_trading_status_notification_message = ProtoField.new("Underlying Trading Status Notification Message", "miax.miaxoptions.ais.mach.v2.6.b.underlyingtradingstatusnotificationmessage", ftypes.STRING, nil, nil, nil, "This message format will be used to notify firms of changes to the trading status of all the options of an underlying.")

-- Miax MiaxOptions Ais Mach 2.6.b Generated Fields
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.leg_definition_index = ProtoField.new("Leg Definition Index", "miax.miaxoptions.ais.mach.v2.6.b.legdefinitionindex", ftypes.UINT16)
omi_miax_miaxoptions_ais_mach_v2_6_b.fields.timestamp = ProtoField.new("Timestamp", "miax.miaxoptions.ais.mach.v2.6.b.timestamp", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_miax_miaxoptions_ais_mach_v2_6_b.experts.undecoded = ProtoExpert.new("miax.miaxoptions.ais.mach.v2.6.b.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_miax_miaxoptions_ais_mach_v2_6_b.experts.trailing_bytes = ProtoExpert.new("miax.miaxoptions.ais.mach.v2.6.b.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_miax_miaxoptions_ais_mach_v2_6_b.experts.packet_length_too_small = ProtoExpert.new("miax.miaxoptions.ais.mach.v2.6.b.packetlengthtoosmall", "Packet Length too small to reach the end of its Mach Packet Header", expert.group.MALFORMED, expert.severity.ERROR)
omi_miax_miaxoptions_ais_mach_v2_6_b.experts.sesm_packet_length_too_small = ProtoExpert.new("miax.miaxoptions.ais.mach.v2.6.b.sesmpacketlengthtoosmall", "Sesm Packet Length too small to reach the end of its Sesm Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Miax MiaxOptions Ais Mach 2.6.b Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "DateTime Local", 2 },
  { 3, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
miax_miaxoptions_ais_mach_v2_6_b.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Miax MiaxOptions Ais Mach 2.6.b Element Dissection Options
show.structs = true
show.application_messages = true
show.session_messages = true
show.repeating_groups = true
show.headers = true
show.padding = false
show.indexes = true

-- Register Miax MiaxOptions Ais Mach 2.6.b Show Options
omi_miax_miaxoptions_ais_mach_v2_6_b.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_miax_miaxoptions_ais_mach_v2_6_b.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_miax_miaxoptions_ais_mach_v2_6_b.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_miax_miaxoptions_ais_mach_v2_6_b.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_miax_miaxoptions_ais_mach_v2_6_b.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_miax_miaxoptions_ais_mach_v2_6_b.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_miax_miaxoptions_ais_mach_v2_6_b.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_miax_miaxoptions_ais_mach_v2_6_b.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_miax_miaxoptions_ais_mach_v2_6_b.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_miax_miaxoptions_ais_mach_v2_6_b.prefs.show_application_messages then
    show.application_messages = omi_miax_miaxoptions_ais_mach_v2_6_b.prefs.show_application_messages
  end
  if show.headers ~= omi_miax_miaxoptions_ais_mach_v2_6_b.prefs.show_headers then
    show.headers = omi_miax_miaxoptions_ais_mach_v2_6_b.prefs.show_headers
  end
  if show.padding ~= omi_miax_miaxoptions_ais_mach_v2_6_b.prefs.show_padding then
    show.padding = omi_miax_miaxoptions_ais_mach_v2_6_b.prefs.show_padding
  end
  if show.repeating_groups ~= omi_miax_miaxoptions_ais_mach_v2_6_b.prefs.show_repeating_groups then
    show.repeating_groups = omi_miax_miaxoptions_ais_mach_v2_6_b.prefs.show_repeating_groups
  end
  if show.session_messages ~= omi_miax_miaxoptions_ais_mach_v2_6_b.prefs.show_session_messages then
    show.session_messages = omi_miax_miaxoptions_ais_mach_v2_6_b.prefs.show_session_messages
  end
  if show.structs ~= omi_miax_miaxoptions_ais_mach_v2_6_b.prefs.show_structs then
    show.structs = omi_miax_miaxoptions_ais_mach_v2_6_b.prefs.show_structs
  end
  if show.indexes ~= omi_miax_miaxoptions_ais_mach_v2_6_b.prefs.show_indexes then
    show.indexes = omi_miax_miaxoptions_ais_mach_v2_6_b.prefs.show_indexes
  end
  if miax_miaxoptions_ais_mach_v2_6_b.timestamp_format ~= omi_miax_miaxoptions_ais_mach_v2_6_b.prefs.timestamp_format then
    miax_miaxoptions_ais_mach_v2_6_b.timestamp_format = omi_miax_miaxoptions_ais_mach_v2_6_b.prefs.timestamp_format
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
miax_miaxoptions_ais_mach_v2_6_b.conversation = {}
miax_miaxoptions_ais_mach_v2_6_b.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
miax_miaxoptions_ais_mach_v2_6_b.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end

-- Get/create our protocol's data record for the current packet's flow
miax_miaxoptions_ais_mach_v2_6_b.conversation.data = function(packet)
  local key = miax_miaxoptions_ais_mach_v2_6_b.conversation.key(packet)
  local data = miax_miaxoptions_ais_mach_v2_6_b.conversation.flows[key]
  if data == nil then
    data = { seconds = { last = nil, frames = {} } }
    miax_miaxoptions_ais_mach_v2_6_b.conversation.flows[key] = data
  end
  return data
end

-- Handle to the current packet's conversation data
miax_miaxoptions_ais_mach_v2_6_b.conversation.current = nil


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
-- Miax MiaxOptions Ais Mach 2.6.b Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Active On Miax: Indicates if this symbol is tradable on MIAX in the current session

miax_miaxoptions_ais_mach_v2_6_b.active_on_miax = {}

-- Size: Active On Miax
miax_miaxoptions_ais_mach_v2_6_b.active_on_miax.size = 1

-- Parse: Active On Miax
miax_miaxoptions_ais_mach_v2_6_b.active_on_miax.parse = TvbRange.string

-- Display: Active On Miax
miax_miaxoptions_ais_mach_v2_6_b.active_on_miax.labels = {
  ["A"] = "Active On Miax: Active (A)",
  ["I"] = "Active On Miax: Inactive (I)",
}

miax_miaxoptions_ais_mach_v2_6_b.active_on_miax.display = function(value)
  return miax_miaxoptions_ais_mach_v2_6_b.active_on_miax.labels[value] or "Active On Miax: Unknown("..value..")"
end

-- Dissect: Active On Miax
miax_miaxoptions_ais_mach_v2_6_b.active_on_miax.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.active_on_miax.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.active_on_miax.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.active_on_miax.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.active_on_miax, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ais Version: Eg: AIS2.0

miax_miaxoptions_ais_mach_v2_6_b.ais_version = {}

-- Size: Ais Version
miax_miaxoptions_ais_mach_v2_6_b.ais_version.size = 8

-- Display: Ais Version
miax_miaxoptions_ais_mach_v2_6_b.ais_version.display = function(value)
  return "Ais Version: "..value
end

-- Dissect: Ais Version
miax_miaxoptions_ais_mach_v2_6_b.ais_version.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.ais_version.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_ais_mach_v2_6_b.ais_version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.ais_version, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Application Protocol: Eg: MEI1.0 (right padded with spaces)

miax_miaxoptions_ais_mach_v2_6_b.application_protocol = {}

-- Size: Application Protocol
miax_miaxoptions_ais_mach_v2_6_b.application_protocol.size = 8

-- Display: Application Protocol
miax_miaxoptions_ais_mach_v2_6_b.application_protocol.display = function(value)
  return "Application Protocol: "..value
end

-- Dissect: Application Protocol
miax_miaxoptions_ais_mach_v2_6_b.application_protocol.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.application_protocol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_ais_mach_v2_6_b.application_protocol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.application_protocol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Attributable Id: MIAX assigned Attributable ID (Executing Broker MPID) of an Order. Otherwise, it
-- is space filled.

miax_miaxoptions_ais_mach_v2_6_b.attributable_id = {}

-- Size: Attributable Id
miax_miaxoptions_ais_mach_v2_6_b.attributable_id.size = 4

-- Display: Attributable Id
miax_miaxoptions_ais_mach_v2_6_b.attributable_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Attributable Id: No Value"
  end

  return "Attributable Id: "..value
end

-- Dissect: Attributable Id
miax_miaxoptions_ais_mach_v2_6_b.attributable_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.attributable_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_ais_mach_v2_6_b.attributable_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Attributable Id: No Value"
  end

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.attributable_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Call Or Put: Option Type

miax_miaxoptions_ais_mach_v2_6_b.call_or_put = {}

-- Size: Call Or Put
miax_miaxoptions_ais_mach_v2_6_b.call_or_put.size = 1

-- Parse: Call Or Put
miax_miaxoptions_ais_mach_v2_6_b.call_or_put.parse = TvbRange.string

-- Display: Call Or Put
miax_miaxoptions_ais_mach_v2_6_b.call_or_put.labels = {
  ["C"] = "Call Or Put: Call (C)",
  ["P"] = "Call Or Put: Put (P)",
}

miax_miaxoptions_ais_mach_v2_6_b.call_or_put.display = function(value)
  return miax_miaxoptions_ais_mach_v2_6_b.call_or_put.labels[value] or "Call Or Put: Unknown("..value..")"
end

-- Dissect: Call Or Put
miax_miaxoptions_ais_mach_v2_6_b.call_or_put.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.call_or_put.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.call_or_put.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.call_or_put.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.call_or_put, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Closing Time: Expressed in HH:MM:SS format. Eg: 16:15:00

miax_miaxoptions_ais_mach_v2_6_b.closing_time = {}

-- Size: Closing Time
miax_miaxoptions_ais_mach_v2_6_b.closing_time.size = 8

-- Parse: Closing Time
miax_miaxoptions_ais_mach_v2_6_b.closing_time.parse = TvbRange.string

-- Display: Closing Time
miax_miaxoptions_ais_mach_v2_6_b.closing_time.display = function(value)
  return "Closing Time: "..value
end

-- Dissect: Closing Time
miax_miaxoptions_ais_mach_v2_6_b.closing_time.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.closing_time.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.closing_time.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.closing_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.closing_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Computer Id: ID issued by MIAX during initial setup

miax_miaxoptions_ais_mach_v2_6_b.computer_id = {}

-- Size: Computer Id
miax_miaxoptions_ais_mach_v2_6_b.computer_id.size = 8

-- Display: Computer Id
miax_miaxoptions_ais_mach_v2_6_b.computer_id.display = function(value)
  return "Computer Id: "..value
end

-- Dissect: Computer Id
miax_miaxoptions_ais_mach_v2_6_b.computer_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.computer_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_ais_mach_v2_6_b.computer_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.computer_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- End Sequence Number: Sequence number of the last packet to be retransmitted

miax_miaxoptions_ais_mach_v2_6_b.end_sequence_number = {}

-- Size: End Sequence Number
miax_miaxoptions_ais_mach_v2_6_b.end_sequence_number.size = 8

-- Parse: End Sequence Number
miax_miaxoptions_ais_mach_v2_6_b.end_sequence_number.parse = TvbRange.le_uint64

-- Display: End Sequence Number
miax_miaxoptions_ais_mach_v2_6_b.end_sequence_number.display = function(value)
  return "End Sequence Number: "..value
end

-- Dissect: End Sequence Number
miax_miaxoptions_ais_mach_v2_6_b.end_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.end_sequence_number.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.end_sequence_number.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.end_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.end_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Event Id: When Event Type is 'O': always 0. When Event Type is 'L', 'R', or 'P': Unique Event ID
-- for the current event.

miax_miaxoptions_ais_mach_v2_6_b.event_id = {}

-- Size: Event Id
miax_miaxoptions_ais_mach_v2_6_b.event_id.size = 4

-- Parse: Event Id
miax_miaxoptions_ais_mach_v2_6_b.event_id.parse = TvbRange.le_uint

-- Display: Event Id
miax_miaxoptions_ais_mach_v2_6_b.event_id.display = function(value)
  return "Event Id: "..value
end

-- Dissect: Event Id
miax_miaxoptions_ais_mach_v2_6_b.event_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.event_id.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.event_id.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.event_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.event_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Event Reason: Event Reason value

miax_miaxoptions_ais_mach_v2_6_b.event_reason = {}

-- Size: Event Reason
miax_miaxoptions_ais_mach_v2_6_b.event_reason.size = 1

-- Parse: Event Reason
miax_miaxoptions_ais_mach_v2_6_b.event_reason.parse = TvbRange.string

-- Display: Event Reason
miax_miaxoptions_ais_mach_v2_6_b.event_reason.labels = {
  ["A"] = "Event Reason: Automatic (A)",
  ["M"] = "Event Reason: Manual (M)",
}

miax_miaxoptions_ais_mach_v2_6_b.event_reason.display = function(value)
  return miax_miaxoptions_ais_mach_v2_6_b.event_reason.labels[value] or "Event Reason: Unknown("..value..")"
end

-- Dissect: Event Reason
miax_miaxoptions_ais_mach_v2_6_b.event_reason.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.event_reason.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.event_reason.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.event_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.event_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Event Type: Type of Event

miax_miaxoptions_ais_mach_v2_6_b.event_type = {}

-- Size: Event Type
miax_miaxoptions_ais_mach_v2_6_b.event_type.size = 1

-- Parse: Event Type
miax_miaxoptions_ais_mach_v2_6_b.event_type.parse = TvbRange.string

-- Display: Event Type
miax_miaxoptions_ais_mach_v2_6_b.event_type.labels = {
  ["L"] = "Event Type: Liquidity Refresh Mechanism (L)",
  ["O"] = "Event Type: Opening Reopening Imbalance Mechanism (O)",
  ["R"] = "Event Type: Route Mechanism (R)",
  ["P"] = "Event Type: Miax Prime Paired Order (P)",
  ["S"] = "Event Type: Settlement Opening Imbalance Mechanism (S)",
  ["E"] = "Event Type: Liquidity Exposure Process (E)",
  ["C"] = "Event Type: Complex Order Auction (C)",
}

miax_miaxoptions_ais_mach_v2_6_b.event_type.display = function(value)
  return miax_miaxoptions_ais_mach_v2_6_b.event_type.labels[value] or "Event Type: Unknown("..value..")"
end

-- Dissect: Event Type
miax_miaxoptions_ais_mach_v2_6_b.event_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.event_type.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.event_type.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.event_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.event_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expected Event Time Nano Seconds Part: Nano-seconds portion of the expected time of the event.
-- Specifies number of nano-seconds since the seconds specified in "Expected Event Time Seconds"
-- field.

miax_miaxoptions_ais_mach_v2_6_b.expected_event_time_nano_seconds_part = {}

-- Size: Expected Event Time Nano Seconds Part
miax_miaxoptions_ais_mach_v2_6_b.expected_event_time_nano_seconds_part.size = 4

-- Parse: Expected Event Time Nano Seconds Part
miax_miaxoptions_ais_mach_v2_6_b.expected_event_time_nano_seconds_part.parse = TvbRange.le_uint

-- Display: Expected Event Time Nano Seconds Part
miax_miaxoptions_ais_mach_v2_6_b.expected_event_time_nano_seconds_part.display = function(value)
  return "Expected Event Time Nano Seconds Part: "..value
end

-- Dissect: Expected Event Time Nano Seconds Part
miax_miaxoptions_ais_mach_v2_6_b.expected_event_time_nano_seconds_part.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.expected_event_time_nano_seconds_part.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.expected_event_time_nano_seconds_part.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.expected_event_time_nano_seconds_part.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.expected_event_time_nano_seconds_part, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expected Event Time Seconds Part: Seconds portion of the expected time of the event. Always use
-- in conjunction with the Nano-seconds part field.

miax_miaxoptions_ais_mach_v2_6_b.expected_event_time_seconds_part = {}

-- Size: Expected Event Time Seconds Part
miax_miaxoptions_ais_mach_v2_6_b.expected_event_time_seconds_part.size = 4

-- Parse: Expected Event Time Seconds Part
miax_miaxoptions_ais_mach_v2_6_b.expected_event_time_seconds_part.parse = TvbRange.le_uint

-- Dissect: Expected Event Time Seconds Part
miax_miaxoptions_ais_mach_v2_6_b.expected_event_time_seconds_part.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.expected_event_time_seconds_part.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.expected_event_time_seconds_part.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_miax_miaxoptions_ais_mach_v2_6_b.fields.expected_event_time_seconds_part
  if miax_miaxoptions_ais_mach_v2_6_b.timestamp_format == 3 then field = omi_miax_miaxoptions_ais_mach_v2_6_b.fields.expected_event_time_seconds_part_utc end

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

miax_miaxoptions_ais_mach_v2_6_b.expiration_date = {}

-- Size: Expiration Date
miax_miaxoptions_ais_mach_v2_6_b.expiration_date.size = 8

-- Display: Expiration Date
miax_miaxoptions_ais_mach_v2_6_b.expiration_date.display = function(value)
  if #value < 8 then
    return "Expiration Date: "..value
  end

  return "Expiration Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Expiration Date
miax_miaxoptions_ais_mach_v2_6_b.expiration_date.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.expiration_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_ais_mach_v2_6_b.expiration_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.expiration_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Goodbye Reason: Reason

miax_miaxoptions_ais_mach_v2_6_b.goodbye_reason = {}

-- Size: Goodbye Reason
miax_miaxoptions_ais_mach_v2_6_b.goodbye_reason.size = 1

-- Parse: Goodbye Reason
miax_miaxoptions_ais_mach_v2_6_b.goodbye_reason.parse = TvbRange.string

-- Display: Goodbye Reason
miax_miaxoptions_ais_mach_v2_6_b.goodbye_reason.labels = {
  ["B"] = "Goodbye Reason: Bad Sesm Packet (B)",
  ["L"] = "Goodbye Reason: Timed Out Waiting For Login Packet (L)",
  ["A"] = "Goodbye Reason: Application Terminating Connection (A)",
}

miax_miaxoptions_ais_mach_v2_6_b.goodbye_reason.display = function(value)
  return miax_miaxoptions_ais_mach_v2_6_b.goodbye_reason.labels[value] or "Goodbye Reason: Unknown("..value..")"
end

-- Dissect: Goodbye Reason
miax_miaxoptions_ais_mach_v2_6_b.goodbye_reason.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.goodbye_reason.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.goodbye_reason.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.goodbye_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.goodbye_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Highest Sequence Number: The highest sequence number that the server currently has for the client

miax_miaxoptions_ais_mach_v2_6_b.highest_sequence_number = {}

-- Size: Highest Sequence Number
miax_miaxoptions_ais_mach_v2_6_b.highest_sequence_number.size = 8

-- Parse: Highest Sequence Number
miax_miaxoptions_ais_mach_v2_6_b.highest_sequence_number.parse = TvbRange.le_uint64

-- Display: Highest Sequence Number
miax_miaxoptions_ais_mach_v2_6_b.highest_sequence_number.display = function(value)
  return "Highest Sequence Number: "..value
end

-- Dissect: Highest Sequence Number
miax_miaxoptions_ais_mach_v2_6_b.highest_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.highest_sequence_number.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.highest_sequence_number.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.highest_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.highest_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Imbalance Quantity Signed: When Event Type is 'C': Number of strategies on the Imbalance Side
-- that cannot be matched. Other Even Types: 0 (zero)

miax_miaxoptions_ais_mach_v2_6_b.imbalance_quantity_signed = {}

-- Size: Imbalance Quantity Signed
miax_miaxoptions_ais_mach_v2_6_b.imbalance_quantity_signed.size = 4

-- Parse: Imbalance Quantity Signed
miax_miaxoptions_ais_mach_v2_6_b.imbalance_quantity_signed.parse = TvbRange.le_int

-- Display: Imbalance Quantity Signed
miax_miaxoptions_ais_mach_v2_6_b.imbalance_quantity_signed.display = function(value)
  return "Imbalance Quantity Signed: "..value
end

-- Dissect: Imbalance Quantity Signed
miax_miaxoptions_ais_mach_v2_6_b.imbalance_quantity_signed.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.imbalance_quantity_signed.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.imbalance_quantity_signed.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.imbalance_quantity_signed.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.imbalance_quantity_signed, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Imbalance Quantity Unsigned: Number of contracts on the Imbalance Side that cannot be matched
-- either at a price equal or better than the Theoretical Settlement Reference Price or at expected
-- opening price.

miax_miaxoptions_ais_mach_v2_6_b.imbalance_quantity_unsigned = {}

-- Size: Imbalance Quantity Unsigned
miax_miaxoptions_ais_mach_v2_6_b.imbalance_quantity_unsigned.size = 4

-- Parse: Imbalance Quantity Unsigned
miax_miaxoptions_ais_mach_v2_6_b.imbalance_quantity_unsigned.parse = TvbRange.le_uint

-- Display: Imbalance Quantity Unsigned
miax_miaxoptions_ais_mach_v2_6_b.imbalance_quantity_unsigned.display = function(value)
  return "Imbalance Quantity Unsigned: "..value
end

-- Dissect: Imbalance Quantity Unsigned
miax_miaxoptions_ais_mach_v2_6_b.imbalance_quantity_unsigned.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.imbalance_quantity_unsigned.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.imbalance_quantity_unsigned.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.imbalance_quantity_unsigned.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.imbalance_quantity_unsigned, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Imbalance Side: This is the side of the excess liquidity that is waiting to get matched. Please
-- refer to Appendix C for details.

miax_miaxoptions_ais_mach_v2_6_b.imbalance_side = {}

-- Size: Imbalance Side
miax_miaxoptions_ais_mach_v2_6_b.imbalance_side.size = 1

-- Parse: Imbalance Side
miax_miaxoptions_ais_mach_v2_6_b.imbalance_side.parse = TvbRange.string

-- Display: Imbalance Side
miax_miaxoptions_ais_mach_v2_6_b.imbalance_side.labels = {
  ["B"] = "Imbalance Side: Bid (B)",
  ["A"] = "Imbalance Side: Ask (A)",
}

miax_miaxoptions_ais_mach_v2_6_b.imbalance_side.display = function(value)
  return miax_miaxoptions_ais_mach_v2_6_b.imbalance_side.labels[value] or "Imbalance Side: Unknown("..value..")"
end

-- Dissect: Imbalance Side
miax_miaxoptions_ais_mach_v2_6_b.imbalance_side.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.imbalance_side.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.imbalance_side.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.imbalance_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.imbalance_side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Ratio Qty: The ratio of this individual leg. Number of option contracts or Number of stock
-- shares for this leg is: LegRatioQty * OrderQty

miax_miaxoptions_ais_mach_v2_6_b.leg_ratio_qty = {}

-- Size: Leg Ratio Qty
miax_miaxoptions_ais_mach_v2_6_b.leg_ratio_qty.size = 2

-- Parse: Leg Ratio Qty
miax_miaxoptions_ais_mach_v2_6_b.leg_ratio_qty.parse = TvbRange.le_uint

-- Display: Leg Ratio Qty
miax_miaxoptions_ais_mach_v2_6_b.leg_ratio_qty.display = function(value)
  return "Leg Ratio Qty: "..value
end

-- Dissect: Leg Ratio Qty
miax_miaxoptions_ais_mach_v2_6_b.leg_ratio_qty.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.leg_ratio_qty.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.leg_ratio_qty.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.leg_ratio_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.leg_ratio_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Side: The side of this individual leg

miax_miaxoptions_ais_mach_v2_6_b.leg_side = {}

-- Size: Leg Side
miax_miaxoptions_ais_mach_v2_6_b.leg_side.size = 1

-- Parse: Leg Side
miax_miaxoptions_ais_mach_v2_6_b.leg_side.parse = TvbRange.string

-- Display: Leg Side
miax_miaxoptions_ais_mach_v2_6_b.leg_side.labels = {
  ["B"] = "Leg Side: Bid (B)",
  ["A"] = "Leg Side: Ask (A)",
}

miax_miaxoptions_ais_mach_v2_6_b.leg_side.display = function(value)
  return miax_miaxoptions_ais_mach_v2_6_b.leg_side.labels[value] or "Leg Side: Unknown("..value..")"
end

-- Dissect: Leg Side
miax_miaxoptions_ais_mach_v2_6_b.leg_side.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.leg_side.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.leg_side.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.leg_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.leg_side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Liquidity Acceptance Increment Indicator: This is the Minimum Price Variation for Quote/Order
-- acceptance as per MIAX rules

miax_miaxoptions_ais_mach_v2_6_b.liquidity_acceptance_increment_indicator = {}

-- Size: Liquidity Acceptance Increment Indicator
miax_miaxoptions_ais_mach_v2_6_b.liquidity_acceptance_increment_indicator.size = 1

-- Parse: Liquidity Acceptance Increment Indicator
miax_miaxoptions_ais_mach_v2_6_b.liquidity_acceptance_increment_indicator.parse = TvbRange.string

-- Display: Liquidity Acceptance Increment Indicator
miax_miaxoptions_ais_mach_v2_6_b.liquidity_acceptance_increment_indicator.labels = {
  ["P"] = "Liquidity Acceptance Increment Indicator: Penny (P)",
  ["N"] = "Liquidity Acceptance Increment Indicator: Penny Or Nickel (N)",
  ["D"] = "Liquidity Acceptance Increment Indicator: Nickel Or Dime (D)",
}

miax_miaxoptions_ais_mach_v2_6_b.liquidity_acceptance_increment_indicator.display = function(value)
  return miax_miaxoptions_ais_mach_v2_6_b.liquidity_acceptance_increment_indicator.labels[value] or "Liquidity Acceptance Increment Indicator: Unknown("..value..")"
end

-- Dissect: Liquidity Acceptance Increment Indicator
miax_miaxoptions_ais_mach_v2_6_b.liquidity_acceptance_increment_indicator.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.liquidity_acceptance_increment_indicator.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.liquidity_acceptance_increment_indicator.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.liquidity_acceptance_increment_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.liquidity_acceptance_increment_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Login Status

miax_miaxoptions_ais_mach_v2_6_b.login_status = {}

-- Size: Login Status
miax_miaxoptions_ais_mach_v2_6_b.login_status.size = 1

-- Parse: Login Status
miax_miaxoptions_ais_mach_v2_6_b.login_status.parse = TvbRange.string

-- Display: Login Status
miax_miaxoptions_ais_mach_v2_6_b.login_status.display = function(value)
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
miax_miaxoptions_ais_mach_v2_6_b.login_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.login_status.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.login_status.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.login_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.login_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Logout Reason: Reason

miax_miaxoptions_ais_mach_v2_6_b.logout_reason = {}

-- Size: Logout Reason
miax_miaxoptions_ais_mach_v2_6_b.logout_reason.size = 1

-- Parse: Logout Reason
miax_miaxoptions_ais_mach_v2_6_b.logout_reason.parse = TvbRange.string

-- Display: Logout Reason
miax_miaxoptions_ais_mach_v2_6_b.logout_reason.display = function(value)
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
miax_miaxoptions_ais_mach_v2_6_b.logout_reason.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.logout_reason.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.logout_reason.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.logout_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.logout_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Logout Text: Free form human readable text to provide more details beyond the reasons mentioned
-- above

miax_miaxoptions_ais_mach_v2_6_b.logout_text = {}

-- Display: Logout Text
miax_miaxoptions_ais_mach_v2_6_b.logout_text.display = function(value)
  return "Logout Text: "..value
end

-- Dissect runtime sized field: Logout Text
miax_miaxoptions_ais_mach_v2_6_b.logout_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = miax_miaxoptions_ais_mach_v2_6_b.logout_text.display(value, packet, parent, size)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.logout_text, range, value, display)

  return offset + size, value
end

-----------------------------------------------------------------------
-- Long Term Option: Long Term Option value

miax_miaxoptions_ais_mach_v2_6_b.long_term_option = {}

-- Size: Long Term Option
miax_miaxoptions_ais_mach_v2_6_b.long_term_option.size = 1

-- Parse: Long Term Option
miax_miaxoptions_ais_mach_v2_6_b.long_term_option.parse = TvbRange.string

-- Display: Long Term Option
miax_miaxoptions_ais_mach_v2_6_b.long_term_option.labels = {
  ["Y"] = "Long Term Option: Yes (Y)",
  ["N"] = "Long Term Option: No (N)",
}

miax_miaxoptions_ais_mach_v2_6_b.long_term_option.display = function(value)
  return miax_miaxoptions_ais_mach_v2_6_b.long_term_option.labels[value] or "Long Term Option: Unknown("..value..")"
end

-- Dissect: Long Term Option
miax_miaxoptions_ais_mach_v2_6_b.long_term_option.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.long_term_option.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.long_term_option.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.long_term_option.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.long_term_option, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Matched Quantity: Number of strategies ready to be matched (both buyers and sellers already
-- present).

miax_miaxoptions_ais_mach_v2_6_b.matched_quantity = {}

-- Size: Matched Quantity
miax_miaxoptions_ais_mach_v2_6_b.matched_quantity.size = 4

-- Parse: Matched Quantity
miax_miaxoptions_ais_mach_v2_6_b.matched_quantity.parse = TvbRange.le_uint

-- Display: Matched Quantity
miax_miaxoptions_ais_mach_v2_6_b.matched_quantity.display = function(value)
  return "Matched Quantity: "..value
end

-- Dissect: Matched Quantity
miax_miaxoptions_ais_mach_v2_6_b.matched_quantity.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.matched_quantity.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.matched_quantity.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.matched_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.matched_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mbb: MIAX Best Quote Bid

miax_miaxoptions_ais_mach_v2_6_b.mbb = {}

-- Size: Mbb
miax_miaxoptions_ais_mach_v2_6_b.mbb.size = 4

-- Parse: Mbb
miax_miaxoptions_ais_mach_v2_6_b.mbb.parse = TvbRange.le_uint

-- Display: Mbb
miax_miaxoptions_ais_mach_v2_6_b.mbb.display = function(value)
  return "Mbb: "..value
end

-- Translate: Mbb
miax_miaxoptions_ais_mach_v2_6_b.mbb.translate = function(raw)
  return raw/10000
end

-- Dissect: Mbb
miax_miaxoptions_ais_mach_v2_6_b.mbb.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.mbb.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_ais_mach_v2_6_b.mbb.parse(range)
  local value = miax_miaxoptions_ais_mach_v2_6_b.mbb.translate(raw)
  local display = miax_miaxoptions_ais_mach_v2_6_b.mbb.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.mbb, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mbo: MIAX Best Quote Offer

miax_miaxoptions_ais_mach_v2_6_b.mbo = {}

-- Size: Mbo
miax_miaxoptions_ais_mach_v2_6_b.mbo.size = 4

-- Parse: Mbo
miax_miaxoptions_ais_mach_v2_6_b.mbo.parse = TvbRange.le_uint

-- Display: Mbo
miax_miaxoptions_ais_mach_v2_6_b.mbo.display = function(value)
  return "Mbo: "..value
end

-- Translate: Mbo
miax_miaxoptions_ais_mach_v2_6_b.mbo.translate = function(raw)
  return raw/10000
end

-- Dissect: Mbo
miax_miaxoptions_ais_mach_v2_6_b.mbo.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.mbo.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_ais_mach_v2_6_b.mbo.parse(range)
  local value = miax_miaxoptions_ais_mach_v2_6_b.mbo.translate(raw)
  local display = miax_miaxoptions_ais_mach_v2_6_b.mbo.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.mbo, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Type: Code identifying this message type

miax_miaxoptions_ais_mach_v2_6_b.message_type = {}

-- Size: Message Type
miax_miaxoptions_ais_mach_v2_6_b.message_type.size = 1

-- Parse: Message Type
miax_miaxoptions_ais_mach_v2_6_b.message_type.parse = TvbRange.string

-- Display: Message Type
miax_miaxoptions_ais_mach_v2_6_b.message_type.labels = {
  ["1"] = "Message Type: System Time Message (1)",
  ["P"] = "Message Type: Simple Series Update Message (P)",
  ["C"] = "Message Type: Complex Strategy Definition Update Message (C)",
  ["S"] = "Message Type: System State Message (S)",
  ["L"] = "Message Type: Simple Liquidity Seeking Event Notification Message (L)",
  ["l"] = "Message Type: Complex Liquidity Seeking Event Notification Message (l)",
  ["H"] = "Message Type: Underlying Trading Status Notification Message (H)",
  ["M"] = "Message Type: Theoretical Settlement Reference Price Notification Message (M)",
  ["N"] = "Message Type: Theoretical Settlement Price Notification Message (N)",
}

miax_miaxoptions_ais_mach_v2_6_b.message_type.display = function(value)
  return miax_miaxoptions_ais_mach_v2_6_b.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
miax_miaxoptions_ais_mach_v2_6_b.message_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.message_type.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.message_type.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Miax Bbo Posting Increment Indicator: This is the Minimum Price Variation as agreed to by the
-- Options industry (penny pilot program) and as published by MIAX

miax_miaxoptions_ais_mach_v2_6_b.miax_bbo_posting_increment_indicator = {}

-- Size: Miax Bbo Posting Increment Indicator
miax_miaxoptions_ais_mach_v2_6_b.miax_bbo_posting_increment_indicator.size = 1

-- Parse: Miax Bbo Posting Increment Indicator
miax_miaxoptions_ais_mach_v2_6_b.miax_bbo_posting_increment_indicator.parse = TvbRange.string

-- Display: Miax Bbo Posting Increment Indicator
miax_miaxoptions_ais_mach_v2_6_b.miax_bbo_posting_increment_indicator.labels = {
  ["P"] = "Miax Bbo Posting Increment Indicator: Penny (P)",
  ["N"] = "Miax Bbo Posting Increment Indicator: Penny Or Nickel (N)",
  ["D"] = "Miax Bbo Posting Increment Indicator: Nickel Or Dime (D)",
}

miax_miaxoptions_ais_mach_v2_6_b.miax_bbo_posting_increment_indicator.display = function(value)
  return miax_miaxoptions_ais_mach_v2_6_b.miax_bbo_posting_increment_indicator.labels[value] or "Miax Bbo Posting Increment Indicator: Unknown("..value..")"
end

-- Dissect: Miax Bbo Posting Increment Indicator
miax_miaxoptions_ais_mach_v2_6_b.miax_bbo_posting_increment_indicator.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.miax_bbo_posting_increment_indicator.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.miax_bbo_posting_increment_indicator.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.miax_bbo_posting_increment_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.miax_bbo_posting_increment_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Must Fill Quantity: Number of unmatched contracts, on the provided Side, that must be matched at
-- the price better than the Theoretical Settlement Reference Price.

miax_miaxoptions_ais_mach_v2_6_b.must_fill_quantity = {}

-- Size: Must Fill Quantity
miax_miaxoptions_ais_mach_v2_6_b.must_fill_quantity.size = 4

-- Parse: Must Fill Quantity
miax_miaxoptions_ais_mach_v2_6_b.must_fill_quantity.parse = TvbRange.le_uint

-- Display: Must Fill Quantity
miax_miaxoptions_ais_mach_v2_6_b.must_fill_quantity.display = function(value)
  return "Must Fill Quantity: "..value
end

-- Dissect: Must Fill Quantity
miax_miaxoptions_ais_mach_v2_6_b.must_fill_quantity.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.must_fill_quantity.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.must_fill_quantity.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.must_fill_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.must_fill_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Nanoseconds: Time at which this product is added/updated on MIAX system today.

miax_miaxoptions_ais_mach_v2_6_b.nanoseconds = {}

-- Size: Nanoseconds
miax_miaxoptions_ais_mach_v2_6_b.nanoseconds.size = 4

-- Parse: Nanoseconds
miax_miaxoptions_ais_mach_v2_6_b.nanoseconds.parse = TvbRange.le_uint

-- Display: Nanoseconds
miax_miaxoptions_ais_mach_v2_6_b.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
miax_miaxoptions_ais_mach_v2_6_b.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.nanoseconds.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.nanoseconds.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Non Sao Buy Quantity: All open non-SAO Buy liquidity priced equal to or better than the
-- Theoretical Settlement Reference Price, including Market Orders

miax_miaxoptions_ais_mach_v2_6_b.non_sao_buy_quantity = {}

-- Size: Non Sao Buy Quantity
miax_miaxoptions_ais_mach_v2_6_b.non_sao_buy_quantity.size = 4

-- Parse: Non Sao Buy Quantity
miax_miaxoptions_ais_mach_v2_6_b.non_sao_buy_quantity.parse = TvbRange.le_uint

-- Display: Non Sao Buy Quantity
miax_miaxoptions_ais_mach_v2_6_b.non_sao_buy_quantity.display = function(value)
  return "Non Sao Buy Quantity: "..value
end

-- Dissect: Non Sao Buy Quantity
miax_miaxoptions_ais_mach_v2_6_b.non_sao_buy_quantity.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.non_sao_buy_quantity.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.non_sao_buy_quantity.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.non_sao_buy_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.non_sao_buy_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Non Sao Sell Quantity: All open non-SAO Sell liquidity priced equal to or better than the
-- Theoretical Settlement Reference Price, including Market Orders

miax_miaxoptions_ais_mach_v2_6_b.non_sao_sell_quantity = {}

-- Size: Non Sao Sell Quantity
miax_miaxoptions_ais_mach_v2_6_b.non_sao_sell_quantity.size = 4

-- Parse: Non Sao Sell Quantity
miax_miaxoptions_ais_mach_v2_6_b.non_sao_sell_quantity.parse = TvbRange.le_uint

-- Display: Non Sao Sell Quantity
miax_miaxoptions_ais_mach_v2_6_b.non_sao_sell_quantity.display = function(value)
  return "Non Sao Sell Quantity: "..value
end

-- Dissect: Non Sao Sell Quantity
miax_miaxoptions_ais_mach_v2_6_b.non_sao_sell_quantity.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.non_sao_sell_quantity.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.non_sao_sell_quantity.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.non_sao_sell_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.non_sao_sell_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Legs: Number of Legs. Variable from 2 to 8

miax_miaxoptions_ais_mach_v2_6_b.number_of_legs = {}

-- Size: Number Of Legs
miax_miaxoptions_ais_mach_v2_6_b.number_of_legs.size = 1

-- Parse: Number Of Legs
miax_miaxoptions_ais_mach_v2_6_b.number_of_legs.parse = TvbRange.uint

-- Display: Number Of Legs
miax_miaxoptions_ais_mach_v2_6_b.number_of_legs.display = function(value)
  return "Number Of Legs: "..value
end

-- Dissect: Number Of Legs
miax_miaxoptions_ais_mach_v2_6_b.number_of_legs.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.number_of_legs.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.number_of_legs.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.number_of_legs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.number_of_legs, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Opening Condition: Current Opening Condition

miax_miaxoptions_ais_mach_v2_6_b.opening_condition = {}

-- Size: Opening Condition
miax_miaxoptions_ais_mach_v2_6_b.opening_condition.size = 1

-- Parse: Opening Condition
miax_miaxoptions_ais_mach_v2_6_b.opening_condition.parse = TvbRange.string

-- Display: Opening Condition
miax_miaxoptions_ais_mach_v2_6_b.opening_condition.labels = {
  ["Q"] = "Opening Condition: Need Quote (Q)",
  ["C"] = "Opening Condition: Crossed Quote (C)",
  ["A"] = "Opening Condition: Crossed Away Quote (A)",
  ["B"] = "Opening Condition: Need Buyers (B)",
  ["S"] = "Opening Condition: Need Sellers (S)",
  ["O"] = "Opening Condition: Would Open (O)",
  ["N"] = "Opening Condition: Open With No Final Srp (N)",
  ["R"] = "Opening Condition: Open With Final Srp (R)",
}

miax_miaxoptions_ais_mach_v2_6_b.opening_condition.display = function(value)
  return miax_miaxoptions_ais_mach_v2_6_b.opening_condition.labels[value] or "Opening Condition: Unknown("..value..")"
end

-- Dissect: Opening Condition
miax_miaxoptions_ais_mach_v2_6_b.opening_condition.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.opening_condition.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.opening_condition.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.opening_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.opening_condition, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Opening Time: Expressed in HH:MM:SS format. Eg: 09:30:00

miax_miaxoptions_ais_mach_v2_6_b.opening_time = {}

-- Size: Opening Time
miax_miaxoptions_ais_mach_v2_6_b.opening_time.size = 8

-- Parse: Opening Time
miax_miaxoptions_ais_mach_v2_6_b.opening_time.parse = TvbRange.string

-- Display: Opening Time
miax_miaxoptions_ais_mach_v2_6_b.opening_time.display = function(value)
  return "Opening Time: "..value
end

-- Dissect: Opening Time
miax_miaxoptions_ais_mach_v2_6_b.opening_time.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.opening_time.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.opening_time.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.opening_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.opening_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Opening Underlying Market Code: Options opening will be triggered on receipt of Opening
-- quote/trade from this Underlying market

miax_miaxoptions_ais_mach_v2_6_b.opening_underlying_market_code = {}

-- Size: Opening Underlying Market Code
miax_miaxoptions_ais_mach_v2_6_b.opening_underlying_market_code.size = 1

-- Parse: Opening Underlying Market Code
miax_miaxoptions_ais_mach_v2_6_b.opening_underlying_market_code.parse = TvbRange.string

-- Display: Opening Underlying Market Code
miax_miaxoptions_ais_mach_v2_6_b.opening_underlying_market_code.labels = {
  ["A"] = "Opening Underlying Market Code: Nyse Amex (A)",
  ["B"] = "Opening Underlying Market Code: Nasdaq Omx Bx (B)",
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
  ["Q"] = "Opening Underlying Market Code: Nasdaq Omx Utp (Q)",
  ["T"] = "Opening Underlying Market Code: Nasdaq Omx Cta (T)",
  ["U"] = "Opening Underlying Market Code: Memx (U)",
  ["V"] = "Opening Underlying Market Code: Iex (V)",
  ["W"] = "Opening Underlying Market Code: Cboe Stock Exchange (W)",
  ["X"] = "Opening Underlying Market Code: Nasdaq Omx Phlx (X)",
  ["Y"] = "Opening Underlying Market Code: Bats Y Exchange Inc (Y)",
  ["Z"] = "Opening Underlying Market Code: Bats Exchange Inc (Z)",
}

miax_miaxoptions_ais_mach_v2_6_b.opening_underlying_market_code.display = function(value)
  return miax_miaxoptions_ais_mach_v2_6_b.opening_underlying_market_code.labels[value] or "Opening Underlying Market Code: Unknown("..value..")"
end

-- Dissect: Opening Underlying Market Code
miax_miaxoptions_ais_mach_v2_6_b.opening_underlying_market_code.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.opening_underlying_market_code.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.opening_underlying_market_code.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.opening_underlying_market_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.opening_underlying_market_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Option State

miax_miaxoptions_ais_mach_v2_6_b.option_state = {}

-- Size: Option State
miax_miaxoptions_ais_mach_v2_6_b.option_state.size = 1

-- Parse: Option State
miax_miaxoptions_ais_mach_v2_6_b.option_state.parse = TvbRange.string

-- Display: Option State
miax_miaxoptions_ais_mach_v2_6_b.option_state.labels = {
  ["P"] = "Option State: Pre Open (P)",
  ["N"] = "Option State: Open But No Fsrp (N)",
  ["O"] = "Option State: Open With Fsrp (O)",
}

miax_miaxoptions_ais_mach_v2_6_b.option_state.display = function(value)
  return miax_miaxoptions_ais_mach_v2_6_b.option_state.labels[value] or "Option State: Unknown("..value..")"
end

-- Dissect: Option State
miax_miaxoptions_ais_mach_v2_6_b.option_state.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.option_state.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.option_state.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.option_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.option_state, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Origin: Origin of either the single liquidity which initiated the event or origins of multiple
-- liquidities which initiated the event if they are all of identical origin.

miax_miaxoptions_ais_mach_v2_6_b.origin = {}

-- Size: Origin
miax_miaxoptions_ais_mach_v2_6_b.origin.size = 1

-- Parse: Origin
miax_miaxoptions_ais_mach_v2_6_b.origin.parse = TvbRange.string

-- Display: Origin
miax_miaxoptions_ais_mach_v2_6_b.origin.display = function(value)
  if value == "1" then
    return "Origin: Market Maker (1)"
  end
  if value == "2" then
    return "Origin: Away Market Maker (2)"
  end
  if value == "3" then
    return "Origin: Broker Dealer (3)"
  end
  if value == "4" then
    return "Origin: Firm (4)"
  end
  if value == "5" then
    return "Origin: Priority Customer (5)"
  end
  if value == "6" then
    return "Origin: Non Priority Customer (6)"
  end
  if value == " " then
    return "Origin: Multiple Initiators Of Varying Origin (<whitespace>)"
  end

  return "Origin: Unknown("..value..")"
end

-- Dissect: Origin
miax_miaxoptions_ais_mach_v2_6_b.origin.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.origin.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.origin.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.origin.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.origin, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Packet Length: Length of the packet, including the header and application data

miax_miaxoptions_ais_mach_v2_6_b.packet_length = {}

-- Size: Packet Length
miax_miaxoptions_ais_mach_v2_6_b.packet_length.size = 2

-- Parse: Packet Length
miax_miaxoptions_ais_mach_v2_6_b.packet_length.parse = TvbRange.le_uint

-- Display: Packet Length
miax_miaxoptions_ais_mach_v2_6_b.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
miax_miaxoptions_ais_mach_v2_6_b.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.packet_length.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.packet_length.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.packet_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Packet Type: Mach protocol packet type

miax_miaxoptions_ais_mach_v2_6_b.packet_type = {}

-- Size: Packet Type
miax_miaxoptions_ais_mach_v2_6_b.packet_type.size = 1

-- Parse: Packet Type
miax_miaxoptions_ais_mach_v2_6_b.packet_type.parse = TvbRange.uint

-- Display: Packet Type
miax_miaxoptions_ais_mach_v2_6_b.packet_type.labels = {
  [0] = "Packet Type: Heartbeat (0)",
  [1] = "Packet Type: Start Of Session (1)",
  [2] = "Packet Type: End Of Session (2)",
  [3] = "Packet Type: Application Message (3)",
}

miax_miaxoptions_ais_mach_v2_6_b.packet_type.display = function(value)
  return miax_miaxoptions_ais_mach_v2_6_b.packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Packet Type
miax_miaxoptions_ais_mach_v2_6_b.packet_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.packet_type.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.packet_type.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.packet_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Long: The net limit price for the strategy. When Event Type is 'P': Auction Start Price not
-- disseminated (will always be 0). Please refer to Appendix C for details.

miax_miaxoptions_ais_mach_v2_6_b.price_long = {}

-- Size: Price Long
miax_miaxoptions_ais_mach_v2_6_b.price_long.size = 8

-- Parse: Price Long
miax_miaxoptions_ais_mach_v2_6_b.price_long.parse = TvbRange.le_int64

-- Display: Price Long
miax_miaxoptions_ais_mach_v2_6_b.price_long.display = function(value)
  return "Price Long: "..value
end

-- Translate: Price Long
miax_miaxoptions_ais_mach_v2_6_b.price_long.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Price Long
miax_miaxoptions_ais_mach_v2_6_b.price_long.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.price_long.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_ais_mach_v2_6_b.price_long.parse(range)
  local value = miax_miaxoptions_ais_mach_v2_6_b.price_long.translate(raw)
  local display = miax_miaxoptions_ais_mach_v2_6_b.price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.price_long, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Short: Current price of the Event. When Event Type is 'P': Auction Start Price not
-- disseminated (will always be 0). Please refer to Appendix C for details.

miax_miaxoptions_ais_mach_v2_6_b.price_short = {}

-- Size: Price Short
miax_miaxoptions_ais_mach_v2_6_b.price_short.size = 4

-- Parse: Price Short
miax_miaxoptions_ais_mach_v2_6_b.price_short.parse = TvbRange.le_uint

-- Display: Price Short
miax_miaxoptions_ais_mach_v2_6_b.price_short.display = function(value)
  return "Price Short: "..value
end

-- Translate: Price Short
miax_miaxoptions_ais_mach_v2_6_b.price_short.translate = function(raw)
  return raw/10000
end

-- Dissect: Price Short
miax_miaxoptions_ais_mach_v2_6_b.price_short.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.price_short.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_ais_mach_v2_6_b.price_short.parse(range)
  local value = miax_miaxoptions_ais_mach_v2_6_b.price_short.translate(raw)
  local display = miax_miaxoptions_ais_mach_v2_6_b.price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.price_short, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Prior Day Reference Price: Reference Price of the option used for Index calculation at the end of
-- the prior trading day

miax_miaxoptions_ais_mach_v2_6_b.prior_day_reference_price = {}

-- Size: Prior Day Reference Price
miax_miaxoptions_ais_mach_v2_6_b.prior_day_reference_price.size = 4

-- Parse: Prior Day Reference Price
miax_miaxoptions_ais_mach_v2_6_b.prior_day_reference_price.parse = TvbRange.le_uint

-- Display: Prior Day Reference Price
miax_miaxoptions_ais_mach_v2_6_b.prior_day_reference_price.display = function(value)
  return "Prior Day Reference Price: "..value
end

-- Translate: Prior Day Reference Price
miax_miaxoptions_ais_mach_v2_6_b.prior_day_reference_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Prior Day Reference Price
miax_miaxoptions_ais_mach_v2_6_b.prior_day_reference_price.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.prior_day_reference_price.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_ais_mach_v2_6_b.prior_day_reference_price.parse(range)
  local value = miax_miaxoptions_ais_mach_v2_6_b.prior_day_reference_price.translate(raw)
  local display = miax_miaxoptions_ais_mach_v2_6_b.prior_day_reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.prior_day_reference_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Priority Quote Width: Maximum allowable width for a quote for this Option during regular trading
-- in order to be considered as Priority Quote. 0 when Priority Quote Width is not applicable.

miax_miaxoptions_ais_mach_v2_6_b.priority_quote_width = {}

-- Size: Priority Quote Width
miax_miaxoptions_ais_mach_v2_6_b.priority_quote_width.size = 4

-- Parse: Priority Quote Width
miax_miaxoptions_ais_mach_v2_6_b.priority_quote_width.parse = TvbRange.le_uint

-- Display: Priority Quote Width
miax_miaxoptions_ais_mach_v2_6_b.priority_quote_width.display = function(value)
  return "Priority Quote Width: "..value
end

-- Translate: Priority Quote Width
miax_miaxoptions_ais_mach_v2_6_b.priority_quote_width.translate = function(raw)
  return raw/10000
end

-- Dissect: Priority Quote Width
miax_miaxoptions_ais_mach_v2_6_b.priority_quote_width.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.priority_quote_width.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_ais_mach_v2_6_b.priority_quote_width.parse(range)
  local value = miax_miaxoptions_ais_mach_v2_6_b.priority_quote_width.translate(raw)
  local display = miax_miaxoptions_ais_mach_v2_6_b.priority_quote_width.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.priority_quote_width, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Product Id: MIAX Product ID mapped to a given option. It is assigned per trading session and is
-- valid for that session.

miax_miaxoptions_ais_mach_v2_6_b.product_id = {}

-- Size: Product Id
miax_miaxoptions_ais_mach_v2_6_b.product_id.size = 4

-- Parse: Product Id
miax_miaxoptions_ais_mach_v2_6_b.product_id.parse = TvbRange.le_uint

-- Display: Product Id
miax_miaxoptions_ais_mach_v2_6_b.product_id.display = function(value)
  return "Product Id: "..value
end

-- Dissect: Product Id
miax_miaxoptions_ais_mach_v2_6_b.product_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.product_id.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.product_id.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.product_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.product_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity 1: When Event Type is 'O', 'L', 'R', or 'P': MatchQty - Number of contracts ready to be
-- matched (both buyers and sellers already present). Other Event Types: 0 (zero). Please refer to
-- Appendix C for details.

miax_miaxoptions_ais_mach_v2_6_b.quantity_1 = {}

-- Size: Quantity 1
miax_miaxoptions_ais_mach_v2_6_b.quantity_1.size = 4

-- Parse: Quantity 1
miax_miaxoptions_ais_mach_v2_6_b.quantity_1.parse = TvbRange.le_uint

-- Display: Quantity 1
miax_miaxoptions_ais_mach_v2_6_b.quantity_1.display = function(value)
  return "Quantity 1: "..value
end

-- Dissect: Quantity 1
miax_miaxoptions_ais_mach_v2_6_b.quantity_1.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.quantity_1.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.quantity_1.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.quantity_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.quantity_1, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity 2: When Event Type is 'O', 'L' or 'R': Routable Quantity. Number of contracts that may
-- be routed. Other Event Types: 0 (zero). Please refer to Appendix C for details.

miax_miaxoptions_ais_mach_v2_6_b.quantity_2 = {}

-- Size: Quantity 2
miax_miaxoptions_ais_mach_v2_6_b.quantity_2.size = 4

-- Parse: Quantity 2
miax_miaxoptions_ais_mach_v2_6_b.quantity_2.parse = TvbRange.le_uint

-- Display: Quantity 2
miax_miaxoptions_ais_mach_v2_6_b.quantity_2.display = function(value)
  return "Quantity 2: "..value
end

-- Dissect: Quantity 2
miax_miaxoptions_ais_mach_v2_6_b.quantity_2.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.quantity_2.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.quantity_2.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.quantity_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.quantity_2, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity 3: When Event Type is 'O', 'L' or 'R': Imbalance Quantity. Number of contracts on the
-- Imbalance Side that cannot be matched. Other Event Types: 0 (zero). Please refer to Appendix C
-- for details.

miax_miaxoptions_ais_mach_v2_6_b.quantity_3 = {}

-- Size: Quantity 3
miax_miaxoptions_ais_mach_v2_6_b.quantity_3.size = 4

-- Parse: Quantity 3
miax_miaxoptions_ais_mach_v2_6_b.quantity_3.parse = TvbRange.le_uint

-- Display: Quantity 3
miax_miaxoptions_ais_mach_v2_6_b.quantity_3.display = function(value)
  return "Quantity 3: "..value
end

-- Dissect: Quantity 3
miax_miaxoptions_ais_mach_v2_6_b.quantity_3.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.quantity_3.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.quantity_3.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.quantity_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.quantity_3, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity 4: When Event Type is 'O', 'L' or 'R': Must Fill Quantity. Number of contracts, on the
-- provided Side, that must be matched at the provided Price. These contracts are crossing the
-- provided Price and MIAX is seeking liquidity for these contracts. Other Event Types: 0 (zero).
-- Please refer to Appendix C for details.

miax_miaxoptions_ais_mach_v2_6_b.quantity_4 = {}

-- Size: Quantity 4
miax_miaxoptions_ais_mach_v2_6_b.quantity_4.size = 4

-- Parse: Quantity 4
miax_miaxoptions_ais_mach_v2_6_b.quantity_4.parse = TvbRange.le_uint

-- Display: Quantity 4
miax_miaxoptions_ais_mach_v2_6_b.quantity_4.display = function(value)
  return "Quantity 4: "..value
end

-- Dissect: Quantity 4
miax_miaxoptions_ais_mach_v2_6_b.quantity_4.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.quantity_4.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.quantity_4.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.quantity_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.quantity_4, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Refresh Message Type: Identifies the data set the firm is requesting a refresh of.

miax_miaxoptions_ais_mach_v2_6_b.refresh_message_type = {}

-- Size: Refresh Message Type
miax_miaxoptions_ais_mach_v2_6_b.refresh_message_type.size = 1

-- Parse: Refresh Message Type
miax_miaxoptions_ais_mach_v2_6_b.refresh_message_type.parse = TvbRange.string

-- Display: Refresh Message Type
miax_miaxoptions_ais_mach_v2_6_b.refresh_message_type.labels = {
  ["P"] = "Refresh Message Type: Simple Series Update Refresh (P)",
  ["C"] = "Refresh Message Type: Complex Strategy Definition Refresh (C)",
  ["U"] = "Refresh Message Type: Underlying Trading Status Refresh (U)",
  ["S"] = "Refresh Message Type: System State Refresh (S)",
}

miax_miaxoptions_ais_mach_v2_6_b.refresh_message_type.display = function(value)
  return miax_miaxoptions_ais_mach_v2_6_b.refresh_message_type.labels[value] or "Refresh Message Type: Unknown("..value..")"
end

-- Dissect: Refresh Message Type
miax_miaxoptions_ais_mach_v2_6_b.refresh_message_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.refresh_message_type.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.refresh_message_type.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.refresh_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.refresh_message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Requested Sequence Number: Specifies client requested sequence number: next sequence number the
-- client wants to receive upon connection, or 0 to start receiving only new messages without any
-- replay of old messages

miax_miaxoptions_ais_mach_v2_6_b.requested_sequence_number = {}

-- Size: Requested Sequence Number
miax_miaxoptions_ais_mach_v2_6_b.requested_sequence_number.size = 8

-- Parse: Requested Sequence Number
miax_miaxoptions_ais_mach_v2_6_b.requested_sequence_number.parse = TvbRange.le_uint64

-- Display: Requested Sequence Number
miax_miaxoptions_ais_mach_v2_6_b.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
miax_miaxoptions_ais_mach_v2_6_b.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.requested_sequence_number.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Requested Session: Specifies the session the client would like to log into, or zero to log into
-- the currently active session

miax_miaxoptions_ais_mach_v2_6_b.requested_session = {}

-- Size: Requested Session
miax_miaxoptions_ais_mach_v2_6_b.requested_session.size = 1

-- Parse: Requested Session
miax_miaxoptions_ais_mach_v2_6_b.requested_session.parse = TvbRange.uint

-- Display: Requested Session
miax_miaxoptions_ais_mach_v2_6_b.requested_session.display = function(value)
  return "Requested Session: "..value
end

-- Dissect: Requested Session
miax_miaxoptions_ais_mach_v2_6_b.requested_session.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.requested_session.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.requested_session.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.requested_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.requested_session, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 1: Reserved for future use

miax_miaxoptions_ais_mach_v2_6_b.reserved_1 = {}

-- Size: Reserved 1
miax_miaxoptions_ais_mach_v2_6_b.reserved_1.size = 1

-- Parse: Reserved 1
miax_miaxoptions_ais_mach_v2_6_b.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
miax_miaxoptions_ais_mach_v2_6_b.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
miax_miaxoptions_ais_mach_v2_6_b.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.reserved_1.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.reserved_1.parse(range):tohex(false, " ")
  local display = miax_miaxoptions_ais_mach_v2_6_b.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 10: Reserved for future use

miax_miaxoptions_ais_mach_v2_6_b.reserved_10 = {}

-- Size: Reserved 10
miax_miaxoptions_ais_mach_v2_6_b.reserved_10.size = 10

-- Parse: Reserved 10
miax_miaxoptions_ais_mach_v2_6_b.reserved_10.parse = TvbRange.bytes

-- Display: Reserved 10
miax_miaxoptions_ais_mach_v2_6_b.reserved_10.display = function(value)
  return "Reserved 10: "..value
end

-- Dissect: Reserved 10
miax_miaxoptions_ais_mach_v2_6_b.reserved_10.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.reserved_10.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.reserved_10.parse(range):tohex(false, " ")
  local display = miax_miaxoptions_ais_mach_v2_6_b.reserved_10.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.reserved_10, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 16: Reserved for future use

miax_miaxoptions_ais_mach_v2_6_b.reserved_16 = {}

-- Size: Reserved 16
miax_miaxoptions_ais_mach_v2_6_b.reserved_16.size = 16

-- Parse: Reserved 16
miax_miaxoptions_ais_mach_v2_6_b.reserved_16.parse = TvbRange.bytes

-- Display: Reserved 16
miax_miaxoptions_ais_mach_v2_6_b.reserved_16.display = function(value)
  return "Reserved 16: "..value
end

-- Dissect: Reserved 16
miax_miaxoptions_ais_mach_v2_6_b.reserved_16.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.reserved_16.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.reserved_16.parse(range):tohex(false, " ")
  local display = miax_miaxoptions_ais_mach_v2_6_b.reserved_16.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.reserved_16, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 7: Reserved for future use.

miax_miaxoptions_ais_mach_v2_6_b.reserved_7 = {}

-- Size: Reserved 7
miax_miaxoptions_ais_mach_v2_6_b.reserved_7.size = 7

-- Parse: Reserved 7
miax_miaxoptions_ais_mach_v2_6_b.reserved_7.parse = TvbRange.bytes

-- Display: Reserved 7
miax_miaxoptions_ais_mach_v2_6_b.reserved_7.display = function(value)
  return "Reserved 7: "..value
end

-- Dissect: Reserved 7
miax_miaxoptions_ais_mach_v2_6_b.reserved_7.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.reserved_7.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.reserved_7.parse(range):tohex(false, " ")
  local display = miax_miaxoptions_ais_mach_v2_6_b.reserved_7.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.reserved_7, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 8: Reserved for future use

miax_miaxoptions_ais_mach_v2_6_b.reserved_8 = {}

-- Size: Reserved 8
miax_miaxoptions_ais_mach_v2_6_b.reserved_8.size = 8

-- Parse: Reserved 8
miax_miaxoptions_ais_mach_v2_6_b.reserved_8.parse = TvbRange.bytes

-- Display: Reserved 8
miax_miaxoptions_ais_mach_v2_6_b.reserved_8.display = function(value)
  return "Reserved 8: "..value
end

-- Dissect: Reserved 8
miax_miaxoptions_ais_mach_v2_6_b.reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.reserved_8.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.reserved_8.parse(range):tohex(false, " ")
  local display = miax_miaxoptions_ais_mach_v2_6_b.reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.reserved_8, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Restricted Option: Restricted Option value

miax_miaxoptions_ais_mach_v2_6_b.restricted_option = {}

-- Size: Restricted Option
miax_miaxoptions_ais_mach_v2_6_b.restricted_option.size = 1

-- Parse: Restricted Option
miax_miaxoptions_ais_mach_v2_6_b.restricted_option.parse = TvbRange.string

-- Display: Restricted Option
miax_miaxoptions_ais_mach_v2_6_b.restricted_option.labels = {
  ["Y"] = "Restricted Option: Yes (Y)",
  ["N"] = "Restricted Option: No (N)",
}

miax_miaxoptions_ais_mach_v2_6_b.restricted_option.display = function(value)
  return miax_miaxoptions_ais_mach_v2_6_b.restricted_option.labels[value] or "Restricted Option: Unknown("..value..")"
end

-- Dissect: Restricted Option
miax_miaxoptions_ais_mach_v2_6_b.restricted_option.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.restricted_option.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.restricted_option.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.restricted_option.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.restricted_option, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sao Buy Quantity 1: All open SAO Buy liquidity priced equal to or better than the Theoretical
-- Settlement Reference Price, including Market Orders

miax_miaxoptions_ais_mach_v2_6_b.sao_buy_quantity_1 = {}

-- Size: Sao Buy Quantity 1
miax_miaxoptions_ais_mach_v2_6_b.sao_buy_quantity_1.size = 4

-- Parse: Sao Buy Quantity 1
miax_miaxoptions_ais_mach_v2_6_b.sao_buy_quantity_1.parse = TvbRange.le_uint

-- Display: Sao Buy Quantity 1
miax_miaxoptions_ais_mach_v2_6_b.sao_buy_quantity_1.display = function(value)
  return "Sao Buy Quantity 1: "..value
end

-- Dissect: Sao Buy Quantity 1
miax_miaxoptions_ais_mach_v2_6_b.sao_buy_quantity_1.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.sao_buy_quantity_1.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.sao_buy_quantity_1.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.sao_buy_quantity_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.sao_buy_quantity_1, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sao Buy Quantity 2: All open SAO Buy liquidity at all prices

miax_miaxoptions_ais_mach_v2_6_b.sao_buy_quantity_2 = {}

-- Size: Sao Buy Quantity 2
miax_miaxoptions_ais_mach_v2_6_b.sao_buy_quantity_2.size = 4

-- Parse: Sao Buy Quantity 2
miax_miaxoptions_ais_mach_v2_6_b.sao_buy_quantity_2.parse = TvbRange.le_uint

-- Display: Sao Buy Quantity 2
miax_miaxoptions_ais_mach_v2_6_b.sao_buy_quantity_2.display = function(value)
  return "Sao Buy Quantity 2: "..value
end

-- Dissect: Sao Buy Quantity 2
miax_miaxoptions_ais_mach_v2_6_b.sao_buy_quantity_2.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.sao_buy_quantity_2.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.sao_buy_quantity_2.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.sao_buy_quantity_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.sao_buy_quantity_2, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sao Sell Quantity 1: All open SAO Sell liquidity priced equal to or better than the Theoretical
-- Settlement Reference Price, including Market Orders

miax_miaxoptions_ais_mach_v2_6_b.sao_sell_quantity_1 = {}

-- Size: Sao Sell Quantity 1
miax_miaxoptions_ais_mach_v2_6_b.sao_sell_quantity_1.size = 4

-- Parse: Sao Sell Quantity 1
miax_miaxoptions_ais_mach_v2_6_b.sao_sell_quantity_1.parse = TvbRange.le_uint

-- Display: Sao Sell Quantity 1
miax_miaxoptions_ais_mach_v2_6_b.sao_sell_quantity_1.display = function(value)
  return "Sao Sell Quantity 1: "..value
end

-- Dissect: Sao Sell Quantity 1
miax_miaxoptions_ais_mach_v2_6_b.sao_sell_quantity_1.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.sao_sell_quantity_1.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.sao_sell_quantity_1.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.sao_sell_quantity_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.sao_sell_quantity_1, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sao Sell Quantity 2: All open SAO Sell liquidity at all prices

miax_miaxoptions_ais_mach_v2_6_b.sao_sell_quantity_2 = {}

-- Size: Sao Sell Quantity 2
miax_miaxoptions_ais_mach_v2_6_b.sao_sell_quantity_2.size = 4

-- Parse: Sao Sell Quantity 2
miax_miaxoptions_ais_mach_v2_6_b.sao_sell_quantity_2.parse = TvbRange.le_uint

-- Display: Sao Sell Quantity 2
miax_miaxoptions_ais_mach_v2_6_b.sao_sell_quantity_2.display = function(value)
  return "Sao Sell Quantity 2: "..value
end

-- Dissect: Sao Sell Quantity 2
miax_miaxoptions_ais_mach_v2_6_b.sao_sell_quantity_2.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.sao_sell_quantity_2.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.sao_sell_quantity_2.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.sao_sell_quantity_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.sao_sell_quantity_2, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Seconds: Seconds part of the time that applies to all messages that gets disseminated until this
-- message gets sent again.

miax_miaxoptions_ais_mach_v2_6_b.seconds = {}

-- Size: Seconds
miax_miaxoptions_ais_mach_v2_6_b.seconds.size = 4

-- Parse: Seconds
miax_miaxoptions_ais_mach_v2_6_b.seconds.parse = TvbRange.le_uint

-- Store: Seconds
miax_miaxoptions_ais_mach_v2_6_b.seconds.current = nil

-- Generated: Seconds
miax_miaxoptions_ais_mach_v2_6_b.seconds.generated = function(value, range, packet, parent)
  -- The preference picks the field declared in its time base
  local field = omi_miax_miaxoptions_ais_mach_v2_6_b.fields.seconds
  if miax_miaxoptions_ais_mach_v2_6_b.timestamp_format == 3 then field = omi_miax_miaxoptions_ais_mach_v2_6_b.fields.seconds_utc end
  local seconds = tree.add(parent, field, range, NSTime.new(value, 0))
  tree.set_generated(seconds)
end

-- Dissect: Seconds
miax_miaxoptions_ais_mach_v2_6_b.seconds.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.seconds.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.seconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_miax_miaxoptions_ais_mach_v2_6_b.fields.seconds
  if miax_miaxoptions_ais_mach_v2_6_b.timestamp_format == 3 then field = omi_miax_miaxoptions_ais_mach_v2_6_b.fields.seconds_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Symbol: Option Security Symbol

miax_miaxoptions_ais_mach_v2_6_b.security_symbol = {}

-- Size: Security Symbol
miax_miaxoptions_ais_mach_v2_6_b.security_symbol.size = 6

-- Display: Security Symbol
miax_miaxoptions_ais_mach_v2_6_b.security_symbol.display = function(value)
  return "Security Symbol: "..value
end

-- Dissect: Security Symbol
miax_miaxoptions_ais_mach_v2_6_b.security_symbol.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.security_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_ais_mach_v2_6_b.security_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.security_symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequence Number: Original sequence number from the live feed.

miax_miaxoptions_ais_mach_v2_6_b.sequence_number = {}

-- Size: Sequence Number
miax_miaxoptions_ais_mach_v2_6_b.sequence_number.size = 8

-- Parse: Sequence Number
miax_miaxoptions_ais_mach_v2_6_b.sequence_number.parse = TvbRange.le_uint64

-- Display: Sequence Number
miax_miaxoptions_ais_mach_v2_6_b.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
miax_miaxoptions_ais_mach_v2_6_b.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.sequence_number.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.sequence_number.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequenced Message Type: Message type of the application message the sequenced data packet carries

miax_miaxoptions_ais_mach_v2_6_b.sequenced_message_type = {}

-- Size: Sequenced Message Type
miax_miaxoptions_ais_mach_v2_6_b.sequenced_message_type.size = 1

-- Parse: Sequenced Message Type
miax_miaxoptions_ais_mach_v2_6_b.sequenced_message_type.parse = TvbRange.string

-- Display: Sequenced Message Type
miax_miaxoptions_ais_mach_v2_6_b.sequenced_message_type.display = function(value)
  return "Sequenced Message Type: "..value
end

-- Dissect: Sequenced Message Type
miax_miaxoptions_ais_mach_v2_6_b.sequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.sequenced_message_type.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.sequenced_message_type.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.sequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.sequenced_message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sesm Packet Length: The length of rest of the packet

miax_miaxoptions_ais_mach_v2_6_b.sesm_packet_length = {}

-- Size: Sesm Packet Length
miax_miaxoptions_ais_mach_v2_6_b.sesm_packet_length.size = 2

-- Parse: Sesm Packet Length
miax_miaxoptions_ais_mach_v2_6_b.sesm_packet_length.parse = TvbRange.le_uint

-- Display: Sesm Packet Length
miax_miaxoptions_ais_mach_v2_6_b.sesm_packet_length.display = function(value)
  return "Sesm Packet Length: "..value
end

-- Dissect: Sesm Packet Length
miax_miaxoptions_ais_mach_v2_6_b.sesm_packet_length.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.sesm_packet_length.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.sesm_packet_length.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.sesm_packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.sesm_packet_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sesm Packet Type: SesM protocol packet type

miax_miaxoptions_ais_mach_v2_6_b.sesm_packet_type = {}

-- Size: Sesm Packet Type
miax_miaxoptions_ais_mach_v2_6_b.sesm_packet_type.size = 1

-- Parse: Sesm Packet Type
miax_miaxoptions_ais_mach_v2_6_b.sesm_packet_type.parse = TvbRange.string

-- Display: Sesm Packet Type
miax_miaxoptions_ais_mach_v2_6_b.sesm_packet_type.labels = {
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

miax_miaxoptions_ais_mach_v2_6_b.sesm_packet_type.display = function(value)
  return miax_miaxoptions_ais_mach_v2_6_b.sesm_packet_type.labels[value] or "Sesm Packet Type: Unknown("..value..")"
end

-- Dissect: Sesm Packet Type
miax_miaxoptions_ais_mach_v2_6_b.sesm_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.sesm_packet_type.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.sesm_packet_type.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.sesm_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.sesm_packet_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sesm Session Id: The session ID of the session that is now logged into

miax_miaxoptions_ais_mach_v2_6_b.sesm_session_id = {}

-- Size: Sesm Session Id
miax_miaxoptions_ais_mach_v2_6_b.sesm_session_id.size = 1

-- Parse: Sesm Session Id
miax_miaxoptions_ais_mach_v2_6_b.sesm_session_id.parse = TvbRange.uint

-- Display: Sesm Session Id
miax_miaxoptions_ais_mach_v2_6_b.sesm_session_id.display = function(value)
  return "Sesm Session Id: "..value
end

-- Dissect: Sesm Session Id
miax_miaxoptions_ais_mach_v2_6_b.sesm_session_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.sesm_session_id.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.sesm_session_id.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.sesm_session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.sesm_session_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sesm Version: 1.1 (right padded with spaces)

miax_miaxoptions_ais_mach_v2_6_b.sesm_version = {}

-- Size: Sesm Version
miax_miaxoptions_ais_mach_v2_6_b.sesm_version.size = 5

-- Display: Sesm Version
miax_miaxoptions_ais_mach_v2_6_b.sesm_version.display = function(value)
  return "Sesm Version: "..value
end

-- Dissect: Sesm Version
miax_miaxoptions_ais_mach_v2_6_b.sesm_version.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.sesm_version.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_ais_mach_v2_6_b.sesm_version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.sesm_version, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Id: MIAX assigned ID for the current trading session

miax_miaxoptions_ais_mach_v2_6_b.session_id = {}

-- Size: Session Id
miax_miaxoptions_ais_mach_v2_6_b.session_id.size = 4

-- Parse: Session Id
miax_miaxoptions_ais_mach_v2_6_b.session_id.parse = TvbRange.le_uint

-- Display: Session Id
miax_miaxoptions_ais_mach_v2_6_b.session_id.display = function(value)
  return "Session Id: "..value
end

-- Dissect: Session Id
miax_miaxoptions_ais_mach_v2_6_b.session_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.session_id.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.session_id.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.session_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Number: The Session this packet was generated from

miax_miaxoptions_ais_mach_v2_6_b.session_number = {}

-- Size: Session Number
miax_miaxoptions_ais_mach_v2_6_b.session_number.size = 1

-- Parse: Session Number
miax_miaxoptions_ais_mach_v2_6_b.session_number.parse = TvbRange.uint

-- Display: Session Number
miax_miaxoptions_ais_mach_v2_6_b.session_number.display = function(value)
  return "Session Number: "..value
end

-- Dissect: Session Number
miax_miaxoptions_ais_mach_v2_6_b.session_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.session_number.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.session_number.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.session_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.session_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Settlement Reference Price: Current Settlement Reference Price (SRP) of the Option could be
-- theoretical (TSRP) or final (FSRP)

miax_miaxoptions_ais_mach_v2_6_b.settlement_reference_price = {}

-- Size: Settlement Reference Price
miax_miaxoptions_ais_mach_v2_6_b.settlement_reference_price.size = 4

-- Parse: Settlement Reference Price
miax_miaxoptions_ais_mach_v2_6_b.settlement_reference_price.parse = TvbRange.le_uint

-- Display: Settlement Reference Price
miax_miaxoptions_ais_mach_v2_6_b.settlement_reference_price.display = function(value)
  return "Settlement Reference Price: "..value
end

-- Translate: Settlement Reference Price
miax_miaxoptions_ais_mach_v2_6_b.settlement_reference_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Settlement Reference Price
miax_miaxoptions_ais_mach_v2_6_b.settlement_reference_price.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.settlement_reference_price.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_ais_mach_v2_6_b.settlement_reference_price.parse(range)
  local value = miax_miaxoptions_ais_mach_v2_6_b.settlement_reference_price.translate(raw)
  local display = miax_miaxoptions_ais_mach_v2_6_b.settlement_reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.settlement_reference_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Settlement Reference Price Type: Type of the Settlement Reference Price

miax_miaxoptions_ais_mach_v2_6_b.settlement_reference_price_type = {}

-- Size: Settlement Reference Price Type
miax_miaxoptions_ais_mach_v2_6_b.settlement_reference_price_type.size = 1

-- Parse: Settlement Reference Price Type
miax_miaxoptions_ais_mach_v2_6_b.settlement_reference_price_type.parse = TvbRange.string

-- Display: Settlement Reference Price Type
miax_miaxoptions_ais_mach_v2_6_b.settlement_reference_price_type.labels = {
  ["E"] = "Settlement Reference Price Type: Expected Opening Price (E)",
  ["A"] = "Settlement Reference Price Type: Auction Only Price (A)",
  ["O"] = "Settlement Reference Price Type: Opening Price (O)",
  ["S"] = "Settlement Reference Price Type: Final Settlement Reference Price (S)",
}

miax_miaxoptions_ais_mach_v2_6_b.settlement_reference_price_type.display = function(value)
  return miax_miaxoptions_ais_mach_v2_6_b.settlement_reference_price_type.labels[value] or "Settlement Reference Price Type: Unknown("..value..")"
end

-- Dissect: Settlement Reference Price Type
miax_miaxoptions_ais_mach_v2_6_b.settlement_reference_price_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.settlement_reference_price_type.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.settlement_reference_price_type.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.settlement_reference_price_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.settlement_reference_price_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Settlement Symbol

miax_miaxoptions_ais_mach_v2_6_b.settlement_symbol = {}

-- Size: Settlement Symbol
miax_miaxoptions_ais_mach_v2_6_b.settlement_symbol.size = 8

-- Display: Settlement Symbol
miax_miaxoptions_ais_mach_v2_6_b.settlement_symbol.display = function(value)
  return "Settlement Symbol: "..value
end

-- Dissect: Settlement Symbol
miax_miaxoptions_ais_mach_v2_6_b.settlement_symbol.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.settlement_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_ais_mach_v2_6_b.settlement_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.settlement_symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side: Side. When Event Type is 'P': Agency side of the cPRIME order being auctioned

miax_miaxoptions_ais_mach_v2_6_b.side = {}

-- Size: Side
miax_miaxoptions_ais_mach_v2_6_b.side.size = 1

-- Parse: Side
miax_miaxoptions_ais_mach_v2_6_b.side.parse = TvbRange.string

-- Display: Side
miax_miaxoptions_ais_mach_v2_6_b.side.labels = {
  ["B"] = "Side: Bid (B)",
  ["A"] = "Side: Ask (A)",
}

miax_miaxoptions_ais_mach_v2_6_b.side.display = function(value)
  return miax_miaxoptions_ais_mach_v2_6_b.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
miax_miaxoptions_ais_mach_v2_6_b.side.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.side.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.side.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Start Sequence Number: Sequence number of the first packet to be retransmitted

miax_miaxoptions_ais_mach_v2_6_b.start_sequence_number = {}

-- Size: Start Sequence Number
miax_miaxoptions_ais_mach_v2_6_b.start_sequence_number.size = 8

-- Parse: Start Sequence Number
miax_miaxoptions_ais_mach_v2_6_b.start_sequence_number.parse = TvbRange.le_uint64

-- Display: Start Sequence Number
miax_miaxoptions_ais_mach_v2_6_b.start_sequence_number.display = function(value)
  return "Start Sequence Number: "..value
end

-- Dissect: Start Sequence Number
miax_miaxoptions_ais_mach_v2_6_b.start_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.start_sequence_number.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.start_sequence_number.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.start_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.start_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Strategy Id: MIAX Strategy ID is assigned per trading day and is valid only for that day.

miax_miaxoptions_ais_mach_v2_6_b.strategy_id = {}

-- Size: Strategy Id
miax_miaxoptions_ais_mach_v2_6_b.strategy_id.size = 4

-- Parse: Strategy Id
miax_miaxoptions_ais_mach_v2_6_b.strategy_id.parse = TvbRange.le_uint

-- Display: Strategy Id
miax_miaxoptions_ais_mach_v2_6_b.strategy_id.display = function(value)
  return "Strategy Id: "..value
end

-- Dissect: Strategy Id
miax_miaxoptions_ais_mach_v2_6_b.strategy_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.strategy_id.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.strategy_id.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.strategy_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.strategy_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Strike Price: Explicit strike price of the option. Refer to data types for field processing notes

miax_miaxoptions_ais_mach_v2_6_b.strike_price = {}

-- Size: Strike Price
miax_miaxoptions_ais_mach_v2_6_b.strike_price.size = 4

-- Parse: Strike Price
miax_miaxoptions_ais_mach_v2_6_b.strike_price.parse = TvbRange.le_uint

-- Display: Strike Price
miax_miaxoptions_ais_mach_v2_6_b.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Translate: Strike Price
miax_miaxoptions_ais_mach_v2_6_b.strike_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Strike Price
miax_miaxoptions_ais_mach_v2_6_b.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.strike_price.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_ais_mach_v2_6_b.strike_price.parse(range)
  local value = miax_miaxoptions_ais_mach_v2_6_b.strike_price.translate(raw)
  local display = miax_miaxoptions_ais_mach_v2_6_b.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.strike_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- System Status: Current system status

miax_miaxoptions_ais_mach_v2_6_b.system_status = {}

-- Size: System Status
miax_miaxoptions_ais_mach_v2_6_b.system_status.size = 1

-- Parse: System Status
miax_miaxoptions_ais_mach_v2_6_b.system_status.parse = TvbRange.string

-- Display: System Status
miax_miaxoptions_ais_mach_v2_6_b.system_status.labels = {
  ["S"] = "System Status: Start Of System Hours (S)",
  ["C"] = "System Status: End Of System Hours (C)",
  ["1"] = "System Status: Start Of Test Session (1)",
  ["2"] = "System Status: End Of Test Session (2)",
}

miax_miaxoptions_ais_mach_v2_6_b.system_status.display = function(value)
  return miax_miaxoptions_ais_mach_v2_6_b.system_status.labels[value] or "System Status: Unknown("..value..")"
end

-- Dissect: System Status
miax_miaxoptions_ais_mach_v2_6_b.system_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.system_status.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.system_status.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.system_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.system_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Test Text: Free form human readable text

miax_miaxoptions_ais_mach_v2_6_b.test_text = {}

-- Display: Test Text
miax_miaxoptions_ais_mach_v2_6_b.test_text.display = function(value)
  return "Test Text: "..value
end

-- Dissect runtime sized field: Test Text
miax_miaxoptions_ais_mach_v2_6_b.test_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = miax_miaxoptions_ais_mach_v2_6_b.test_text.display(value, packet, parent, size)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.test_text, range, value, display)

  return offset + size, value
end

-----------------------------------------------------------------------
-- Theoretical Settlement Price

miax_miaxoptions_ais_mach_v2_6_b.theoretical_settlement_price = {}

-- Size: Theoretical Settlement Price
miax_miaxoptions_ais_mach_v2_6_b.theoretical_settlement_price.size = 4

-- Parse: Theoretical Settlement Price
miax_miaxoptions_ais_mach_v2_6_b.theoretical_settlement_price.parse = TvbRange.le_uint

-- Display: Theoretical Settlement Price
miax_miaxoptions_ais_mach_v2_6_b.theoretical_settlement_price.display = function(value)
  return "Theoretical Settlement Price: "..value
end

-- Translate: Theoretical Settlement Price
miax_miaxoptions_ais_mach_v2_6_b.theoretical_settlement_price.translate = function(raw)
  return raw/100
end

-- Dissect: Theoretical Settlement Price
miax_miaxoptions_ais_mach_v2_6_b.theoretical_settlement_price.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.theoretical_settlement_price.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_ais_mach_v2_6_b.theoretical_settlement_price.parse(range)
  local value = miax_miaxoptions_ais_mach_v2_6_b.theoretical_settlement_price.translate(raw)
  local display = miax_miaxoptions_ais_mach_v2_6_b.theoretical_settlement_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.theoretical_settlement_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Buy Quantity: Total SAO and non-SAO open Buy liquidity priced equal to or better than the
-- Theoretical Settlement Reference Price, including Market Orders

miax_miaxoptions_ais_mach_v2_6_b.total_buy_quantity = {}

-- Size: Total Buy Quantity
miax_miaxoptions_ais_mach_v2_6_b.total_buy_quantity.size = 4

-- Parse: Total Buy Quantity
miax_miaxoptions_ais_mach_v2_6_b.total_buy_quantity.parse = TvbRange.le_uint

-- Display: Total Buy Quantity
miax_miaxoptions_ais_mach_v2_6_b.total_buy_quantity.display = function(value)
  return "Total Buy Quantity: "..value
end

-- Dissect: Total Buy Quantity
miax_miaxoptions_ais_mach_v2_6_b.total_buy_quantity.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.total_buy_quantity.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.total_buy_quantity.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.total_buy_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.total_buy_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Sell Quantity: Total SAO and non-SAO open Sell liquidity priced equal to or better than the
-- Theoretical Settlement Reference Price, including Market Orders

miax_miaxoptions_ais_mach_v2_6_b.total_sell_quantity = {}

-- Size: Total Sell Quantity
miax_miaxoptions_ais_mach_v2_6_b.total_sell_quantity.size = 4

-- Parse: Total Sell Quantity
miax_miaxoptions_ais_mach_v2_6_b.total_sell_quantity.parse = TvbRange.le_uint

-- Display: Total Sell Quantity
miax_miaxoptions_ais_mach_v2_6_b.total_sell_quantity.display = function(value)
  return "Total Sell Quantity: "..value
end

-- Dissect: Total Sell Quantity
miax_miaxoptions_ais_mach_v2_6_b.total_sell_quantity.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.total_sell_quantity.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.total_sell_quantity.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.total_sell_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.total_sell_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Status: Trading Status value

miax_miaxoptions_ais_mach_v2_6_b.trading_status = {}

-- Size: Trading Status
miax_miaxoptions_ais_mach_v2_6_b.trading_status.size = 1

-- Parse: Trading Status
miax_miaxoptions_ais_mach_v2_6_b.trading_status.parse = TvbRange.string

-- Display: Trading Status
miax_miaxoptions_ais_mach_v2_6_b.trading_status.labels = {
  ["H"] = "Trading Status: Halted (H)",
  ["R"] = "Trading Status: Resumed (R)",
  ["O"] = "Trading Status: Opened (O)",
  ["C"] = "Trading Status: Closed (C)",
}

miax_miaxoptions_ais_mach_v2_6_b.trading_status.display = function(value)
  return miax_miaxoptions_ais_mach_v2_6_b.trading_status.labels[value] or "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
miax_miaxoptions_ais_mach_v2_6_b.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.trading_status.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.trading_status.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.trading_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Symbol: Stock Symbol for the option.

miax_miaxoptions_ais_mach_v2_6_b.underlying_symbol = {}

-- Size: Underlying Symbol
miax_miaxoptions_ais_mach_v2_6_b.underlying_symbol.size = 11

-- Display: Underlying Symbol
miax_miaxoptions_ais_mach_v2_6_b.underlying_symbol.display = function(value)
  return "Underlying Symbol: "..value
end

-- Dissect: Underlying Symbol
miax_miaxoptions_ais_mach_v2_6_b.underlying_symbol.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.underlying_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_ais_mach_v2_6_b.underlying_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.underlying_symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Unsequenced Message Type: Request or response type of the refresh message the unsequenced data
-- packet carries

miax_miaxoptions_ais_mach_v2_6_b.unsequenced_message_type = {}

-- Size: Unsequenced Message Type
miax_miaxoptions_ais_mach_v2_6_b.unsequenced_message_type.size = 1

-- Parse: Unsequenced Message Type
miax_miaxoptions_ais_mach_v2_6_b.unsequenced_message_type.parse = TvbRange.string

-- Display: Unsequenced Message Type
miax_miaxoptions_ais_mach_v2_6_b.unsequenced_message_type.labels = {
  ["E"] = "Unsequenced Message Type: End Of Refresh Notification Message (E)",
  ["R"] = "Unsequenced Message Type: Refresh (R)",
}

miax_miaxoptions_ais_mach_v2_6_b.unsequenced_message_type.display = function(value)
  return miax_miaxoptions_ais_mach_v2_6_b.unsequenced_message_type.labels[value] or "Unsequenced Message Type: Unknown("..value..")"
end

-- Dissect: Unsequenced Message Type
miax_miaxoptions_ais_mach_v2_6_b.unsequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.unsequenced_message_type.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.unsequenced_message_type.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.unsequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.unsequenced_message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Update Reason: Update Reason value

miax_miaxoptions_ais_mach_v2_6_b.update_reason = {}

-- Size: Update Reason
miax_miaxoptions_ais_mach_v2_6_b.update_reason.size = 1

-- Parse: Update Reason
miax_miaxoptions_ais_mach_v2_6_b.update_reason.parse = TvbRange.string

-- Display: Update Reason
miax_miaxoptions_ais_mach_v2_6_b.update_reason.labels = {
  ["N"] = "Update Reason: New Strategy Created (N)",
  ["U"] = "Update Reason: Updated (U)",
}

miax_miaxoptions_ais_mach_v2_6_b.update_reason.display = function(value)
  return miax_miaxoptions_ais_mach_v2_6_b.update_reason.labels[value] or "Update Reason: Unknown("..value..")"
end

-- Dissect: Update Reason
miax_miaxoptions_ais_mach_v2_6_b.update_reason.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.update_reason.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_ais_mach_v2_6_b.update_reason.parse(range)
  local display = miax_miaxoptions_ais_mach_v2_6_b.update_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.update_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Username: Username issued by MIAX during initial setup

miax_miaxoptions_ais_mach_v2_6_b.username = {}

-- Size: Username
miax_miaxoptions_ais_mach_v2_6_b.username.size = 5

-- Display: Username
miax_miaxoptions_ais_mach_v2_6_b.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
miax_miaxoptions_ais_mach_v2_6_b.username.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_ais_mach_v2_6_b.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.username, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Timestamp

miax_miaxoptions_ais_mach_v2_6_b.timestamp = {}

-- Translate: Timestamp
miax_miaxoptions_ais_mach_v2_6_b.timestamp.translate = function(nanoseconds, stored_seconds)
  return UInt64.new(stored_seconds) * 1000000000 + nanoseconds
end

-- Display: Timestamp
miax_miaxoptions_ais_mach_v2_6_b.timestamp.display = function(nanoseconds, stored_seconds)
  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_seconds + math.floor(nanoseconds / 1000000000)
  local fraction = nanoseconds % 1000000000

  local format = miax_miaxoptions_ais_mach_v2_6_b.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Timestamp: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
miax_miaxoptions_ais_mach_v2_6_b.timestamp.composite = function(buffer, offset, stored_seconds, packet, parent)
  local length = miax_miaxoptions_ais_mach_v2_6_b.nanoseconds.size
  local range = buffer(offset, length)
  local nanoseconds = range:le_uint()
  local value = miax_miaxoptions_ais_mach_v2_6_b.timestamp.translate(nanoseconds, stored_seconds)
  local display = miax_miaxoptions_ais_mach_v2_6_b.timestamp.display(nanoseconds, stored_seconds, packet)
  parent = tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.timestamp, range, value, display)

  miax_miaxoptions_ais_mach_v2_6_b.seconds.generated(stored_seconds, range, packet, parent)

  display = miax_miaxoptions_ais_mach_v2_6_b.nanoseconds.display(nanoseconds)
  tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.nanoseconds, range, nanoseconds, display)

  return offset + length, value
end

-- Dissect: Timestamp
miax_miaxoptions_ais_mach_v2_6_b.timestamp.dissect = function(buffer, offset, packet, parent)
  if miax_miaxoptions_ais_mach_v2_6_b.timestamp_format ~= 0 then
    local stored_seconds = miax_miaxoptions_ais_mach_v2_6_b.seconds.current

    if stored_seconds ~= nil then
      return miax_miaxoptions_ais_mach_v2_6_b.timestamp.composite(buffer, offset, stored_seconds, packet, parent)
    end
  end

  return miax_miaxoptions_ais_mach_v2_6_b.nanoseconds.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Miax MiaxOptions Ais Mach 2.6.b
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Test Packet: A Test packet can be sent by either side of a SesM connection at anytime; Test
-- packets are intended to provide human readable text that may aid in debugging problems

miax_miaxoptions_ais_mach_v2_6_b.test_packet = {}

-- Calculate size of: Test Packet
miax_miaxoptions_ais_mach_v2_6_b.test_packet.size = function(buffer, offset)
  local index = 0

  -- Parse runtime size of: Test Text
  local sesm_packet_length = buffer(offset + index - 3, 2):le_uint()
  index = index + sesm_packet_length - 1

  return index
end

-- Display: Test Packet
miax_miaxoptions_ais_mach_v2_6_b.test_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Test Packet
miax_miaxoptions_ais_mach_v2_6_b.test_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 3, 2):le_uint()

  -- Runtime Size Of: Test Text
  local size_of_test_text = sesm_packet_length - 1

  -- Test Text: 0 Byte Ascii String
  index, test_text = miax_miaxoptions_ais_mach_v2_6_b.test_text.dissect(buffer, index, packet, parent, size_of_test_text)

  return index
end

-- Dissect: Test Packet
miax_miaxoptions_ais_mach_v2_6_b.test_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.test_packet, buffer(offset, 0))
    local index = miax_miaxoptions_ais_mach_v2_6_b.test_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_ais_mach_v2_6_b.test_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_ais_mach_v2_6_b.test_packet.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Client Heartbeat: The client should send a Client Heartbeat packet anytime more than 1 second
-- passes where no data has been sent to the server

miax_miaxoptions_ais_mach_v2_6_b.client_heartbeat = {}

-- Display: Client Heartbeat
miax_miaxoptions_ais_mach_v2_6_b.client_heartbeat.display = function(packet, parent, length)
  return "Client Heartbeat"
end


-- Dissect: Client Heartbeat
miax_miaxoptions_ais_mach_v2_6_b.client_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = miax_miaxoptions_ais_mach_v2_6_b.client_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Server Heartbeat: The server should send a Server Heartbeat packet anytime more than 1 second
-- passes where no data has been sent to the client

miax_miaxoptions_ais_mach_v2_6_b.server_heartbeat = {}

-- Display: Server Heartbeat
miax_miaxoptions_ais_mach_v2_6_b.server_heartbeat.display = function(packet, parent, length)
  return "Server Heartbeat"
end


-- Dissect: Server Heartbeat
miax_miaxoptions_ais_mach_v2_6_b.server_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = miax_miaxoptions_ais_mach_v2_6_b.server_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Sesm End Of Session: The server will send an End of Session packet to denote that the current
-- session is finished

miax_miaxoptions_ais_mach_v2_6_b.sesm_end_of_session = {}

-- Display: Sesm End Of Session
miax_miaxoptions_ais_mach_v2_6_b.sesm_end_of_session.display = function(packet, parent, length)
  return "Sesm End Of Session"
end


-- Dissect: Sesm End Of Session
miax_miaxoptions_ais_mach_v2_6_b.sesm_end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = miax_miaxoptions_ais_mach_v2_6_b.sesm_end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Goodbye Packet: The server may send a GoodBye packet to inform the client a reason for
-- termination of the connection just before it terminates the connection

miax_miaxoptions_ais_mach_v2_6_b.goodbye_packet = {}

-- Calculate size of: Goodbye Packet
miax_miaxoptions_ais_mach_v2_6_b.goodbye_packet.size = function(buffer, offset)
  local index = 0

  index = index + miax_miaxoptions_ais_mach_v2_6_b.goodbye_reason.size

  -- Parse runtime size of: Logout Text
  local sesm_packet_length = buffer(offset + index - 4, 2):le_uint()
  index = index + sesm_packet_length - 2

  return index
end

-- Display: Goodbye Packet
miax_miaxoptions_ais_mach_v2_6_b.goodbye_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Goodbye Packet
miax_miaxoptions_ais_mach_v2_6_b.goodbye_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Goodbye Reason: 1 Byte Ascii String Enum with 3 values
  index, goodbye_reason = miax_miaxoptions_ais_mach_v2_6_b.goodbye_reason.dissect(buffer, index, packet, parent)

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 3, 2):le_uint()

  -- Runtime Size Of: Logout Text
  local size_of_logout_text = sesm_packet_length - 2

  -- Logout Text: 0 Byte Ascii String
  index, logout_text = miax_miaxoptions_ais_mach_v2_6_b.logout_text.dissect(buffer, index, packet, parent, size_of_logout_text)

  return index
end

-- Dissect: Goodbye Packet
miax_miaxoptions_ais_mach_v2_6_b.goodbye_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.goodbye_packet, buffer(offset, 0))
    local index = miax_miaxoptions_ais_mach_v2_6_b.goodbye_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_ais_mach_v2_6_b.goodbye_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_ais_mach_v2_6_b.goodbye_packet.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Logout Request: The client may send a Logout request packet to request the connection be
-- terminated

miax_miaxoptions_ais_mach_v2_6_b.logout_request = {}

-- Calculate size of: Logout Request
miax_miaxoptions_ais_mach_v2_6_b.logout_request.size = function(buffer, offset)
  local index = 0

  index = index + miax_miaxoptions_ais_mach_v2_6_b.logout_reason.size

  -- Parse runtime size of: Logout Text
  local sesm_packet_length = buffer(offset + index - 4, 2):le_uint()
  index = index + sesm_packet_length - 2

  return index
end

-- Display: Logout Request
miax_miaxoptions_ais_mach_v2_6_b.logout_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logout Request
miax_miaxoptions_ais_mach_v2_6_b.logout_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Logout Reason: 1 Byte Ascii String Enum with 4 values
  index, logout_reason = miax_miaxoptions_ais_mach_v2_6_b.logout_reason.dissect(buffer, index, packet, parent)

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 3, 2):le_uint()

  -- Runtime Size Of: Logout Text
  local size_of_logout_text = sesm_packet_length - 2

  -- Logout Text: 0 Byte Ascii String
  index, logout_text = miax_miaxoptions_ais_mach_v2_6_b.logout_text.dissect(buffer, index, packet, parent, size_of_logout_text)

  return index
end

-- Dissect: Logout Request
miax_miaxoptions_ais_mach_v2_6_b.logout_request.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.logout_request, buffer(offset, 0))
    local index = miax_miaxoptions_ais_mach_v2_6_b.logout_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_ais_mach_v2_6_b.logout_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_ais_mach_v2_6_b.logout_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Retransmission Request: The SesM client uses this packet to request the server to retransmit a
-- range of packets

miax_miaxoptions_ais_mach_v2_6_b.retransmission_request = {}

-- Size: Retransmission Request
miax_miaxoptions_ais_mach_v2_6_b.retransmission_request.size =
  miax_miaxoptions_ais_mach_v2_6_b.start_sequence_number.size + 
  miax_miaxoptions_ais_mach_v2_6_b.end_sequence_number.size

-- Display: Retransmission Request
miax_miaxoptions_ais_mach_v2_6_b.retransmission_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retransmission Request
miax_miaxoptions_ais_mach_v2_6_b.retransmission_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Start Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, start_sequence_number = miax_miaxoptions_ais_mach_v2_6_b.start_sequence_number.dissect(buffer, index, packet, parent)

  -- End Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, end_sequence_number = miax_miaxoptions_ais_mach_v2_6_b.end_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retransmission Request
miax_miaxoptions_ais_mach_v2_6_b.retransmission_request.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.retransmission_request, buffer(offset, 0))
    local index = miax_miaxoptions_ais_mach_v2_6_b.retransmission_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_ais_mach_v2_6_b.retransmission_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_ais_mach_v2_6_b.retransmission_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Synchronization Complete: The server sends a Synchronization complete packet when it is done
-- replaying all the old packets and is ready to start sending new packets

miax_miaxoptions_ais_mach_v2_6_b.synchronization_complete = {}

-- Display: Synchronization Complete
miax_miaxoptions_ais_mach_v2_6_b.synchronization_complete.display = function(packet, parent, length)
  return "Synchronization Complete"
end


-- Dissect: Synchronization Complete
miax_miaxoptions_ais_mach_v2_6_b.synchronization_complete.dissect = function(buffer, offset, packet, parent)
  local display = miax_miaxoptions_ais_mach_v2_6_b.synchronization_complete.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Login Response: The SesM server sends a Login response packet in response to a Login request
-- packet from the client

miax_miaxoptions_ais_mach_v2_6_b.login_response = {}

-- Size: Login Response
miax_miaxoptions_ais_mach_v2_6_b.login_response.size =
  miax_miaxoptions_ais_mach_v2_6_b.login_status.size + 
  miax_miaxoptions_ais_mach_v2_6_b.sesm_session_id.size + 
  miax_miaxoptions_ais_mach_v2_6_b.highest_sequence_number.size

-- Display: Login Response
miax_miaxoptions_ais_mach_v2_6_b.login_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Response
miax_miaxoptions_ais_mach_v2_6_b.login_response.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Login Status: 1 Byte Ascii String Enum with 7 values
  index, login_status = miax_miaxoptions_ais_mach_v2_6_b.login_status.dissect(buffer, index, packet, parent)

  -- Sesm Session Id: 1 Byte Unsigned Fixed Width Integer
  index, sesm_session_id = miax_miaxoptions_ais_mach_v2_6_b.sesm_session_id.dissect(buffer, index, packet, parent)

  -- Highest Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, highest_sequence_number = miax_miaxoptions_ais_mach_v2_6_b.highest_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Response
miax_miaxoptions_ais_mach_v2_6_b.login_response.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.login_response, buffer(offset, 0))
    local index = miax_miaxoptions_ais_mach_v2_6_b.login_response.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_ais_mach_v2_6_b.login_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_ais_mach_v2_6_b.login_response.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Login Request: The SesM client uses this packet to allow the server to authenticate the client
-- and to convey to the server the last sequenced packet that the client received

miax_miaxoptions_ais_mach_v2_6_b.login_request = {}

-- Size: Login Request
miax_miaxoptions_ais_mach_v2_6_b.login_request.size =
  miax_miaxoptions_ais_mach_v2_6_b.sesm_version.size + 
  miax_miaxoptions_ais_mach_v2_6_b.username.size + 
  miax_miaxoptions_ais_mach_v2_6_b.computer_id.size + 
  miax_miaxoptions_ais_mach_v2_6_b.application_protocol.size + 
  miax_miaxoptions_ais_mach_v2_6_b.requested_session.size + 
  miax_miaxoptions_ais_mach_v2_6_b.requested_sequence_number.size

-- Display: Login Request
miax_miaxoptions_ais_mach_v2_6_b.login_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request
miax_miaxoptions_ais_mach_v2_6_b.login_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sesm Version: 5 Byte Ascii String
  index, sesm_version = miax_miaxoptions_ais_mach_v2_6_b.sesm_version.dissect(buffer, index, packet, parent)

  -- Username: 5 Byte Ascii String
  index, username = miax_miaxoptions_ais_mach_v2_6_b.username.dissect(buffer, index, packet, parent)

  -- Computer Id: 8 Byte Ascii String
  index, computer_id = miax_miaxoptions_ais_mach_v2_6_b.computer_id.dissect(buffer, index, packet, parent)

  -- Application Protocol: 8 Byte Ascii String
  index, application_protocol = miax_miaxoptions_ais_mach_v2_6_b.application_protocol.dissect(buffer, index, packet, parent)

  -- Requested Session: 1 Byte Unsigned Fixed Width Integer
  index, requested_session = miax_miaxoptions_ais_mach_v2_6_b.requested_session.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, requested_sequence_number = miax_miaxoptions_ais_mach_v2_6_b.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request
miax_miaxoptions_ais_mach_v2_6_b.login_request.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.login_request, buffer(offset, 0))
    local index = miax_miaxoptions_ais_mach_v2_6_b.login_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_ais_mach_v2_6_b.login_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_ais_mach_v2_6_b.login_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Refresh Request Message: Sent by the firm over the AIS Retransmission Interface (SesM Unsequenced
-- Data Packet) to request a Last Value Refresh of a particular data set identified by Refresh
-- Message Type.

miax_miaxoptions_ais_mach_v2_6_b.refresh_request_message = {}

-- Size: Refresh Request Message
miax_miaxoptions_ais_mach_v2_6_b.refresh_request_message.size =
  miax_miaxoptions_ais_mach_v2_6_b.refresh_message_type.size

-- Display: Refresh Request Message
miax_miaxoptions_ais_mach_v2_6_b.refresh_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Refresh Request Message
miax_miaxoptions_ais_mach_v2_6_b.refresh_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Refresh Message Type: Alphanumeric
  index, refresh_message_type = miax_miaxoptions_ais_mach_v2_6_b.refresh_message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Refresh Request Message
miax_miaxoptions_ais_mach_v2_6_b.refresh_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.refresh_request_message, buffer(offset, 0))
    local index = miax_miaxoptions_ais_mach_v2_6_b.refresh_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_ais_mach_v2_6_b.refresh_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_ais_mach_v2_6_b.refresh_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Theoretical Settlement Price Notification Message: This message format will be used to notify
-- firms of the Theoretical Settlement Price, on the settlement day, until the Final Settlement
-- Price is determined.

miax_miaxoptions_ais_mach_v2_6_b.theoretical_settlement_price_notification_message = {}

-- Size: Theoretical Settlement Price Notification Message
miax_miaxoptions_ais_mach_v2_6_b.theoretical_settlement_price_notification_message.size =
  miax_miaxoptions_ais_mach_v2_6_b.nanoseconds.size + 
  miax_miaxoptions_ais_mach_v2_6_b.settlement_symbol.size + 
  miax_miaxoptions_ais_mach_v2_6_b.theoretical_settlement_price.size + 
  miax_miaxoptions_ais_mach_v2_6_b.reserved_16.size

-- Display: Theoretical Settlement Price Notification Message
miax_miaxoptions_ais_mach_v2_6_b.theoretical_settlement_price_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Theoretical Settlement Price Notification Message
miax_miaxoptions_ais_mach_v2_6_b.theoretical_settlement_price_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_ais_mach_v2_6_b.timestamp.dissect(buffer, index, packet, parent)

  -- Settlement Symbol: Alphanumeric
  index, settlement_symbol = miax_miaxoptions_ais_mach_v2_6_b.settlement_symbol.dissect(buffer, index, packet, parent)

  -- Theoretical Settlement Price: BinaryPrc2U
  index, theoretical_settlement_price = miax_miaxoptions_ais_mach_v2_6_b.theoretical_settlement_price.dissect(buffer, index, packet, parent)

  -- Reserved 16: BinaryU
  if show.padding then
    index, reserved_16 = miax_miaxoptions_ais_mach_v2_6_b.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + miax_miaxoptions_ais_mach_v2_6_b.reserved_16.size
  end

  return index
end

-- Dissect: Theoretical Settlement Price Notification Message
miax_miaxoptions_ais_mach_v2_6_b.theoretical_settlement_price_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.theoretical_settlement_price_notification_message, buffer(offset, 0))
    local index = miax_miaxoptions_ais_mach_v2_6_b.theoretical_settlement_price_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_ais_mach_v2_6_b.theoretical_settlement_price_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_ais_mach_v2_6_b.theoretical_settlement_price_notification_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Theoretical Settlement Reference Price Notification Message: This message format will be used to
-- notify firms of the current state and Theoretical Settlement Reference Price (TSRP) or Final
-- Settlement Reference Price (FSRP) of each option involved in settlement, on the settlement day,
-- until the Final Settlement Price is determined.

miax_miaxoptions_ais_mach_v2_6_b.theoretical_settlement_reference_price_notification_message = {}

-- Size: Theoretical Settlement Reference Price Notification Message
miax_miaxoptions_ais_mach_v2_6_b.theoretical_settlement_reference_price_notification_message.size =
  miax_miaxoptions_ais_mach_v2_6_b.nanoseconds.size + 
  miax_miaxoptions_ais_mach_v2_6_b.product_id.size + 
  miax_miaxoptions_ais_mach_v2_6_b.underlying_symbol.size + 
  miax_miaxoptions_ais_mach_v2_6_b.security_symbol.size + 
  miax_miaxoptions_ais_mach_v2_6_b.expiration_date.size + 
  miax_miaxoptions_ais_mach_v2_6_b.strike_price.size + 
  miax_miaxoptions_ais_mach_v2_6_b.call_or_put.size + 
  miax_miaxoptions_ais_mach_v2_6_b.option_state.size + 
  miax_miaxoptions_ais_mach_v2_6_b.prior_day_reference_price.size + 
  miax_miaxoptions_ais_mach_v2_6_b.settlement_reference_price.size + 
  miax_miaxoptions_ais_mach_v2_6_b.settlement_reference_price_type.size + 
  miax_miaxoptions_ais_mach_v2_6_b.sao_buy_quantity_1.size + 
  miax_miaxoptions_ais_mach_v2_6_b.sao_sell_quantity_1.size + 
  miax_miaxoptions_ais_mach_v2_6_b.sao_buy_quantity_2.size + 
  miax_miaxoptions_ais_mach_v2_6_b.sao_sell_quantity_2.size + 
  miax_miaxoptions_ais_mach_v2_6_b.non_sao_buy_quantity.size + 
  miax_miaxoptions_ais_mach_v2_6_b.non_sao_sell_quantity.size + 
  miax_miaxoptions_ais_mach_v2_6_b.total_buy_quantity.size + 
  miax_miaxoptions_ais_mach_v2_6_b.total_sell_quantity.size + 
  miax_miaxoptions_ais_mach_v2_6_b.imbalance_side.size + 
  miax_miaxoptions_ais_mach_v2_6_b.imbalance_quantity_unsigned.size + 
  miax_miaxoptions_ais_mach_v2_6_b.must_fill_quantity.size + 
  miax_miaxoptions_ais_mach_v2_6_b.matched_quantity.size + 
  miax_miaxoptions_ais_mach_v2_6_b.opening_condition.size + 
  miax_miaxoptions_ais_mach_v2_6_b.mbb.size + 
  miax_miaxoptions_ais_mach_v2_6_b.mbo.size + 
  miax_miaxoptions_ais_mach_v2_6_b.reserved_8.size

-- Display: Theoretical Settlement Reference Price Notification Message
miax_miaxoptions_ais_mach_v2_6_b.theoretical_settlement_reference_price_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Theoretical Settlement Reference Price Notification Message
miax_miaxoptions_ais_mach_v2_6_b.theoretical_settlement_reference_price_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_ais_mach_v2_6_b.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_miaxoptions_ais_mach_v2_6_b.product_id.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_miaxoptions_ais_mach_v2_6_b.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = miax_miaxoptions_ais_mach_v2_6_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Expiration Date: Alphanumeric
  index, expiration_date = miax_miaxoptions_ais_mach_v2_6_b.expiration_date.dissect(buffer, index, packet, parent)

  -- Strike Price: BinaryPrc4U
  index, strike_price = miax_miaxoptions_ais_mach_v2_6_b.strike_price.dissect(buffer, index, packet, parent)

  -- Call Or Put: Alphanumeric
  index, call_or_put = miax_miaxoptions_ais_mach_v2_6_b.call_or_put.dissect(buffer, index, packet, parent)

  -- Option State: Alphanumeric
  index, option_state = miax_miaxoptions_ais_mach_v2_6_b.option_state.dissect(buffer, index, packet, parent)

  -- Prior Day Reference Price: BinaryPrc4U
  index, prior_day_reference_price = miax_miaxoptions_ais_mach_v2_6_b.prior_day_reference_price.dissect(buffer, index, packet, parent)

  -- Settlement Reference Price: BinaryPrc4U
  index, settlement_reference_price = miax_miaxoptions_ais_mach_v2_6_b.settlement_reference_price.dissect(buffer, index, packet, parent)

  -- Settlement Reference Price Type: Alphanumeric
  index, settlement_reference_price_type = miax_miaxoptions_ais_mach_v2_6_b.settlement_reference_price_type.dissect(buffer, index, packet, parent)

  -- Sao Buy Quantity 1: BinaryU
  index, sao_buy_quantity_1 = miax_miaxoptions_ais_mach_v2_6_b.sao_buy_quantity_1.dissect(buffer, index, packet, parent)

  -- Sao Sell Quantity 1: BinaryU
  index, sao_sell_quantity_1 = miax_miaxoptions_ais_mach_v2_6_b.sao_sell_quantity_1.dissect(buffer, index, packet, parent)

  -- Sao Buy Quantity 2: BinaryU
  index, sao_buy_quantity_2 = miax_miaxoptions_ais_mach_v2_6_b.sao_buy_quantity_2.dissect(buffer, index, packet, parent)

  -- Sao Sell Quantity 2: BinaryU
  index, sao_sell_quantity_2 = miax_miaxoptions_ais_mach_v2_6_b.sao_sell_quantity_2.dissect(buffer, index, packet, parent)

  -- Non Sao Buy Quantity: BinaryU
  index, non_sao_buy_quantity = miax_miaxoptions_ais_mach_v2_6_b.non_sao_buy_quantity.dissect(buffer, index, packet, parent)

  -- Non Sao Sell Quantity: BinaryU
  index, non_sao_sell_quantity = miax_miaxoptions_ais_mach_v2_6_b.non_sao_sell_quantity.dissect(buffer, index, packet, parent)

  -- Total Buy Quantity: BinaryU
  index, total_buy_quantity = miax_miaxoptions_ais_mach_v2_6_b.total_buy_quantity.dissect(buffer, index, packet, parent)

  -- Total Sell Quantity: BinaryU
  index, total_sell_quantity = miax_miaxoptions_ais_mach_v2_6_b.total_sell_quantity.dissect(buffer, index, packet, parent)

  -- Imbalance Side: Alphanumeric
  index, imbalance_side = miax_miaxoptions_ais_mach_v2_6_b.imbalance_side.dissect(buffer, index, packet, parent)

  -- Imbalance Quantity Unsigned: BinaryU
  index, imbalance_quantity_unsigned = miax_miaxoptions_ais_mach_v2_6_b.imbalance_quantity_unsigned.dissect(buffer, index, packet, parent)

  -- Must Fill Quantity: BinaryU
  index, must_fill_quantity = miax_miaxoptions_ais_mach_v2_6_b.must_fill_quantity.dissect(buffer, index, packet, parent)

  -- Matched Quantity: BinaryU
  index, matched_quantity = miax_miaxoptions_ais_mach_v2_6_b.matched_quantity.dissect(buffer, index, packet, parent)

  -- Opening Condition: Alphanumeric
  index, opening_condition = miax_miaxoptions_ais_mach_v2_6_b.opening_condition.dissect(buffer, index, packet, parent)

  -- Mbb: BinaryPrc4U
  index, mbb = miax_miaxoptions_ais_mach_v2_6_b.mbb.dissect(buffer, index, packet, parent)

  -- Mbo: BinaryPrc4U
  index, mbo = miax_miaxoptions_ais_mach_v2_6_b.mbo.dissect(buffer, index, packet, parent)

  -- Reserved 8: BinaryU
  if show.padding then
    index, reserved_8 = miax_miaxoptions_ais_mach_v2_6_b.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + miax_miaxoptions_ais_mach_v2_6_b.reserved_8.size
  end

  return index
end

-- Dissect: Theoretical Settlement Reference Price Notification Message
miax_miaxoptions_ais_mach_v2_6_b.theoretical_settlement_reference_price_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.theoretical_settlement_reference_price_notification_message, buffer(offset, 0))
    local index = miax_miaxoptions_ais_mach_v2_6_b.theoretical_settlement_reference_price_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_ais_mach_v2_6_b.theoretical_settlement_reference_price_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_ais_mach_v2_6_b.theoretical_settlement_reference_price_notification_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Underlying Trading Status Notification Message: This message format will be used to notify firms
-- of changes to the trading status of all the options of an underlying.

miax_miaxoptions_ais_mach_v2_6_b.underlying_trading_status_notification_message = {}

-- Size: Underlying Trading Status Notification Message
miax_miaxoptions_ais_mach_v2_6_b.underlying_trading_status_notification_message.size =
  miax_miaxoptions_ais_mach_v2_6_b.nanoseconds.size + 
  miax_miaxoptions_ais_mach_v2_6_b.underlying_symbol.size + 
  miax_miaxoptions_ais_mach_v2_6_b.trading_status.size + 
  miax_miaxoptions_ais_mach_v2_6_b.event_reason.size + 
  miax_miaxoptions_ais_mach_v2_6_b.expected_event_time_seconds_part.size + 
  miax_miaxoptions_ais_mach_v2_6_b.expected_event_time_nano_seconds_part.size

-- Display: Underlying Trading Status Notification Message
miax_miaxoptions_ais_mach_v2_6_b.underlying_trading_status_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Underlying Trading Status Notification Message
miax_miaxoptions_ais_mach_v2_6_b.underlying_trading_status_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_ais_mach_v2_6_b.timestamp.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_miaxoptions_ais_mach_v2_6_b.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Trading Status: Alphanumeric
  index, trading_status = miax_miaxoptions_ais_mach_v2_6_b.trading_status.dissect(buffer, index, packet, parent)

  -- Event Reason: Alphanumeric
  index, event_reason = miax_miaxoptions_ais_mach_v2_6_b.event_reason.dissect(buffer, index, packet, parent)

  -- Expected Event Time Seconds Part: SecTime
  index, expected_event_time_seconds_part = miax_miaxoptions_ais_mach_v2_6_b.expected_event_time_seconds_part.dissect(buffer, index, packet, parent)

  -- Expected Event Time Nano Seconds Part: BinaryU
  index, expected_event_time_nano_seconds_part = miax_miaxoptions_ais_mach_v2_6_b.expected_event_time_nano_seconds_part.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Underlying Trading Status Notification Message
miax_miaxoptions_ais_mach_v2_6_b.underlying_trading_status_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.underlying_trading_status_notification_message, buffer(offset, 0))
    local index = miax_miaxoptions_ais_mach_v2_6_b.underlying_trading_status_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_ais_mach_v2_6_b.underlying_trading_status_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_ais_mach_v2_6_b.underlying_trading_status_notification_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Complex Liquidity Seeking Event Notification Message: This is the message format that will be
-- used to disseminate information each time a Liquidity seeking event (defined in Event Type field
-- below) starts at MIAX

miax_miaxoptions_ais_mach_v2_6_b.complex_liquidity_seeking_event_notification_message = {}

-- Size: Complex Liquidity Seeking Event Notification Message
miax_miaxoptions_ais_mach_v2_6_b.complex_liquidity_seeking_event_notification_message.size =
  miax_miaxoptions_ais_mach_v2_6_b.nanoseconds.size + 
  miax_miaxoptions_ais_mach_v2_6_b.strategy_id.size + 
  miax_miaxoptions_ais_mach_v2_6_b.event_type.size + 
  miax_miaxoptions_ais_mach_v2_6_b.event_id.size + 
  miax_miaxoptions_ais_mach_v2_6_b.side.size + 
  miax_miaxoptions_ais_mach_v2_6_b.price_long.size + 
  miax_miaxoptions_ais_mach_v2_6_b.matched_quantity.size + 
  miax_miaxoptions_ais_mach_v2_6_b.imbalance_quantity_signed.size + 
  miax_miaxoptions_ais_mach_v2_6_b.attributable_id.size + 
  miax_miaxoptions_ais_mach_v2_6_b.origin.size + 
  miax_miaxoptions_ais_mach_v2_6_b.reserved_7.size

-- Display: Complex Liquidity Seeking Event Notification Message
miax_miaxoptions_ais_mach_v2_6_b.complex_liquidity_seeking_event_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Liquidity Seeking Event Notification Message
miax_miaxoptions_ais_mach_v2_6_b.complex_liquidity_seeking_event_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_ais_mach_v2_6_b.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: BinaryU
  index, strategy_id = miax_miaxoptions_ais_mach_v2_6_b.strategy_id.dissect(buffer, index, packet, parent)

  -- Event Type: Alphanumeric
  index, event_type = miax_miaxoptions_ais_mach_v2_6_b.event_type.dissect(buffer, index, packet, parent)

  -- Event Id: BinaryU
  index, event_id = miax_miaxoptions_ais_mach_v2_6_b.event_id.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = miax_miaxoptions_ais_mach_v2_6_b.side.dissect(buffer, index, packet, parent)

  -- Price Long: BinaryPrc4S
  index, price_long = miax_miaxoptions_ais_mach_v2_6_b.price_long.dissect(buffer, index, packet, parent)

  -- Matched Quantity: BinaryU
  index, matched_quantity = miax_miaxoptions_ais_mach_v2_6_b.matched_quantity.dissect(buffer, index, packet, parent)

  -- Imbalance Quantity Signed: BinaryS
  index, imbalance_quantity_signed = miax_miaxoptions_ais_mach_v2_6_b.imbalance_quantity_signed.dissect(buffer, index, packet, parent)

  -- Attributable Id: Alphanumeric
  index, attributable_id = miax_miaxoptions_ais_mach_v2_6_b.attributable_id.dissect(buffer, index, packet, parent)

  -- Origin: Alphanumeric
  index, origin = miax_miaxoptions_ais_mach_v2_6_b.origin.dissect(buffer, index, packet, parent)

  -- Reserved 7: BinaryU
  if show.padding then
    index, reserved_7 = miax_miaxoptions_ais_mach_v2_6_b.reserved_7.dissect(buffer, index, packet, parent)
  else
    index = index + miax_miaxoptions_ais_mach_v2_6_b.reserved_7.size
  end

  return index
end

-- Dissect: Complex Liquidity Seeking Event Notification Message
miax_miaxoptions_ais_mach_v2_6_b.complex_liquidity_seeking_event_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.complex_liquidity_seeking_event_notification_message, buffer(offset, 0))
    local index = miax_miaxoptions_ais_mach_v2_6_b.complex_liquidity_seeking_event_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_ais_mach_v2_6_b.complex_liquidity_seeking_event_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_ais_mach_v2_6_b.complex_liquidity_seeking_event_notification_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Simple Liquidity Seeking Event Notification Message: This is the message format that will be used
-- to disseminate information each time a Liquidity seeking event (defined in Event Type field
-- below) starts at MIAX.

miax_miaxoptions_ais_mach_v2_6_b.simple_liquidity_seeking_event_notification_message = {}

-- Size: Simple Liquidity Seeking Event Notification Message
miax_miaxoptions_ais_mach_v2_6_b.simple_liquidity_seeking_event_notification_message.size =
  miax_miaxoptions_ais_mach_v2_6_b.nanoseconds.size + 
  miax_miaxoptions_ais_mach_v2_6_b.product_id.size + 
  miax_miaxoptions_ais_mach_v2_6_b.event_type.size + 
  miax_miaxoptions_ais_mach_v2_6_b.event_id.size + 
  miax_miaxoptions_ais_mach_v2_6_b.price_short.size + 
  miax_miaxoptions_ais_mach_v2_6_b.imbalance_side.size + 
  miax_miaxoptions_ais_mach_v2_6_b.quantity_1.size + 
  miax_miaxoptions_ais_mach_v2_6_b.quantity_2.size + 
  miax_miaxoptions_ais_mach_v2_6_b.quantity_3.size + 
  miax_miaxoptions_ais_mach_v2_6_b.quantity_4.size + 
  miax_miaxoptions_ais_mach_v2_6_b.attributable_id.size + 
  miax_miaxoptions_ais_mach_v2_6_b.origin.size + 
  miax_miaxoptions_ais_mach_v2_6_b.reserved_7.size

-- Display: Simple Liquidity Seeking Event Notification Message
miax_miaxoptions_ais_mach_v2_6_b.simple_liquidity_seeking_event_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Simple Liquidity Seeking Event Notification Message
miax_miaxoptions_ais_mach_v2_6_b.simple_liquidity_seeking_event_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_ais_mach_v2_6_b.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_miaxoptions_ais_mach_v2_6_b.product_id.dissect(buffer, index, packet, parent)

  -- Event Type: Alphanumeric
  index, event_type = miax_miaxoptions_ais_mach_v2_6_b.event_type.dissect(buffer, index, packet, parent)

  -- Event Id: BinaryU
  index, event_id = miax_miaxoptions_ais_mach_v2_6_b.event_id.dissect(buffer, index, packet, parent)

  -- Price Short: BinaryPrc4U
  index, price_short = miax_miaxoptions_ais_mach_v2_6_b.price_short.dissect(buffer, index, packet, parent)

  -- Imbalance Side: Alphanumeric
  index, imbalance_side = miax_miaxoptions_ais_mach_v2_6_b.imbalance_side.dissect(buffer, index, packet, parent)

  -- Quantity 1: BinaryU
  index, quantity_1 = miax_miaxoptions_ais_mach_v2_6_b.quantity_1.dissect(buffer, index, packet, parent)

  -- Quantity 2: BinaryU
  index, quantity_2 = miax_miaxoptions_ais_mach_v2_6_b.quantity_2.dissect(buffer, index, packet, parent)

  -- Quantity 3: BinaryU
  index, quantity_3 = miax_miaxoptions_ais_mach_v2_6_b.quantity_3.dissect(buffer, index, packet, parent)

  -- Quantity 4: BinaryU
  index, quantity_4 = miax_miaxoptions_ais_mach_v2_6_b.quantity_4.dissect(buffer, index, packet, parent)

  -- Attributable Id: Alphanumeric
  index, attributable_id = miax_miaxoptions_ais_mach_v2_6_b.attributable_id.dissect(buffer, index, packet, parent)

  -- Origin: Alphanumeric
  index, origin = miax_miaxoptions_ais_mach_v2_6_b.origin.dissect(buffer, index, packet, parent)

  -- Reserved 7: BinaryU
  if show.padding then
    index, reserved_7 = miax_miaxoptions_ais_mach_v2_6_b.reserved_7.dissect(buffer, index, packet, parent)
  else
    index = index + miax_miaxoptions_ais_mach_v2_6_b.reserved_7.size
  end

  return index
end

-- Dissect: Simple Liquidity Seeking Event Notification Message
miax_miaxoptions_ais_mach_v2_6_b.simple_liquidity_seeking_event_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.simple_liquidity_seeking_event_notification_message, buffer(offset, 0))
    local index = miax_miaxoptions_ais_mach_v2_6_b.simple_liquidity_seeking_event_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_ais_mach_v2_6_b.simple_liquidity_seeking_event_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_ais_mach_v2_6_b.simple_liquidity_seeking_event_notification_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- System State Message: This message format is used to notify the firms of the state changes of the
-- system. This is a notification that applies to each Underlying group. Firms can use notifications
-- as triggers in their system to ensure electronic synchronization of systems.

miax_miaxoptions_ais_mach_v2_6_b.system_state_message = {}

-- Size: System State Message
miax_miaxoptions_ais_mach_v2_6_b.system_state_message.size =
  miax_miaxoptions_ais_mach_v2_6_b.nanoseconds.size + 
  miax_miaxoptions_ais_mach_v2_6_b.ais_version.size + 
  miax_miaxoptions_ais_mach_v2_6_b.session_id.size + 
  miax_miaxoptions_ais_mach_v2_6_b.system_status.size

-- Display: System State Message
miax_miaxoptions_ais_mach_v2_6_b.system_state_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System State Message
miax_miaxoptions_ais_mach_v2_6_b.system_state_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_ais_mach_v2_6_b.timestamp.dissect(buffer, index, packet, parent)

  -- Ais Version: Alphanumeric
  index, ais_version = miax_miaxoptions_ais_mach_v2_6_b.ais_version.dissect(buffer, index, packet, parent)

  -- Session Id: BinaryU
  index, session_id = miax_miaxoptions_ais_mach_v2_6_b.session_id.dissect(buffer, index, packet, parent)

  -- System Status: Alphanumeric
  index, system_status = miax_miaxoptions_ais_mach_v2_6_b.system_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System State Message
miax_miaxoptions_ais_mach_v2_6_b.system_state_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.system_state_message, buffer(offset, 0))
    local index = miax_miaxoptions_ais_mach_v2_6_b.system_state_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_ais_mach_v2_6_b.system_state_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_ais_mach_v2_6_b.system_state_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Leg Definition: Complex Strategy Number of Legs

miax_miaxoptions_ais_mach_v2_6_b.leg_definition = {}

-- Size: Leg Definition
miax_miaxoptions_ais_mach_v2_6_b.leg_definition.size =
  miax_miaxoptions_ais_mach_v2_6_b.product_id.size + 
  miax_miaxoptions_ais_mach_v2_6_b.leg_ratio_qty.size + 
  miax_miaxoptions_ais_mach_v2_6_b.leg_side.size + 
  miax_miaxoptions_ais_mach_v2_6_b.reserved_8.size

-- Display: Leg Definition
miax_miaxoptions_ais_mach_v2_6_b.leg_definition.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Leg Definition
miax_miaxoptions_ais_mach_v2_6_b.leg_definition.fields = function(buffer, offset, packet, parent, leg_definition_index)
  local index = offset

  -- Implicit Leg Definition Index
  if leg_definition_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.leg_definition_index, leg_definition_index)
    tree.set_generated(iteration)
  end

  -- Product Id: BinaryU
  index, product_id = miax_miaxoptions_ais_mach_v2_6_b.product_id.dissect(buffer, index, packet, parent)

  -- Leg Ratio Qty: BinaryU
  index, leg_ratio_qty = miax_miaxoptions_ais_mach_v2_6_b.leg_ratio_qty.dissect(buffer, index, packet, parent)

  -- Leg Side: Alphanumeric
  index, leg_side = miax_miaxoptions_ais_mach_v2_6_b.leg_side.dissect(buffer, index, packet, parent)

  -- Reserved 8: BinaryU
  if show.padding then
    index, reserved_8 = miax_miaxoptions_ais_mach_v2_6_b.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + miax_miaxoptions_ais_mach_v2_6_b.reserved_8.size
  end

  return index
end

-- Dissect: Leg Definition
miax_miaxoptions_ais_mach_v2_6_b.leg_definition.dissect = function(buffer, offset, packet, parent, leg_definition_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.leg_definition, buffer(offset, 0))
    local index = miax_miaxoptions_ais_mach_v2_6_b.leg_definition.fields(buffer, offset, packet, parent, leg_definition_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_ais_mach_v2_6_b.leg_definition.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_ais_mach_v2_6_b.leg_definition.fields(buffer, offset, packet, parent, leg_definition_index)
  end
end

-----------------------------------------------------------------------
-- Complex Strategy Definition Update Message: This is the message format that will be used to
-- disseminate stock option strategies traded on MIAX for the current session.

miax_miaxoptions_ais_mach_v2_6_b.complex_strategy_definition_update_message = {}

-- Calculate size of: Complex Strategy Definition Update Message
miax_miaxoptions_ais_mach_v2_6_b.complex_strategy_definition_update_message.size = function(buffer, offset)
  local index = 0

  index = index + miax_miaxoptions_ais_mach_v2_6_b.nanoseconds.size

  index = index + miax_miaxoptions_ais_mach_v2_6_b.strategy_id.size

  index = index + miax_miaxoptions_ais_mach_v2_6_b.underlying_symbol.size

  index = index + miax_miaxoptions_ais_mach_v2_6_b.active_on_miax.size

  index = index + miax_miaxoptions_ais_mach_v2_6_b.reserved_1.size

  index = index + miax_miaxoptions_ais_mach_v2_6_b.update_reason.size

  index = index + miax_miaxoptions_ais_mach_v2_6_b.reserved_10.size

  index = index + miax_miaxoptions_ais_mach_v2_6_b.number_of_legs.size

  -- Calculate field size from count
  local leg_definition_count = buffer(offset + index - 1, 1):uint()
  index = index + leg_definition_count * 15

  return index
end

-- Display: Complex Strategy Definition Update Message
miax_miaxoptions_ais_mach_v2_6_b.complex_strategy_definition_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Strategy Definition Update Message
miax_miaxoptions_ais_mach_v2_6_b.complex_strategy_definition_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_ais_mach_v2_6_b.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: BinaryU
  index, strategy_id = miax_miaxoptions_ais_mach_v2_6_b.strategy_id.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_miaxoptions_ais_mach_v2_6_b.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Active On Miax: Alphanumeric
  index, active_on_miax = miax_miaxoptions_ais_mach_v2_6_b.active_on_miax.dissect(buffer, index, packet, parent)

  -- Reserved 1: BinaryU
  if show.padding then
    index, reserved_1 = miax_miaxoptions_ais_mach_v2_6_b.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + miax_miaxoptions_ais_mach_v2_6_b.reserved_1.size
  end

  -- Update Reason: Alphanumeric
  index, update_reason = miax_miaxoptions_ais_mach_v2_6_b.update_reason.dissect(buffer, index, packet, parent)

  -- Reserved 10: BinaryU
  if show.padding then
    index, reserved_10 = miax_miaxoptions_ais_mach_v2_6_b.reserved_10.dissect(buffer, index, packet, parent)
  else
    index = index + miax_miaxoptions_ais_mach_v2_6_b.reserved_10.size
  end

  -- Number Of Legs: BinaryU
  index, number_of_legs = miax_miaxoptions_ais_mach_v2_6_b.number_of_legs.dissect(buffer, index, packet, parent)

  -- Repeating: Leg Definition
  for leg_definition_index = 1, number_of_legs do
    index, leg_definition = miax_miaxoptions_ais_mach_v2_6_b.leg_definition.dissect(buffer, index, packet, parent, leg_definition_index)
  end

  return index
end

-- Dissect: Complex Strategy Definition Update Message
miax_miaxoptions_ais_mach_v2_6_b.complex_strategy_definition_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.complex_strategy_definition_update_message, buffer(offset, 0))
    local index = miax_miaxoptions_ais_mach_v2_6_b.complex_strategy_definition_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_ais_mach_v2_6_b.complex_strategy_definition_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_ais_mach_v2_6_b.complex_strategy_definition_update_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Simple Series Update Message: This is the message format that will be used to disseminate all
-- Option series traded on MIAX for the current session.

miax_miaxoptions_ais_mach_v2_6_b.simple_series_update_message = {}

-- Size: Simple Series Update Message
miax_miaxoptions_ais_mach_v2_6_b.simple_series_update_message.size =
  miax_miaxoptions_ais_mach_v2_6_b.nanoseconds.size + 
  miax_miaxoptions_ais_mach_v2_6_b.product_id.size + 
  miax_miaxoptions_ais_mach_v2_6_b.underlying_symbol.size + 
  miax_miaxoptions_ais_mach_v2_6_b.security_symbol.size + 
  miax_miaxoptions_ais_mach_v2_6_b.expiration_date.size + 
  miax_miaxoptions_ais_mach_v2_6_b.strike_price.size + 
  miax_miaxoptions_ais_mach_v2_6_b.call_or_put.size + 
  miax_miaxoptions_ais_mach_v2_6_b.opening_time.size + 
  miax_miaxoptions_ais_mach_v2_6_b.closing_time.size + 
  miax_miaxoptions_ais_mach_v2_6_b.restricted_option.size + 
  miax_miaxoptions_ais_mach_v2_6_b.long_term_option.size + 
  miax_miaxoptions_ais_mach_v2_6_b.active_on_miax.size + 
  miax_miaxoptions_ais_mach_v2_6_b.miax_bbo_posting_increment_indicator.size + 
  miax_miaxoptions_ais_mach_v2_6_b.liquidity_acceptance_increment_indicator.size + 
  miax_miaxoptions_ais_mach_v2_6_b.opening_underlying_market_code.size + 
  miax_miaxoptions_ais_mach_v2_6_b.priority_quote_width.size + 
  miax_miaxoptions_ais_mach_v2_6_b.reserved_8.size

-- Display: Simple Series Update Message
miax_miaxoptions_ais_mach_v2_6_b.simple_series_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Simple Series Update Message
miax_miaxoptions_ais_mach_v2_6_b.simple_series_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_ais_mach_v2_6_b.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_miaxoptions_ais_mach_v2_6_b.product_id.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_miaxoptions_ais_mach_v2_6_b.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = miax_miaxoptions_ais_mach_v2_6_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Expiration Date: Alphanumeric
  index, expiration_date = miax_miaxoptions_ais_mach_v2_6_b.expiration_date.dissect(buffer, index, packet, parent)

  -- Strike Price: BinaryPrc4U
  index, strike_price = miax_miaxoptions_ais_mach_v2_6_b.strike_price.dissect(buffer, index, packet, parent)

  -- Call Or Put: Alphanumeric
  index, call_or_put = miax_miaxoptions_ais_mach_v2_6_b.call_or_put.dissect(buffer, index, packet, parent)

  -- Opening Time: Alphanumeric
  index, opening_time = miax_miaxoptions_ais_mach_v2_6_b.opening_time.dissect(buffer, index, packet, parent)

  -- Closing Time: Alphanumeric
  index, closing_time = miax_miaxoptions_ais_mach_v2_6_b.closing_time.dissect(buffer, index, packet, parent)

  -- Restricted Option: Alphanumeric
  index, restricted_option = miax_miaxoptions_ais_mach_v2_6_b.restricted_option.dissect(buffer, index, packet, parent)

  -- Long Term Option: Alphanumeric
  index, long_term_option = miax_miaxoptions_ais_mach_v2_6_b.long_term_option.dissect(buffer, index, packet, parent)

  -- Active On Miax: Alphanumeric
  index, active_on_miax = miax_miaxoptions_ais_mach_v2_6_b.active_on_miax.dissect(buffer, index, packet, parent)

  -- Miax Bbo Posting Increment Indicator: Alphanumeric
  index, miax_bbo_posting_increment_indicator = miax_miaxoptions_ais_mach_v2_6_b.miax_bbo_posting_increment_indicator.dissect(buffer, index, packet, parent)

  -- Liquidity Acceptance Increment Indicator: Alphanumeric
  index, liquidity_acceptance_increment_indicator = miax_miaxoptions_ais_mach_v2_6_b.liquidity_acceptance_increment_indicator.dissect(buffer, index, packet, parent)

  -- Opening Underlying Market Code: Alphanumeric
  index, opening_underlying_market_code = miax_miaxoptions_ais_mach_v2_6_b.opening_underlying_market_code.dissect(buffer, index, packet, parent)

  -- Priority Quote Width: BinaryPrc4U
  index, priority_quote_width = miax_miaxoptions_ais_mach_v2_6_b.priority_quote_width.dissect(buffer, index, packet, parent)

  -- Reserved 8: BinaryU
  if show.padding then
    index, reserved_8 = miax_miaxoptions_ais_mach_v2_6_b.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + miax_miaxoptions_ais_mach_v2_6_b.reserved_8.size
  end

  return index
end

-- Dissect: Simple Series Update Message
miax_miaxoptions_ais_mach_v2_6_b.simple_series_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.simple_series_update_message, buffer(offset, 0))
    local index = miax_miaxoptions_ais_mach_v2_6_b.simple_series_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_ais_mach_v2_6_b.simple_series_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_ais_mach_v2_6_b.simple_series_update_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- System Time Message: This is the message format that will be used to disseminate the "seconds"
-- part of the timestamp that is applicable to all messages that are sent in the current second.

miax_miaxoptions_ais_mach_v2_6_b.system_time_message = {}

-- Size: System Time Message
miax_miaxoptions_ais_mach_v2_6_b.system_time_message.size =
  miax_miaxoptions_ais_mach_v2_6_b.seconds.size

-- Display: System Time Message
miax_miaxoptions_ais_mach_v2_6_b.system_time_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Time Message
miax_miaxoptions_ais_mach_v2_6_b.system_time_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: SecTime
  index, seconds = miax_miaxoptions_ais_mach_v2_6_b.seconds.dissect(buffer, index, packet, parent)

  -- Store Seconds Value
  miax_miaxoptions_ais_mach_v2_6_b.seconds.current = seconds

  if not packet.visited then
    miax_miaxoptions_ais_mach_v2_6_b.conversation.current.seconds.last = seconds
  end

  return index
end

-- Dissect: System Time Message
miax_miaxoptions_ais_mach_v2_6_b.system_time_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.system_time_message, buffer(offset, 0))
    local index = miax_miaxoptions_ais_mach_v2_6_b.system_time_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_ais_mach_v2_6_b.system_time_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_ais_mach_v2_6_b.system_time_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Data: Branch

miax_miaxoptions_ais_mach_v2_6_b.data = {}

-- Dispatch: Data
miax_miaxoptions_ais_mach_v2_6_b.data.dispatch = {
  ["1"] = miax_miaxoptions_ais_mach_v2_6_b.system_time_message.dissect,
  ["P"] = miax_miaxoptions_ais_mach_v2_6_b.simple_series_update_message.dissect,
  ["C"] = miax_miaxoptions_ais_mach_v2_6_b.complex_strategy_definition_update_message.dissect,
  ["S"] = miax_miaxoptions_ais_mach_v2_6_b.system_state_message.dissect,
  ["L"] = miax_miaxoptions_ais_mach_v2_6_b.simple_liquidity_seeking_event_notification_message.dissect,
  ["l"] = miax_miaxoptions_ais_mach_v2_6_b.complex_liquidity_seeking_event_notification_message.dissect,
  ["H"] = miax_miaxoptions_ais_mach_v2_6_b.underlying_trading_status_notification_message.dissect,
  ["M"] = miax_miaxoptions_ais_mach_v2_6_b.theoretical_settlement_reference_price_notification_message.dissect,
  ["N"] = miax_miaxoptions_ais_mach_v2_6_b.theoretical_settlement_price_notification_message.dissect,
}

-- Dissect: Data
miax_miaxoptions_ais_mach_v2_6_b.data.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = miax_miaxoptions_ais_mach_v2_6_b.data.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Application Message

miax_miaxoptions_ais_mach_v2_6_b.application_message = {}

-- Display: Application Message
miax_miaxoptions_ais_mach_v2_6_b.application_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Application Message
miax_miaxoptions_ais_mach_v2_6_b.application_message.fields = function(buffer, offset, packet, parent, size_of_application_message)
  local index = offset

  -- Message Type: 1 Byte Ascii String Enum with 9 values
  index, message_type = miax_miaxoptions_ais_mach_v2_6_b.message_type.dissect(buffer, index, packet, parent)

  -- Data: Runtime Type with 9 branches
  index = miax_miaxoptions_ais_mach_v2_6_b.data.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Application Message
miax_miaxoptions_ais_mach_v2_6_b.application_message.dissect = function(buffer, offset, packet, parent, size_of_application_message)
  local index = offset + size_of_application_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.application_message, buffer(offset, 0))
    local decoded, failure = pcall(miax_miaxoptions_ais_mach_v2_6_b.application_message.fields, bounded, offset, packet, parent, size_of_application_message)
    if not decoded then
      undecoded(failure, parent, omi_miax_miaxoptions_ais_mach_v2_6_b.experts.undecoded, "Application Message does not decode within its "..size_of_application_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_miaxoptions_ais_mach_v2_6_b.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Application Message reads "..(failure - offset).." of its "..size_of_application_message.." bytes")
    end
    tree.set_len(parent, size_of_application_message)
    local display = miax_miaxoptions_ais_mach_v2_6_b.application_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(miax_miaxoptions_ais_mach_v2_6_b.application_message.fields, bounded, offset, packet, parent, size_of_application_message)
    if not decoded then
      undecoded(failure, parent, omi_miax_miaxoptions_ais_mach_v2_6_b.experts.undecoded, "Application Message does not decode within its "..size_of_application_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_miaxoptions_ais_mach_v2_6_b.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Application Message reads "..(failure - offset).." of its "..size_of_application_message.." bytes")
    end

    return index
  end
end

-----------------------------------------------------------------------
-- Refresh Response Message: Sent by MIAX Options over the AIS Retransmission Interface (SesM
-- Unsequenced Data Packet) carrying one Application Message that satisfies a previous Refresh
-- Request.

miax_miaxoptions_ais_mach_v2_6_b.refresh_response_message = {}

-- Calculate size of: Refresh Response Message
miax_miaxoptions_ais_mach_v2_6_b.refresh_response_message.size = function(buffer, offset)
  local index = 0

  index = index + miax_miaxoptions_ais_mach_v2_6_b.sequence_number.size

  -- Parse runtime size of: Application Message
  local sesm_packet_length = buffer(offset + index - 12, 2):le_uint()
  index = index + sesm_packet_length - 10

  return index
end

-- Display: Refresh Response Message
miax_miaxoptions_ais_mach_v2_6_b.refresh_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Refresh Response Message
miax_miaxoptions_ais_mach_v2_6_b.refresh_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: BinaryU
  index, sequence_number = miax_miaxoptions_ais_mach_v2_6_b.sequence_number.dissect(buffer, index, packet, parent)

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 4, 2):le_uint()

  -- Runtime Size Of: Application Message
  local size_of_application_message = sesm_packet_length - 10

  -- Application Message: Struct of 2 fields
  index, application_message = miax_miaxoptions_ais_mach_v2_6_b.application_message.dissect(buffer, index, packet, parent, size_of_application_message)

  return index
end

-- Dissect: Refresh Response Message
miax_miaxoptions_ais_mach_v2_6_b.refresh_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.refresh_response_message, buffer(offset, 0))
    local index = miax_miaxoptions_ais_mach_v2_6_b.refresh_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_ais_mach_v2_6_b.refresh_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_ais_mach_v2_6_b.refresh_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Refresh Data: Branch

miax_miaxoptions_ais_mach_v2_6_b.refresh_data = {}

-- Dissect: Refresh Data
miax_miaxoptions_ais_mach_v2_6_b.refresh_data.dissect = function(buffer, offset, packet, parent, sesm_packet_length)
  -- Dissect Refresh Response Message
  if sesm_packet_length > 3 then
    return miax_miaxoptions_ais_mach_v2_6_b.refresh_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Refresh Request Message
  if sesm_packet_length == 3 then
    return miax_miaxoptions_ais_mach_v2_6_b.refresh_request_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Refresh Message: A Refresh Request from the firm or a Refresh Response from the exchange

miax_miaxoptions_ais_mach_v2_6_b.refresh_message = {}

-- Calculate size of: Refresh Message
miax_miaxoptions_ais_mach_v2_6_b.refresh_message.size = function(buffer, offset)
  local index = 0

  -- Calculate runtime size of Refresh Data field
  local refresh_data_offset = offset + index
  local refresh_data_type = buffer(refresh_data_offset - 4, 2):le_uint()
  index = index + miax_miaxoptions_ais_mach_v2_6_b.refresh_data.size(buffer, refresh_data_offset, refresh_data_type)

  return index
end

-- Display: Refresh Message
miax_miaxoptions_ais_mach_v2_6_b.refresh_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Refresh Message
miax_miaxoptions_ais_mach_v2_6_b.refresh_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 4, 2):le_uint()

  -- Refresh Data: Runtime Type with 2 branches
  index = miax_miaxoptions_ais_mach_v2_6_b.refresh_data.dissect(buffer, index, packet, parent, sesm_packet_length)

  return index
end

-- Dissect: Refresh Message
miax_miaxoptions_ais_mach_v2_6_b.refresh_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.refresh_message, buffer(offset, 0))
    local index = miax_miaxoptions_ais_mach_v2_6_b.refresh_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    if length == 0 then
      parent:set_hidden(true)
    end
    local display = miax_miaxoptions_ais_mach_v2_6_b.refresh_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_ais_mach_v2_6_b.refresh_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- End Of Refresh Notification Message: Sent by MIAX Options over the AIS Retransmission Interface
-- (SesM Unsequenced Data Packet) when the refresh response is complete.

miax_miaxoptions_ais_mach_v2_6_b.end_of_refresh_notification_message = {}

-- Size: End Of Refresh Notification Message
miax_miaxoptions_ais_mach_v2_6_b.end_of_refresh_notification_message.size =
  miax_miaxoptions_ais_mach_v2_6_b.refresh_message_type.size

-- Display: End Of Refresh Notification Message
miax_miaxoptions_ais_mach_v2_6_b.end_of_refresh_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Refresh Notification Message
miax_miaxoptions_ais_mach_v2_6_b.end_of_refresh_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Refresh Message Type: Alphanumeric
  index, refresh_message_type = miax_miaxoptions_ais_mach_v2_6_b.refresh_message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Refresh Notification Message
miax_miaxoptions_ais_mach_v2_6_b.end_of_refresh_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.end_of_refresh_notification_message, buffer(offset, 0))
    local index = miax_miaxoptions_ais_mach_v2_6_b.end_of_refresh_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_ais_mach_v2_6_b.end_of_refresh_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_ais_mach_v2_6_b.end_of_refresh_notification_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Unsequenced Message: Branch

miax_miaxoptions_ais_mach_v2_6_b.unsequenced_message = {}

-- Dispatch: Unsequenced Message
miax_miaxoptions_ais_mach_v2_6_b.unsequenced_message.dispatch = {
  ["E"] = miax_miaxoptions_ais_mach_v2_6_b.end_of_refresh_notification_message.dissect,
  ["R"] = miax_miaxoptions_ais_mach_v2_6_b.refresh_message.dissect,
}

-- Dissect: Unsequenced Message
miax_miaxoptions_ais_mach_v2_6_b.unsequenced_message.dissect = function(buffer, offset, packet, parent, unsequenced_message_type)
  local dissect = miax_miaxoptions_ais_mach_v2_6_b.unsequenced_message.dispatch[unsequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Unsequenced Data Packet: Each unsequenced data packet carries one unsequenced message from the
-- higher-level protocol

miax_miaxoptions_ais_mach_v2_6_b.unsequenced_data_packet = {}

-- Read runtime size of: Unsequenced Data Packet
miax_miaxoptions_ais_mach_v2_6_b.unsequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 3, 2):le_uint()

  return sesm_packet_length - 1
end

-- Display: Unsequenced Data Packet
miax_miaxoptions_ais_mach_v2_6_b.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
miax_miaxoptions_ais_mach_v2_6_b.unsequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local index = offset

  -- Unsequenced Message Type: 1 Byte Ascii String Enum with 2 values
  index, unsequenced_message_type = miax_miaxoptions_ais_mach_v2_6_b.unsequenced_message_type.dissect(buffer, index, packet, parent)

  -- Unsequenced Message: Runtime Type with 2 branches
  index = miax_miaxoptions_ais_mach_v2_6_b.unsequenced_message.dissect(buffer, index, packet, parent, unsequenced_message_type)

  return index
end

-- Dissect: Unsequenced Data Packet
miax_miaxoptions_ais_mach_v2_6_b.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local size_of_unsequenced_data_packet = miax_miaxoptions_ais_mach_v2_6_b.unsequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_unsequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.unsequenced_data_packet, buffer(offset, 0))
    local current = miax_miaxoptions_ais_mach_v2_6_b.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
    tree.set_len(parent, size_of_unsequenced_data_packet)
    local display = miax_miaxoptions_ais_mach_v2_6_b.unsequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    miax_miaxoptions_ais_mach_v2_6_b.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)

    return index
  end
end

-----------------------------------------------------------------------
-- Sequenced Data Packet: The Server application can choose to use Sequenced data packets to send
-- all messages that must be recoverable by the client in case of a connection loss

miax_miaxoptions_ais_mach_v2_6_b.sequenced_data_packet = {}

-- Read runtime size of: Sequenced Data Packet
miax_miaxoptions_ais_mach_v2_6_b.sequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 3, 2):le_uint()

  return sesm_packet_length - 1
end

-- Display: Sequenced Data Packet
miax_miaxoptions_ais_mach_v2_6_b.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
miax_miaxoptions_ais_mach_v2_6_b.sequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local index = offset

  -- Sequence Number: BinaryU
  index, sequence_number = miax_miaxoptions_ais_mach_v2_6_b.sequence_number.dissect(buffer, index, packet, parent)

  -- Sequenced Message Type: 1 Byte Ascii String
  index, sequenced_message_type = miax_miaxoptions_ais_mach_v2_6_b.sequenced_message_type.dissect(buffer, index, packet, parent)

  -- Sequenced Message
  index, sequenced_message = miax_miaxoptions_ais_mach_v2_6_b.sequenced_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequenced Data Packet
miax_miaxoptions_ais_mach_v2_6_b.sequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local size_of_sequenced_data_packet = miax_miaxoptions_ais_mach_v2_6_b.sequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_sequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.sequenced_data_packet, buffer(offset, 0))
    local current = miax_miaxoptions_ais_mach_v2_6_b.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)
    tree.set_len(parent, size_of_sequenced_data_packet)
    local display = miax_miaxoptions_ais_mach_v2_6_b.sequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    miax_miaxoptions_ais_mach_v2_6_b.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)

    return index
  end
end

-----------------------------------------------------------------------
-- Sesm Payload: Branch

miax_miaxoptions_ais_mach_v2_6_b.sesm_payload = {}

-- Dispatch: Sesm Payload
miax_miaxoptions_ais_mach_v2_6_b.sesm_payload.dispatch = {
  ["S"] = miax_miaxoptions_ais_mach_v2_6_b.sequenced_data_packet.dissect,
  ["U"] = miax_miaxoptions_ais_mach_v2_6_b.unsequenced_data_packet.dissect,
  ["L"] = miax_miaxoptions_ais_mach_v2_6_b.login_request.dissect,
  ["R"] = miax_miaxoptions_ais_mach_v2_6_b.login_response.dissect,
  ["C"] = miax_miaxoptions_ais_mach_v2_6_b.synchronization_complete.dissect,
  ["A"] = miax_miaxoptions_ais_mach_v2_6_b.retransmission_request.dissect,
  ["X"] = miax_miaxoptions_ais_mach_v2_6_b.logout_request.dissect,
  ["G"] = miax_miaxoptions_ais_mach_v2_6_b.goodbye_packet.dissect,
  ["E"] = miax_miaxoptions_ais_mach_v2_6_b.sesm_end_of_session.dissect,
  ["0"] = miax_miaxoptions_ais_mach_v2_6_b.server_heartbeat.dissect,
  ["1"] = miax_miaxoptions_ais_mach_v2_6_b.client_heartbeat.dissect,
  ["T"] = miax_miaxoptions_ais_mach_v2_6_b.test_packet.dissect,
}

-- Dissect: Sesm Payload
miax_miaxoptions_ais_mach_v2_6_b.sesm_payload.dissect = function(buffer, offset, packet, parent, sesm_packet_type)
  local dissect = miax_miaxoptions_ais_mach_v2_6_b.sesm_payload.dispatch[sesm_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Sesm Packet Header

miax_miaxoptions_ais_mach_v2_6_b.sesm_packet_header = {}

-- Size: Sesm Packet Header
miax_miaxoptions_ais_mach_v2_6_b.sesm_packet_header.size =
  miax_miaxoptions_ais_mach_v2_6_b.sesm_packet_length.size + 
  miax_miaxoptions_ais_mach_v2_6_b.sesm_packet_type.size

-- Display: Sesm Packet Header
miax_miaxoptions_ais_mach_v2_6_b.sesm_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sesm Packet Header
miax_miaxoptions_ais_mach_v2_6_b.sesm_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sesm Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, sesm_packet_length = miax_miaxoptions_ais_mach_v2_6_b.sesm_packet_length.dissect(buffer, index, packet, parent)

  -- Sesm Packet Type: 1 Byte Ascii String Enum with 12 values
  index, sesm_packet_type = miax_miaxoptions_ais_mach_v2_6_b.sesm_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sesm Packet Header
miax_miaxoptions_ais_mach_v2_6_b.sesm_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.sesm_packet_header, buffer(offset, 0))
    local index = miax_miaxoptions_ais_mach_v2_6_b.sesm_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_ais_mach_v2_6_b.sesm_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_ais_mach_v2_6_b.sesm_packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Sesm Tcp Packet

miax_miaxoptions_ais_mach_v2_6_b.sesm_tcp_packet = {}

-- Display: Sesm Tcp Packet
miax_miaxoptions_ais_mach_v2_6_b.sesm_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sesm Tcp Packet
miax_miaxoptions_ais_mach_v2_6_b.sesm_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_sesm_tcp_packet)
  local index = offset

  -- Sesm Packet Header: Struct of 2 fields
  index, sesm_packet_header = miax_miaxoptions_ais_mach_v2_6_b.sesm_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Sesm Packet Type
  local sesm_packet_type = buffer(index - 1, 1):string()

  -- Sesm Payload: Runtime Type with 12 branches
  index = miax_miaxoptions_ais_mach_v2_6_b.sesm_payload.dissect(buffer, index, packet, parent, sesm_packet_type)

  return index
end

-- Dissect: Sesm Tcp Packet
miax_miaxoptions_ais_mach_v2_6_b.sesm_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_sesm_tcp_packet)
  local index = offset + size_of_sesm_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.sesm_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(miax_miaxoptions_ais_mach_v2_6_b.sesm_tcp_packet.fields, bounded, offset, packet, parent, size_of_sesm_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_miax_miaxoptions_ais_mach_v2_6_b.experts.undecoded, "Sesm Tcp Packet does not decode within its "..size_of_sesm_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_miaxoptions_ais_mach_v2_6_b.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Sesm Tcp Packet reads "..(failure - offset).." of its "..size_of_sesm_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_sesm_tcp_packet)
    local display = miax_miaxoptions_ais_mach_v2_6_b.sesm_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(miax_miaxoptions_ais_mach_v2_6_b.sesm_tcp_packet.fields, bounded, offset, packet, parent, size_of_sesm_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_miax_miaxoptions_ais_mach_v2_6_b.experts.undecoded, "Sesm Tcp Packet does not decode within its "..size_of_sesm_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_miaxoptions_ais_mach_v2_6_b.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Sesm Tcp Packet reads "..(failure - offset).." of its "..size_of_sesm_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Sesm Tcp Packet
local sesm_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < miax_miaxoptions_ais_mach_v2_6_b.sesm_packet_header.size then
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

miax_miaxoptions_ais_mach_v2_6_b.tcp_packet = {}

-- Verify required size of Tcp packet
miax_miaxoptions_ais_mach_v2_6_b.tcp_packet.requiredsize = function(buffer)
  return buffer:len() >= miax_miaxoptions_ais_mach_v2_6_b.sesm_packet_header.size
end

-- Dissect Tcp Packet
miax_miaxoptions_ais_mach_v2_6_b.tcp_packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = miax_miaxoptions_ais_mach_v2_6_b.conversation.data(packet)
  if not packet.visited then
    data.seconds.frames[packet.number] = data.seconds.last
  end
  miax_miaxoptions_ais_mach_v2_6_b.seconds.current = data.seconds.frames[packet.number]
  miax_miaxoptions_ais_mach_v2_6_b.conversation.current = data

  local index = 0

  -- Dependency for Sesm Tcp Packet
  local end_of_payload = buffer:len()

  -- Sesm Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_sesm_tcp_packet = sesm_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_sesm_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_miax_miaxoptions_ais_mach_v2_6_b.experts.sesm_packet_length_too_small, "Sesm Tcp Packet of "..size_of_sesm_tcp_packet.." bytes ends inside its Sesm Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_sesm_tcp_packet):tvb()
      index = miax_miaxoptions_ais_mach_v2_6_b.sesm_tcp_packet.dissect(frame, index, packet, parent, size_of_sesm_tcp_packet)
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

miax_miaxoptions_ais_mach_v2_6_b.end_of_session = {}

-- Display: End Of Session
miax_miaxoptions_ais_mach_v2_6_b.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
miax_miaxoptions_ais_mach_v2_6_b.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = miax_miaxoptions_ais_mach_v2_6_b.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Start Of Session: Mach Start of session

miax_miaxoptions_ais_mach_v2_6_b.start_of_session = {}

-- Display: Start Of Session
miax_miaxoptions_ais_mach_v2_6_b.start_of_session.display = function(packet, parent, length)
  return "Start Of Session"
end


-- Dissect: Start Of Session
miax_miaxoptions_ais_mach_v2_6_b.start_of_session.dissect = function(buffer, offset, packet, parent)
  local display = miax_miaxoptions_ais_mach_v2_6_b.start_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Heartbeat: Mach heartbeat packet

miax_miaxoptions_ais_mach_v2_6_b.heartbeat = {}

-- Display: Heartbeat
miax_miaxoptions_ais_mach_v2_6_b.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
miax_miaxoptions_ais_mach_v2_6_b.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = miax_miaxoptions_ais_mach_v2_6_b.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Payload: Branch

miax_miaxoptions_ais_mach_v2_6_b.payload = {}

-- Dispatch: Payload
miax_miaxoptions_ais_mach_v2_6_b.payload.dispatch = {
  [0] = miax_miaxoptions_ais_mach_v2_6_b.heartbeat.dissect,
  [1] = miax_miaxoptions_ais_mach_v2_6_b.start_of_session.dissect,
  [2] = miax_miaxoptions_ais_mach_v2_6_b.end_of_session.dissect,
  [3] = miax_miaxoptions_ais_mach_v2_6_b.application_message.dissect,
}

-- Dissect: Payload
miax_miaxoptions_ais_mach_v2_6_b.payload.dissect = function(buffer, offset, packet, parent, packet_type)
  local dissect = miax_miaxoptions_ais_mach_v2_6_b.payload.dispatch[packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Mach Packet Header: Mach packet header (12 bytes)

miax_miaxoptions_ais_mach_v2_6_b.mach_packet_header = {}

-- Size: Mach Packet Header
miax_miaxoptions_ais_mach_v2_6_b.mach_packet_header.size =
  miax_miaxoptions_ais_mach_v2_6_b.sequence_number.size + 
  miax_miaxoptions_ais_mach_v2_6_b.packet_length.size + 
  miax_miaxoptions_ais_mach_v2_6_b.packet_type.size + 
  miax_miaxoptions_ais_mach_v2_6_b.session_number.size

-- Display: Mach Packet Header
miax_miaxoptions_ais_mach_v2_6_b.mach_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mach Packet Header
miax_miaxoptions_ais_mach_v2_6_b.mach_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: BinaryU
  index, sequence_number = miax_miaxoptions_ais_mach_v2_6_b.sequence_number.dissect(buffer, index, packet, parent)

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = miax_miaxoptions_ais_mach_v2_6_b.packet_length.dissect(buffer, index, packet, parent)

  -- Packet Type: 1 Byte Unsigned Fixed Width Integer Enum with 4 values
  index, packet_type = miax_miaxoptions_ais_mach_v2_6_b.packet_type.dissect(buffer, index, packet, parent)

  -- Session Number: 1 Byte Unsigned Fixed Width Integer
  index, session_number = miax_miaxoptions_ais_mach_v2_6_b.session_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mach Packet Header
miax_miaxoptions_ais_mach_v2_6_b.mach_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.mach_packet_header, buffer(offset, 0))
    local index = miax_miaxoptions_ais_mach_v2_6_b.mach_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_ais_mach_v2_6_b.mach_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_ais_mach_v2_6_b.mach_packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mach Message

miax_miaxoptions_ais_mach_v2_6_b.mach_message = {}

-- Display: Mach Message
miax_miaxoptions_ais_mach_v2_6_b.mach_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mach Message
miax_miaxoptions_ais_mach_v2_6_b.mach_message.fields = function(buffer, offset, packet, parent, size_of_mach_message)
  local index = offset

  -- Mach Packet Header: Struct of 4 fields
  index, mach_packet_header = miax_miaxoptions_ais_mach_v2_6_b.mach_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Packet Type
  local packet_type = buffer(index - 2, 1):uint()

  -- Payload: Runtime Type with 4 branches
  index = miax_miaxoptions_ais_mach_v2_6_b.payload.dissect(buffer, index, packet, parent, packet_type)

  return index
end

-- Dissect: Mach Message
miax_miaxoptions_ais_mach_v2_6_b.mach_message.dissect = function(buffer, offset, packet, parent, size_of_mach_message)
  local index = offset + size_of_mach_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b.fields.mach_message, buffer(offset, 0))
    local decoded, failure = pcall(miax_miaxoptions_ais_mach_v2_6_b.mach_message.fields, bounded, offset, packet, parent, size_of_mach_message)
    if not decoded then
      undecoded(failure, parent, omi_miax_miaxoptions_ais_mach_v2_6_b.experts.undecoded, "Mach Message does not decode within its "..size_of_mach_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_miaxoptions_ais_mach_v2_6_b.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Mach Message reads "..(failure - offset).." of its "..size_of_mach_message.." bytes")
    end
    tree.set_len(parent, size_of_mach_message)
    local display = miax_miaxoptions_ais_mach_v2_6_b.mach_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(miax_miaxoptions_ais_mach_v2_6_b.mach_message.fields, bounded, offset, packet, parent, size_of_mach_message)
    if not decoded then
      undecoded(failure, parent, omi_miax_miaxoptions_ais_mach_v2_6_b.experts.undecoded, "Mach Message does not decode within its "..size_of_mach_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_miaxoptions_ais_mach_v2_6_b.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Mach Message reads "..(failure - offset).." of its "..size_of_mach_message.." bytes")
    end

    return index
  end
end

-----------------------------------------------------------------------
-- Udp Packet

miax_miaxoptions_ais_mach_v2_6_b.udp_packet = {}

-- Verify required size of Udp packet
miax_miaxoptions_ais_mach_v2_6_b.udp_packet.requiredsize = function(buffer)
  return buffer:len() >= miax_miaxoptions_ais_mach_v2_6_b.mach_packet_header.size
end

-- Dissect Udp Packet
miax_miaxoptions_ais_mach_v2_6_b.udp_packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = miax_miaxoptions_ais_mach_v2_6_b.conversation.data(packet)
  if not packet.visited then
    data.seconds.frames[packet.number] = data.seconds.last
  end
  miax_miaxoptions_ais_mach_v2_6_b.seconds.current = data.seconds.frames[packet.number]
  miax_miaxoptions_ais_mach_v2_6_b.conversation.current = data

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
      parent:add_proto_expert_info(omi_miax_miaxoptions_ais_mach_v2_6_b.experts.undecoded, "Packet Length runs past the end of the payload")
      break
    end

    -- Dependency element: Packet Length
    local packet_length = buffer(index + 8, 2):le_uint()

    -- Stop where the size cannot hold what it is read from
    if packet_length < 12 then
      parent:add_proto_expert_info(omi_miax_miaxoptions_ais_mach_v2_6_b.experts.packet_length_too_small, "Mach Message of "..packet_length.." bytes ends inside its Mach Packet Header")
      break
    end

    -- Runtime Size Of: Mach Message
    index, mach_message = miax_miaxoptions_ais_mach_v2_6_b.mach_message.dissect(buffer, index, packet, parent, packet_length)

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
function omi_miax_miaxoptions_ais_mach_v2_6_b.init()
  miax_miaxoptions_ais_mach_v2_6_b.seconds.current = nil
  miax_miaxoptions_ais_mach_v2_6_b.conversation.current = nil
  miax_miaxoptions_ais_mach_v2_6_b.conversation.flows = {}
end

-- Dissector for Miax MiaxOptions Ais Mach 2.6.b
function omi_miax_miaxoptions_ais_mach_v2_6_b.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_miax_miaxoptions_ais_mach_v2_6_b.name

  if packet.port_type == 3 then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b, buffer(), omi_miax_miaxoptions_ais_mach_v2_6_b.description, "("..buffer:len().." Bytes)")
    return miax_miaxoptions_ais_mach_v2_6_b.udp_packet.dissect(buffer, packet, protocol)
  end

  if packet.port_type == 2 then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_miax_miaxoptions_ais_mach_v2_6_b, buffer(), omi_miax_miaxoptions_ais_mach_v2_6_b.description, "("..buffer:len().." Bytes)")
    return miax_miaxoptions_ais_mach_v2_6_b.tcp_packet.dissect(buffer, packet, protocol)
  end
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Udp Packet: would its message dispatch accept this frame?
miax_miaxoptions_ais_mach_v2_6_b.udp_packet.fingerprint = function(buffer)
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

-- Dissector Heuristic for Miax MiaxOptions Ais Mach 2.6.b (Udp)
local function omi_miax_miaxoptions_ais_mach_v2_6_b_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not miax_miaxoptions_ais_mach_v2_6_b.udp_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this udp udp packet message dispatch
  if not miax_miaxoptions_ais_mach_v2_6_b.udp_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_miax_miaxoptions_ais_mach_v2_6_b
  omi_miax_miaxoptions_ais_mach_v2_6_b.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Miax MiaxOptions Ais Mach 2.6.b (Tcp)
local function omi_miax_miaxoptions_ais_mach_v2_6_b_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not miax_miaxoptions_ais_mach_v2_6_b.tcp_packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_miax_miaxoptions_ais_mach_v2_6_b
  omi_miax_miaxoptions_ais_mach_v2_6_b.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristics for Miax MiaxOptions Ais Mach 2.6.b
omi_miax_miaxoptions_ais_mach_v2_6_b:register_heuristic("udp", omi_miax_miaxoptions_ais_mach_v2_6_b_udp_heuristic)
omi_miax_miaxoptions_ais_mach_v2_6_b:register_heuristic("tcp", omi_miax_miaxoptions_ais_mach_v2_6_b_tcp_heuristic)

-- Register Miax MiaxOptions Ais Mach 2.6.b for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_miax_miaxoptions_ais_mach_v2_6_b)

-- Register Miax MiaxOptions Ais Mach 2.6.b for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_miax_miaxoptions_ais_mach_v2_6_b)
