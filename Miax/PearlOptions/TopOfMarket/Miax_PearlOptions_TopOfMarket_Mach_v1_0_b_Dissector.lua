-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Miax PearlOptions TopOfMarket Mach 1.0.b Protocol
local omi_miax_pearloptions_topofmarket_mach_v1_0_b = Proto("Omi.Miax.PearlOptions.TopOfMarket.Mach.v1.0.b", "Miax PearlOptions TopOfMarket Mach 1.0.b")

-- Protocol table
local miax_pearloptions_topofmarket_mach_v1_0_b = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Miax PearlOptions TopOfMarket Mach 1.0.b Fields
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.active_on_pearl = ProtoField.new("Active On Pearl", "miax.pearloptions.topofmarket.mach.v1.0.b.activeonpearl", ftypes.STRING, nil, nil, nil, "Indicates if this symbol is tradable on PEARL in the current session:")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.application_message = ProtoField.new("Application Message", "miax.pearloptions.topofmarket.mach.v1.0.b.applicationmessage", ftypes.STRING)
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.bid_condition = ProtoField.new("Bid Condition", "miax.pearloptions.topofmarket.mach.v1.0.b.bidcondition", ftypes.STRING, nil, nil, nil, "Valid Values:")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.bid_price = ProtoField.new("Bid Price", "miax.pearloptions.topofmarket.mach.v1.0.b.bidprice", ftypes.DOUBLE, nil, nil, nil, "PEARL best bid price at the time stated in Timestamp and side specified in Message Type")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.bid_priority_customer_size = ProtoField.new("Bid Priority Customer Size", "miax.pearloptions.topofmarket.mach.v1.0.b.bidprioritycustomersize", ftypes.UINT16, nil, nil, nil, "Aggregate size of Priority Customer contracts at the PEARL Best Bid Price")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.bid_size = ProtoField.new("Bid Size", "miax.pearloptions.topofmarket.mach.v1.0.b.bidsize", ftypes.UINT16, nil, nil, nil, "Aggregate size at PEARL best bid Price at the time stated in Timestamp and side specified in Message Type")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.call_or_put = ProtoField.new("Call Or Put", "miax.pearloptions.topofmarket.mach.v1.0.b.callorput", ftypes.STRING, nil, nil, nil, "Option Type")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.closing_time = ProtoField.new("Closing Time", "miax.pearloptions.topofmarket.mach.v1.0.b.closingtime", ftypes.STRING, nil, nil, nil, "Expressed in HH:MM:SS format. Eg: 16:15:00")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.correction_number = ProtoField.new("Correction Number", "miax.pearloptions.topofmarket.mach.v1.0.b.correctionnumber", ftypes.UINT8, nil, nil, nil, "Trade correction number. 0 for New trades. Greater than or equal to 0 for trades resulting from corrections/adjustments.")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.event_reason = ProtoField.new("Event Reason", "miax.pearloptions.topofmarket.mach.v1.0.b.eventreason", ftypes.STRING)
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.expected_event_time_nano_seconds_part = ProtoField.new("Expected Event Time Nano Seconds Part", "miax.pearloptions.topofmarket.mach.v1.0.b.expectedeventtimenanosecondspart", ftypes.UINT32, nil, nil, nil, "Nano-seconds portion of the expected time of the event. Specifies number of nano-seconds since the seconds specified in “Expected Event Time Seconds” field.")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.expected_event_time_seconds_part_utc = ProtoField.new("Expected Event Time Seconds Part", "miax.pearloptions.topofmarket.mach.v1.0.b.expectedeventtimesecondspart.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Seconds portion of the expected time of the event. Always use in conjunction with the Nano-seconds part field.")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.expected_event_time_seconds_part = ProtoField.new("Expected Event Time Seconds Part", "miax.pearloptions.topofmarket.mach.v1.0.b.expectedeventtimesecondspart", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Seconds portion of the expected time of the event. Always use in conjunction with the Nano-seconds part field.")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.expiration_date = ProtoField.new("Expiration Date", "miax.pearloptions.topofmarket.mach.v1.0.b.expirationdate", ftypes.STRING, nil, nil, nil, "Expiration date of the option in YYYYMMDD format")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.liquidity_acceptance_increment_indicator = ProtoField.new("Liquidity Acceptance Increment Indicator", "miax.pearloptions.topofmarket.mach.v1.0.b.liquidityacceptanceincrementindicator", ftypes.STRING, nil, nil, nil, "This is the Minimum Price Variation for Quote/Order acceptance as per PEARL rules")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.long_term_option = ProtoField.new("Long Term Option", "miax.pearloptions.topofmarket.mach.v1.0.b.longtermoption", ftypes.STRING)
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.message_type = ProtoField.new("Message Type", "miax.pearloptions.topofmarket.mach.v1.0.b.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.nanoseconds = ProtoField.new("Nanoseconds", "miax.pearloptions.topofmarket.mach.v1.0.b.nanoseconds", ftypes.UINT32, nil, nil, nil, "Time at which this product is added/updated on PEARL system today.")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.offer_condition = ProtoField.new("Offer Condition", "miax.pearloptions.topofmarket.mach.v1.0.b.offercondition", ftypes.STRING, nil, nil, nil, "Valid Values:")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.offer_price = ProtoField.new("Offer Price", "miax.pearloptions.topofmarket.mach.v1.0.b.offerprice", ftypes.DOUBLE, nil, nil, nil, "PEARL best offer price at the time stated in Timestamp and side specified in Message Type")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.offer_priority_customer_size = ProtoField.new("Offer Priority Customer Size", "miax.pearloptions.topofmarket.mach.v1.0.b.offerprioritycustomersize", ftypes.UINT16, nil, nil, nil, "Aggregate size of Priority Customer contracts at the PEARL Best Offer Price")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.offer_size = ProtoField.new("Offer Size", "miax.pearloptions.topofmarket.mach.v1.0.b.offersize", ftypes.UINT16, nil, nil, nil, "Aggregate size at PEARL best offer Price at the time stated in Timestamp and side specified in Message Type")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.opening_time = ProtoField.new("Opening Time", "miax.pearloptions.topofmarket.mach.v1.0.b.openingtime", ftypes.STRING, nil, nil, nil, "Expressed in HH:MM:SS format. Eg: 09:30:00")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.opening_underlying_market_code = ProtoField.new("Opening Underlying Market Code", "miax.pearloptions.topofmarket.mach.v1.0.b.openingunderlyingmarketcode", ftypes.STRING, nil, nil, nil, "Options opening will be triggered on receipt of Opening quote/trade from this Underlying market:")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.packet_length = ProtoField.new("Packet Length", "miax.pearloptions.topofmarket.mach.v1.0.b.packetlength", ftypes.UINT16, nil, nil, nil, "Length of the packet. This includes the header and application data")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.packet_type = ProtoField.new("Packet Type", "miax.pearloptions.topofmarket.mach.v1.0.b.packettype", ftypes.UINT8, nil, nil, nil, "Mach protocol packet type")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.pbbo_condition = ProtoField.new("Pbbo Condition", "miax.pearloptions.topofmarket.mach.v1.0.b.pbbocondition", ftypes.STRING, nil, nil, nil, "Valid Values:")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.pbbo_price = ProtoField.new("Pbbo Price", "miax.pearloptions.topofmarket.mach.v1.0.b.pbboprice", ftypes.DOUBLE, nil, nil, nil, "PEARL Best price at the time stated in Timestamp and side specified in Message Type")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.pbbo_priority_customer_size = ProtoField.new("Pbbo Priority Customer Size", "miax.pearloptions.topofmarket.mach.v1.0.b.pbboprioritycustomersize", ftypes.UINT16, nil, nil, nil, "Aggregate size of Priority Customer contracts at the PEARL Best Price")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.pbbo_size = ProtoField.new("Pbbo Size", "miax.pearloptions.topofmarket.mach.v1.0.b.pbbosize", ftypes.UINT16, nil, nil, nil, "Aggregate size at PEARL Best Price at the time stated in Timestamp and side specified in Message Type")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.pearl_bbo_posting_increment_indicator = ProtoField.new("Pearl Bbo Posting Increment Indicator", "miax.pearloptions.topofmarket.mach.v1.0.b.pearlbbopostingincrementindicator", ftypes.STRING, nil, nil, nil, "This is the Minimum Price Variation as agreed to by the Options industry (penny pilot program) and as published by PEARL")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.product_id = ProtoField.new("Product Id", "miax.pearloptions.topofmarket.mach.v1.0.b.productid", ftypes.UINT32, nil, nil, nil, "PEARL Product ID mapped to a given option. It is assigned per trading session and is valid for that session.")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.reference_correction_number = ProtoField.new("Reference Correction Number", "miax.pearloptions.topofmarket.mach.v1.0.b.referencecorrectionnumber", ftypes.UINT8, nil, nil, nil, "Correction Number of the trade that was just corrected/adjusted. 0 for new trades.")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.reference_trade_id = ProtoField.new("Reference Trade Id", "miax.pearloptions.topofmarket.mach.v1.0.b.referencetradeid", ftypes.UINT32, nil, nil, nil, "0 (zero) if new trade. Trade ID of the original trade if this trade originated as a correction of the original trade.")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.reserved_12 = ProtoField.new("Reserved 12", "miax.pearloptions.topofmarket.mach.v1.0.b.reserved12", ftypes.BYTES, nil, nil, nil, "** Reserved for future use **")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.restricted_option = ProtoField.new("Restricted Option", "miax.pearloptions.topofmarket.mach.v1.0.b.restrictedoption", ftypes.STRING)
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.seconds_utc = ProtoField.new("Seconds", "miax.pearloptions.topofmarket.mach.v1.0.b.seconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Seconds part of the time that applies to all messages that gets disseminated until this message gets sent again.")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.seconds = ProtoField.new("Seconds", "miax.pearloptions.topofmarket.mach.v1.0.b.seconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Seconds part of the time that applies to all messages that gets disseminated until this message gets sent again.")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.security_symbol = ProtoField.new("Security Symbol", "miax.pearloptions.topofmarket.mach.v1.0.b.securitysymbol", ftypes.STRING, nil, nil, nil, "Option Security Symbol")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.sequence_number = ProtoField.new("Sequence Number", "miax.pearloptions.topofmarket.mach.v1.0.b.sequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of this data packet")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.session_id = ProtoField.new("Session Id", "miax.pearloptions.topofmarket.mach.v1.0.b.sessionid", ftypes.UINT32, nil, nil, nil, "PEARL assigned ID for the current trading session")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.session_number = ProtoField.new("Session Number", "miax.pearloptions.topofmarket.mach.v1.0.b.sessionnumber", ftypes.UINT8, nil, nil, nil, "The Session this packet was generated from")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.strike_price = ProtoField.new("Strike Price", "miax.pearloptions.topofmarket.mach.v1.0.b.strikeprice", ftypes.DOUBLE, nil, nil, nil, "Explicit strike price of the option. Refer to data types for field processing notes")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.system_status = ProtoField.new("System Status", "miax.pearloptions.topofmarket.mach.v1.0.b.systemstatus", ftypes.STRING, nil, nil, nil, "Current system status:")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.to_m_version = ProtoField.new("To M Version", "miax.pearloptions.topofmarket.mach.v1.0.b.tomversion", ftypes.STRING, nil, nil, nil, "Eg: TOM1.0")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.trade_condition = ProtoField.new("Trade Condition", "miax.pearloptions.topofmarket.mach.v1.0.b.tradecondition", ftypes.STRING, nil, nil, nil, "Valid Values: Please refer to Appendix A")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.trade_id = ProtoField.new("Trade Id", "miax.pearloptions.topofmarket.mach.v1.0.b.tradeid", ftypes.UINT32, nil, nil, nil, "Unique Trade ID assigned to every Trade.")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.trade_price = ProtoField.new("Trade Price", "miax.pearloptions.topofmarket.mach.v1.0.b.tradeprice", ftypes.DOUBLE, nil, nil, nil, "Price at which this product traded")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.trade_size = ProtoField.new("Trade Size", "miax.pearloptions.topofmarket.mach.v1.0.b.tradesize", ftypes.UINT32, nil, nil, nil, "Number of contracts executed in this trade")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.trading_status = ProtoField.new("Trading Status", "miax.pearloptions.topofmarket.mach.v1.0.b.tradingstatus", ftypes.STRING)
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.underlying_symbol = ProtoField.new("Underlying Symbol", "miax.pearloptions.topofmarket.mach.v1.0.b.underlyingsymbol", ftypes.STRING, nil, nil, nil, "Stock Symbol for the option.")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.wide_bid_price = ProtoField.new("Wide Bid Price", "miax.pearloptions.topofmarket.mach.v1.0.b.widebidprice", ftypes.DOUBLE, nil, nil, nil, "PEARL best bid price at the time stated in Timestamp and side specified in Message Type")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.wide_bid_priority_customer_size = ProtoField.new("Wide Bid Priority Customer Size", "miax.pearloptions.topofmarket.mach.v1.0.b.widebidprioritycustomersize", ftypes.UINT32, nil, nil, nil, "Aggregate size of Priority Customer contracts at the PEARL Best Bid Price")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.wide_bid_size = ProtoField.new("Wide Bid Size", "miax.pearloptions.topofmarket.mach.v1.0.b.widebidsize", ftypes.UINT32, nil, nil, nil, "Aggregate size at PEARL best bid Price at the time stated in Timestamp and side specified in Message Type")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.wide_offer_price = ProtoField.new("Wide Offer Price", "miax.pearloptions.topofmarket.mach.v1.0.b.wideofferprice", ftypes.DOUBLE, nil, nil, nil, "PEARL best offer price at the time stated in Timestamp and side specified in Message Type")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.wide_offer_priority_customer_size = ProtoField.new("Wide Offer Priority Customer Size", "miax.pearloptions.topofmarket.mach.v1.0.b.wideofferprioritycustomersize", ftypes.UINT32, nil, nil, nil, "Aggregate size of Priority Customer contracts at the PEARL Best Offer Price")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.wide_offer_size = ProtoField.new("Wide Offer Size", "miax.pearloptions.topofmarket.mach.v1.0.b.wideoffersize", ftypes.UINT32, nil, nil, nil, "Aggregate size at PEARL best offer Price at the time stated in Timestamp and side specified in Message Type")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.wide_pbbo_price = ProtoField.new("Wide Pbbo Price", "miax.pearloptions.topofmarket.mach.v1.0.b.widepbboprice", ftypes.DOUBLE, nil, nil, nil, "PEARL Best price at the time stated in Timestamp and side specified in Message Type")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.wide_pbbo_priority_customer_size = ProtoField.new("Wide Pbbo Priority Customer Size", "miax.pearloptions.topofmarket.mach.v1.0.b.widepbboprioritycustomersize", ftypes.UINT32, nil, nil, nil, "Aggregate size of Priority Customer contracts at the PEARL Best Price")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.wide_pbbo_size = ProtoField.new("Wide Pbbo Size", "miax.pearloptions.topofmarket.mach.v1.0.b.widepbbosize", ftypes.UINT32, nil, nil, nil, "Aggregate size at PEARL Best Price at the time stated in Timestamp and side specified in Message Type")

-- Miax PearlOptions TopOfMarket Mach 1.0.b Framing
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.mach_message = ProtoField.new("Mach Message", "miax.pearloptions.topofmarket.mach.v1.0.b.machmessage", ftypes.STRING)
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.mach_packet_header = ProtoField.new("Mach Packet Header", "miax.pearloptions.topofmarket.mach.v1.0.b.machpacketheader", ftypes.STRING, nil, nil, nil, "Mach packet header (12 bytes)")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.packet = ProtoField.new("Packet", "miax.pearloptions.topofmarket.mach.v1.0.b.packet", ftypes.STRING)

-- Miax PearlOptions TopOfMarket 1.0.b Application Messages
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.compact_double_sided_top_of_market_message = ProtoField.new("Compact Double Sided Top Of Market Message", "miax.pearloptions.topofmarket.mach.v1.0.b.compactdoublesidedtopofmarketmessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used, in the refresh service and during trading hours, to disseminate both sides of the PEARL Top of Market for options with low premiums and small aggregate PEARL Best Bid or Offer (PBBO) size.")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.compact_top_of_market_best_offer_message = ProtoField.new("Compact Top Of Market Best Offer Message", "miax.pearloptions.topofmarket.mach.v1.0.b.compacttopofmarketbestoffermessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate each side of the PEARL Top of Market for options with low premiums and small aggregate PEARL Best Bid or Offer (PBBO) size.")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.compact_top_of_market_bid_message = ProtoField.new("Compact Top Of Market Bid Message", "miax.pearloptions.topofmarket.mach.v1.0.b.compacttopofmarketbidmessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate each side of the PEARL Top of Market for options with low premiums and small aggregate PEARL Best Bid or Offer (PBBO) size.")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.last_sale_message = ProtoField.new("Last Sale Message", "miax.pearloptions.topofmarket.mach.v1.0.b.lastsalemessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate Trades that are resulting from executions on PEARL during the current trading session.")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.series_update_message = ProtoField.new("Series Update Message", "miax.pearloptions.topofmarket.mach.v1.0.b.seriesupdatemessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate all Option series traded on PEARL for the current session. The product ID sent in this message is what will be disseminated in Top of Market BBO and Last Sale messages.")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.system_state_message = ProtoField.new("System State Message", "miax.pearloptions.topofmarket.mach.v1.0.b.systemstatemessage", ftypes.STRING, nil, nil, nil, "This message format is used to notify the firms of the state changes of the system. This is a notification that applies to each Underlying group. Firms can use notifications as triggers in their system to ensure electronic synchronization of systems.")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.system_time_message = ProtoField.new("System Time Message", "miax.pearloptions.topofmarket.mach.v1.0.b.systemtimemessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate the “seconds” part of the timestamp that is applicable to all messages that are sent in the current second.")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.trade_cancel_message = ProtoField.new("Trade Cancel Message", "miax.pearloptions.topofmarket.mach.v1.0.b.tradecancelmessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate canceled Trades that are resulting from Trade cancellations or corrections on PEARL during the current trading session.")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.underlying_trading_status_notification = ProtoField.new("Underlying Trading Status Notification", "miax.pearloptions.topofmarket.mach.v1.0.b.underlyingtradingstatusnotification", ftypes.STRING, nil, nil, nil, "This message format will be used to notify firms of changes to the trading status of all the options of an underlying.")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.wide_double_sided_top_of_market_message = ProtoField.new("Wide Double Sided Top Of Market Message", "miax.pearloptions.topofmarket.mach.v1.0.b.widedoublesidedtopofmarketmessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used, in the refresh service and during trading hours, to disseminate both sides of the PEARL Top of Market for options with high premiums or large aggregate PEARL Best Bid or Offer (PBBO) sizes.")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.wide_top_of_market_best_bid_message = ProtoField.new("Wide Top Of Market Best Bid Message", "miax.pearloptions.topofmarket.mach.v1.0.b.widetopofmarketbestbidmessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used, in the refresh service and during trading hours, to disseminate both sides of the PEARL Top of Market for options with low premiums and small aggregate PEARL Best Bid or Offer (PBBO) size.")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.wide_top_of_market_best_offer_message = ProtoField.new("Wide Top Of Market Best Offer Message", "miax.pearloptions.topofmarket.mach.v1.0.b.widetopofmarketbestoffermessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used, in the refresh service and during trading hours, to disseminate both sides of the PEARL Top of Market for options with low premiums and small aggregate PEARL Best Bid or Offer (PBBO) size.")

-- Miax PearlOptions TopOfMarket 1.0.b Session Messages
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.end_of_session = ProtoField.new("End Of Session", "miax.pearloptions.topofmarket.mach.v1.0.b.endofsession", ftypes.BYTES, nil, nil, nil, "Mach end of session")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.heartbeat = ProtoField.new("Heartbeat", "miax.pearloptions.topofmarket.mach.v1.0.b.heartbeat", ftypes.BYTES, nil, nil, nil, "Mach heartbeat packet")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.start_of_session = ProtoField.new("Start Of Session", "miax.pearloptions.topofmarket.mach.v1.0.b.startofsession", ftypes.BYTES, nil, nil, nil, "Mach Start of session")

-- Miax PearlOptions TopOfMarket Mach 1.0.b Generated Fields
omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.timestamp = ProtoField.new("Timestamp", "miax.pearloptions.topofmarket.mach.v1.0.b.timestamp", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_miax_pearloptions_topofmarket_mach_v1_0_b.experts.undecoded = ProtoExpert.new("miax.pearloptions.topofmarket.mach.v1.0.b.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_miax_pearloptions_topofmarket_mach_v1_0_b.experts.trailing_bytes = ProtoExpert.new("miax.pearloptions.topofmarket.mach.v1.0.b.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_miax_pearloptions_topofmarket_mach_v1_0_b.experts.packet_length_too_small = ProtoExpert.new("miax.pearloptions.topofmarket.mach.v1.0.b.packetlengthtoosmall", "Packet Length too small to reach the end of its Mach Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Miax PearlOptions TopOfMarket Mach 1.0.b Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "DateTime Local", 2 },
  { 3, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
miax_pearloptions_topofmarket_mach_v1_0_b.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Miax PearlOptions TopOfMarket Mach 1.0.b Element Dissection Options
show.structs = true
show.application_messages = true
show.headers = true
show.padding = false

-- Register Miax PearlOptions TopOfMarket Mach 1.0.b Show Options
omi_miax_pearloptions_topofmarket_mach_v1_0_b.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_miax_pearloptions_topofmarket_mach_v1_0_b.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")

omi_miax_pearloptions_topofmarket_mach_v1_0_b.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_miax_pearloptions_topofmarket_mach_v1_0_b.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_miax_pearloptions_topofmarket_mach_v1_0_b.prefs.show_application_messages then
    show.application_messages = omi_miax_pearloptions_topofmarket_mach_v1_0_b.prefs.show_application_messages
  end
  if show.headers ~= omi_miax_pearloptions_topofmarket_mach_v1_0_b.prefs.show_headers then
    show.headers = omi_miax_pearloptions_topofmarket_mach_v1_0_b.prefs.show_headers
  end
  if show.padding ~= omi_miax_pearloptions_topofmarket_mach_v1_0_b.prefs.show_padding then
    show.padding = omi_miax_pearloptions_topofmarket_mach_v1_0_b.prefs.show_padding
  end
  if show.structs ~= omi_miax_pearloptions_topofmarket_mach_v1_0_b.prefs.show_structs then
    show.structs = omi_miax_pearloptions_topofmarket_mach_v1_0_b.prefs.show_structs
  end
  if miax_pearloptions_topofmarket_mach_v1_0_b.timestamp_format ~= omi_miax_pearloptions_topofmarket_mach_v1_0_b.prefs.timestamp_format then
    miax_pearloptions_topofmarket_mach_v1_0_b.timestamp_format = omi_miax_pearloptions_topofmarket_mach_v1_0_b.prefs.timestamp_format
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
miax_pearloptions_topofmarket_mach_v1_0_b.conversation = {}
miax_pearloptions_topofmarket_mach_v1_0_b.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
miax_pearloptions_topofmarket_mach_v1_0_b.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
miax_pearloptions_topofmarket_mach_v1_0_b.conversation.data = function(packet)
  local key = miax_pearloptions_topofmarket_mach_v1_0_b.conversation.key(packet)
  local data = miax_pearloptions_topofmarket_mach_v1_0_b.conversation.flows[key]
  if data == nil then
    data = { seconds = { last = nil, frames = {} } }
    miax_pearloptions_topofmarket_mach_v1_0_b.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
miax_pearloptions_topofmarket_mach_v1_0_b.conversation.current = nil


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
-- Miax PearlOptions TopOfMarket Mach 1.0.b Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Active On Pearl: Indicates if this symbol is tradable on PEARL in the current session:

miax_pearloptions_topofmarket_mach_v1_0_b.active_on_pearl = {}

-- Size: Active On Pearl
miax_pearloptions_topofmarket_mach_v1_0_b.active_on_pearl.size = 1

-- Parse: Active On Pearl
miax_pearloptions_topofmarket_mach_v1_0_b.active_on_pearl.parse = TvbRange.string

-- Display: Active On Pearl
miax_pearloptions_topofmarket_mach_v1_0_b.active_on_pearl.labels = {
  ["A"] = "Active On Pearl: Active Tradable (A)",
  ["I"] = "Active On Pearl: Inactive Not Tradable (I)",
}

miax_pearloptions_topofmarket_mach_v1_0_b.active_on_pearl.display = function(value)
  return miax_pearloptions_topofmarket_mach_v1_0_b.active_on_pearl.labels[value] or "Active On Pearl: Unknown("..value..")"
end

-- Dissect: Active On Pearl
miax_pearloptions_topofmarket_mach_v1_0_b.active_on_pearl.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.active_on_pearl.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.active_on_pearl.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.active_on_pearl.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.active_on_pearl, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Condition: Valid Values:

miax_pearloptions_topofmarket_mach_v1_0_b.bid_condition = {}

-- Size: Bid Condition
miax_pearloptions_topofmarket_mach_v1_0_b.bid_condition.size = 1

-- Parse: Bid Condition
miax_pearloptions_topofmarket_mach_v1_0_b.bid_condition.parse = TvbRange.string

-- Display: Bid Condition
miax_pearloptions_topofmarket_mach_v1_0_b.bid_condition.labels = {
  ["A"] = "Bid Condition: Regular (A)",
  ["B"] = "Bid Condition: Quote Contains Public Customer Interest (B)",
  ["C"] = "Bid Condition: Quote Is Not Firm (C)",
  ["R"] = "Bid Condition: Reserved For Future Use (R)",
  ["T"] = "Bid Condition: Trading Halt (T)",
}

miax_pearloptions_topofmarket_mach_v1_0_b.bid_condition.display = function(value)
  return miax_pearloptions_topofmarket_mach_v1_0_b.bid_condition.labels[value] or "Bid Condition: Unknown("..value..")"
end

-- Dissect: Bid Condition
miax_pearloptions_topofmarket_mach_v1_0_b.bid_condition.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.bid_condition.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.bid_condition.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.bid_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.bid_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price: PEARL best bid price at the time stated in Timestamp and side specified in Message
-- Type

miax_pearloptions_topofmarket_mach_v1_0_b.bid_price = {}

-- Size: Bid Price
miax_pearloptions_topofmarket_mach_v1_0_b.bid_price.size = 2

-- Parse: Bid Price
miax_pearloptions_topofmarket_mach_v1_0_b.bid_price.parse = TvbRange.le_uint

-- Display: Bid Price
miax_pearloptions_topofmarket_mach_v1_0_b.bid_price.display = function(value)
  return "Bid Price: "..value
end

-- Translate: Bid Price
miax_pearloptions_topofmarket_mach_v1_0_b.bid_price.translate = function(raw)
  return raw/100
end

-- Dissect: Bid Price
miax_pearloptions_topofmarket_mach_v1_0_b.bid_price.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.bid_price.size
  local range = buffer(offset, length)
  local raw = miax_pearloptions_topofmarket_mach_v1_0_b.bid_price.parse(range)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.bid_price.translate(raw)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Priority Customer Size: Aggregate size of Priority Customer contracts at the PEARL Best Bid
-- Price

miax_pearloptions_topofmarket_mach_v1_0_b.bid_priority_customer_size = {}

-- Size: Bid Priority Customer Size
miax_pearloptions_topofmarket_mach_v1_0_b.bid_priority_customer_size.size = 2

-- Parse: Bid Priority Customer Size
miax_pearloptions_topofmarket_mach_v1_0_b.bid_priority_customer_size.parse = TvbRange.le_uint

-- Display: Bid Priority Customer Size
miax_pearloptions_topofmarket_mach_v1_0_b.bid_priority_customer_size.display = function(value)
  return "Bid Priority Customer Size: "..value
end

-- Dissect: Bid Priority Customer Size
miax_pearloptions_topofmarket_mach_v1_0_b.bid_priority_customer_size.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.bid_priority_customer_size.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.bid_priority_customer_size.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.bid_priority_customer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.bid_priority_customer_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size: Aggregate size at PEARL best bid Price at the time stated in Timestamp and side
-- specified in Message Type

miax_pearloptions_topofmarket_mach_v1_0_b.bid_size = {}

-- Size: Bid Size
miax_pearloptions_topofmarket_mach_v1_0_b.bid_size.size = 2

-- Parse: Bid Size
miax_pearloptions_topofmarket_mach_v1_0_b.bid_size.parse = TvbRange.le_uint

-- Display: Bid Size
miax_pearloptions_topofmarket_mach_v1_0_b.bid_size.display = function(value)
  return "Bid Size: "..value
end

-- Dissect: Bid Size
miax_pearloptions_topofmarket_mach_v1_0_b.bid_size.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.bid_size.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.bid_size.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.bid_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Call Or Put: Option Type

miax_pearloptions_topofmarket_mach_v1_0_b.call_or_put = {}

-- Size: Call Or Put
miax_pearloptions_topofmarket_mach_v1_0_b.call_or_put.size = 1

-- Parse: Call Or Put
miax_pearloptions_topofmarket_mach_v1_0_b.call_or_put.parse = TvbRange.string

-- Display: Call Or Put
miax_pearloptions_topofmarket_mach_v1_0_b.call_or_put.labels = {
  ["C"] = "Call Or Put: Call (C)",
  ["P"] = "Call Or Put: Put (P)",
}

miax_pearloptions_topofmarket_mach_v1_0_b.call_or_put.display = function(value)
  return miax_pearloptions_topofmarket_mach_v1_0_b.call_or_put.labels[value] or "Call Or Put: Unknown("..value..")"
end

-- Dissect: Call Or Put
miax_pearloptions_topofmarket_mach_v1_0_b.call_or_put.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.call_or_put.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.call_or_put.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.call_or_put.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.call_or_put, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Closing Time: Expressed in HH:MM:SS format. Eg: 16:15:00

miax_pearloptions_topofmarket_mach_v1_0_b.closing_time = {}

-- Size: Closing Time
miax_pearloptions_topofmarket_mach_v1_0_b.closing_time.size = 8

-- Display: Closing Time
miax_pearloptions_topofmarket_mach_v1_0_b.closing_time.display = function(value)
  return "Closing Time: "..value
end

-- Dissect: Closing Time
miax_pearloptions_topofmarket_mach_v1_0_b.closing_time.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.closing_time.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.closing_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.closing_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Correction Number: Trade correction number. 0 for New trades. Greater than or equal to 0 for
-- trades resulting from corrections/adjustments.

miax_pearloptions_topofmarket_mach_v1_0_b.correction_number = {}

-- Size: Correction Number
miax_pearloptions_topofmarket_mach_v1_0_b.correction_number.size = 1

-- Parse: Correction Number
miax_pearloptions_topofmarket_mach_v1_0_b.correction_number.parse = TvbRange.uint

-- Display: Correction Number
miax_pearloptions_topofmarket_mach_v1_0_b.correction_number.display = function(value)
  return "Correction Number: "..value
end

-- Dissect: Correction Number
miax_pearloptions_topofmarket_mach_v1_0_b.correction_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.correction_number.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.correction_number.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.correction_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.correction_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Reason

miax_pearloptions_topofmarket_mach_v1_0_b.event_reason = {}

-- Size: Event Reason
miax_pearloptions_topofmarket_mach_v1_0_b.event_reason.size = 1

-- Parse: Event Reason
miax_pearloptions_topofmarket_mach_v1_0_b.event_reason.parse = TvbRange.string

-- Display: Event Reason
miax_pearloptions_topofmarket_mach_v1_0_b.event_reason.labels = {
  ["A"] = "Event Reason: Resulted From Automaticmarket Driven Event (A)",
  ["M"] = "Event Reason: Manually Initiated (M)",
}

miax_pearloptions_topofmarket_mach_v1_0_b.event_reason.display = function(value)
  return miax_pearloptions_topofmarket_mach_v1_0_b.event_reason.labels[value] or "Event Reason: Unknown("..value..")"
end

-- Dissect: Event Reason
miax_pearloptions_topofmarket_mach_v1_0_b.event_reason.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.event_reason.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.event_reason.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.event_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.event_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expected Event Time Nano Seconds Part: Nano-seconds portion of the expected time of the event.
-- Specifies number of nano-seconds since the seconds specified in “Expected Event Time Seconds”
-- field.

miax_pearloptions_topofmarket_mach_v1_0_b.expected_event_time_nano_seconds_part = {}

-- Size: Expected Event Time Nano Seconds Part
miax_pearloptions_topofmarket_mach_v1_0_b.expected_event_time_nano_seconds_part.size = 4

-- Parse: Expected Event Time Nano Seconds Part
miax_pearloptions_topofmarket_mach_v1_0_b.expected_event_time_nano_seconds_part.parse = TvbRange.le_uint

-- Display: Expected Event Time Nano Seconds Part
miax_pearloptions_topofmarket_mach_v1_0_b.expected_event_time_nano_seconds_part.display = function(value)
  return "Expected Event Time Nano Seconds Part: "..value
end

-- Dissect: Expected Event Time Nano Seconds Part
miax_pearloptions_topofmarket_mach_v1_0_b.expected_event_time_nano_seconds_part.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.expected_event_time_nano_seconds_part.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.expected_event_time_nano_seconds_part.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.expected_event_time_nano_seconds_part.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.expected_event_time_nano_seconds_part, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expected Event Time Seconds Part: Seconds portion of the expected time of the event. Always use
-- in conjunction with the Nano-seconds part field.

miax_pearloptions_topofmarket_mach_v1_0_b.expected_event_time_seconds_part = {}

-- Size: Expected Event Time Seconds Part
miax_pearloptions_topofmarket_mach_v1_0_b.expected_event_time_seconds_part.size = 4

-- Parse: Expected Event Time Seconds Part
miax_pearloptions_topofmarket_mach_v1_0_b.expected_event_time_seconds_part.parse = TvbRange.le_uint

-- Dissect: Expected Event Time Seconds Part
miax_pearloptions_topofmarket_mach_v1_0_b.expected_event_time_seconds_part.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.expected_event_time_seconds_part.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.expected_event_time_seconds_part.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.expected_event_time_seconds_part
  if miax_pearloptions_topofmarket_mach_v1_0_b.timestamp_format == 3 then field = omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.expected_event_time_seconds_part_utc end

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

-- ***********************************************************************
-- Expiration Date: Expiration date of the option in YYYYMMDD format

miax_pearloptions_topofmarket_mach_v1_0_b.expiration_date = {}

-- Size: Expiration Date
miax_pearloptions_topofmarket_mach_v1_0_b.expiration_date.size = 8

-- Display: Expiration Date
miax_pearloptions_topofmarket_mach_v1_0_b.expiration_date.display = function(value)
  if #value < 8 then
    return "Expiration Date: "..value
  end

  return "Expiration Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Expiration Date
miax_pearloptions_topofmarket_mach_v1_0_b.expiration_date.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.expiration_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.expiration_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.expiration_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Liquidity Acceptance Increment Indicator: This is the Minimum Price Variation for Quote/Order
-- acceptance as per PEARL rules

miax_pearloptions_topofmarket_mach_v1_0_b.liquidity_acceptance_increment_indicator = {}

-- Size: Liquidity Acceptance Increment Indicator
miax_pearloptions_topofmarket_mach_v1_0_b.liquidity_acceptance_increment_indicator.size = 1

-- Parse: Liquidity Acceptance Increment Indicator
miax_pearloptions_topofmarket_mach_v1_0_b.liquidity_acceptance_increment_indicator.parse = TvbRange.string

-- Display: Liquidity Acceptance Increment Indicator
miax_pearloptions_topofmarket_mach_v1_0_b.liquidity_acceptance_increment_indicator.labels = {
  ["P"] = "Liquidity Acceptance Increment Indicator: Penny (P)",
  ["N"] = "Liquidity Acceptance Increment Indicator: Penny Or Nickel (N)",
  ["D"] = "Liquidity Acceptance Increment Indicator: Nickel Or Dime (D)",
}

miax_pearloptions_topofmarket_mach_v1_0_b.liquidity_acceptance_increment_indicator.display = function(value)
  return miax_pearloptions_topofmarket_mach_v1_0_b.liquidity_acceptance_increment_indicator.labels[value] or "Liquidity Acceptance Increment Indicator: Unknown("..value..")"
end

-- Dissect: Liquidity Acceptance Increment Indicator
miax_pearloptions_topofmarket_mach_v1_0_b.liquidity_acceptance_increment_indicator.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.liquidity_acceptance_increment_indicator.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.liquidity_acceptance_increment_indicator.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.liquidity_acceptance_increment_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.liquidity_acceptance_increment_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Long Term Option

miax_pearloptions_topofmarket_mach_v1_0_b.long_term_option = {}

-- Size: Long Term Option
miax_pearloptions_topofmarket_mach_v1_0_b.long_term_option.size = 1

-- Parse: Long Term Option
miax_pearloptions_topofmarket_mach_v1_0_b.long_term_option.parse = TvbRange.string

-- Display: Long Term Option
miax_pearloptions_topofmarket_mach_v1_0_b.long_term_option.labels = {
  ["Y"] = "Long Term Option: Far Month (Y)",
  ["N"] = "Long Term Option: Near Month (N)",
}

miax_pearloptions_topofmarket_mach_v1_0_b.long_term_option.display = function(value)
  return miax_pearloptions_topofmarket_mach_v1_0_b.long_term_option.labels[value] or "Long Term Option: Unknown("..value..")"
end

-- Dissect: Long Term Option
miax_pearloptions_topofmarket_mach_v1_0_b.long_term_option.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.long_term_option.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.long_term_option.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.long_term_option.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.long_term_option, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

miax_pearloptions_topofmarket_mach_v1_0_b.message_type = {}

-- Size: Message Type
miax_pearloptions_topofmarket_mach_v1_0_b.message_type.size = 1

-- Parse: Message Type
miax_pearloptions_topofmarket_mach_v1_0_b.message_type.parse = TvbRange.string

-- Display: Message Type
miax_pearloptions_topofmarket_mach_v1_0_b.message_type.labels = {
  ["1"] = "Message Type: System Time Message (1)",
  ["P"] = "Message Type: Series Update Message (P)",
  ["S"] = "Message Type: System State Message (S)",
  ["B"] = "Message Type: Compact Top Of Market Bid Message (B)",
  ["O"] = "Message Type: Compact Top Of Market Best Offer Message (O)",
  ["W"] = "Message Type: Wide Top Of Market Best Bid Message (W)",
  ["A"] = "Message Type: Wide Top Of Market Best Offer Message (A)",
  ["d"] = "Message Type: Compact Double Sided Top Of Market Message (d)",
  ["D"] = "Message Type: Wide Double Sided Top Of Market Message (D)",
  ["T"] = "Message Type: Last Sale Message (T)",
  ["X"] = "Message Type: Trade Cancel Message (X)",
  ["H"] = "Message Type: Underlying Trading Status Notification (H)",
}

miax_pearloptions_topofmarket_mach_v1_0_b.message_type.display = function(value)
  return miax_pearloptions_topofmarket_mach_v1_0_b.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
miax_pearloptions_topofmarket_mach_v1_0_b.message_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.message_type.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.message_type.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nanoseconds: Time at which this product is added/updated on PEARL system today.

miax_pearloptions_topofmarket_mach_v1_0_b.nanoseconds = {}

-- Size: Nanoseconds
miax_pearloptions_topofmarket_mach_v1_0_b.nanoseconds.size = 4

-- Parse: Nanoseconds
miax_pearloptions_topofmarket_mach_v1_0_b.nanoseconds.parse = TvbRange.le_uint

-- Display: Nanoseconds
miax_pearloptions_topofmarket_mach_v1_0_b.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
miax_pearloptions_topofmarket_mach_v1_0_b.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.nanoseconds.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.nanoseconds.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Condition: Valid Values:

miax_pearloptions_topofmarket_mach_v1_0_b.offer_condition = {}

-- Size: Offer Condition
miax_pearloptions_topofmarket_mach_v1_0_b.offer_condition.size = 1

-- Parse: Offer Condition
miax_pearloptions_topofmarket_mach_v1_0_b.offer_condition.parse = TvbRange.string

-- Display: Offer Condition
miax_pearloptions_topofmarket_mach_v1_0_b.offer_condition.labels = {
  ["A"] = "Offer Condition: Regular (A)",
  ["B"] = "Offer Condition: Quote Contains Public Customer Interest (B)",
  ["C"] = "Offer Condition: Quote Is Not Firm (C)",
  ["R"] = "Offer Condition: Reserved For Future Use (R)",
  ["T"] = "Offer Condition: Trading Halt (T)",
}

miax_pearloptions_topofmarket_mach_v1_0_b.offer_condition.display = function(value)
  return miax_pearloptions_topofmarket_mach_v1_0_b.offer_condition.labels[value] or "Offer Condition: Unknown("..value..")"
end

-- Dissect: Offer Condition
miax_pearloptions_topofmarket_mach_v1_0_b.offer_condition.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.offer_condition.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.offer_condition.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.offer_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.offer_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Price: PEARL best offer price at the time stated in Timestamp and side specified in Message
-- Type

miax_pearloptions_topofmarket_mach_v1_0_b.offer_price = {}

-- Size: Offer Price
miax_pearloptions_topofmarket_mach_v1_0_b.offer_price.size = 2

-- Parse: Offer Price
miax_pearloptions_topofmarket_mach_v1_0_b.offer_price.parse = TvbRange.le_uint

-- Display: Offer Price
miax_pearloptions_topofmarket_mach_v1_0_b.offer_price.display = function(value)
  return "Offer Price: "..value
end

-- Translate: Offer Price
miax_pearloptions_topofmarket_mach_v1_0_b.offer_price.translate = function(raw)
  return raw/100
end

-- Dissect: Offer Price
miax_pearloptions_topofmarket_mach_v1_0_b.offer_price.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.offer_price.size
  local range = buffer(offset, length)
  local raw = miax_pearloptions_topofmarket_mach_v1_0_b.offer_price.parse(range)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.offer_price.translate(raw)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.offer_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.offer_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Priority Customer Size: Aggregate size of Priority Customer contracts at the PEARL Best
-- Offer Price

miax_pearloptions_topofmarket_mach_v1_0_b.offer_priority_customer_size = {}

-- Size: Offer Priority Customer Size
miax_pearloptions_topofmarket_mach_v1_0_b.offer_priority_customer_size.size = 2

-- Parse: Offer Priority Customer Size
miax_pearloptions_topofmarket_mach_v1_0_b.offer_priority_customer_size.parse = TvbRange.le_uint

-- Display: Offer Priority Customer Size
miax_pearloptions_topofmarket_mach_v1_0_b.offer_priority_customer_size.display = function(value)
  return "Offer Priority Customer Size: "..value
end

-- Dissect: Offer Priority Customer Size
miax_pearloptions_topofmarket_mach_v1_0_b.offer_priority_customer_size.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.offer_priority_customer_size.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.offer_priority_customer_size.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.offer_priority_customer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.offer_priority_customer_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Size: Aggregate size at PEARL best offer Price at the time stated in Timestamp and side
-- specified in Message Type

miax_pearloptions_topofmarket_mach_v1_0_b.offer_size = {}

-- Size: Offer Size
miax_pearloptions_topofmarket_mach_v1_0_b.offer_size.size = 2

-- Parse: Offer Size
miax_pearloptions_topofmarket_mach_v1_0_b.offer_size.parse = TvbRange.le_uint

-- Display: Offer Size
miax_pearloptions_topofmarket_mach_v1_0_b.offer_size.display = function(value)
  return "Offer Size: "..value
end

-- Dissect: Offer Size
miax_pearloptions_topofmarket_mach_v1_0_b.offer_size.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.offer_size.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.offer_size.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.offer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.offer_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Opening Time: Expressed in HH:MM:SS format. Eg: 09:30:00

miax_pearloptions_topofmarket_mach_v1_0_b.opening_time = {}

-- Size: Opening Time
miax_pearloptions_topofmarket_mach_v1_0_b.opening_time.size = 8

-- Display: Opening Time
miax_pearloptions_topofmarket_mach_v1_0_b.opening_time.display = function(value)
  return "Opening Time: "..value
end

-- Dissect: Opening Time
miax_pearloptions_topofmarket_mach_v1_0_b.opening_time.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.opening_time.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.opening_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.opening_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Opening Underlying Market Code: Options opening will be triggered on receipt of Opening
-- quote/trade from this Underlying market:

miax_pearloptions_topofmarket_mach_v1_0_b.opening_underlying_market_code = {}

-- Size: Opening Underlying Market Code
miax_pearloptions_topofmarket_mach_v1_0_b.opening_underlying_market_code.size = 1

-- Parse: Opening Underlying Market Code
miax_pearloptions_topofmarket_mach_v1_0_b.opening_underlying_market_code.parse = TvbRange.string

-- Display: Opening Underlying Market Code
miax_pearloptions_topofmarket_mach_v1_0_b.opening_underlying_market_code.labels = {
  ["A"] = "Opening Underlying Market Code: Nyse Amex (A)",
  ["B"] = "Opening Underlying Market Code: Nasdaq Omx Bx (B)",
  ["C"] = "Opening Underlying Market Code: National Stock (C)",
  ["D"] = "Opening Underlying Market Code: Finra Adf (D)",
  ["E"] = "Opening Underlying Market Code: Market Independent (E)",
  ["I"] = "Opening Underlying Market Code: International Securities (I)",
  ["J"] = "Opening Underlying Market Code: Edga Exchange (J)",
  ["K"] = "Opening Underlying Market Code: Edgx Exchange (K)",
  ["M"] = "Opening Underlying Market Code: Chicago Stock (M)",
  ["N"] = "Opening Underlying Market Code: Nyse Euronext (N)",
  ["P"] = "Opening Underlying Market Code: Nyse Arca (P)",
  ["Q"] = "Opening Underlying Market Code: Nasdaq Omx Utp (Q)",
  ["T"] = "Opening Underlying Market Code: Nasdaq Omx Cta (T)",
  ["V"] = "Opening Underlying Market Code: Iex (V)",
  ["X"] = "Opening Underlying Market Code: Nasdaq Omx Phlx (X)",
  ["Y"] = "Opening Underlying Market Code: Bats Y Exchange (Y)",
  ["Z"] = "Opening Underlying Market Code: Bats Exchange (Z)",
}

miax_pearloptions_topofmarket_mach_v1_0_b.opening_underlying_market_code.display = function(value)
  return miax_pearloptions_topofmarket_mach_v1_0_b.opening_underlying_market_code.labels[value] or "Opening Underlying Market Code: Unknown("..value..")"
end

-- Dissect: Opening Underlying Market Code
miax_pearloptions_topofmarket_mach_v1_0_b.opening_underlying_market_code.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.opening_underlying_market_code.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.opening_underlying_market_code.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.opening_underlying_market_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.opening_underlying_market_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Length: Length of the packet. This includes the header and application data

miax_pearloptions_topofmarket_mach_v1_0_b.packet_length = {}

-- Size: Packet Length
miax_pearloptions_topofmarket_mach_v1_0_b.packet_length.size = 2

-- Parse: Packet Length
miax_pearloptions_topofmarket_mach_v1_0_b.packet_length.parse = TvbRange.le_uint

-- Display: Packet Length
miax_pearloptions_topofmarket_mach_v1_0_b.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
miax_pearloptions_topofmarket_mach_v1_0_b.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.packet_length.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.packet_length.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.packet_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Type: Mach protocol packet type

miax_pearloptions_topofmarket_mach_v1_0_b.packet_type = {}

-- Size: Packet Type
miax_pearloptions_topofmarket_mach_v1_0_b.packet_type.size = 1

-- Parse: Packet Type
miax_pearloptions_topofmarket_mach_v1_0_b.packet_type.parse = TvbRange.uint

-- Display: Packet Type
miax_pearloptions_topofmarket_mach_v1_0_b.packet_type.labels = {
  [0] = "Packet Type: Heartbeat (0)",
  [1] = "Packet Type: Start Of Session (1)",
  [2] = "Packet Type: End Of Session (2)",
  [3] = "Packet Type: Application Message (3)",
}

miax_pearloptions_topofmarket_mach_v1_0_b.packet_type.display = function(value)
  return miax_pearloptions_topofmarket_mach_v1_0_b.packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Packet Type
miax_pearloptions_topofmarket_mach_v1_0_b.packet_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.packet_type.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.packet_type.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pbbo Condition: Valid Values:

miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_condition = {}

-- Size: Pbbo Condition
miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_condition.size = 1

-- Parse: Pbbo Condition
miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_condition.parse = TvbRange.string

-- Display: Pbbo Condition
miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_condition.labels = {
  ["A"] = "Pbbo Condition: Regular (A)",
  ["B"] = "Pbbo Condition: Quote Contains Public Customer Interest (B)",
  ["C"] = "Pbbo Condition: Quote Is Not Firm (C)",
  ["R"] = "Pbbo Condition: Reserved For Future Use (R)",
  ["T"] = "Pbbo Condition: Trading Halt (T)",
}

miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_condition.display = function(value)
  return miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_condition.labels[value] or "Pbbo Condition: Unknown("..value..")"
end

-- Dissect: Pbbo Condition
miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_condition.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_condition.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_condition.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.pbbo_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pbbo Price: PEARL Best price at the time stated in Timestamp and side specified in Message Type

miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_price = {}

-- Size: Pbbo Price
miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_price.size = 2

-- Parse: Pbbo Price
miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_price.parse = TvbRange.le_uint

-- Display: Pbbo Price
miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_price.display = function(value)
  return "Pbbo Price: "..value
end

-- Translate: Pbbo Price
miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_price.translate = function(raw)
  return raw/100
end

-- Dissect: Pbbo Price
miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_price.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_price.size
  local range = buffer(offset, length)
  local raw = miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_price.parse(range)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_price.translate(raw)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.pbbo_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pbbo Priority Customer Size: Aggregate size of Priority Customer contracts at the PEARL Best
-- Price

miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_priority_customer_size = {}

-- Size: Pbbo Priority Customer Size
miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_priority_customer_size.size = 2

-- Parse: Pbbo Priority Customer Size
miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_priority_customer_size.parse = TvbRange.le_uint

-- Display: Pbbo Priority Customer Size
miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_priority_customer_size.display = function(value)
  return "Pbbo Priority Customer Size: "..value
end

-- Dissect: Pbbo Priority Customer Size
miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_priority_customer_size.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_priority_customer_size.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_priority_customer_size.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_priority_customer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.pbbo_priority_customer_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pbbo Size: Aggregate size at PEARL Best Price at the time stated in Timestamp and side specified
-- in Message Type

miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_size = {}

-- Size: Pbbo Size
miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_size.size = 2

-- Parse: Pbbo Size
miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_size.parse = TvbRange.le_uint

-- Display: Pbbo Size
miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_size.display = function(value)
  return "Pbbo Size: "..value
end

-- Dissect: Pbbo Size
miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_size.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_size.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_size.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.pbbo_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pearl Bbo Posting Increment Indicator: This is the Minimum Price Variation as agreed to by the
-- Options industry (penny pilot program) and as published by PEARL

miax_pearloptions_topofmarket_mach_v1_0_b.pearl_bbo_posting_increment_indicator = {}

-- Size: Pearl Bbo Posting Increment Indicator
miax_pearloptions_topofmarket_mach_v1_0_b.pearl_bbo_posting_increment_indicator.size = 1

-- Parse: Pearl Bbo Posting Increment Indicator
miax_pearloptions_topofmarket_mach_v1_0_b.pearl_bbo_posting_increment_indicator.parse = TvbRange.string

-- Display: Pearl Bbo Posting Increment Indicator
miax_pearloptions_topofmarket_mach_v1_0_b.pearl_bbo_posting_increment_indicator.labels = {
  ["P"] = "Pearl Bbo Posting Increment Indicator: Penny (P)",
  ["N"] = "Pearl Bbo Posting Increment Indicator: Penny Or Nickel (N)",
  ["D"] = "Pearl Bbo Posting Increment Indicator: Nickel Or Dime (D)",
}

miax_pearloptions_topofmarket_mach_v1_0_b.pearl_bbo_posting_increment_indicator.display = function(value)
  return miax_pearloptions_topofmarket_mach_v1_0_b.pearl_bbo_posting_increment_indicator.labels[value] or "Pearl Bbo Posting Increment Indicator: Unknown("..value..")"
end

-- Dissect: Pearl Bbo Posting Increment Indicator
miax_pearloptions_topofmarket_mach_v1_0_b.pearl_bbo_posting_increment_indicator.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.pearl_bbo_posting_increment_indicator.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.pearl_bbo_posting_increment_indicator.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.pearl_bbo_posting_increment_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.pearl_bbo_posting_increment_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Id: PEARL Product ID mapped to a given option. It is assigned per trading session and is
-- valid for that session.

miax_pearloptions_topofmarket_mach_v1_0_b.product_id = {}

-- Size: Product Id
miax_pearloptions_topofmarket_mach_v1_0_b.product_id.size = 4

-- Parse: Product Id
miax_pearloptions_topofmarket_mach_v1_0_b.product_id.parse = TvbRange.le_uint

-- Display: Product Id
miax_pearloptions_topofmarket_mach_v1_0_b.product_id.display = function(value)
  return "Product Id: "..value
end

-- Dissect: Product Id
miax_pearloptions_topofmarket_mach_v1_0_b.product_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.product_id.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.product_id.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.product_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.product_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Correction Number: Correction Number of the trade that was just corrected/adjusted. 0
-- for new trades.

miax_pearloptions_topofmarket_mach_v1_0_b.reference_correction_number = {}

-- Size: Reference Correction Number
miax_pearloptions_topofmarket_mach_v1_0_b.reference_correction_number.size = 1

-- Parse: Reference Correction Number
miax_pearloptions_topofmarket_mach_v1_0_b.reference_correction_number.parse = TvbRange.uint

-- Display: Reference Correction Number
miax_pearloptions_topofmarket_mach_v1_0_b.reference_correction_number.display = function(value)
  return "Reference Correction Number: "..value
end

-- Dissect: Reference Correction Number
miax_pearloptions_topofmarket_mach_v1_0_b.reference_correction_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.reference_correction_number.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.reference_correction_number.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.reference_correction_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.reference_correction_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Trade Id: 0 (zero) if new trade. Trade ID of the original trade if this trade
-- originated as a correction of the original trade.

miax_pearloptions_topofmarket_mach_v1_0_b.reference_trade_id = {}

-- Size: Reference Trade Id
miax_pearloptions_topofmarket_mach_v1_0_b.reference_trade_id.size = 4

-- Parse: Reference Trade Id
miax_pearloptions_topofmarket_mach_v1_0_b.reference_trade_id.parse = TvbRange.le_uint

-- Display: Reference Trade Id
miax_pearloptions_topofmarket_mach_v1_0_b.reference_trade_id.display = function(value)
  return "Reference Trade Id: "..value
end

-- Dissect: Reference Trade Id
miax_pearloptions_topofmarket_mach_v1_0_b.reference_trade_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.reference_trade_id.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.reference_trade_id.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.reference_trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.reference_trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 12: ** Reserved for future use **

miax_pearloptions_topofmarket_mach_v1_0_b.reserved_12 = {}

-- Size: Reserved 12
miax_pearloptions_topofmarket_mach_v1_0_b.reserved_12.size = 12

-- Parse: Reserved 12
miax_pearloptions_topofmarket_mach_v1_0_b.reserved_12.parse = TvbRange.bytes

-- Display: Reserved 12
miax_pearloptions_topofmarket_mach_v1_0_b.reserved_12.display = function(value)
  return "Reserved 12: "..value
end

-- Dissect: Reserved 12
miax_pearloptions_topofmarket_mach_v1_0_b.reserved_12.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.reserved_12.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.reserved_12.parse(range):tohex(false, " ")
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.reserved_12.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.reserved_12, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Restricted Option

miax_pearloptions_topofmarket_mach_v1_0_b.restricted_option = {}

-- Size: Restricted Option
miax_pearloptions_topofmarket_mach_v1_0_b.restricted_option.size = 1

-- Parse: Restricted Option
miax_pearloptions_topofmarket_mach_v1_0_b.restricted_option.parse = TvbRange.string

-- Display: Restricted Option
miax_pearloptions_topofmarket_mach_v1_0_b.restricted_option.labels = {
  ["Y"] = "Restricted Option: Position Closing Orders Only (Y)",
  ["N"] = "Restricted Option: Open And Close Positions (N)",
}

miax_pearloptions_topofmarket_mach_v1_0_b.restricted_option.display = function(value)
  return miax_pearloptions_topofmarket_mach_v1_0_b.restricted_option.labels[value] or "Restricted Option: Unknown("..value..")"
end

-- Dissect: Restricted Option
miax_pearloptions_topofmarket_mach_v1_0_b.restricted_option.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.restricted_option.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.restricted_option.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.restricted_option.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.restricted_option, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Seconds: Seconds part of the time that applies to all messages that gets disseminated until this
-- message gets sent again.

miax_pearloptions_topofmarket_mach_v1_0_b.seconds = {}

-- Size: Seconds
miax_pearloptions_topofmarket_mach_v1_0_b.seconds.size = 4

-- Parse: Seconds
miax_pearloptions_topofmarket_mach_v1_0_b.seconds.parse = TvbRange.le_uint

-- Store: Seconds
miax_pearloptions_topofmarket_mach_v1_0_b.seconds.current = nil

-- Generated: Seconds
miax_pearloptions_topofmarket_mach_v1_0_b.seconds.generated = function(value, range, packet, parent)
  -- The preference picks the field declared in its time base
  local field = omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.seconds
  if miax_pearloptions_topofmarket_mach_v1_0_b.timestamp_format == 3 then field = omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.seconds_utc end
  local seconds = tree.add(parent, field, range, NSTime.new(value, 0))
  tree.set_generated(seconds)
end

-- Dissect: Seconds
miax_pearloptions_topofmarket_mach_v1_0_b.seconds.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.seconds.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.seconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.seconds
  if miax_pearloptions_topofmarket_mach_v1_0_b.timestamp_format == 3 then field = omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.seconds_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol: Option Security Symbol

miax_pearloptions_topofmarket_mach_v1_0_b.security_symbol = {}

-- Size: Security Symbol
miax_pearloptions_topofmarket_mach_v1_0_b.security_symbol.size = 6

-- Display: Security Symbol
miax_pearloptions_topofmarket_mach_v1_0_b.security_symbol.display = function(value)
  return "Security Symbol: "..value
end

-- Dissect: Security Symbol
miax_pearloptions_topofmarket_mach_v1_0_b.security_symbol.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.security_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.security_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.security_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of this data packet

miax_pearloptions_topofmarket_mach_v1_0_b.sequence_number = {}

-- Size: Sequence Number
miax_pearloptions_topofmarket_mach_v1_0_b.sequence_number.size = 8

-- Parse: Sequence Number
miax_pearloptions_topofmarket_mach_v1_0_b.sequence_number.parse = TvbRange.le_uint64

-- Display: Sequence Number
miax_pearloptions_topofmarket_mach_v1_0_b.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
miax_pearloptions_topofmarket_mach_v1_0_b.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.sequence_number.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.sequence_number.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Id: PEARL assigned ID for the current trading session

miax_pearloptions_topofmarket_mach_v1_0_b.session_id = {}

-- Size: Session Id
miax_pearloptions_topofmarket_mach_v1_0_b.session_id.size = 4

-- Parse: Session Id
miax_pearloptions_topofmarket_mach_v1_0_b.session_id.parse = TvbRange.le_uint

-- Display: Session Id
miax_pearloptions_topofmarket_mach_v1_0_b.session_id.display = function(value)
  return "Session Id: "..value
end

-- Dissect: Session Id
miax_pearloptions_topofmarket_mach_v1_0_b.session_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.session_id.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.session_id.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.session_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Number: The Session this packet was generated from

miax_pearloptions_topofmarket_mach_v1_0_b.session_number = {}

-- Size: Session Number
miax_pearloptions_topofmarket_mach_v1_0_b.session_number.size = 1

-- Parse: Session Number
miax_pearloptions_topofmarket_mach_v1_0_b.session_number.parse = TvbRange.uint

-- Display: Session Number
miax_pearloptions_topofmarket_mach_v1_0_b.session_number.display = function(value)
  return "Session Number: "..value
end

-- Dissect: Session Number
miax_pearloptions_topofmarket_mach_v1_0_b.session_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.session_number.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.session_number.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.session_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.session_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price: Explicit strike price of the option. Refer to data types for field processing notes

miax_pearloptions_topofmarket_mach_v1_0_b.strike_price = {}

-- Size: Strike Price
miax_pearloptions_topofmarket_mach_v1_0_b.strike_price.size = 4

-- Parse: Strike Price
miax_pearloptions_topofmarket_mach_v1_0_b.strike_price.parse = TvbRange.le_uint

-- Display: Strike Price
miax_pearloptions_topofmarket_mach_v1_0_b.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Translate: Strike Price
miax_pearloptions_topofmarket_mach_v1_0_b.strike_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Strike Price
miax_pearloptions_topofmarket_mach_v1_0_b.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.strike_price.size
  local range = buffer(offset, length)
  local raw = miax_pearloptions_topofmarket_mach_v1_0_b.strike_price.parse(range)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.strike_price.translate(raw)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- System Status: Current system status:

miax_pearloptions_topofmarket_mach_v1_0_b.system_status = {}

-- Size: System Status
miax_pearloptions_topofmarket_mach_v1_0_b.system_status.size = 1

-- Parse: System Status
miax_pearloptions_topofmarket_mach_v1_0_b.system_status.parse = TvbRange.string

-- Display: System Status
miax_pearloptions_topofmarket_mach_v1_0_b.system_status.labels = {
  ["S"] = "System Status: Start Of System Hours (S)",
  ["C"] = "System Status: End Of System Hours (C)",
  ["1"] = "System Status: Start Of Test Session (1)",
  ["2"] = "System Status: End Of Test Session (2)",
}

miax_pearloptions_topofmarket_mach_v1_0_b.system_status.display = function(value)
  return miax_pearloptions_topofmarket_mach_v1_0_b.system_status.labels[value] or "System Status: Unknown("..value..")"
end

-- Dissect: System Status
miax_pearloptions_topofmarket_mach_v1_0_b.system_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.system_status.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.system_status.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.system_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.system_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- To M Version: Eg: TOM1.0

miax_pearloptions_topofmarket_mach_v1_0_b.to_m_version = {}

-- Size: To M Version
miax_pearloptions_topofmarket_mach_v1_0_b.to_m_version.size = 8

-- Display: To M Version
miax_pearloptions_topofmarket_mach_v1_0_b.to_m_version.display = function(value)
  return "To M Version: "..value
end

-- Dissect: To M Version
miax_pearloptions_topofmarket_mach_v1_0_b.to_m_version.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.to_m_version.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.to_m_version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.to_m_version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Condition: Valid Values: Please refer to Appendix A

miax_pearloptions_topofmarket_mach_v1_0_b.trade_condition = {}

-- Size: Trade Condition
miax_pearloptions_topofmarket_mach_v1_0_b.trade_condition.size = 1

-- Parse: Trade Condition
miax_pearloptions_topofmarket_mach_v1_0_b.trade_condition.parse = TvbRange.string

-- Display: Trade Condition
miax_pearloptions_topofmarket_mach_v1_0_b.trade_condition.display = function(value)
  if value == " " then
    return "Trade Condition: Regular (<whitespace>)"
  end
  if value == "A" then
    return "Trade Condition: Cancel Of Trade (A)"
  end
  if value == "B" then
    return "Trade Condition: Trade That Is Late And Is Out Of Sequence (B)"
  end
  if value == "C" then
    return "Trade Condition: Cancel Of The Last Reported Trade (C)"
  end
  if value == "D" then
    return "Trade Condition: Trade That Is Late And Is In Correct Sequence (D)"
  end
  if value == "E" then
    return "Trade Condition: Cancel Of The First Opening Reported Trade (E)"
  end
  if value == "F" then
    return "Trade Condition: Trade That Is Late Report Of The Opening Trade And Is Out Of Sequence (F)"
  end
  if value == "G" then
    return "Trade Condition: Cancel Of The Only Reported Trade (G)"
  end
  if value == "H" then
    return "Trade Condition: Trade That Is Late Report Of The Opening Trade And Is In Correct Sequence (H)"
  end
  if value == "I" then
    return "Trade Condition: Reserved For Future Use (I)"
  end
  if value == "J" then
    return "Trade Condition: Trade Due To Reopening Of An Option In Which Trading Has Been Previously Halted (J)"
  end
  if value == "K" then
    return "Trade Condition: Reserved For Future Use (K)"
  end
  if value == "L" then
    return "Trade Condition: Reserved For Future Use (L)"
  end
  if value == "M" then
    return "Trade Condition: Reserved For Future Use (M)"
  end
  if value == "N" then
    return "Trade Condition: Reserved For Future Use (N)"
  end
  if value == "O" then
    return "Trade Condition: Reserved For Future Use (O)"
  end
  if value == "P" then
    return "Trade Condition: Reserved For Future Use (P)"
  end
  if value == "Q" then
    return "Trade Condition: Reserved For Future Use (Q)"
  end
  if value == "R" then
    return "Trade Condition: Trade Was The Execution Of An Order Which Was Stopped At A Price That Did Not Constitute A Trade Through On Another Market At The Time Of The Stop (R)"
  end
  if value == "S" then
    return "Trade Condition: Trade Was The Execution Of An Order Identified (S)"
  end
  if value == "T" then
    return "Trade Condition: Reserved For Future Use (T)"
  end
  if value == "X" then
    return "Trade Condition: Trade That Is Trade Through Exempt (X)"
  end

  return "Trade Condition: Unknown("..value..")"
end

-- Dissect: Trade Condition
miax_pearloptions_topofmarket_mach_v1_0_b.trade_condition.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.trade_condition.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.trade_condition.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.trade_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.trade_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Id: Unique Trade ID assigned to every Trade.

miax_pearloptions_topofmarket_mach_v1_0_b.trade_id = {}

-- Size: Trade Id
miax_pearloptions_topofmarket_mach_v1_0_b.trade_id.size = 4

-- Parse: Trade Id
miax_pearloptions_topofmarket_mach_v1_0_b.trade_id.parse = TvbRange.le_uint

-- Display: Trade Id
miax_pearloptions_topofmarket_mach_v1_0_b.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
miax_pearloptions_topofmarket_mach_v1_0_b.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.trade_id.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.trade_id.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Price: Price at which this product traded

miax_pearloptions_topofmarket_mach_v1_0_b.trade_price = {}

-- Size: Trade Price
miax_pearloptions_topofmarket_mach_v1_0_b.trade_price.size = 4

-- Parse: Trade Price
miax_pearloptions_topofmarket_mach_v1_0_b.trade_price.parse = TvbRange.le_uint

-- Display: Trade Price
miax_pearloptions_topofmarket_mach_v1_0_b.trade_price.display = function(value)
  return "Trade Price: "..value
end

-- Translate: Trade Price
miax_pearloptions_topofmarket_mach_v1_0_b.trade_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Trade Price
miax_pearloptions_topofmarket_mach_v1_0_b.trade_price.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.trade_price.size
  local range = buffer(offset, length)
  local raw = miax_pearloptions_topofmarket_mach_v1_0_b.trade_price.parse(range)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.trade_price.translate(raw)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Size: Number of contracts executed in this trade

miax_pearloptions_topofmarket_mach_v1_0_b.trade_size = {}

-- Size: Trade Size
miax_pearloptions_topofmarket_mach_v1_0_b.trade_size.size = 4

-- Parse: Trade Size
miax_pearloptions_topofmarket_mach_v1_0_b.trade_size.parse = TvbRange.le_uint

-- Display: Trade Size
miax_pearloptions_topofmarket_mach_v1_0_b.trade_size.display = function(value)
  return "Trade Size: "..value
end

-- Dissect: Trade Size
miax_pearloptions_topofmarket_mach_v1_0_b.trade_size.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.trade_size.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.trade_size.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.trade_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.trade_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Status

miax_pearloptions_topofmarket_mach_v1_0_b.trading_status = {}

-- Size: Trading Status
miax_pearloptions_topofmarket_mach_v1_0_b.trading_status.size = 1

-- Parse: Trading Status
miax_pearloptions_topofmarket_mach_v1_0_b.trading_status.parse = TvbRange.string

-- Display: Trading Status
miax_pearloptions_topofmarket_mach_v1_0_b.trading_status.display = function(value)
  return "Trading Status: "..value
end

-- Dissect: Trading Status
miax_pearloptions_topofmarket_mach_v1_0_b.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.trading_status.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.trading_status.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Symbol: Stock Symbol for the option.

miax_pearloptions_topofmarket_mach_v1_0_b.underlying_symbol = {}

-- Size: Underlying Symbol
miax_pearloptions_topofmarket_mach_v1_0_b.underlying_symbol.size = 11

-- Display: Underlying Symbol
miax_pearloptions_topofmarket_mach_v1_0_b.underlying_symbol.display = function(value)
  return "Underlying Symbol: "..value
end

-- Dissect: Underlying Symbol
miax_pearloptions_topofmarket_mach_v1_0_b.underlying_symbol.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.underlying_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.underlying_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.underlying_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Wide Bid Price: PEARL best bid price at the time stated in Timestamp and side specified in
-- Message Type

miax_pearloptions_topofmarket_mach_v1_0_b.wide_bid_price = {}

-- Size: Wide Bid Price
miax_pearloptions_topofmarket_mach_v1_0_b.wide_bid_price.size = 4

-- Parse: Wide Bid Price
miax_pearloptions_topofmarket_mach_v1_0_b.wide_bid_price.parse = TvbRange.le_uint

-- Display: Wide Bid Price
miax_pearloptions_topofmarket_mach_v1_0_b.wide_bid_price.display = function(value)
  return "Wide Bid Price: "..value
end

-- Translate: Wide Bid Price
miax_pearloptions_topofmarket_mach_v1_0_b.wide_bid_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Wide Bid Price
miax_pearloptions_topofmarket_mach_v1_0_b.wide_bid_price.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.wide_bid_price.size
  local range = buffer(offset, length)
  local raw = miax_pearloptions_topofmarket_mach_v1_0_b.wide_bid_price.parse(range)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.wide_bid_price.translate(raw)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.wide_bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.wide_bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Wide Bid Priority Customer Size: Aggregate size of Priority Customer contracts at the PEARL Best
-- Bid Price

miax_pearloptions_topofmarket_mach_v1_0_b.wide_bid_priority_customer_size = {}

-- Size: Wide Bid Priority Customer Size
miax_pearloptions_topofmarket_mach_v1_0_b.wide_bid_priority_customer_size.size = 4

-- Parse: Wide Bid Priority Customer Size
miax_pearloptions_topofmarket_mach_v1_0_b.wide_bid_priority_customer_size.parse = TvbRange.le_uint

-- Display: Wide Bid Priority Customer Size
miax_pearloptions_topofmarket_mach_v1_0_b.wide_bid_priority_customer_size.display = function(value)
  return "Wide Bid Priority Customer Size: "..value
end

-- Dissect: Wide Bid Priority Customer Size
miax_pearloptions_topofmarket_mach_v1_0_b.wide_bid_priority_customer_size.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.wide_bid_priority_customer_size.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.wide_bid_priority_customer_size.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.wide_bid_priority_customer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.wide_bid_priority_customer_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Wide Bid Size: Aggregate size at PEARL best bid Price at the time stated in Timestamp and side
-- specified in Message Type

miax_pearloptions_topofmarket_mach_v1_0_b.wide_bid_size = {}

-- Size: Wide Bid Size
miax_pearloptions_topofmarket_mach_v1_0_b.wide_bid_size.size = 4

-- Parse: Wide Bid Size
miax_pearloptions_topofmarket_mach_v1_0_b.wide_bid_size.parse = TvbRange.le_uint

-- Display: Wide Bid Size
miax_pearloptions_topofmarket_mach_v1_0_b.wide_bid_size.display = function(value)
  return "Wide Bid Size: "..value
end

-- Dissect: Wide Bid Size
miax_pearloptions_topofmarket_mach_v1_0_b.wide_bid_size.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.wide_bid_size.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.wide_bid_size.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.wide_bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.wide_bid_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Wide Offer Price: PEARL best offer price at the time stated in Timestamp and side specified in
-- Message Type

miax_pearloptions_topofmarket_mach_v1_0_b.wide_offer_price = {}

-- Size: Wide Offer Price
miax_pearloptions_topofmarket_mach_v1_0_b.wide_offer_price.size = 4

-- Parse: Wide Offer Price
miax_pearloptions_topofmarket_mach_v1_0_b.wide_offer_price.parse = TvbRange.le_uint

-- Display: Wide Offer Price
miax_pearloptions_topofmarket_mach_v1_0_b.wide_offer_price.display = function(value)
  return "Wide Offer Price: "..value
end

-- Translate: Wide Offer Price
miax_pearloptions_topofmarket_mach_v1_0_b.wide_offer_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Wide Offer Price
miax_pearloptions_topofmarket_mach_v1_0_b.wide_offer_price.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.wide_offer_price.size
  local range = buffer(offset, length)
  local raw = miax_pearloptions_topofmarket_mach_v1_0_b.wide_offer_price.parse(range)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.wide_offer_price.translate(raw)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.wide_offer_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.wide_offer_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Wide Offer Priority Customer Size: Aggregate size of Priority Customer contracts at the PEARL
-- Best Offer Price

miax_pearloptions_topofmarket_mach_v1_0_b.wide_offer_priority_customer_size = {}

-- Size: Wide Offer Priority Customer Size
miax_pearloptions_topofmarket_mach_v1_0_b.wide_offer_priority_customer_size.size = 4

-- Parse: Wide Offer Priority Customer Size
miax_pearloptions_topofmarket_mach_v1_0_b.wide_offer_priority_customer_size.parse = TvbRange.le_uint

-- Display: Wide Offer Priority Customer Size
miax_pearloptions_topofmarket_mach_v1_0_b.wide_offer_priority_customer_size.display = function(value)
  return "Wide Offer Priority Customer Size: "..value
end

-- Dissect: Wide Offer Priority Customer Size
miax_pearloptions_topofmarket_mach_v1_0_b.wide_offer_priority_customer_size.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.wide_offer_priority_customer_size.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.wide_offer_priority_customer_size.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.wide_offer_priority_customer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.wide_offer_priority_customer_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Wide Offer Size: Aggregate size at PEARL best offer Price at the time stated in Timestamp and
-- side specified in Message Type

miax_pearloptions_topofmarket_mach_v1_0_b.wide_offer_size = {}

-- Size: Wide Offer Size
miax_pearloptions_topofmarket_mach_v1_0_b.wide_offer_size.size = 4

-- Parse: Wide Offer Size
miax_pearloptions_topofmarket_mach_v1_0_b.wide_offer_size.parse = TvbRange.le_uint

-- Display: Wide Offer Size
miax_pearloptions_topofmarket_mach_v1_0_b.wide_offer_size.display = function(value)
  return "Wide Offer Size: "..value
end

-- Dissect: Wide Offer Size
miax_pearloptions_topofmarket_mach_v1_0_b.wide_offer_size.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.wide_offer_size.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.wide_offer_size.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.wide_offer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.wide_offer_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Wide Pbbo Price: PEARL Best price at the time stated in Timestamp and side specified in Message
-- Type

miax_pearloptions_topofmarket_mach_v1_0_b.wide_pbbo_price = {}

-- Size: Wide Pbbo Price
miax_pearloptions_topofmarket_mach_v1_0_b.wide_pbbo_price.size = 4

-- Parse: Wide Pbbo Price
miax_pearloptions_topofmarket_mach_v1_0_b.wide_pbbo_price.parse = TvbRange.le_uint

-- Display: Wide Pbbo Price
miax_pearloptions_topofmarket_mach_v1_0_b.wide_pbbo_price.display = function(value)
  return "Wide Pbbo Price: "..value
end

-- Translate: Wide Pbbo Price
miax_pearloptions_topofmarket_mach_v1_0_b.wide_pbbo_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Wide Pbbo Price
miax_pearloptions_topofmarket_mach_v1_0_b.wide_pbbo_price.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.wide_pbbo_price.size
  local range = buffer(offset, length)
  local raw = miax_pearloptions_topofmarket_mach_v1_0_b.wide_pbbo_price.parse(range)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.wide_pbbo_price.translate(raw)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.wide_pbbo_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.wide_pbbo_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Wide Pbbo Priority Customer Size: Aggregate size of Priority Customer contracts at the PEARL Best
-- Price

miax_pearloptions_topofmarket_mach_v1_0_b.wide_pbbo_priority_customer_size = {}

-- Size: Wide Pbbo Priority Customer Size
miax_pearloptions_topofmarket_mach_v1_0_b.wide_pbbo_priority_customer_size.size = 4

-- Parse: Wide Pbbo Priority Customer Size
miax_pearloptions_topofmarket_mach_v1_0_b.wide_pbbo_priority_customer_size.parse = TvbRange.le_uint

-- Display: Wide Pbbo Priority Customer Size
miax_pearloptions_topofmarket_mach_v1_0_b.wide_pbbo_priority_customer_size.display = function(value)
  return "Wide Pbbo Priority Customer Size: "..value
end

-- Dissect: Wide Pbbo Priority Customer Size
miax_pearloptions_topofmarket_mach_v1_0_b.wide_pbbo_priority_customer_size.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.wide_pbbo_priority_customer_size.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.wide_pbbo_priority_customer_size.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.wide_pbbo_priority_customer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.wide_pbbo_priority_customer_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Wide Pbbo Size: Aggregate size at PEARL Best Price at the time stated in Timestamp and side
-- specified in Message Type

miax_pearloptions_topofmarket_mach_v1_0_b.wide_pbbo_size = {}

-- Size: Wide Pbbo Size
miax_pearloptions_topofmarket_mach_v1_0_b.wide_pbbo_size.size = 4

-- Parse: Wide Pbbo Size
miax_pearloptions_topofmarket_mach_v1_0_b.wide_pbbo_size.parse = TvbRange.le_uint

-- Display: Wide Pbbo Size
miax_pearloptions_topofmarket_mach_v1_0_b.wide_pbbo_size.display = function(value)
  return "Wide Pbbo Size: "..value
end

-- Dissect: Wide Pbbo Size
miax_pearloptions_topofmarket_mach_v1_0_b.wide_pbbo_size.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.wide_pbbo_size.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.wide_pbbo_size.parse(range)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.wide_pbbo_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.wide_pbbo_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp

miax_pearloptions_topofmarket_mach_v1_0_b.timestamp = {}

-- Translate: Timestamp
miax_pearloptions_topofmarket_mach_v1_0_b.timestamp.translate = function(nanoseconds, stored_seconds)
  return UInt64.new(stored_seconds) * 1000000000 + nanoseconds
end

-- Display: Timestamp
miax_pearloptions_topofmarket_mach_v1_0_b.timestamp.display = function(nanoseconds, stored_seconds)
  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_seconds + math.floor(nanoseconds / 1000000000)
  local fraction = nanoseconds % 1000000000

  local format = miax_pearloptions_topofmarket_mach_v1_0_b.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Timestamp: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
miax_pearloptions_topofmarket_mach_v1_0_b.timestamp.composite = function(buffer, offset, stored_seconds, packet, parent)
  local length = miax_pearloptions_topofmarket_mach_v1_0_b.nanoseconds.size
  local range = buffer(offset, length)
  local nanoseconds = range:le_uint()
  local value = miax_pearloptions_topofmarket_mach_v1_0_b.timestamp.translate(nanoseconds, stored_seconds)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.timestamp.display(nanoseconds, stored_seconds, packet)
  parent = tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.timestamp, range, value, display)

  miax_pearloptions_topofmarket_mach_v1_0_b.seconds.generated(stored_seconds, range, packet, parent)

  display = miax_pearloptions_topofmarket_mach_v1_0_b.nanoseconds.display(nanoseconds)
  tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.nanoseconds, range, nanoseconds, display)

  return offset + length, value
end

-- Dissect: Timestamp
miax_pearloptions_topofmarket_mach_v1_0_b.timestamp.dissect = function(buffer, offset, packet, parent)
  if miax_pearloptions_topofmarket_mach_v1_0_b.timestamp_format ~= 0 then
    local stored_seconds = miax_pearloptions_topofmarket_mach_v1_0_b.seconds.current

    if stored_seconds ~= nil then
      return miax_pearloptions_topofmarket_mach_v1_0_b.timestamp.composite(buffer, offset, stored_seconds, packet, parent)
    end
  end

  return miax_pearloptions_topofmarket_mach_v1_0_b.nanoseconds.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Miax PearlOptions TopOfMarket Mach 1.0.b
-----------------------------------------------------------------------

-- ***********************************************************************
-- End Of Session: Mach end of session

miax_pearloptions_topofmarket_mach_v1_0_b.end_of_session = {}

-- Display: End Of Session
miax_pearloptions_topofmarket_mach_v1_0_b.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
miax_pearloptions_topofmarket_mach_v1_0_b.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Start Of Session: Mach Start of session

miax_pearloptions_topofmarket_mach_v1_0_b.start_of_session = {}

-- Display: Start Of Session
miax_pearloptions_topofmarket_mach_v1_0_b.start_of_session.display = function(packet, parent, length)
  return "Start Of Session"
end


-- Dissect: Start Of Session
miax_pearloptions_topofmarket_mach_v1_0_b.start_of_session.dissect = function(buffer, offset, packet, parent)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.start_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Heartbeat: Mach heartbeat packet

miax_pearloptions_topofmarket_mach_v1_0_b.heartbeat = {}

-- Display: Heartbeat
miax_pearloptions_topofmarket_mach_v1_0_b.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
miax_pearloptions_topofmarket_mach_v1_0_b.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = miax_pearloptions_topofmarket_mach_v1_0_b.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Underlying Trading Status Notification: This message format will be used to notify firms of
-- changes to the trading status of all the options of an underlying.

miax_pearloptions_topofmarket_mach_v1_0_b.underlying_trading_status_notification = {}

-- Size: Underlying Trading Status Notification
miax_pearloptions_topofmarket_mach_v1_0_b.underlying_trading_status_notification.size =
  miax_pearloptions_topofmarket_mach_v1_0_b.nanoseconds.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.underlying_symbol.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.trading_status.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.event_reason.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.expected_event_time_seconds_part.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.expected_event_time_nano_seconds_part.size

-- Display: Underlying Trading Status Notification
miax_pearloptions_topofmarket_mach_v1_0_b.underlying_trading_status_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Underlying Trading Status Notification
miax_pearloptions_topofmarket_mach_v1_0_b.underlying_trading_status_notification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_pearloptions_topofmarket_mach_v1_0_b.timestamp.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_pearloptions_topofmarket_mach_v1_0_b.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Trading Status: Alphanumeric
  index, trading_status = miax_pearloptions_topofmarket_mach_v1_0_b.trading_status.dissect(buffer, index, packet, parent)

  -- Event Reason: Alphanumeric
  index, event_reason = miax_pearloptions_topofmarket_mach_v1_0_b.event_reason.dissect(buffer, index, packet, parent)

  -- Expected Event Time Seconds Part: SecTime
  index, expected_event_time_seconds_part = miax_pearloptions_topofmarket_mach_v1_0_b.expected_event_time_seconds_part.dissect(buffer, index, packet, parent)

  -- Expected Event Time Nano Seconds Part: BinaryU
  index, expected_event_time_nano_seconds_part = miax_pearloptions_topofmarket_mach_v1_0_b.expected_event_time_nano_seconds_part.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Underlying Trading Status Notification
miax_pearloptions_topofmarket_mach_v1_0_b.underlying_trading_status_notification.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.underlying_trading_status_notification, buffer(offset, 0))
    local index = miax_pearloptions_topofmarket_mach_v1_0_b.underlying_trading_status_notification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_topofmarket_mach_v1_0_b.underlying_trading_status_notification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_topofmarket_mach_v1_0_b.underlying_trading_status_notification.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Cancel Message: This is the message format that will be used to disseminate canceled Trades
-- that are resulting from Trade cancellations or corrections on PEARL during the current trading
-- session.

miax_pearloptions_topofmarket_mach_v1_0_b.trade_cancel_message = {}

-- Size: Trade Cancel Message
miax_pearloptions_topofmarket_mach_v1_0_b.trade_cancel_message.size =
  miax_pearloptions_topofmarket_mach_v1_0_b.nanoseconds.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.product_id.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.trade_id.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.correction_number.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.trade_price.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.trade_size.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.trade_condition.size

-- Display: Trade Cancel Message
miax_pearloptions_topofmarket_mach_v1_0_b.trade_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Cancel Message
miax_pearloptions_topofmarket_mach_v1_0_b.trade_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_pearloptions_topofmarket_mach_v1_0_b.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_pearloptions_topofmarket_mach_v1_0_b.product_id.dissect(buffer, index, packet, parent)

  -- Trade Id: BinaryU
  index, trade_id = miax_pearloptions_topofmarket_mach_v1_0_b.trade_id.dissect(buffer, index, packet, parent)

  -- Correction Number: BinaryU
  index, correction_number = miax_pearloptions_topofmarket_mach_v1_0_b.correction_number.dissect(buffer, index, packet, parent)

  -- Trade Price: BinaryPrc4U
  index, trade_price = miax_pearloptions_topofmarket_mach_v1_0_b.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Size: BinaryU
  index, trade_size = miax_pearloptions_topofmarket_mach_v1_0_b.trade_size.dissect(buffer, index, packet, parent)

  -- Trade Condition: Alphanumeric
  index, trade_condition = miax_pearloptions_topofmarket_mach_v1_0_b.trade_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Cancel Message
miax_pearloptions_topofmarket_mach_v1_0_b.trade_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.trade_cancel_message, buffer(offset, 0))
    local index = miax_pearloptions_topofmarket_mach_v1_0_b.trade_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_topofmarket_mach_v1_0_b.trade_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_topofmarket_mach_v1_0_b.trade_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Last Sale Message: This is the message format that will be used to disseminate Trades that are
-- resulting from executions on PEARL during the current trading session.

miax_pearloptions_topofmarket_mach_v1_0_b.last_sale_message = {}

-- Size: Last Sale Message
miax_pearloptions_topofmarket_mach_v1_0_b.last_sale_message.size =
  miax_pearloptions_topofmarket_mach_v1_0_b.nanoseconds.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.product_id.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.trade_id.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.correction_number.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.reference_trade_id.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.reference_correction_number.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.trade_price.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.trade_size.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.trade_condition.size

-- Display: Last Sale Message
miax_pearloptions_topofmarket_mach_v1_0_b.last_sale_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Last Sale Message
miax_pearloptions_topofmarket_mach_v1_0_b.last_sale_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_pearloptions_topofmarket_mach_v1_0_b.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_pearloptions_topofmarket_mach_v1_0_b.product_id.dissect(buffer, index, packet, parent)

  -- Trade Id: BinaryU
  index, trade_id = miax_pearloptions_topofmarket_mach_v1_0_b.trade_id.dissect(buffer, index, packet, parent)

  -- Correction Number: BinaryU
  index, correction_number = miax_pearloptions_topofmarket_mach_v1_0_b.correction_number.dissect(buffer, index, packet, parent)

  -- Reference Trade Id: BinaryU
  index, reference_trade_id = miax_pearloptions_topofmarket_mach_v1_0_b.reference_trade_id.dissect(buffer, index, packet, parent)

  -- Reference Correction Number: BinaryU
  index, reference_correction_number = miax_pearloptions_topofmarket_mach_v1_0_b.reference_correction_number.dissect(buffer, index, packet, parent)

  -- Trade Price: BinaryPrc4U
  index, trade_price = miax_pearloptions_topofmarket_mach_v1_0_b.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Size: BinaryU
  index, trade_size = miax_pearloptions_topofmarket_mach_v1_0_b.trade_size.dissect(buffer, index, packet, parent)

  -- Trade Condition: Alphanumeric
  index, trade_condition = miax_pearloptions_topofmarket_mach_v1_0_b.trade_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Last Sale Message
miax_pearloptions_topofmarket_mach_v1_0_b.last_sale_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.last_sale_message, buffer(offset, 0))
    local index = miax_pearloptions_topofmarket_mach_v1_0_b.last_sale_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_topofmarket_mach_v1_0_b.last_sale_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_topofmarket_mach_v1_0_b.last_sale_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Wide Double Sided Top Of Market Message: This is the message format that will be used, in the
-- refresh service and during trading hours, to disseminate both sides of the PEARL Top of Market
-- for options with high premiums or large aggregate PEARL Best Bid or Offer (PBBO) sizes.

miax_pearloptions_topofmarket_mach_v1_0_b.wide_double_sided_top_of_market_message = {}

-- Size: Wide Double Sided Top Of Market Message
miax_pearloptions_topofmarket_mach_v1_0_b.wide_double_sided_top_of_market_message.size =
  miax_pearloptions_topofmarket_mach_v1_0_b.nanoseconds.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.product_id.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.wide_bid_price.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.wide_bid_size.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.wide_bid_priority_customer_size.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.bid_condition.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.wide_offer_price.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.wide_offer_size.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.wide_offer_priority_customer_size.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.offer_condition.size

-- Display: Wide Double Sided Top Of Market Message
miax_pearloptions_topofmarket_mach_v1_0_b.wide_double_sided_top_of_market_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Wide Double Sided Top Of Market Message
miax_pearloptions_topofmarket_mach_v1_0_b.wide_double_sided_top_of_market_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_pearloptions_topofmarket_mach_v1_0_b.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_pearloptions_topofmarket_mach_v1_0_b.product_id.dissect(buffer, index, packet, parent)

  -- Wide Bid Price: BinaryPrc4U
  index, wide_bid_price = miax_pearloptions_topofmarket_mach_v1_0_b.wide_bid_price.dissect(buffer, index, packet, parent)

  -- Wide Bid Size: BinaryU
  index, wide_bid_size = miax_pearloptions_topofmarket_mach_v1_0_b.wide_bid_size.dissect(buffer, index, packet, parent)

  -- Wide Bid Priority Customer Size: BinaryU
  index, wide_bid_priority_customer_size = miax_pearloptions_topofmarket_mach_v1_0_b.wide_bid_priority_customer_size.dissect(buffer, index, packet, parent)

  -- Bid Condition: Alphanumeric
  index, bid_condition = miax_pearloptions_topofmarket_mach_v1_0_b.bid_condition.dissect(buffer, index, packet, parent)

  -- Wide Offer Price: BinaryPrc4U
  index, wide_offer_price = miax_pearloptions_topofmarket_mach_v1_0_b.wide_offer_price.dissect(buffer, index, packet, parent)

  -- Wide Offer Size: BinaryU
  index, wide_offer_size = miax_pearloptions_topofmarket_mach_v1_0_b.wide_offer_size.dissect(buffer, index, packet, parent)

  -- Wide Offer Priority Customer Size: BinaryU
  index, wide_offer_priority_customer_size = miax_pearloptions_topofmarket_mach_v1_0_b.wide_offer_priority_customer_size.dissect(buffer, index, packet, parent)

  -- Offer Condition: Alphanumeric
  index, offer_condition = miax_pearloptions_topofmarket_mach_v1_0_b.offer_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Wide Double Sided Top Of Market Message
miax_pearloptions_topofmarket_mach_v1_0_b.wide_double_sided_top_of_market_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.wide_double_sided_top_of_market_message, buffer(offset, 0))
    local index = miax_pearloptions_topofmarket_mach_v1_0_b.wide_double_sided_top_of_market_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_topofmarket_mach_v1_0_b.wide_double_sided_top_of_market_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_topofmarket_mach_v1_0_b.wide_double_sided_top_of_market_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Compact Double Sided Top Of Market Message: This is the message format that will be used, in the
-- refresh service and during trading hours, to disseminate both sides of the PEARL Top of Market
-- for options with low premiums and small aggregate PEARL Best Bid or Offer (PBBO) size.

miax_pearloptions_topofmarket_mach_v1_0_b.compact_double_sided_top_of_market_message = {}

-- Size: Compact Double Sided Top Of Market Message
miax_pearloptions_topofmarket_mach_v1_0_b.compact_double_sided_top_of_market_message.size =
  miax_pearloptions_topofmarket_mach_v1_0_b.nanoseconds.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.product_id.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.bid_price.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.bid_size.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.bid_priority_customer_size.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.bid_condition.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.offer_price.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.offer_size.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.offer_priority_customer_size.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.offer_condition.size

-- Display: Compact Double Sided Top Of Market Message
miax_pearloptions_topofmarket_mach_v1_0_b.compact_double_sided_top_of_market_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Compact Double Sided Top Of Market Message
miax_pearloptions_topofmarket_mach_v1_0_b.compact_double_sided_top_of_market_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_pearloptions_topofmarket_mach_v1_0_b.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_pearloptions_topofmarket_mach_v1_0_b.product_id.dissect(buffer, index, packet, parent)

  -- Bid Price: BinaryPrc2U
  index, bid_price = miax_pearloptions_topofmarket_mach_v1_0_b.bid_price.dissect(buffer, index, packet, parent)

  -- Bid Size: BinaryU
  index, bid_size = miax_pearloptions_topofmarket_mach_v1_0_b.bid_size.dissect(buffer, index, packet, parent)

  -- Bid Priority Customer Size: BinaryU
  index, bid_priority_customer_size = miax_pearloptions_topofmarket_mach_v1_0_b.bid_priority_customer_size.dissect(buffer, index, packet, parent)

  -- Bid Condition: Alphanumeric
  index, bid_condition = miax_pearloptions_topofmarket_mach_v1_0_b.bid_condition.dissect(buffer, index, packet, parent)

  -- Offer Price: BinaryPrc2U
  index, offer_price = miax_pearloptions_topofmarket_mach_v1_0_b.offer_price.dissect(buffer, index, packet, parent)

  -- Offer Size: BinaryU
  index, offer_size = miax_pearloptions_topofmarket_mach_v1_0_b.offer_size.dissect(buffer, index, packet, parent)

  -- Offer Priority Customer Size: BinaryU
  index, offer_priority_customer_size = miax_pearloptions_topofmarket_mach_v1_0_b.offer_priority_customer_size.dissect(buffer, index, packet, parent)

  -- Offer Condition: Alphanumeric
  index, offer_condition = miax_pearloptions_topofmarket_mach_v1_0_b.offer_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Compact Double Sided Top Of Market Message
miax_pearloptions_topofmarket_mach_v1_0_b.compact_double_sided_top_of_market_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.compact_double_sided_top_of_market_message, buffer(offset, 0))
    local index = miax_pearloptions_topofmarket_mach_v1_0_b.compact_double_sided_top_of_market_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_topofmarket_mach_v1_0_b.compact_double_sided_top_of_market_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_topofmarket_mach_v1_0_b.compact_double_sided_top_of_market_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Wide Top Of Market Best Offer Message: This is the message format that will be used, in the
-- refresh service and during trading hours, to disseminate both sides of the PEARL Top of Market
-- for options with low premiums and small aggregate PEARL Best Bid or Offer (PBBO) size.

miax_pearloptions_topofmarket_mach_v1_0_b.wide_top_of_market_best_offer_message = {}

-- Size: Wide Top Of Market Best Offer Message
miax_pearloptions_topofmarket_mach_v1_0_b.wide_top_of_market_best_offer_message.size =
  miax_pearloptions_topofmarket_mach_v1_0_b.nanoseconds.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.product_id.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.wide_pbbo_price.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.wide_pbbo_size.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.wide_pbbo_priority_customer_size.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_condition.size

-- Display: Wide Top Of Market Best Offer Message
miax_pearloptions_topofmarket_mach_v1_0_b.wide_top_of_market_best_offer_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Wide Top Of Market Best Offer Message
miax_pearloptions_topofmarket_mach_v1_0_b.wide_top_of_market_best_offer_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_pearloptions_topofmarket_mach_v1_0_b.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_pearloptions_topofmarket_mach_v1_0_b.product_id.dissect(buffer, index, packet, parent)

  -- Wide Pbbo Price: BinaryPrc4U
  index, wide_pbbo_price = miax_pearloptions_topofmarket_mach_v1_0_b.wide_pbbo_price.dissect(buffer, index, packet, parent)

  -- Wide Pbbo Size: BinaryU
  index, wide_pbbo_size = miax_pearloptions_topofmarket_mach_v1_0_b.wide_pbbo_size.dissect(buffer, index, packet, parent)

  -- Wide Pbbo Priority Customer Size: BinaryU
  index, wide_pbbo_priority_customer_size = miax_pearloptions_topofmarket_mach_v1_0_b.wide_pbbo_priority_customer_size.dissect(buffer, index, packet, parent)

  -- Pbbo Condition: Alphanumeric
  index, pbbo_condition = miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Wide Top Of Market Best Offer Message
miax_pearloptions_topofmarket_mach_v1_0_b.wide_top_of_market_best_offer_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.wide_top_of_market_best_offer_message, buffer(offset, 0))
    local index = miax_pearloptions_topofmarket_mach_v1_0_b.wide_top_of_market_best_offer_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_topofmarket_mach_v1_0_b.wide_top_of_market_best_offer_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_topofmarket_mach_v1_0_b.wide_top_of_market_best_offer_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Wide Top Of Market Best Bid Message: This is the message format that will be used, in the refresh
-- service and during trading hours, to disseminate both sides of the PEARL Top of Market for
-- options with low premiums and small aggregate PEARL Best Bid or Offer (PBBO) size.

miax_pearloptions_topofmarket_mach_v1_0_b.wide_top_of_market_best_bid_message = {}

-- Size: Wide Top Of Market Best Bid Message
miax_pearloptions_topofmarket_mach_v1_0_b.wide_top_of_market_best_bid_message.size =
  miax_pearloptions_topofmarket_mach_v1_0_b.nanoseconds.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.product_id.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.wide_pbbo_price.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.wide_pbbo_size.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.wide_pbbo_priority_customer_size.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_condition.size

-- Display: Wide Top Of Market Best Bid Message
miax_pearloptions_topofmarket_mach_v1_0_b.wide_top_of_market_best_bid_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Wide Top Of Market Best Bid Message
miax_pearloptions_topofmarket_mach_v1_0_b.wide_top_of_market_best_bid_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_pearloptions_topofmarket_mach_v1_0_b.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_pearloptions_topofmarket_mach_v1_0_b.product_id.dissect(buffer, index, packet, parent)

  -- Wide Pbbo Price: BinaryPrc4U
  index, wide_pbbo_price = miax_pearloptions_topofmarket_mach_v1_0_b.wide_pbbo_price.dissect(buffer, index, packet, parent)

  -- Wide Pbbo Size: BinaryU
  index, wide_pbbo_size = miax_pearloptions_topofmarket_mach_v1_0_b.wide_pbbo_size.dissect(buffer, index, packet, parent)

  -- Wide Pbbo Priority Customer Size: BinaryU
  index, wide_pbbo_priority_customer_size = miax_pearloptions_topofmarket_mach_v1_0_b.wide_pbbo_priority_customer_size.dissect(buffer, index, packet, parent)

  -- Pbbo Condition: Alphanumeric
  index, pbbo_condition = miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Wide Top Of Market Best Bid Message
miax_pearloptions_topofmarket_mach_v1_0_b.wide_top_of_market_best_bid_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.wide_top_of_market_best_bid_message, buffer(offset, 0))
    local index = miax_pearloptions_topofmarket_mach_v1_0_b.wide_top_of_market_best_bid_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_topofmarket_mach_v1_0_b.wide_top_of_market_best_bid_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_topofmarket_mach_v1_0_b.wide_top_of_market_best_bid_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Compact Top Of Market Best Offer Message: This is the message format that will be used to
-- disseminate each side of the PEARL Top of Market for options with low premiums and small
-- aggregate PEARL Best Bid or Offer (PBBO) size.

miax_pearloptions_topofmarket_mach_v1_0_b.compact_top_of_market_best_offer_message = {}

-- Size: Compact Top Of Market Best Offer Message
miax_pearloptions_topofmarket_mach_v1_0_b.compact_top_of_market_best_offer_message.size =
  miax_pearloptions_topofmarket_mach_v1_0_b.nanoseconds.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.product_id.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_price.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_size.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_priority_customer_size.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_condition.size

-- Display: Compact Top Of Market Best Offer Message
miax_pearloptions_topofmarket_mach_v1_0_b.compact_top_of_market_best_offer_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Compact Top Of Market Best Offer Message
miax_pearloptions_topofmarket_mach_v1_0_b.compact_top_of_market_best_offer_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_pearloptions_topofmarket_mach_v1_0_b.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_pearloptions_topofmarket_mach_v1_0_b.product_id.dissect(buffer, index, packet, parent)

  -- Pbbo Price: BinaryPrc2U
  index, pbbo_price = miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_price.dissect(buffer, index, packet, parent)

  -- Pbbo Size: BinaryU
  index, pbbo_size = miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_size.dissect(buffer, index, packet, parent)

  -- Pbbo Priority Customer Size: BinaryU
  index, pbbo_priority_customer_size = miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_priority_customer_size.dissect(buffer, index, packet, parent)

  -- Pbbo Condition: Alphanumeric
  index, pbbo_condition = miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Compact Top Of Market Best Offer Message
miax_pearloptions_topofmarket_mach_v1_0_b.compact_top_of_market_best_offer_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.compact_top_of_market_best_offer_message, buffer(offset, 0))
    local index = miax_pearloptions_topofmarket_mach_v1_0_b.compact_top_of_market_best_offer_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_topofmarket_mach_v1_0_b.compact_top_of_market_best_offer_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_topofmarket_mach_v1_0_b.compact_top_of_market_best_offer_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Compact Top Of Market Bid Message: This is the message format that will be used to disseminate
-- each side of the PEARL Top of Market for options with low premiums and small aggregate PEARL Best
-- Bid or Offer (PBBO) size.

miax_pearloptions_topofmarket_mach_v1_0_b.compact_top_of_market_bid_message = {}

-- Size: Compact Top Of Market Bid Message
miax_pearloptions_topofmarket_mach_v1_0_b.compact_top_of_market_bid_message.size =
  miax_pearloptions_topofmarket_mach_v1_0_b.nanoseconds.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.product_id.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_price.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_size.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_priority_customer_size.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_condition.size

-- Display: Compact Top Of Market Bid Message
miax_pearloptions_topofmarket_mach_v1_0_b.compact_top_of_market_bid_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Compact Top Of Market Bid Message
miax_pearloptions_topofmarket_mach_v1_0_b.compact_top_of_market_bid_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_pearloptions_topofmarket_mach_v1_0_b.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_pearloptions_topofmarket_mach_v1_0_b.product_id.dissect(buffer, index, packet, parent)

  -- Pbbo Price: BinaryPrc2U
  index, pbbo_price = miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_price.dissect(buffer, index, packet, parent)

  -- Pbbo Size: BinaryU
  index, pbbo_size = miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_size.dissect(buffer, index, packet, parent)

  -- Pbbo Priority Customer Size: BinaryU
  index, pbbo_priority_customer_size = miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_priority_customer_size.dissect(buffer, index, packet, parent)

  -- Pbbo Condition: Alphanumeric
  index, pbbo_condition = miax_pearloptions_topofmarket_mach_v1_0_b.pbbo_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Compact Top Of Market Bid Message
miax_pearloptions_topofmarket_mach_v1_0_b.compact_top_of_market_bid_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.compact_top_of_market_bid_message, buffer(offset, 0))
    local index = miax_pearloptions_topofmarket_mach_v1_0_b.compact_top_of_market_bid_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_topofmarket_mach_v1_0_b.compact_top_of_market_bid_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_topofmarket_mach_v1_0_b.compact_top_of_market_bid_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System State Message: This message format is used to notify the firms of the state changes of the
-- system. This is a notification that applies to each Underlying group. Firms can use notifications
-- as triggers in their system to ensure electronic synchronization of systems.

miax_pearloptions_topofmarket_mach_v1_0_b.system_state_message = {}

-- Size: System State Message
miax_pearloptions_topofmarket_mach_v1_0_b.system_state_message.size =
  miax_pearloptions_topofmarket_mach_v1_0_b.nanoseconds.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.to_m_version.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.session_id.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.system_status.size

-- Display: System State Message
miax_pearloptions_topofmarket_mach_v1_0_b.system_state_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System State Message
miax_pearloptions_topofmarket_mach_v1_0_b.system_state_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_pearloptions_topofmarket_mach_v1_0_b.timestamp.dissect(buffer, index, packet, parent)

  -- To M Version: Alphanumeric
  index, to_m_version = miax_pearloptions_topofmarket_mach_v1_0_b.to_m_version.dissect(buffer, index, packet, parent)

  -- Session Id: BinaryU
  index, session_id = miax_pearloptions_topofmarket_mach_v1_0_b.session_id.dissect(buffer, index, packet, parent)

  -- System Status: Alphanumeric
  index, system_status = miax_pearloptions_topofmarket_mach_v1_0_b.system_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System State Message
miax_pearloptions_topofmarket_mach_v1_0_b.system_state_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.system_state_message, buffer(offset, 0))
    local index = miax_pearloptions_topofmarket_mach_v1_0_b.system_state_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_topofmarket_mach_v1_0_b.system_state_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_topofmarket_mach_v1_0_b.system_state_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Series Update Message: This is the message format that will be used to disseminate all Option
-- series traded on PEARL for the current session. The product ID sent in this message is what will
-- be disseminated in Top of Market BBO and Last Sale messages.

miax_pearloptions_topofmarket_mach_v1_0_b.series_update_message = {}

-- Size: Series Update Message
miax_pearloptions_topofmarket_mach_v1_0_b.series_update_message.size =
  miax_pearloptions_topofmarket_mach_v1_0_b.nanoseconds.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.product_id.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.underlying_symbol.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.security_symbol.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.expiration_date.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.strike_price.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.call_or_put.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.opening_time.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.closing_time.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.restricted_option.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.long_term_option.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.active_on_pearl.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.pearl_bbo_posting_increment_indicator.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.liquidity_acceptance_increment_indicator.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.opening_underlying_market_code.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.reserved_12.size

-- Display: Series Update Message
miax_pearloptions_topofmarket_mach_v1_0_b.series_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Series Update Message
miax_pearloptions_topofmarket_mach_v1_0_b.series_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_pearloptions_topofmarket_mach_v1_0_b.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_pearloptions_topofmarket_mach_v1_0_b.product_id.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_pearloptions_topofmarket_mach_v1_0_b.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = miax_pearloptions_topofmarket_mach_v1_0_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Expiration Date: Alphanumeric
  index, expiration_date = miax_pearloptions_topofmarket_mach_v1_0_b.expiration_date.dissect(buffer, index, packet, parent)

  -- Strike Price: BinaryPrc4U
  index, strike_price = miax_pearloptions_topofmarket_mach_v1_0_b.strike_price.dissect(buffer, index, packet, parent)

  -- Call Or Put: Alphanumeric
  index, call_or_put = miax_pearloptions_topofmarket_mach_v1_0_b.call_or_put.dissect(buffer, index, packet, parent)

  -- Opening Time: Alphanumeric
  index, opening_time = miax_pearloptions_topofmarket_mach_v1_0_b.opening_time.dissect(buffer, index, packet, parent)

  -- Closing Time: Alphanumeric
  index, closing_time = miax_pearloptions_topofmarket_mach_v1_0_b.closing_time.dissect(buffer, index, packet, parent)

  -- Restricted Option: Alphanumeric
  index, restricted_option = miax_pearloptions_topofmarket_mach_v1_0_b.restricted_option.dissect(buffer, index, packet, parent)

  -- Long Term Option: Alphanumeric
  index, long_term_option = miax_pearloptions_topofmarket_mach_v1_0_b.long_term_option.dissect(buffer, index, packet, parent)

  -- Active On Pearl: Alphanumeric
  index, active_on_pearl = miax_pearloptions_topofmarket_mach_v1_0_b.active_on_pearl.dissect(buffer, index, packet, parent)

  -- Pearl Bbo Posting Increment Indicator: Alphanumeric
  index, pearl_bbo_posting_increment_indicator = miax_pearloptions_topofmarket_mach_v1_0_b.pearl_bbo_posting_increment_indicator.dissect(buffer, index, packet, parent)

  -- Liquidity Acceptance Increment Indicator: Alphanumeric
  index, liquidity_acceptance_increment_indicator = miax_pearloptions_topofmarket_mach_v1_0_b.liquidity_acceptance_increment_indicator.dissect(buffer, index, packet, parent)

  -- Opening Underlying Market Code: Alphanumeric
  index, opening_underlying_market_code = miax_pearloptions_topofmarket_mach_v1_0_b.opening_underlying_market_code.dissect(buffer, index, packet, parent)

  -- Reserved 12: Reserved
  if show.padding then
    index, reserved_12 = miax_pearloptions_topofmarket_mach_v1_0_b.reserved_12.dissect(buffer, index, packet, parent)
  else
    index = index + miax_pearloptions_topofmarket_mach_v1_0_b.reserved_12.size
  end

  return index
end

-- Dissect: Series Update Message
miax_pearloptions_topofmarket_mach_v1_0_b.series_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.series_update_message, buffer(offset, 0))
    local index = miax_pearloptions_topofmarket_mach_v1_0_b.series_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_topofmarket_mach_v1_0_b.series_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_topofmarket_mach_v1_0_b.series_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Time Message: This is the message format that will be used to disseminate the “seconds”
-- part of the timestamp that is applicable to all messages that are sent in the current second.

miax_pearloptions_topofmarket_mach_v1_0_b.system_time_message = {}

-- Size: System Time Message
miax_pearloptions_topofmarket_mach_v1_0_b.system_time_message.size =
  miax_pearloptions_topofmarket_mach_v1_0_b.seconds.size

-- Display: System Time Message
miax_pearloptions_topofmarket_mach_v1_0_b.system_time_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Time Message
miax_pearloptions_topofmarket_mach_v1_0_b.system_time_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: SecTime
  index, seconds = miax_pearloptions_topofmarket_mach_v1_0_b.seconds.dissect(buffer, index, packet, parent)

  -- Store Seconds Value
  miax_pearloptions_topofmarket_mach_v1_0_b.seconds.current = seconds

  if not packet.visited then
    miax_pearloptions_topofmarket_mach_v1_0_b.conversation.current.seconds.last = seconds
  end

  return index
end

-- Dissect: System Time Message
miax_pearloptions_topofmarket_mach_v1_0_b.system_time_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.system_time_message, buffer(offset, 0))
    local index = miax_pearloptions_topofmarket_mach_v1_0_b.system_time_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_topofmarket_mach_v1_0_b.system_time_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_topofmarket_mach_v1_0_b.system_time_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Data: Branch

miax_pearloptions_topofmarket_mach_v1_0_b.data = {}

-- Dispatch: Data
miax_pearloptions_topofmarket_mach_v1_0_b.data.dispatch = {
  ["1"] = miax_pearloptions_topofmarket_mach_v1_0_b.system_time_message.dissect,
  ["P"] = miax_pearloptions_topofmarket_mach_v1_0_b.series_update_message.dissect,
  ["S"] = miax_pearloptions_topofmarket_mach_v1_0_b.system_state_message.dissect,
  ["B"] = miax_pearloptions_topofmarket_mach_v1_0_b.compact_top_of_market_bid_message.dissect,
  ["O"] = miax_pearloptions_topofmarket_mach_v1_0_b.compact_top_of_market_best_offer_message.dissect,
  ["W"] = miax_pearloptions_topofmarket_mach_v1_0_b.wide_top_of_market_best_bid_message.dissect,
  ["A"] = miax_pearloptions_topofmarket_mach_v1_0_b.wide_top_of_market_best_offer_message.dissect,
  ["d"] = miax_pearloptions_topofmarket_mach_v1_0_b.compact_double_sided_top_of_market_message.dissect,
  ["D"] = miax_pearloptions_topofmarket_mach_v1_0_b.wide_double_sided_top_of_market_message.dissect,
  ["T"] = miax_pearloptions_topofmarket_mach_v1_0_b.last_sale_message.dissect,
  ["X"] = miax_pearloptions_topofmarket_mach_v1_0_b.trade_cancel_message.dissect,
  ["H"] = miax_pearloptions_topofmarket_mach_v1_0_b.underlying_trading_status_notification.dissect,
}

-- Dissect: Data
miax_pearloptions_topofmarket_mach_v1_0_b.data.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = miax_pearloptions_topofmarket_mach_v1_0_b.data.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Application Message

miax_pearloptions_topofmarket_mach_v1_0_b.application_message = {}

-- Read runtime size of: Application Message
miax_pearloptions_topofmarket_mach_v1_0_b.application_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 4, 2):le_uint()

  return packet_length - 12
end

-- Display: Application Message
miax_pearloptions_topofmarket_mach_v1_0_b.application_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Application Message
miax_pearloptions_topofmarket_mach_v1_0_b.application_message.fields = function(buffer, offset, packet, parent, size_of_application_message)
  local index = offset

  -- Message Type: 1 Byte Ascii String Enum with 12 values
  index, message_type = miax_pearloptions_topofmarket_mach_v1_0_b.message_type.dissect(buffer, index, packet, parent)

  -- Data: Runtime Type with 12 branches
  index = miax_pearloptions_topofmarket_mach_v1_0_b.data.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Application Message
miax_pearloptions_topofmarket_mach_v1_0_b.application_message.dissect = function(buffer, offset, packet, parent, size_of_application_message)
  local size_of_application_message = miax_pearloptions_topofmarket_mach_v1_0_b.application_message.size(buffer, offset)
  local index = offset + size_of_application_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.application_message, buffer(offset, 0))
    local current = miax_pearloptions_topofmarket_mach_v1_0_b.application_message.fields(buffer, offset, packet, parent, size_of_application_message)
    tree.set_len(parent, size_of_application_message)
    local display = miax_pearloptions_topofmarket_mach_v1_0_b.application_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    miax_pearloptions_topofmarket_mach_v1_0_b.application_message.fields(buffer, offset, packet, parent, size_of_application_message)

    return index
  end
end

-- ***********************************************************************
-- Payload: Branch

miax_pearloptions_topofmarket_mach_v1_0_b.payload = {}

-- Dispatch: Payload
miax_pearloptions_topofmarket_mach_v1_0_b.payload.dispatch = {
  [3] = miax_pearloptions_topofmarket_mach_v1_0_b.application_message.dissect,
  [0] = miax_pearloptions_topofmarket_mach_v1_0_b.heartbeat.dissect,
  [1] = miax_pearloptions_topofmarket_mach_v1_0_b.start_of_session.dissect,
  [2] = miax_pearloptions_topofmarket_mach_v1_0_b.end_of_session.dissect,
}

-- Dissect: Payload
miax_pearloptions_topofmarket_mach_v1_0_b.payload.dissect = function(buffer, offset, packet, parent, packet_type)
  local dissect = miax_pearloptions_topofmarket_mach_v1_0_b.payload.dispatch[packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Mach Packet Header: Mach packet header (12 bytes)

miax_pearloptions_topofmarket_mach_v1_0_b.mach_packet_header = {}

-- Size: Mach Packet Header
miax_pearloptions_topofmarket_mach_v1_0_b.mach_packet_header.size =
  miax_pearloptions_topofmarket_mach_v1_0_b.sequence_number.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.packet_length.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.packet_type.size + 
  miax_pearloptions_topofmarket_mach_v1_0_b.session_number.size

-- Display: Mach Packet Header
miax_pearloptions_topofmarket_mach_v1_0_b.mach_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mach Packet Header
miax_pearloptions_topofmarket_mach_v1_0_b.mach_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = miax_pearloptions_topofmarket_mach_v1_0_b.sequence_number.dissect(buffer, index, packet, parent)

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = miax_pearloptions_topofmarket_mach_v1_0_b.packet_length.dissect(buffer, index, packet, parent)

  -- Packet Type: 1 Byte Unsigned Fixed Width Integer Enum with 4 values
  index, packet_type = miax_pearloptions_topofmarket_mach_v1_0_b.packet_type.dissect(buffer, index, packet, parent)

  -- Session Number: 1 Byte Unsigned Fixed Width Integer
  index, session_number = miax_pearloptions_topofmarket_mach_v1_0_b.session_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mach Packet Header
miax_pearloptions_topofmarket_mach_v1_0_b.mach_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.mach_packet_header, buffer(offset, 0))
    local index = miax_pearloptions_topofmarket_mach_v1_0_b.mach_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_topofmarket_mach_v1_0_b.mach_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_topofmarket_mach_v1_0_b.mach_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mach Message

miax_pearloptions_topofmarket_mach_v1_0_b.mach_message = {}

-- Display: Mach Message
miax_pearloptions_topofmarket_mach_v1_0_b.mach_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mach Message
miax_pearloptions_topofmarket_mach_v1_0_b.mach_message.fields = function(buffer, offset, packet, parent, size_of_mach_message)
  local index = offset

  -- Mach Packet Header: Struct of 4 fields
  index, mach_packet_header = miax_pearloptions_topofmarket_mach_v1_0_b.mach_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Packet Type
  local packet_type = buffer(index - 2, 1):uint()

  -- Payload: Runtime Type with 4 branches
  index = miax_pearloptions_topofmarket_mach_v1_0_b.payload.dissect(buffer, index, packet, parent, packet_type)

  return index
end

-- Dissect: Mach Message
miax_pearloptions_topofmarket_mach_v1_0_b.mach_message.dissect = function(buffer, offset, packet, parent, size_of_mach_message)
  local index = offset + size_of_mach_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.fields.mach_message, buffer(offset, 0))
    local decoded, failure = pcall(miax_pearloptions_topofmarket_mach_v1_0_b.mach_message.fields, bounded, offset, packet, parent, size_of_mach_message)
    if not decoded then
      undecoded(failure, parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.experts.undecoded, "Mach Message does not decode within its "..size_of_mach_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_pearloptions_topofmarket_mach_v1_0_b.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Mach Message reads "..(failure - offset).." of its "..size_of_mach_message.." bytes")
    end
    tree.set_len(parent, size_of_mach_message)
    local display = miax_pearloptions_topofmarket_mach_v1_0_b.mach_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(miax_pearloptions_topofmarket_mach_v1_0_b.mach_message.fields, bounded, offset, packet, parent, size_of_mach_message)
    if not decoded then
      undecoded(failure, parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b.experts.undecoded, "Mach Message does not decode within its "..size_of_mach_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_pearloptions_topofmarket_mach_v1_0_b.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Mach Message reads "..(failure - offset).." of its "..size_of_mach_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Packet

miax_pearloptions_topofmarket_mach_v1_0_b.packet = {}

-- Verify required size of Udp packet
miax_pearloptions_topofmarket_mach_v1_0_b.packet.requiredsize = function(buffer)
  return buffer:len() >= miax_pearloptions_topofmarket_mach_v1_0_b.mach_packet_header.size
end

-- Dissect Packet
miax_pearloptions_topofmarket_mach_v1_0_b.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = miax_pearloptions_topofmarket_mach_v1_0_b.conversation.data(packet)
  if not packet.visited then
    data.seconds.frames[packet.number] = data.seconds.last
  end
  miax_pearloptions_topofmarket_mach_v1_0_b.seconds.current = data.seconds.frames[packet.number]
  miax_pearloptions_topofmarket_mach_v1_0_b.conversation.current = data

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
      parent:add_proto_expert_info(omi_miax_pearloptions_topofmarket_mach_v1_0_b.experts.undecoded, "Packet Length runs past the end of the payload")
      break
    end

    -- Dependency element: Packet Length
    local packet_length = buffer(index + 8, 2):le_uint()

    -- Stop where the size cannot hold what it is read from
    if packet_length < 12 then
      parent:add_proto_expert_info(omi_miax_pearloptions_topofmarket_mach_v1_0_b.experts.packet_length_too_small, "Mach Message of "..packet_length.." bytes ends inside its Mach Packet Header")
      break
    end

    -- Runtime Size Of: Mach Message
    index, mach_message = miax_pearloptions_topofmarket_mach_v1_0_b.mach_message.dissect(buffer, index, packet, parent, packet_length)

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
function omi_miax_pearloptions_topofmarket_mach_v1_0_b.init()
  miax_pearloptions_topofmarket_mach_v1_0_b.seconds.current = nil
  miax_pearloptions_topofmarket_mach_v1_0_b.conversation.current = nil
  miax_pearloptions_topofmarket_mach_v1_0_b.conversation.flows = {}
end

-- Dissector for Miax PearlOptions TopOfMarket Mach 1.0.b
function omi_miax_pearloptions_topofmarket_mach_v1_0_b.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_miax_pearloptions_topofmarket_mach_v1_0_b.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_miax_pearloptions_topofmarket_mach_v1_0_b, buffer(), omi_miax_pearloptions_topofmarket_mach_v1_0_b.description, "("..buffer:len().." Bytes)")
  return miax_pearloptions_topofmarket_mach_v1_0_b.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
miax_pearloptions_topofmarket_mach_v1_0_b.packet.fingerprint = function(buffer)
  if buffer:len() < 11 then
    return false
  end

  local packet_type = buffer(10, 1):uint()

  -- Application Message
  if packet_type == 3 then
    return true
  end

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

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Miax PearlOptions TopOfMarket Mach 1.0.b (Udp)
local function omi_miax_pearloptions_topofmarket_mach_v1_0_b_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not miax_pearloptions_topofmarket_mach_v1_0_b.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not miax_pearloptions_topofmarket_mach_v1_0_b.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_miax_pearloptions_topofmarket_mach_v1_0_b
  omi_miax_pearloptions_topofmarket_mach_v1_0_b.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Miax PearlOptions TopOfMarket Mach 1.0.b
omi_miax_pearloptions_topofmarket_mach_v1_0_b:register_heuristic("udp", omi_miax_pearloptions_topofmarket_mach_v1_0_b_udp_heuristic)

-- Register Miax PearlOptions TopOfMarket Mach 1.0.b for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_miax_pearloptions_topofmarket_mach_v1_0_b)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Miami International Holdings
--   Version: 1.0.b
--   Date: Monday, February 27, 2017
--   Specification: PEARL Top Of Market Feed ToM v1.0b.pdf
--   Specification: MIAX_PEARL_MIAX_MACH_Protocol_v1_2d.pdf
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
