-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Miax MiaxOptions TopOfMarket Mach 1.9 Protocol
local omi_miax_miaxoptions_topofmarket_mach_v1_9 = Proto("Omi.Miax.MiaxOptions.TopOfMarket.Mach.v1.9", "Miax MiaxOptions TopOfMarket Mach 1.9")

-- Protocol table
local miax_miaxoptions_topofmarket_mach_v1_9 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Miax MiaxOptions TopOfMarket Mach 1.9 Fields
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.active_on_miax = ProtoField.new("Active On Miax", "miax.miaxoptions.topofmarket.mach.v1.9.activeonmiax", ftypes.STRING, nil, nil, nil, "Indicates if this symbol is tradable on MIAX in the current session: “A” = Active (tradable) on MIAX “I” = Inactive (not tradable) on MIAX")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.application_message = ProtoField.new("Application Message", "miax.miaxoptions.topofmarket.mach.v1.9.applicationmessage", ftypes.STRING)
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.bid_condition = ProtoField.new("Bid Condition", "miax.miaxoptions.topofmarket.mach.v1.9.bidcondition", ftypes.STRING, nil, nil, nil, "Bid Condition Values")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.bid_price_2 = ProtoField.new("Bid Price 2", "miax.miaxoptions.topofmarket.mach.v1.9.bidprice2", ftypes.DOUBLE, nil, nil, nil, "MIAX best bid price at the time stated in Timestamp and side specified in Message Type")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.bid_price_4 = ProtoField.new("Bid Price 4", "miax.miaxoptions.topofmarket.mach.v1.9.bidprice4", ftypes.DOUBLE, nil, nil, nil, "MIAX best bid price at the time stated in Timestamp and side specified in Message Type")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.bid_priority_customer_size_2 = ProtoField.new("Bid Priority Customer Size 2", "miax.miaxoptions.topofmarket.mach.v1.9.bidprioritycustomersize2", ftypes.UINT16, nil, nil, nil, "Aggregate size of Priority Customer contracts at the MIAX Best Bid Price")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.bid_priority_customer_size_4 = ProtoField.new("Bid Priority Customer Size 4", "miax.miaxoptions.topofmarket.mach.v1.9.bidprioritycustomersize4", ftypes.UINT32, nil, nil, nil, "Aggregate size of Priority Customer contracts at the MIAX Best Bid Price")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.bid_size_2 = ProtoField.new("Bid Size 2", "miax.miaxoptions.topofmarket.mach.v1.9.bidsize2", ftypes.UINT16, nil, nil, nil, "Aggregate size at MIAX best bid Price at the time stated in Timestamp and side specified in Message Type")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.bid_size_4 = ProtoField.new("Bid Size 4", "miax.miaxoptions.topofmarket.mach.v1.9.bidsize4", ftypes.UINT32, nil, nil, nil, "Aggregate size at MIAX best bid Price at the time stated in Timestamp and side specified in Message Type")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.call_or_put = ProtoField.new("Call Or Put", "miax.miaxoptions.topofmarket.mach.v1.9.callorput", ftypes.STRING, nil, nil, nil, "Option Type: “C” = Call, “P” = Put")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.closing_time = ProtoField.new("Closing Time", "miax.miaxoptions.topofmarket.mach.v1.9.closingtime", ftypes.STRING, nil, nil, nil, "Expressed in HH:MM:SS format. Eg: 16:15:00")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.correction_number = ProtoField.new("Correction Number", "miax.miaxoptions.topofmarket.mach.v1.9.correctionnumber", ftypes.UINT8, nil, nil, nil, "Trade correction number. 0 for New trades. Greater than or equal to 0 for trades resulting from corrections/adjustments.")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.event_reason = ProtoField.new("Event Reason", "miax.miaxoptions.topofmarket.mach.v1.9.eventreason", ftypes.STRING, nil, nil, nil, "Values: “A” = This event resulted from automatic/market driven event “M” = MIAX manually initiated this event")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.expected_event_time_nano_seconds_part = ProtoField.new("Expected Event Time Nano Seconds Part", "miax.miaxoptions.topofmarket.mach.v1.9.expectedeventtimenanosecondspart", ftypes.UINT32, nil, nil, nil, "Nano-seconds portion of the expected time of the event. Specifies number of nano-seconds since the seconds specified in “Expected Event Time Seconds” field.")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.expected_event_time_seconds_part_utc = ProtoField.new("Expected Event Time Seconds Part", "miax.miaxoptions.topofmarket.mach.v1.9.expectedeventtimesecondspart.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Seconds portion of the expected time of the event. Always use in conjunction with the Nano-seconds part field.")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.expected_event_time_seconds_part = ProtoField.new("Expected Event Time Seconds Part", "miax.miaxoptions.topofmarket.mach.v1.9.expectedeventtimesecondspart", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Seconds portion of the expected time of the event. Always use in conjunction with the Nano-seconds part field.")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.expiration_date = ProtoField.new("Expiration Date", "miax.miaxoptions.topofmarket.mach.v1.9.expirationdate", ftypes.STRING, nil, nil, nil, "Expiration date of the option in YYYYMMDD format")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.liquidity_acceptance_increment_indicator = ProtoField.new("Liquidity Acceptance Increment Indicator", "miax.miaxoptions.topofmarket.mach.v1.9.liquidityacceptanceincrementindicator", ftypes.STRING, nil, nil, nil, "This is the Minimum Price Variation for Quote/Order acceptance as per MIAX rules")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.long_term_option = ProtoField.new("Long Term Option", "miax.miaxoptions.topofmarket.mach.v1.9.longtermoption", ftypes.STRING, nil, nil, nil, "“Y” = Far month expiration, “N” = Near month expiration (as defined by MIAX rules)")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.mbbo_condition = ProtoField.new("Mbbo Condition", "miax.miaxoptions.topofmarket.mach.v1.9.mbbocondition", ftypes.STRING, nil, nil, nil, "MBBO Condition Values")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.mbbo_price_2 = ProtoField.new("Mbbo Price 2", "miax.miaxoptions.topofmarket.mach.v1.9.mbboprice2", ftypes.DOUBLE, nil, nil, nil, "MIAX Best price at the time stated in Timestamp and side specified in Message Type")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.mbbo_price_4 = ProtoField.new("Mbbo Price 4", "miax.miaxoptions.topofmarket.mach.v1.9.mbboprice4", ftypes.DOUBLE, nil, nil, nil, "MIAX Best price at the time stated in Timestamp and side specified in Message Type")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.mbbo_priority_customer_size_2 = ProtoField.new("Mbbo Priority Customer Size 2", "miax.miaxoptions.topofmarket.mach.v1.9.mbboprioritycustomersize2", ftypes.UINT16, nil, nil, nil, "Aggregate size of Priority Customer contracts at the MIAX Best Price")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.mbbo_priority_customer_size_4 = ProtoField.new("Mbbo Priority Customer Size 4", "miax.miaxoptions.topofmarket.mach.v1.9.mbboprioritycustomersize4", ftypes.UINT32, nil, nil, nil, "Aggregate size of Priority Customer contracts at the MIAX Best Price")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.mbbo_size_2 = ProtoField.new("Mbbo Size 2", "miax.miaxoptions.topofmarket.mach.v1.9.mbbosize2", ftypes.UINT16, nil, nil, nil, "Aggregate size at MIAX Best Price at the time stated in Timestamp and side specified in Message Type")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.mbbo_size_4 = ProtoField.new("Mbbo Size 4", "miax.miaxoptions.topofmarket.mach.v1.9.mbbosize4", ftypes.UINT32, nil, nil, nil, "Aggregate size at MIAX Best Price at the time stated in Timestamp and side specified in Message Type")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.message_type = ProtoField.new("Message Type", "miax.miaxoptions.topofmarket.mach.v1.9.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.miax_bbo_posting_increment_indicator = ProtoField.new("Miax Bbo Posting Increment Indicator", "miax.miaxoptions.topofmarket.mach.v1.9.miaxbbopostingincrementindicator", ftypes.STRING, nil, nil, nil, "This is the Minimum Price Variation as agreed to by the Options industry (penny pilot program) and as published by MIAX")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.nanoseconds = ProtoField.new("Nanoseconds", "miax.miaxoptions.topofmarket.mach.v1.9.nanoseconds", ftypes.UINT32, nil, nil, nil, "Time at which this product is added/updated on MIAX system today.")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.offer_condition = ProtoField.new("Offer Condition", "miax.miaxoptions.topofmarket.mach.v1.9.offercondition", ftypes.STRING, nil, nil, nil, "Valid Values:")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.offer_price_2 = ProtoField.new("Offer Price 2", "miax.miaxoptions.topofmarket.mach.v1.9.offerprice2", ftypes.DOUBLE, nil, nil, nil, "MIAX best offer price at the time stated in Timestamp and side specified in Message Type")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.offer_price_4 = ProtoField.new("Offer Price 4", "miax.miaxoptions.topofmarket.mach.v1.9.offerprice4", ftypes.DOUBLE, nil, nil, nil, "MIAX best offer price at the time stated in Timestamp and side specified in Message Type")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.offer_priority_customer_size_2 = ProtoField.new("Offer Priority Customer Size 2", "miax.miaxoptions.topofmarket.mach.v1.9.offerprioritycustomersize2", ftypes.UINT16, nil, nil, nil, "Aggregate size of Priority Customer contracts at the MIAX Best Offer Price")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.offer_priority_customer_size_4 = ProtoField.new("Offer Priority Customer Size 4", "miax.miaxoptions.topofmarket.mach.v1.9.offerprioritycustomersize4", ftypes.UINT32, nil, nil, nil, "Aggregate size of Priority Customer contracts at the MIAX Best Offer Price")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.offer_size_2 = ProtoField.new("Offer Size 2", "miax.miaxoptions.topofmarket.mach.v1.9.offersize2", ftypes.UINT16, nil, nil, nil, "Aggregate size at MIAX best offer Price at the time stated in Timestamp and side specified in Message Type")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.offer_size_4 = ProtoField.new("Offer Size 4", "miax.miaxoptions.topofmarket.mach.v1.9.offersize4", ftypes.UINT32, nil, nil, nil, "Aggregate size at MIAX best offer Price at the time stated in Timestamp and side specified in Message Type")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.opening_time = ProtoField.new("Opening Time", "miax.miaxoptions.topofmarket.mach.v1.9.openingtime", ftypes.STRING, nil, nil, nil, "Expressed in HH:MM:SS format. Eg: 09:30:00")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.opening_underlying_market_code = ProtoField.new("Opening Underlying Market Code", "miax.miaxoptions.topofmarket.mach.v1.9.openingunderlyingmarketcode", ftypes.STRING, nil, nil, nil, "Options opening will be triggered on receipt of Opening quote/trade from this Underlying market:")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.packet_length = ProtoField.new("Packet Length", "miax.miaxoptions.topofmarket.mach.v1.9.packetlength", ftypes.UINT16, nil, nil, nil, "Length of the packet, including the header and application data")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.packet_type = ProtoField.new("Packet Type", "miax.miaxoptions.topofmarket.mach.v1.9.packettype", ftypes.UINT8, nil, nil, nil, "Mach protocol packet type")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.priority_quote_width = ProtoField.new("Priority Quote Width", "miax.miaxoptions.topofmarket.mach.v1.9.priorityquotewidth", ftypes.DOUBLE, nil, nil, nil, "Maximum allowable width for a quote for this Option during regular trading in order to be considered as Priority Quote. 0 when Priority Quote Width is not applicable.")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.product_id = ProtoField.new("Product Id", "miax.miaxoptions.topofmarket.mach.v1.9.productid", ftypes.UINT32, nil, nil, nil, "MIAX Product ID mapped to a given option. It is assigned per trading session and is valid for that session.")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.reference_correction_number = ProtoField.new("Reference Correction Number", "miax.miaxoptions.topofmarket.mach.v1.9.referencecorrectionnumber", ftypes.UINT8, nil, nil, nil, "Correction Number of the trade that was just corrected/adjusted. 0 for new trades.")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.reference_trade_id = ProtoField.new("Reference Trade Id", "miax.miaxoptions.topofmarket.mach.v1.9.referencetradeid", ftypes.UINT32, nil, nil, nil, "0 (zero) if new trade. Trade ID of the original trade if this trade originated as a correction of the original trade.")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.reserved_8 = ProtoField.new("Reserved 8", "miax.miaxoptions.topofmarket.mach.v1.9.reserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.restricted_option = ProtoField.new("Restricted Option", "miax.miaxoptions.topofmarket.mach.v1.9.restrictedoption", ftypes.STRING, nil, nil, nil, "“Y” = MIAX will accept position closing orders only")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.seconds_utc = ProtoField.new("Seconds", "miax.miaxoptions.topofmarket.mach.v1.9.seconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Seconds part of the time that applies to all messages that gets disseminated until this message gets sent again.")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.seconds = ProtoField.new("Seconds", "miax.miaxoptions.topofmarket.mach.v1.9.seconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Seconds part of the time that applies to all messages that gets disseminated until this message gets sent again.")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.security_symbol = ProtoField.new("Security Symbol", "miax.miaxoptions.topofmarket.mach.v1.9.securitysymbol", ftypes.STRING, nil, nil, nil, "Option Security Symbol")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.sequence_number = ProtoField.new("Sequence Number", "miax.miaxoptions.topofmarket.mach.v1.9.sequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of this data packet")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.session_id = ProtoField.new("Session Id", "miax.miaxoptions.topofmarket.mach.v1.9.sessionid", ftypes.UINT32, nil, nil, nil, "MIAX assigned ID for the current trading session")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.session_number = ProtoField.new("Session Number", "miax.miaxoptions.topofmarket.mach.v1.9.sessionnumber", ftypes.UINT8, nil, nil, nil, "The Session this packet was generated from")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.strike_price = ProtoField.new("Strike Price", "miax.miaxoptions.topofmarket.mach.v1.9.strikeprice", ftypes.DOUBLE, nil, nil, nil, "Explicit strike price of the option. Refer to data types for field processing notes")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.system_status = ProtoField.new("System Status", "miax.miaxoptions.topofmarket.mach.v1.9.systemstatus", ftypes.STRING, nil, nil, nil, "Current system status: “S” = Start of System hours “C” = End of System hours, “1” = Start of Test Session (sent before tests). “2” = End of Test Session.")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.to_m_version = ProtoField.new("To M Version", "miax.miaxoptions.topofmarket.mach.v1.9.tomversion", ftypes.STRING, nil, nil, nil, "Eg: ToM01.01")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.trade_condition = ProtoField.new("Trade Condition", "miax.miaxoptions.topofmarket.mach.v1.9.tradecondition", ftypes.STRING, nil, nil, nil, "Trade Condition Values")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.trade_id = ProtoField.new("Trade Id", "miax.miaxoptions.topofmarket.mach.v1.9.tradeid", ftypes.UINT32, nil, nil, nil, "Unique Trade ID assigned to every Trade.")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.trade_price = ProtoField.new("Trade Price", "miax.miaxoptions.topofmarket.mach.v1.9.tradeprice", ftypes.DOUBLE, nil, nil, nil, "Price at which this product traded")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.trade_size = ProtoField.new("Trade Size", "miax.miaxoptions.topofmarket.mach.v1.9.tradesize", ftypes.UINT32, nil, nil, nil, "Number of contracts executed in this trade")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.trading_status = ProtoField.new("Trading Status", "miax.miaxoptions.topofmarket.mach.v1.9.tradingstatus", ftypes.STRING, nil, nil, nil, "“H” = MIAX has halted trading for this Underlying Symbol")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.underlying_symbol = ProtoField.new("Underlying Symbol", "miax.miaxoptions.topofmarket.mach.v1.9.underlyingsymbol", ftypes.STRING, nil, nil, nil, "Stock Symbol for the option.")

-- Miax MiaxOptions TopOfMarket Mach 1.9 Framing
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.mach_message = ProtoField.new("Mach Message", "miax.miaxoptions.topofmarket.mach.v1.9.machmessage", ftypes.STRING)
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.mach_packet_header = ProtoField.new("Mach Packet Header", "miax.miaxoptions.topofmarket.mach.v1.9.machpacketheader", ftypes.STRING, nil, nil, nil, "Mach packet header (12 bytes)")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.packet = ProtoField.new("Packet", "miax.miaxoptions.topofmarket.mach.v1.9.packet", ftypes.STRING)

-- Miax MiaxOptions TopOfMarket 1.9 Application Messages
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.double_sided_top_of_market_compact_message = ProtoField.new("Double Sided Top Of Market Compact Message", "miax.miaxoptions.topofmarket.mach.v1.9.doublesidedtopofmarketcompactmessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used, in the refresh service only, to disseminate both sides of the MIAX Top of Market for options with low premiums and small aggregate MIAX Best Bid or Offer (MBBO) size.")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.series_update = ProtoField.new("Series Update", "miax.miaxoptions.topofmarket.mach.v1.9.seriesupdate", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate all Option series traded on MIAX for the current session. The product ID sent in this message is what will be disseminated in Top of Market BBO and Last Sale messages.")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.system_state_message = ProtoField.new("System State Message", "miax.miaxoptions.topofmarket.mach.v1.9.systemstatemessage", ftypes.STRING, nil, nil, nil, "This message format is used to notify the firms of the state changes of the system. This is a notification that applies to each Underlying group. Firms can use notifications as triggers in their system to ensure electronic synchronization of systems.")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.system_time_message = ProtoField.new("System Time Message", "miax.miaxoptions.topofmarket.mach.v1.9.systemtimemessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate the “seconds” part of the timestamp that is applicable to all messages that are sent in the current second.")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.top_of_market_bid_compact_message = ProtoField.new("Top Of Market Bid Compact Message", "miax.miaxoptions.topofmarket.mach.v1.9.topofmarketbidcompactmessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate each side of the MIAX Top of Market for options with low premiums and small aggregate MIAX Best Bid or Offer (MBBO) size")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.top_of_market_offer_compact_message = ProtoField.new("Top Of Market Offer Compact Message", "miax.miaxoptions.topofmarket.mach.v1.9.topofmarketoffercompactmessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate each side of the MIAX Top of Market for options with low premiums and small aggregate MIAX Best Bid or Offer (MBBO) size")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.trade_cancel_message = ProtoField.new("Trade Cancel Message", "miax.miaxoptions.topofmarket.mach.v1.9.tradecancelmessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate canceled Trades that are resulting from Trade cancellations or corrections on MIAX during the current trading session")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.trade_message = ProtoField.new("Trade Message", "miax.miaxoptions.topofmarket.mach.v1.9.trademessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate Trades that are resulting from executions on MIAX during the current trading session.")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.underlying_trading_status_message = ProtoField.new("Underlying Trading Status Message", "miax.miaxoptions.topofmarket.mach.v1.9.underlyingtradingstatusmessage", ftypes.STRING, nil, nil, nil, "This message format will be used to notify firms of changes to the trading status of all the options of an underlying")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.wide_double_sided_top_of_market_message = ProtoField.new("Wide Double Sided Top Of Market Message", "miax.miaxoptions.topofmarket.mach.v1.9.widedoublesidedtopofmarketmessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used, in the refresh service only, to disseminate both sides of the MIAX Top of Market for options with high premiums or large aggregate MIAX Best Bid or Offer (MBBO) sizes.")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.wide_top_of_market_bid_message = ProtoField.new("Wide Top Of Market Bid Message", "miax.miaxoptions.topofmarket.mach.v1.9.widetopofmarketbidmessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate MIAX Top of Market for options with high premiums or large aggregate MIAX Best Bid or Offer (MBBO) size.")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.wide_top_of_market_offer_message = ProtoField.new("Wide Top Of Market Offer Message", "miax.miaxoptions.topofmarket.mach.v1.9.widetopofmarketoffermessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate MIAX Top of Market for options with high premiums or large aggregate MIAX Best Bid or Offer (MBBO) size.")

-- Miax MiaxOptions TopOfMarket 1.9 Session Messages
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.end_of_session = ProtoField.new("End Of Session", "miax.miaxoptions.topofmarket.mach.v1.9.endofsession", ftypes.BYTES, nil, nil, nil, "Mach end of session")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.heartbeat = ProtoField.new("Heartbeat", "miax.miaxoptions.topofmarket.mach.v1.9.heartbeat", ftypes.BYTES, nil, nil, nil, "Mach heartbeat packet")
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.start_of_session = ProtoField.new("Start Of Session", "miax.miaxoptions.topofmarket.mach.v1.9.startofsession", ftypes.BYTES, nil, nil, nil, "Mach Start of session")

-- Miax MiaxOptions TopOfMarket Mach 1.9 Generated Fields
omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.timestamp = ProtoField.new("Timestamp", "miax.miaxoptions.topofmarket.mach.v1.9.timestamp", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_miax_miaxoptions_topofmarket_mach_v1_9.experts.undecoded = ProtoExpert.new("miax.miaxoptions.topofmarket.mach.v1.9.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_miax_miaxoptions_topofmarket_mach_v1_9.experts.trailing_bytes = ProtoExpert.new("miax.miaxoptions.topofmarket.mach.v1.9.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_miax_miaxoptions_topofmarket_mach_v1_9.experts.packet_length_too_small = ProtoExpert.new("miax.miaxoptions.topofmarket.mach.v1.9.packetlengthtoosmall", "Packet Length too small to reach the end of its Mach Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Miax MiaxOptions TopOfMarket Mach 1.9 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "DateTime Local", 2 },
  { 3, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
miax_miaxoptions_topofmarket_mach_v1_9.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Miax MiaxOptions TopOfMarket Mach 1.9 Element Dissection Options
show.structs = true
show.application_messages = true
show.headers = true
show.padding = false

-- Register Miax MiaxOptions TopOfMarket Mach 1.9 Show Options
omi_miax_miaxoptions_topofmarket_mach_v1_9.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_miax_miaxoptions_topofmarket_mach_v1_9.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_miax_miaxoptions_topofmarket_mach_v1_9.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_miax_miaxoptions_topofmarket_mach_v1_9.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")

omi_miax_miaxoptions_topofmarket_mach_v1_9.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_miax_miaxoptions_topofmarket_mach_v1_9.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_miax_miaxoptions_topofmarket_mach_v1_9.prefs.show_application_messages then
    show.application_messages = omi_miax_miaxoptions_topofmarket_mach_v1_9.prefs.show_application_messages
  end
  if show.headers ~= omi_miax_miaxoptions_topofmarket_mach_v1_9.prefs.show_headers then
    show.headers = omi_miax_miaxoptions_topofmarket_mach_v1_9.prefs.show_headers
  end
  if show.padding ~= omi_miax_miaxoptions_topofmarket_mach_v1_9.prefs.show_padding then
    show.padding = omi_miax_miaxoptions_topofmarket_mach_v1_9.prefs.show_padding
  end
  if show.structs ~= omi_miax_miaxoptions_topofmarket_mach_v1_9.prefs.show_structs then
    show.structs = omi_miax_miaxoptions_topofmarket_mach_v1_9.prefs.show_structs
  end
  if miax_miaxoptions_topofmarket_mach_v1_9.timestamp_format ~= omi_miax_miaxoptions_topofmarket_mach_v1_9.prefs.timestamp_format then
    miax_miaxoptions_topofmarket_mach_v1_9.timestamp_format = omi_miax_miaxoptions_topofmarket_mach_v1_9.prefs.timestamp_format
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
miax_miaxoptions_topofmarket_mach_v1_9.conversation = {}
miax_miaxoptions_topofmarket_mach_v1_9.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
miax_miaxoptions_topofmarket_mach_v1_9.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
miax_miaxoptions_topofmarket_mach_v1_9.conversation.data = function(packet)
  local key = miax_miaxoptions_topofmarket_mach_v1_9.conversation.key(packet)
  local data = miax_miaxoptions_topofmarket_mach_v1_9.conversation.flows[key]
  if data == nil then
    data = { seconds = { last = nil, frames = {} } }
    miax_miaxoptions_topofmarket_mach_v1_9.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
miax_miaxoptions_topofmarket_mach_v1_9.conversation.current = nil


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
-- Miax MiaxOptions TopOfMarket Mach 1.9 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Active On Miax: Indicates if this symbol is tradable on MIAX in the current session: “A” = Active
-- (tradable) on MIAX “I” = Inactive (not tradable) on MIAX

miax_miaxoptions_topofmarket_mach_v1_9.active_on_miax = {}

-- Size: Active On Miax
miax_miaxoptions_topofmarket_mach_v1_9.active_on_miax.size = 1

-- Parse: Active On Miax
miax_miaxoptions_topofmarket_mach_v1_9.active_on_miax.parse = TvbRange.string

-- Display: Active On Miax
miax_miaxoptions_topofmarket_mach_v1_9.active_on_miax.labels = {
  ["A"] = "Active On Miax: Active (A)",
  ["I"] = "Active On Miax: Inactive (I)",
}

miax_miaxoptions_topofmarket_mach_v1_9.active_on_miax.display = function(value)
  return miax_miaxoptions_topofmarket_mach_v1_9.active_on_miax.labels[value] or "Active On Miax: Unknown("..value..")"
end

-- Dissect: Active On Miax
miax_miaxoptions_topofmarket_mach_v1_9.active_on_miax.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.active_on_miax.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.active_on_miax.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.active_on_miax.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.active_on_miax, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Condition: Bid Condition Values

miax_miaxoptions_topofmarket_mach_v1_9.bid_condition = {}

-- Size: Bid Condition
miax_miaxoptions_topofmarket_mach_v1_9.bid_condition.size = 1

-- Parse: Bid Condition
miax_miaxoptions_topofmarket_mach_v1_9.bid_condition.parse = TvbRange.string

-- Display: Bid Condition
miax_miaxoptions_topofmarket_mach_v1_9.bid_condition.labels = {
  ["A"] = "Bid Condition: Regular (A)",
  ["B"] = "Bid Condition: Public Customer Interest (B)",
  ["C"] = "Bid Condition: Not Firm (C)",
  ["R"] = "Bid Condition: Reserved (R)",
  ["T"] = "Bid Condition: Trading Halt (T)",
}

miax_miaxoptions_topofmarket_mach_v1_9.bid_condition.display = function(value)
  return miax_miaxoptions_topofmarket_mach_v1_9.bid_condition.labels[value] or "Bid Condition: Unknown("..value..")"
end

-- Dissect: Bid Condition
miax_miaxoptions_topofmarket_mach_v1_9.bid_condition.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.bid_condition.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.bid_condition.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.bid_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.bid_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price 2: MIAX best bid price at the time stated in Timestamp and side specified in Message
-- Type

miax_miaxoptions_topofmarket_mach_v1_9.bid_price_2 = {}

-- Size: Bid Price 2
miax_miaxoptions_topofmarket_mach_v1_9.bid_price_2.size = 2

-- Parse: Bid Price 2
miax_miaxoptions_topofmarket_mach_v1_9.bid_price_2.parse = TvbRange.le_uint

-- Display: Bid Price 2
miax_miaxoptions_topofmarket_mach_v1_9.bid_price_2.display = function(value)
  return "Bid Price 2: "..value
end

-- Translate: Bid Price 2
miax_miaxoptions_topofmarket_mach_v1_9.bid_price_2.translate = function(raw)
  return raw/100
end

-- Dissect: Bid Price 2
miax_miaxoptions_topofmarket_mach_v1_9.bid_price_2.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.bid_price_2.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_topofmarket_mach_v1_9.bid_price_2.parse(range)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.bid_price_2.translate(raw)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.bid_price_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.bid_price_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price 4: MIAX best bid price at the time stated in Timestamp and side specified in Message
-- Type

miax_miaxoptions_topofmarket_mach_v1_9.bid_price_4 = {}

-- Size: Bid Price 4
miax_miaxoptions_topofmarket_mach_v1_9.bid_price_4.size = 4

-- Parse: Bid Price 4
miax_miaxoptions_topofmarket_mach_v1_9.bid_price_4.parse = TvbRange.le_uint

-- Display: Bid Price 4
miax_miaxoptions_topofmarket_mach_v1_9.bid_price_4.display = function(value)
  return "Bid Price 4: "..value
end

-- Translate: Bid Price 4
miax_miaxoptions_topofmarket_mach_v1_9.bid_price_4.translate = function(raw)
  return raw/100
end

-- Dissect: Bid Price 4
miax_miaxoptions_topofmarket_mach_v1_9.bid_price_4.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.bid_price_4.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_topofmarket_mach_v1_9.bid_price_4.parse(range)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.bid_price_4.translate(raw)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.bid_price_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.bid_price_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Priority Customer Size 2: Aggregate size of Priority Customer contracts at the MIAX Best Bid
-- Price

miax_miaxoptions_topofmarket_mach_v1_9.bid_priority_customer_size_2 = {}

-- Size: Bid Priority Customer Size 2
miax_miaxoptions_topofmarket_mach_v1_9.bid_priority_customer_size_2.size = 2

-- Parse: Bid Priority Customer Size 2
miax_miaxoptions_topofmarket_mach_v1_9.bid_priority_customer_size_2.parse = TvbRange.le_uint

-- Display: Bid Priority Customer Size 2
miax_miaxoptions_topofmarket_mach_v1_9.bid_priority_customer_size_2.display = function(value)
  return "Bid Priority Customer Size 2: "..value
end

-- Dissect: Bid Priority Customer Size 2
miax_miaxoptions_topofmarket_mach_v1_9.bid_priority_customer_size_2.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.bid_priority_customer_size_2.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.bid_priority_customer_size_2.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.bid_priority_customer_size_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.bid_priority_customer_size_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Priority Customer Size 4: Aggregate size of Priority Customer contracts at the MIAX Best Bid
-- Price

miax_miaxoptions_topofmarket_mach_v1_9.bid_priority_customer_size_4 = {}

-- Size: Bid Priority Customer Size 4
miax_miaxoptions_topofmarket_mach_v1_9.bid_priority_customer_size_4.size = 4

-- Parse: Bid Priority Customer Size 4
miax_miaxoptions_topofmarket_mach_v1_9.bid_priority_customer_size_4.parse = TvbRange.le_uint

-- Display: Bid Priority Customer Size 4
miax_miaxoptions_topofmarket_mach_v1_9.bid_priority_customer_size_4.display = function(value)
  return "Bid Priority Customer Size 4: "..value
end

-- Dissect: Bid Priority Customer Size 4
miax_miaxoptions_topofmarket_mach_v1_9.bid_priority_customer_size_4.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.bid_priority_customer_size_4.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.bid_priority_customer_size_4.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.bid_priority_customer_size_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.bid_priority_customer_size_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size 2: Aggregate size at MIAX best bid Price at the time stated in Timestamp and side
-- specified in Message Type

miax_miaxoptions_topofmarket_mach_v1_9.bid_size_2 = {}

-- Size: Bid Size 2
miax_miaxoptions_topofmarket_mach_v1_9.bid_size_2.size = 2

-- Parse: Bid Size 2
miax_miaxoptions_topofmarket_mach_v1_9.bid_size_2.parse = TvbRange.le_uint

-- Display: Bid Size 2
miax_miaxoptions_topofmarket_mach_v1_9.bid_size_2.display = function(value)
  return "Bid Size 2: "..value
end

-- Dissect: Bid Size 2
miax_miaxoptions_topofmarket_mach_v1_9.bid_size_2.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.bid_size_2.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.bid_size_2.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.bid_size_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.bid_size_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size 4: Aggregate size at MIAX best bid Price at the time stated in Timestamp and side
-- specified in Message Type

miax_miaxoptions_topofmarket_mach_v1_9.bid_size_4 = {}

-- Size: Bid Size 4
miax_miaxoptions_topofmarket_mach_v1_9.bid_size_4.size = 4

-- Parse: Bid Size 4
miax_miaxoptions_topofmarket_mach_v1_9.bid_size_4.parse = TvbRange.le_uint

-- Display: Bid Size 4
miax_miaxoptions_topofmarket_mach_v1_9.bid_size_4.display = function(value)
  return "Bid Size 4: "..value
end

-- Dissect: Bid Size 4
miax_miaxoptions_topofmarket_mach_v1_9.bid_size_4.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.bid_size_4.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.bid_size_4.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.bid_size_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.bid_size_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Call Or Put: Option Type: “C” = Call, “P” = Put

miax_miaxoptions_topofmarket_mach_v1_9.call_or_put = {}

-- Size: Call Or Put
miax_miaxoptions_topofmarket_mach_v1_9.call_or_put.size = 1

-- Parse: Call Or Put
miax_miaxoptions_topofmarket_mach_v1_9.call_or_put.parse = TvbRange.string

-- Display: Call Or Put
miax_miaxoptions_topofmarket_mach_v1_9.call_or_put.labels = {
  ["C"] = "Call Or Put: Call (C)",
  ["P"] = "Call Or Put: Put (P)",
}

miax_miaxoptions_topofmarket_mach_v1_9.call_or_put.display = function(value)
  return miax_miaxoptions_topofmarket_mach_v1_9.call_or_put.labels[value] or "Call Or Put: Unknown("..value..")"
end

-- Dissect: Call Or Put
miax_miaxoptions_topofmarket_mach_v1_9.call_or_put.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.call_or_put.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.call_or_put.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.call_or_put.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.call_or_put, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Closing Time: Expressed in HH:MM:SS format. Eg: 16:15:00

miax_miaxoptions_topofmarket_mach_v1_9.closing_time = {}

-- Size: Closing Time
miax_miaxoptions_topofmarket_mach_v1_9.closing_time.size = 8

-- Display: Closing Time
miax_miaxoptions_topofmarket_mach_v1_9.closing_time.display = function(value)
  return "Closing Time: "..value
end

-- Dissect: Closing Time
miax_miaxoptions_topofmarket_mach_v1_9.closing_time.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.closing_time.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_topofmarket_mach_v1_9.closing_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.closing_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Correction Number: Trade correction number. 0 for New trades. Greater than or equal to 0 for
-- trades resulting from corrections/adjustments.

miax_miaxoptions_topofmarket_mach_v1_9.correction_number = {}

-- Size: Correction Number
miax_miaxoptions_topofmarket_mach_v1_9.correction_number.size = 1

-- Parse: Correction Number
miax_miaxoptions_topofmarket_mach_v1_9.correction_number.parse = TvbRange.uint

-- Display: Correction Number
miax_miaxoptions_topofmarket_mach_v1_9.correction_number.display = function(value)
  return "Correction Number: "..value
end

-- Dissect: Correction Number
miax_miaxoptions_topofmarket_mach_v1_9.correction_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.correction_number.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.correction_number.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.correction_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.correction_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Reason: Values: “A” = This event resulted from automatic/market driven event “M” = MIAX
-- manually initiated this event

miax_miaxoptions_topofmarket_mach_v1_9.event_reason = {}

-- Size: Event Reason
miax_miaxoptions_topofmarket_mach_v1_9.event_reason.size = 1

-- Parse: Event Reason
miax_miaxoptions_topofmarket_mach_v1_9.event_reason.parse = TvbRange.string

-- Display: Event Reason
miax_miaxoptions_topofmarket_mach_v1_9.event_reason.labels = {
  ["A"] = "Event Reason: Automatic (A)",
  ["M"] = "Event Reason: Manual (M)",
}

miax_miaxoptions_topofmarket_mach_v1_9.event_reason.display = function(value)
  return miax_miaxoptions_topofmarket_mach_v1_9.event_reason.labels[value] or "Event Reason: Unknown("..value..")"
end

-- Dissect: Event Reason
miax_miaxoptions_topofmarket_mach_v1_9.event_reason.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.event_reason.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.event_reason.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.event_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.event_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expected Event Time Nano Seconds Part: Nano-seconds portion of the expected time of the event.
-- Specifies number of nano-seconds since the seconds specified in “Expected Event Time Seconds”
-- field.

miax_miaxoptions_topofmarket_mach_v1_9.expected_event_time_nano_seconds_part = {}

-- Size: Expected Event Time Nano Seconds Part
miax_miaxoptions_topofmarket_mach_v1_9.expected_event_time_nano_seconds_part.size = 4

-- Parse: Expected Event Time Nano Seconds Part
miax_miaxoptions_topofmarket_mach_v1_9.expected_event_time_nano_seconds_part.parse = TvbRange.le_uint

-- Display: Expected Event Time Nano Seconds Part
miax_miaxoptions_topofmarket_mach_v1_9.expected_event_time_nano_seconds_part.display = function(value)
  return "Expected Event Time Nano Seconds Part: "..value
end

-- Dissect: Expected Event Time Nano Seconds Part
miax_miaxoptions_topofmarket_mach_v1_9.expected_event_time_nano_seconds_part.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.expected_event_time_nano_seconds_part.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.expected_event_time_nano_seconds_part.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.expected_event_time_nano_seconds_part.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.expected_event_time_nano_seconds_part, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expected Event Time Seconds Part: Seconds portion of the expected time of the event. Always use
-- in conjunction with the Nano-seconds part field.

miax_miaxoptions_topofmarket_mach_v1_9.expected_event_time_seconds_part = {}

-- Size: Expected Event Time Seconds Part
miax_miaxoptions_topofmarket_mach_v1_9.expected_event_time_seconds_part.size = 4

-- Parse: Expected Event Time Seconds Part
miax_miaxoptions_topofmarket_mach_v1_9.expected_event_time_seconds_part.parse = TvbRange.le_uint

-- Dissect: Expected Event Time Seconds Part
miax_miaxoptions_topofmarket_mach_v1_9.expected_event_time_seconds_part.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.expected_event_time_seconds_part.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.expected_event_time_seconds_part.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.expected_event_time_seconds_part
  if miax_miaxoptions_topofmarket_mach_v1_9.timestamp_format == 3 then field = omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.expected_event_time_seconds_part_utc end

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

miax_miaxoptions_topofmarket_mach_v1_9.expiration_date = {}

-- Size: Expiration Date
miax_miaxoptions_topofmarket_mach_v1_9.expiration_date.size = 8

-- Display: Expiration Date
miax_miaxoptions_topofmarket_mach_v1_9.expiration_date.display = function(value)
  if #value < 8 then
    return "Expiration Date: "..value
  end

  return "Expiration Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Expiration Date
miax_miaxoptions_topofmarket_mach_v1_9.expiration_date.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.expiration_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_topofmarket_mach_v1_9.expiration_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.expiration_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Liquidity Acceptance Increment Indicator: This is the Minimum Price Variation for Quote/Order
-- acceptance as per MIAX rules

miax_miaxoptions_topofmarket_mach_v1_9.liquidity_acceptance_increment_indicator = {}

-- Size: Liquidity Acceptance Increment Indicator
miax_miaxoptions_topofmarket_mach_v1_9.liquidity_acceptance_increment_indicator.size = 1

-- Parse: Liquidity Acceptance Increment Indicator
miax_miaxoptions_topofmarket_mach_v1_9.liquidity_acceptance_increment_indicator.parse = TvbRange.string

-- Display: Liquidity Acceptance Increment Indicator
miax_miaxoptions_topofmarket_mach_v1_9.liquidity_acceptance_increment_indicator.labels = {
  ["P"] = "Liquidity Acceptance Increment Indicator: Penny (P)",
  ["N"] = "Liquidity Acceptance Increment Indicator: Penny Or Nickel (N)",
  ["D"] = "Liquidity Acceptance Increment Indicator: Nickel Or Dime (D)",
}

miax_miaxoptions_topofmarket_mach_v1_9.liquidity_acceptance_increment_indicator.display = function(value)
  return miax_miaxoptions_topofmarket_mach_v1_9.liquidity_acceptance_increment_indicator.labels[value] or "Liquidity Acceptance Increment Indicator: Unknown("..value..")"
end

-- Dissect: Liquidity Acceptance Increment Indicator
miax_miaxoptions_topofmarket_mach_v1_9.liquidity_acceptance_increment_indicator.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.liquidity_acceptance_increment_indicator.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.liquidity_acceptance_increment_indicator.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.liquidity_acceptance_increment_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.liquidity_acceptance_increment_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Long Term Option: “Y” = Far month expiration, “N” = Near month expiration (as defined by MIAX
-- rules)

miax_miaxoptions_topofmarket_mach_v1_9.long_term_option = {}

-- Size: Long Term Option
miax_miaxoptions_topofmarket_mach_v1_9.long_term_option.size = 1

-- Parse: Long Term Option
miax_miaxoptions_topofmarket_mach_v1_9.long_term_option.parse = TvbRange.string

-- Display: Long Term Option
miax_miaxoptions_topofmarket_mach_v1_9.long_term_option.labels = {
  ["Y"] = "Long Term Option: Far Month Expiration (Y)",
  ["N"] = "Long Term Option: Near Month Expiration (N)",
}

miax_miaxoptions_topofmarket_mach_v1_9.long_term_option.display = function(value)
  return miax_miaxoptions_topofmarket_mach_v1_9.long_term_option.labels[value] or "Long Term Option: Unknown("..value..")"
end

-- Dissect: Long Term Option
miax_miaxoptions_topofmarket_mach_v1_9.long_term_option.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.long_term_option.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.long_term_option.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.long_term_option.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.long_term_option, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mbbo Condition: MBBO Condition Values

miax_miaxoptions_topofmarket_mach_v1_9.mbbo_condition = {}

-- Size: Mbbo Condition
miax_miaxoptions_topofmarket_mach_v1_9.mbbo_condition.size = 1

-- Parse: Mbbo Condition
miax_miaxoptions_topofmarket_mach_v1_9.mbbo_condition.parse = TvbRange.string

-- Display: Mbbo Condition
miax_miaxoptions_topofmarket_mach_v1_9.mbbo_condition.labels = {
  ["A"] = "Mbbo Condition: Regular (A)",
  ["B"] = "Mbbo Condition: Public Customer Interest (B)",
  ["C"] = "Mbbo Condition: Not Firm (C)",
  ["R"] = "Mbbo Condition: Reserved (R)",
  ["T"] = "Mbbo Condition: Trading Halt (T)",
}

miax_miaxoptions_topofmarket_mach_v1_9.mbbo_condition.display = function(value)
  return miax_miaxoptions_topofmarket_mach_v1_9.mbbo_condition.labels[value] or "Mbbo Condition: Unknown("..value..")"
end

-- Dissect: Mbbo Condition
miax_miaxoptions_topofmarket_mach_v1_9.mbbo_condition.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.mbbo_condition.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.mbbo_condition.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.mbbo_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.mbbo_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mbbo Price 2: MIAX Best price at the time stated in Timestamp and side specified in Message Type

miax_miaxoptions_topofmarket_mach_v1_9.mbbo_price_2 = {}

-- Size: Mbbo Price 2
miax_miaxoptions_topofmarket_mach_v1_9.mbbo_price_2.size = 2

-- Parse: Mbbo Price 2
miax_miaxoptions_topofmarket_mach_v1_9.mbbo_price_2.parse = TvbRange.le_uint

-- Display: Mbbo Price 2
miax_miaxoptions_topofmarket_mach_v1_9.mbbo_price_2.display = function(value)
  return "Mbbo Price 2: "..value
end

-- Translate: Mbbo Price 2
miax_miaxoptions_topofmarket_mach_v1_9.mbbo_price_2.translate = function(raw)
  return raw/100
end

-- Dissect: Mbbo Price 2
miax_miaxoptions_topofmarket_mach_v1_9.mbbo_price_2.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.mbbo_price_2.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_topofmarket_mach_v1_9.mbbo_price_2.parse(range)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.mbbo_price_2.translate(raw)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.mbbo_price_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.mbbo_price_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mbbo Price 4: MIAX Best price at the time stated in Timestamp and side specified in Message Type

miax_miaxoptions_topofmarket_mach_v1_9.mbbo_price_4 = {}

-- Size: Mbbo Price 4
miax_miaxoptions_topofmarket_mach_v1_9.mbbo_price_4.size = 4

-- Parse: Mbbo Price 4
miax_miaxoptions_topofmarket_mach_v1_9.mbbo_price_4.parse = TvbRange.le_uint

-- Display: Mbbo Price 4
miax_miaxoptions_topofmarket_mach_v1_9.mbbo_price_4.display = function(value)
  return "Mbbo Price 4: "..value
end

-- Translate: Mbbo Price 4
miax_miaxoptions_topofmarket_mach_v1_9.mbbo_price_4.translate = function(raw)
  return raw/10000
end

-- Dissect: Mbbo Price 4
miax_miaxoptions_topofmarket_mach_v1_9.mbbo_price_4.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.mbbo_price_4.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_topofmarket_mach_v1_9.mbbo_price_4.parse(range)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.mbbo_price_4.translate(raw)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.mbbo_price_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.mbbo_price_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mbbo Priority Customer Size 2: Aggregate size of Priority Customer contracts at the MIAX Best
-- Price

miax_miaxoptions_topofmarket_mach_v1_9.mbbo_priority_customer_size_2 = {}

-- Size: Mbbo Priority Customer Size 2
miax_miaxoptions_topofmarket_mach_v1_9.mbbo_priority_customer_size_2.size = 2

-- Parse: Mbbo Priority Customer Size 2
miax_miaxoptions_topofmarket_mach_v1_9.mbbo_priority_customer_size_2.parse = TvbRange.le_uint

-- Display: Mbbo Priority Customer Size 2
miax_miaxoptions_topofmarket_mach_v1_9.mbbo_priority_customer_size_2.display = function(value)
  return "Mbbo Priority Customer Size 2: "..value
end

-- Dissect: Mbbo Priority Customer Size 2
miax_miaxoptions_topofmarket_mach_v1_9.mbbo_priority_customer_size_2.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.mbbo_priority_customer_size_2.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.mbbo_priority_customer_size_2.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.mbbo_priority_customer_size_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.mbbo_priority_customer_size_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mbbo Priority Customer Size 4: Aggregate size of Priority Customer contracts at the MIAX Best
-- Price

miax_miaxoptions_topofmarket_mach_v1_9.mbbo_priority_customer_size_4 = {}

-- Size: Mbbo Priority Customer Size 4
miax_miaxoptions_topofmarket_mach_v1_9.mbbo_priority_customer_size_4.size = 4

-- Parse: Mbbo Priority Customer Size 4
miax_miaxoptions_topofmarket_mach_v1_9.mbbo_priority_customer_size_4.parse = TvbRange.le_uint

-- Display: Mbbo Priority Customer Size 4
miax_miaxoptions_topofmarket_mach_v1_9.mbbo_priority_customer_size_4.display = function(value)
  return "Mbbo Priority Customer Size 4: "..value
end

-- Dissect: Mbbo Priority Customer Size 4
miax_miaxoptions_topofmarket_mach_v1_9.mbbo_priority_customer_size_4.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.mbbo_priority_customer_size_4.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.mbbo_priority_customer_size_4.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.mbbo_priority_customer_size_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.mbbo_priority_customer_size_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mbbo Size 2: Aggregate size at MIAX Best Price at the time stated in Timestamp and side specified
-- in Message Type

miax_miaxoptions_topofmarket_mach_v1_9.mbbo_size_2 = {}

-- Size: Mbbo Size 2
miax_miaxoptions_topofmarket_mach_v1_9.mbbo_size_2.size = 2

-- Parse: Mbbo Size 2
miax_miaxoptions_topofmarket_mach_v1_9.mbbo_size_2.parse = TvbRange.le_uint

-- Display: Mbbo Size 2
miax_miaxoptions_topofmarket_mach_v1_9.mbbo_size_2.display = function(value)
  return "Mbbo Size 2: "..value
end

-- Dissect: Mbbo Size 2
miax_miaxoptions_topofmarket_mach_v1_9.mbbo_size_2.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.mbbo_size_2.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.mbbo_size_2.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.mbbo_size_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.mbbo_size_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mbbo Size 4: Aggregate size at MIAX Best Price at the time stated in Timestamp and side specified
-- in Message Type

miax_miaxoptions_topofmarket_mach_v1_9.mbbo_size_4 = {}

-- Size: Mbbo Size 4
miax_miaxoptions_topofmarket_mach_v1_9.mbbo_size_4.size = 4

-- Parse: Mbbo Size 4
miax_miaxoptions_topofmarket_mach_v1_9.mbbo_size_4.parse = TvbRange.le_uint

-- Display: Mbbo Size 4
miax_miaxoptions_topofmarket_mach_v1_9.mbbo_size_4.display = function(value)
  return "Mbbo Size 4: "..value
end

-- Dissect: Mbbo Size 4
miax_miaxoptions_topofmarket_mach_v1_9.mbbo_size_4.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.mbbo_size_4.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.mbbo_size_4.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.mbbo_size_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.mbbo_size_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

miax_miaxoptions_topofmarket_mach_v1_9.message_type = {}

-- Size: Message Type
miax_miaxoptions_topofmarket_mach_v1_9.message_type.size = 1

-- Parse: Message Type
miax_miaxoptions_topofmarket_mach_v1_9.message_type.parse = TvbRange.string

-- Display: Message Type
miax_miaxoptions_topofmarket_mach_v1_9.message_type.labels = {
  ["1"] = "Message Type: System Time Message (1)",
  ["P"] = "Message Type: Series Update (P)",
  ["S"] = "Message Type: System State Message (S)",
  ["B"] = "Message Type: Top Of Market Bid Compact Message (B)",
  ["O"] = "Message Type: Top Of Market Offer Compact Message (O)",
  ["W"] = "Message Type: Wide Top Of Market Bid Message (W)",
  ["A"] = "Message Type: Wide Top Of Market Offer Message (A)",
  ["d"] = "Message Type: Double Sided Top Of Market Compact Message (d)",
  ["D"] = "Message Type: Wide Double Sided Top Of Market Message (D)",
  ["T"] = "Message Type: Trade Message (T)",
  ["X"] = "Message Type: Trade Cancel Message (X)",
  ["H"] = "Message Type: Underlying Trading Status Message (H)",
}

miax_miaxoptions_topofmarket_mach_v1_9.message_type.display = function(value)
  return miax_miaxoptions_topofmarket_mach_v1_9.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
miax_miaxoptions_topofmarket_mach_v1_9.message_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.message_type.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.message_type.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Miax Bbo Posting Increment Indicator: This is the Minimum Price Variation as agreed to by the
-- Options industry (penny pilot program) and as published by MIAX

miax_miaxoptions_topofmarket_mach_v1_9.miax_bbo_posting_increment_indicator = {}

-- Size: Miax Bbo Posting Increment Indicator
miax_miaxoptions_topofmarket_mach_v1_9.miax_bbo_posting_increment_indicator.size = 1

-- Parse: Miax Bbo Posting Increment Indicator
miax_miaxoptions_topofmarket_mach_v1_9.miax_bbo_posting_increment_indicator.parse = TvbRange.string

-- Display: Miax Bbo Posting Increment Indicator
miax_miaxoptions_topofmarket_mach_v1_9.miax_bbo_posting_increment_indicator.labels = {
  ["P"] = "Miax Bbo Posting Increment Indicator: Penny (P)",
  ["N"] = "Miax Bbo Posting Increment Indicator: Penny Or Nickel (N)",
  ["D"] = "Miax Bbo Posting Increment Indicator: Nickel Or Dime (D)",
}

miax_miaxoptions_topofmarket_mach_v1_9.miax_bbo_posting_increment_indicator.display = function(value)
  return miax_miaxoptions_topofmarket_mach_v1_9.miax_bbo_posting_increment_indicator.labels[value] or "Miax Bbo Posting Increment Indicator: Unknown("..value..")"
end

-- Dissect: Miax Bbo Posting Increment Indicator
miax_miaxoptions_topofmarket_mach_v1_9.miax_bbo_posting_increment_indicator.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.miax_bbo_posting_increment_indicator.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.miax_bbo_posting_increment_indicator.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.miax_bbo_posting_increment_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.miax_bbo_posting_increment_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nanoseconds: Time at which this product is added/updated on MIAX system today.

miax_miaxoptions_topofmarket_mach_v1_9.nanoseconds = {}

-- Size: Nanoseconds
miax_miaxoptions_topofmarket_mach_v1_9.nanoseconds.size = 4

-- Parse: Nanoseconds
miax_miaxoptions_topofmarket_mach_v1_9.nanoseconds.parse = TvbRange.le_uint

-- Display: Nanoseconds
miax_miaxoptions_topofmarket_mach_v1_9.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
miax_miaxoptions_topofmarket_mach_v1_9.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.nanoseconds.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.nanoseconds.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Condition: Valid Values:

miax_miaxoptions_topofmarket_mach_v1_9.offer_condition = {}

-- Size: Offer Condition
miax_miaxoptions_topofmarket_mach_v1_9.offer_condition.size = 1

-- Parse: Offer Condition
miax_miaxoptions_topofmarket_mach_v1_9.offer_condition.parse = TvbRange.string

-- Display: Offer Condition
miax_miaxoptions_topofmarket_mach_v1_9.offer_condition.labels = {
  ["A"] = "Offer Condition: Regular (A)",
  ["B"] = "Offer Condition: Public Customer Interest (B)",
  ["C"] = "Offer Condition: Not Firm (C)",
  ["R"] = "Offer Condition: Reserved (R)",
  ["T"] = "Offer Condition: Trading Halt (T)",
}

miax_miaxoptions_topofmarket_mach_v1_9.offer_condition.display = function(value)
  return miax_miaxoptions_topofmarket_mach_v1_9.offer_condition.labels[value] or "Offer Condition: Unknown("..value..")"
end

-- Dissect: Offer Condition
miax_miaxoptions_topofmarket_mach_v1_9.offer_condition.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.offer_condition.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.offer_condition.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.offer_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.offer_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Price 2: MIAX best offer price at the time stated in Timestamp and side specified in
-- Message Type

miax_miaxoptions_topofmarket_mach_v1_9.offer_price_2 = {}

-- Size: Offer Price 2
miax_miaxoptions_topofmarket_mach_v1_9.offer_price_2.size = 2

-- Parse: Offer Price 2
miax_miaxoptions_topofmarket_mach_v1_9.offer_price_2.parse = TvbRange.le_uint

-- Display: Offer Price 2
miax_miaxoptions_topofmarket_mach_v1_9.offer_price_2.display = function(value)
  return "Offer Price 2: "..value
end

-- Translate: Offer Price 2
miax_miaxoptions_topofmarket_mach_v1_9.offer_price_2.translate = function(raw)
  return raw/100
end

-- Dissect: Offer Price 2
miax_miaxoptions_topofmarket_mach_v1_9.offer_price_2.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.offer_price_2.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_topofmarket_mach_v1_9.offer_price_2.parse(range)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.offer_price_2.translate(raw)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.offer_price_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.offer_price_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Price 4: MIAX best offer price at the time stated in Timestamp and side specified in
-- Message Type

miax_miaxoptions_topofmarket_mach_v1_9.offer_price_4 = {}

-- Size: Offer Price 4
miax_miaxoptions_topofmarket_mach_v1_9.offer_price_4.size = 4

-- Parse: Offer Price 4
miax_miaxoptions_topofmarket_mach_v1_9.offer_price_4.parse = TvbRange.le_uint

-- Display: Offer Price 4
miax_miaxoptions_topofmarket_mach_v1_9.offer_price_4.display = function(value)
  return "Offer Price 4: "..value
end

-- Translate: Offer Price 4
miax_miaxoptions_topofmarket_mach_v1_9.offer_price_4.translate = function(raw)
  return raw/100
end

-- Dissect: Offer Price 4
miax_miaxoptions_topofmarket_mach_v1_9.offer_price_4.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.offer_price_4.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_topofmarket_mach_v1_9.offer_price_4.parse(range)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.offer_price_4.translate(raw)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.offer_price_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.offer_price_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Priority Customer Size 2: Aggregate size of Priority Customer contracts at the MIAX Best
-- Offer Price

miax_miaxoptions_topofmarket_mach_v1_9.offer_priority_customer_size_2 = {}

-- Size: Offer Priority Customer Size 2
miax_miaxoptions_topofmarket_mach_v1_9.offer_priority_customer_size_2.size = 2

-- Parse: Offer Priority Customer Size 2
miax_miaxoptions_topofmarket_mach_v1_9.offer_priority_customer_size_2.parse = TvbRange.le_uint

-- Display: Offer Priority Customer Size 2
miax_miaxoptions_topofmarket_mach_v1_9.offer_priority_customer_size_2.display = function(value)
  return "Offer Priority Customer Size 2: "..value
end

-- Dissect: Offer Priority Customer Size 2
miax_miaxoptions_topofmarket_mach_v1_9.offer_priority_customer_size_2.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.offer_priority_customer_size_2.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.offer_priority_customer_size_2.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.offer_priority_customer_size_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.offer_priority_customer_size_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Priority Customer Size 4: Aggregate size of Priority Customer contracts at the MIAX Best
-- Offer Price

miax_miaxoptions_topofmarket_mach_v1_9.offer_priority_customer_size_4 = {}

-- Size: Offer Priority Customer Size 4
miax_miaxoptions_topofmarket_mach_v1_9.offer_priority_customer_size_4.size = 4

-- Parse: Offer Priority Customer Size 4
miax_miaxoptions_topofmarket_mach_v1_9.offer_priority_customer_size_4.parse = TvbRange.le_uint

-- Display: Offer Priority Customer Size 4
miax_miaxoptions_topofmarket_mach_v1_9.offer_priority_customer_size_4.display = function(value)
  return "Offer Priority Customer Size 4: "..value
end

-- Dissect: Offer Priority Customer Size 4
miax_miaxoptions_topofmarket_mach_v1_9.offer_priority_customer_size_4.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.offer_priority_customer_size_4.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.offer_priority_customer_size_4.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.offer_priority_customer_size_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.offer_priority_customer_size_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Size 2: Aggregate size at MIAX best offer Price at the time stated in Timestamp and side
-- specified in Message Type

miax_miaxoptions_topofmarket_mach_v1_9.offer_size_2 = {}

-- Size: Offer Size 2
miax_miaxoptions_topofmarket_mach_v1_9.offer_size_2.size = 2

-- Parse: Offer Size 2
miax_miaxoptions_topofmarket_mach_v1_9.offer_size_2.parse = TvbRange.le_uint

-- Display: Offer Size 2
miax_miaxoptions_topofmarket_mach_v1_9.offer_size_2.display = function(value)
  return "Offer Size 2: "..value
end

-- Dissect: Offer Size 2
miax_miaxoptions_topofmarket_mach_v1_9.offer_size_2.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.offer_size_2.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.offer_size_2.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.offer_size_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.offer_size_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Size 4: Aggregate size at MIAX best offer Price at the time stated in Timestamp and side
-- specified in Message Type

miax_miaxoptions_topofmarket_mach_v1_9.offer_size_4 = {}

-- Size: Offer Size 4
miax_miaxoptions_topofmarket_mach_v1_9.offer_size_4.size = 4

-- Parse: Offer Size 4
miax_miaxoptions_topofmarket_mach_v1_9.offer_size_4.parse = TvbRange.le_uint

-- Display: Offer Size 4
miax_miaxoptions_topofmarket_mach_v1_9.offer_size_4.display = function(value)
  return "Offer Size 4: "..value
end

-- Dissect: Offer Size 4
miax_miaxoptions_topofmarket_mach_v1_9.offer_size_4.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.offer_size_4.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.offer_size_4.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.offer_size_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.offer_size_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Opening Time: Expressed in HH:MM:SS format. Eg: 09:30:00

miax_miaxoptions_topofmarket_mach_v1_9.opening_time = {}

-- Size: Opening Time
miax_miaxoptions_topofmarket_mach_v1_9.opening_time.size = 8

-- Display: Opening Time
miax_miaxoptions_topofmarket_mach_v1_9.opening_time.display = function(value)
  return "Opening Time: "..value
end

-- Dissect: Opening Time
miax_miaxoptions_topofmarket_mach_v1_9.opening_time.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.opening_time.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_topofmarket_mach_v1_9.opening_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.opening_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Opening Underlying Market Code: Options opening will be triggered on receipt of Opening
-- quote/trade from this Underlying market:

miax_miaxoptions_topofmarket_mach_v1_9.opening_underlying_market_code = {}

-- Size: Opening Underlying Market Code
miax_miaxoptions_topofmarket_mach_v1_9.opening_underlying_market_code.size = 1

-- Parse: Opening Underlying Market Code
miax_miaxoptions_topofmarket_mach_v1_9.opening_underlying_market_code.parse = TvbRange.string

-- Display: Opening Underlying Market Code
miax_miaxoptions_topofmarket_mach_v1_9.opening_underlying_market_code.labels = {
  ["A"] = "Opening Underlying Market Code: Nyse Amex (A)",
  ["B"] = "Opening Underlying Market Code: Nasdaq Omx Bx (B)",
  ["C"] = "Opening Underlying Market Code: Nse (C)",
  ["D"] = "Opening Underlying Market Code: Finra Adf (D)",
  ["E"] = "Opening Underlying Market Code: Market Independent (E)",
  ["I"] = "Opening Underlying Market Code: Ise (I)",
  ["J"] = "Opening Underlying Market Code: Edga (J)",
  ["K"] = "Opening Underlying Market Code: Edgx (K)",
  ["M"] = "Opening Underlying Market Code: Cse (M)",
  ["N"] = "Opening Underlying Market Code: Nyse Euronext (N)",
  ["P"] = "Opening Underlying Market Code: Nyse Arca (P)",
  ["Q"] = "Opening Underlying Market Code: Nasdaq Omx Utp (Q)",
  ["T"] = "Opening Underlying Market Code: Nasdaq Omx Cta (T)",
  ["V"] = "Opening Underlying Market Code: Iex (V)",
  ["X"] = "Opening Underlying Market Code: Nasdaq Omx Phlx (X)",
  ["Y"] = "Opening Underlying Market Code: Bats Y (Y)",
  ["Z"] = "Opening Underlying Market Code: Bats (Z)",
}

miax_miaxoptions_topofmarket_mach_v1_9.opening_underlying_market_code.display = function(value)
  return miax_miaxoptions_topofmarket_mach_v1_9.opening_underlying_market_code.labels[value] or "Opening Underlying Market Code: Unknown("..value..")"
end

-- Dissect: Opening Underlying Market Code
miax_miaxoptions_topofmarket_mach_v1_9.opening_underlying_market_code.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.opening_underlying_market_code.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.opening_underlying_market_code.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.opening_underlying_market_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.opening_underlying_market_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Length: Length of the packet, including the header and application data

miax_miaxoptions_topofmarket_mach_v1_9.packet_length = {}

-- Size: Packet Length
miax_miaxoptions_topofmarket_mach_v1_9.packet_length.size = 2

-- Parse: Packet Length
miax_miaxoptions_topofmarket_mach_v1_9.packet_length.parse = TvbRange.le_uint

-- Display: Packet Length
miax_miaxoptions_topofmarket_mach_v1_9.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
miax_miaxoptions_topofmarket_mach_v1_9.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.packet_length.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.packet_length.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.packet_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Type: Mach protocol packet type

miax_miaxoptions_topofmarket_mach_v1_9.packet_type = {}

-- Size: Packet Type
miax_miaxoptions_topofmarket_mach_v1_9.packet_type.size = 1

-- Parse: Packet Type
miax_miaxoptions_topofmarket_mach_v1_9.packet_type.parse = TvbRange.uint

-- Display: Packet Type
miax_miaxoptions_topofmarket_mach_v1_9.packet_type.labels = {
  [0] = "Packet Type: Heartbeat (0)",
  [1] = "Packet Type: Start Of Session (1)",
  [2] = "Packet Type: End Of Session (2)",
  [3] = "Packet Type: Application Message (3)",
}

miax_miaxoptions_topofmarket_mach_v1_9.packet_type.display = function(value)
  return miax_miaxoptions_topofmarket_mach_v1_9.packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Packet Type
miax_miaxoptions_topofmarket_mach_v1_9.packet_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.packet_type.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.packet_type.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Priority Quote Width: Maximum allowable width for a quote for this Option during regular trading
-- in order to be considered as Priority Quote. 0 when Priority Quote Width is not applicable.

miax_miaxoptions_topofmarket_mach_v1_9.priority_quote_width = {}

-- Size: Priority Quote Width
miax_miaxoptions_topofmarket_mach_v1_9.priority_quote_width.size = 4

-- Parse: Priority Quote Width
miax_miaxoptions_topofmarket_mach_v1_9.priority_quote_width.parse = TvbRange.le_uint

-- Display: Priority Quote Width
miax_miaxoptions_topofmarket_mach_v1_9.priority_quote_width.display = function(value)
  return "Priority Quote Width: "..value
end

-- Translate: Priority Quote Width
miax_miaxoptions_topofmarket_mach_v1_9.priority_quote_width.translate = function(raw)
  return raw/10000
end

-- Dissect: Priority Quote Width
miax_miaxoptions_topofmarket_mach_v1_9.priority_quote_width.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.priority_quote_width.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_topofmarket_mach_v1_9.priority_quote_width.parse(range)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.priority_quote_width.translate(raw)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.priority_quote_width.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.priority_quote_width, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Id: MIAX Product ID mapped to a given option. It is assigned per trading session and is
-- valid for that session.

miax_miaxoptions_topofmarket_mach_v1_9.product_id = {}

-- Size: Product Id
miax_miaxoptions_topofmarket_mach_v1_9.product_id.size = 4

-- Parse: Product Id
miax_miaxoptions_topofmarket_mach_v1_9.product_id.parse = TvbRange.le_uint

-- Display: Product Id
miax_miaxoptions_topofmarket_mach_v1_9.product_id.display = function(value)
  return "Product Id: "..value
end

-- Dissect: Product Id
miax_miaxoptions_topofmarket_mach_v1_9.product_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.product_id.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.product_id.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.product_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.product_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Correction Number: Correction Number of the trade that was just corrected/adjusted. 0
-- for new trades.

miax_miaxoptions_topofmarket_mach_v1_9.reference_correction_number = {}

-- Size: Reference Correction Number
miax_miaxoptions_topofmarket_mach_v1_9.reference_correction_number.size = 1

-- Parse: Reference Correction Number
miax_miaxoptions_topofmarket_mach_v1_9.reference_correction_number.parse = TvbRange.uint

-- Display: Reference Correction Number
miax_miaxoptions_topofmarket_mach_v1_9.reference_correction_number.display = function(value)
  return "Reference Correction Number: "..value
end

-- Dissect: Reference Correction Number
miax_miaxoptions_topofmarket_mach_v1_9.reference_correction_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.reference_correction_number.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.reference_correction_number.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.reference_correction_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.reference_correction_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Trade Id: 0 (zero) if new trade. Trade ID of the original trade if this trade
-- originated as a correction of the original trade.

miax_miaxoptions_topofmarket_mach_v1_9.reference_trade_id = {}

-- Size: Reference Trade Id
miax_miaxoptions_topofmarket_mach_v1_9.reference_trade_id.size = 4

-- Parse: Reference Trade Id
miax_miaxoptions_topofmarket_mach_v1_9.reference_trade_id.parse = TvbRange.le_uint

-- Display: Reference Trade Id
miax_miaxoptions_topofmarket_mach_v1_9.reference_trade_id.display = function(value)
  return "Reference Trade Id: "..value
end

-- Dissect: Reference Trade Id
miax_miaxoptions_topofmarket_mach_v1_9.reference_trade_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.reference_trade_id.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.reference_trade_id.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.reference_trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.reference_trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 8: Reserved for future use

miax_miaxoptions_topofmarket_mach_v1_9.reserved_8 = {}

-- Size: Reserved 8
miax_miaxoptions_topofmarket_mach_v1_9.reserved_8.size = 8

-- Parse: Reserved 8
miax_miaxoptions_topofmarket_mach_v1_9.reserved_8.parse = TvbRange.bytes

-- Display: Reserved 8
miax_miaxoptions_topofmarket_mach_v1_9.reserved_8.display = function(value)
  return "Reserved 8: "..value
end

-- Dissect: Reserved 8
miax_miaxoptions_topofmarket_mach_v1_9.reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.reserved_8.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.reserved_8.parse(range):tohex(false, " ")
  local display = miax_miaxoptions_topofmarket_mach_v1_9.reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.reserved_8, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Restricted Option: “Y” = MIAX will accept position closing orders only

miax_miaxoptions_topofmarket_mach_v1_9.restricted_option = {}

-- Size: Restricted Option
miax_miaxoptions_topofmarket_mach_v1_9.restricted_option.size = 1

-- Parse: Restricted Option
miax_miaxoptions_topofmarket_mach_v1_9.restricted_option.parse = TvbRange.string

-- Display: Restricted Option
miax_miaxoptions_topofmarket_mach_v1_9.restricted_option.labels = {
  ["Y"] = "Restricted Option: Accept Position Closing (Y)",
  ["N"] = "Restricted Option: Accept Open And Close (N)",
}

miax_miaxoptions_topofmarket_mach_v1_9.restricted_option.display = function(value)
  return miax_miaxoptions_topofmarket_mach_v1_9.restricted_option.labels[value] or "Restricted Option: Unknown("..value..")"
end

-- Dissect: Restricted Option
miax_miaxoptions_topofmarket_mach_v1_9.restricted_option.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.restricted_option.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.restricted_option.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.restricted_option.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.restricted_option, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Seconds: Seconds part of the time that applies to all messages that gets disseminated until this
-- message gets sent again.

miax_miaxoptions_topofmarket_mach_v1_9.seconds = {}

-- Size: Seconds
miax_miaxoptions_topofmarket_mach_v1_9.seconds.size = 4

-- Parse: Seconds
miax_miaxoptions_topofmarket_mach_v1_9.seconds.parse = TvbRange.le_uint

-- Store: Seconds
miax_miaxoptions_topofmarket_mach_v1_9.seconds.current = nil

-- Generated: Seconds
miax_miaxoptions_topofmarket_mach_v1_9.seconds.generated = function(value, range, packet, parent)
  -- The preference picks the field declared in its time base
  local field = omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.seconds
  if miax_miaxoptions_topofmarket_mach_v1_9.timestamp_format == 3 then field = omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.seconds_utc end
  local seconds = tree.add(parent, field, range, NSTime.new(value, 0))
  tree.set_generated(seconds)
end

-- Dissect: Seconds
miax_miaxoptions_topofmarket_mach_v1_9.seconds.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.seconds.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.seconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.seconds
  if miax_miaxoptions_topofmarket_mach_v1_9.timestamp_format == 3 then field = omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.seconds_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol: Option Security Symbol

miax_miaxoptions_topofmarket_mach_v1_9.security_symbol = {}

-- Size: Security Symbol
miax_miaxoptions_topofmarket_mach_v1_9.security_symbol.size = 6

-- Display: Security Symbol
miax_miaxoptions_topofmarket_mach_v1_9.security_symbol.display = function(value)
  return "Security Symbol: "..value
end

-- Dissect: Security Symbol
miax_miaxoptions_topofmarket_mach_v1_9.security_symbol.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.security_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_topofmarket_mach_v1_9.security_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.security_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of this data packet

miax_miaxoptions_topofmarket_mach_v1_9.sequence_number = {}

-- Size: Sequence Number
miax_miaxoptions_topofmarket_mach_v1_9.sequence_number.size = 8

-- Parse: Sequence Number
miax_miaxoptions_topofmarket_mach_v1_9.sequence_number.parse = TvbRange.le_uint64

-- Display: Sequence Number
miax_miaxoptions_topofmarket_mach_v1_9.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
miax_miaxoptions_topofmarket_mach_v1_9.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.sequence_number.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.sequence_number.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Id: MIAX assigned ID for the current trading session

miax_miaxoptions_topofmarket_mach_v1_9.session_id = {}

-- Size: Session Id
miax_miaxoptions_topofmarket_mach_v1_9.session_id.size = 4

-- Parse: Session Id
miax_miaxoptions_topofmarket_mach_v1_9.session_id.parse = TvbRange.le_uint

-- Display: Session Id
miax_miaxoptions_topofmarket_mach_v1_9.session_id.display = function(value)
  return "Session Id: "..value
end

-- Dissect: Session Id
miax_miaxoptions_topofmarket_mach_v1_9.session_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.session_id.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.session_id.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.session_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Number: The Session this packet was generated from

miax_miaxoptions_topofmarket_mach_v1_9.session_number = {}

-- Size: Session Number
miax_miaxoptions_topofmarket_mach_v1_9.session_number.size = 1

-- Parse: Session Number
miax_miaxoptions_topofmarket_mach_v1_9.session_number.parse = TvbRange.uint

-- Display: Session Number
miax_miaxoptions_topofmarket_mach_v1_9.session_number.display = function(value)
  return "Session Number: "..value
end

-- Dissect: Session Number
miax_miaxoptions_topofmarket_mach_v1_9.session_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.session_number.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.session_number.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.session_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.session_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price: Explicit strike price of the option. Refer to data types for field processing notes

miax_miaxoptions_topofmarket_mach_v1_9.strike_price = {}

-- Size: Strike Price
miax_miaxoptions_topofmarket_mach_v1_9.strike_price.size = 4

-- Parse: Strike Price
miax_miaxoptions_topofmarket_mach_v1_9.strike_price.parse = TvbRange.le_uint

-- Display: Strike Price
miax_miaxoptions_topofmarket_mach_v1_9.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Translate: Strike Price
miax_miaxoptions_topofmarket_mach_v1_9.strike_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Strike Price
miax_miaxoptions_topofmarket_mach_v1_9.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.strike_price.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_topofmarket_mach_v1_9.strike_price.parse(range)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.strike_price.translate(raw)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- System Status: Current system status: “S” = Start of System hours “C” = End of System hours, “1”
-- = Start of Test Session (sent before tests). “2” = End of Test Session.

miax_miaxoptions_topofmarket_mach_v1_9.system_status = {}

-- Size: System Status
miax_miaxoptions_topofmarket_mach_v1_9.system_status.size = 1

-- Parse: System Status
miax_miaxoptions_topofmarket_mach_v1_9.system_status.parse = TvbRange.string

-- Display: System Status
miax_miaxoptions_topofmarket_mach_v1_9.system_status.labels = {
  ["S"] = "System Status: Start Of System Hours (S)",
  ["C"] = "System Status: End Of System Hours (C)",
  ["1"] = "System Status: Start Test Session (1)",
  ["2"] = "System Status: End Of Test Session (2)",
}

miax_miaxoptions_topofmarket_mach_v1_9.system_status.display = function(value)
  return miax_miaxoptions_topofmarket_mach_v1_9.system_status.labels[value] or "System Status: Unknown("..value..")"
end

-- Dissect: System Status
miax_miaxoptions_topofmarket_mach_v1_9.system_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.system_status.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.system_status.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.system_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.system_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- To M Version: Eg: ToM01.01

miax_miaxoptions_topofmarket_mach_v1_9.to_m_version = {}

-- Size: To M Version
miax_miaxoptions_topofmarket_mach_v1_9.to_m_version.size = 8

-- Display: To M Version
miax_miaxoptions_topofmarket_mach_v1_9.to_m_version.display = function(value)
  return "To M Version: "..value
end

-- Dissect: To M Version
miax_miaxoptions_topofmarket_mach_v1_9.to_m_version.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.to_m_version.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_topofmarket_mach_v1_9.to_m_version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.to_m_version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Condition: Trade Condition Values

miax_miaxoptions_topofmarket_mach_v1_9.trade_condition = {}

-- Size: Trade Condition
miax_miaxoptions_topofmarket_mach_v1_9.trade_condition.size = 1

-- Parse: Trade Condition
miax_miaxoptions_topofmarket_mach_v1_9.trade_condition.parse = TvbRange.string

-- Display: Trade Condition
miax_miaxoptions_topofmarket_mach_v1_9.trade_condition.display = function(value)
  if value == " " then
    return "Trade Condition: Regular (<whitespace>)"
  end
  if value == "A" then
    return "Trade Condition: Cancel Of Trade (A)"
  end
  if value == "B" then
    return "Trade Condition: Late And Is Out Of Sequence (B)"
  end
  if value == "C" then
    return "Trade Condition: Cancel Of The Last Reported Trade (C)"
  end
  if value == "D" then
    return "Trade Condition: Late And Is In Correct Sequence (D)"
  end
  if value == "E" then
    return "Trade Condition: Cancel Of The First Reported Trade (E)"
  end
  if value == "F" then
    return "Trade Condition: Late Report Of The Opening Trade And Is Out Of Sequence (F)"
  end
  if value == "G" then
    return "Trade Condition: Cancel Of The Only Reported Trade (G)"
  end
  if value == "H" then
    return "Trade Condition: Late Report Of The Opening Trade And Is In Correct Sequence (H)"
  end
  if value == "I" then
    return "Trade Condition: Reserved (I)"
  end
  if value == "J" then
    return "Trade Condition: Reopening Of An Option (J)"
  end
  if value == "K" then
    return "Trade Condition: Reserved (K)"
  end
  if value == "L" then
    return "Trade Condition: Reserved (L)"
  end
  if value == "M" then
    return "Trade Condition: Reserved (M)"
  end
  if value == "N" then
    return "Trade Condition: Reserved (N)"
  end
  if value == "O" then
    return "Trade Condition: Reserved (O)"
  end
  if value == "P" then
    return "Trade Condition: Reserved (P)"
  end
  if value == "Q" then
    return "Trade Condition: Reserved (Q)"
  end
  if value == "R" then
    return "Trade Condition: Execution Of An Order Which Was Stopped At A Price That Did Not Constitute A Trade Through On Another Market At The Time Of The Stop (R)"
  end
  if value == "S" then
    return "Trade Condition: Execution Of An Iso Order (S)"
  end
  if value == "T" then
    return "Trade Condition: Reserved (T)"
  end
  if value == "X" then
    return "Trade Condition: Trade Through Exempt (X)"
  end

  return "Trade Condition: Unknown("..value..")"
end

-- Dissect: Trade Condition
miax_miaxoptions_topofmarket_mach_v1_9.trade_condition.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.trade_condition.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.trade_condition.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.trade_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.trade_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Id: Unique Trade ID assigned to every Trade.

miax_miaxoptions_topofmarket_mach_v1_9.trade_id = {}

-- Size: Trade Id
miax_miaxoptions_topofmarket_mach_v1_9.trade_id.size = 4

-- Parse: Trade Id
miax_miaxoptions_topofmarket_mach_v1_9.trade_id.parse = TvbRange.le_uint

-- Display: Trade Id
miax_miaxoptions_topofmarket_mach_v1_9.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
miax_miaxoptions_topofmarket_mach_v1_9.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.trade_id.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.trade_id.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Price: Price at which this product traded

miax_miaxoptions_topofmarket_mach_v1_9.trade_price = {}

-- Size: Trade Price
miax_miaxoptions_topofmarket_mach_v1_9.trade_price.size = 4

-- Parse: Trade Price
miax_miaxoptions_topofmarket_mach_v1_9.trade_price.parse = TvbRange.le_uint

-- Display: Trade Price
miax_miaxoptions_topofmarket_mach_v1_9.trade_price.display = function(value)
  return "Trade Price: "..value
end

-- Translate: Trade Price
miax_miaxoptions_topofmarket_mach_v1_9.trade_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Trade Price
miax_miaxoptions_topofmarket_mach_v1_9.trade_price.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.trade_price.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_topofmarket_mach_v1_9.trade_price.parse(range)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.trade_price.translate(raw)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Size: Number of contracts executed in this trade

miax_miaxoptions_topofmarket_mach_v1_9.trade_size = {}

-- Size: Trade Size
miax_miaxoptions_topofmarket_mach_v1_9.trade_size.size = 4

-- Parse: Trade Size
miax_miaxoptions_topofmarket_mach_v1_9.trade_size.parse = TvbRange.le_uint

-- Display: Trade Size
miax_miaxoptions_topofmarket_mach_v1_9.trade_size.display = function(value)
  return "Trade Size: "..value
end

-- Dissect: Trade Size
miax_miaxoptions_topofmarket_mach_v1_9.trade_size.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.trade_size.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.trade_size.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.trade_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.trade_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Status: “H” = MIAX has halted trading for this Underlying Symbol

miax_miaxoptions_topofmarket_mach_v1_9.trading_status = {}

-- Size: Trading Status
miax_miaxoptions_topofmarket_mach_v1_9.trading_status.size = 1

-- Parse: Trading Status
miax_miaxoptions_topofmarket_mach_v1_9.trading_status.parse = TvbRange.string

-- Display: Trading Status
miax_miaxoptions_topofmarket_mach_v1_9.trading_status.labels = {
  ["H"] = "Trading Status: Halted (H)",
  ["R"] = "Trading Status: Resumed (R)",
  ["O"] = "Trading Status: Opened (O)",
}

miax_miaxoptions_topofmarket_mach_v1_9.trading_status.display = function(value)
  return miax_miaxoptions_topofmarket_mach_v1_9.trading_status.labels[value] or "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
miax_miaxoptions_topofmarket_mach_v1_9.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.trading_status.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_9.trading_status.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Symbol: Stock Symbol for the option.

miax_miaxoptions_topofmarket_mach_v1_9.underlying_symbol = {}

-- Size: Underlying Symbol
miax_miaxoptions_topofmarket_mach_v1_9.underlying_symbol.size = 11

-- Display: Underlying Symbol
miax_miaxoptions_topofmarket_mach_v1_9.underlying_symbol.display = function(value)
  return "Underlying Symbol: "..value
end

-- Dissect: Underlying Symbol
miax_miaxoptions_topofmarket_mach_v1_9.underlying_symbol.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.underlying_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_topofmarket_mach_v1_9.underlying_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.underlying_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp

miax_miaxoptions_topofmarket_mach_v1_9.timestamp = {}

-- Translate: Timestamp
miax_miaxoptions_topofmarket_mach_v1_9.timestamp.translate = function(nanoseconds, stored_seconds)
  return UInt64.new(stored_seconds) * 1000000000 + nanoseconds
end

-- Display: Timestamp
miax_miaxoptions_topofmarket_mach_v1_9.timestamp.display = function(nanoseconds, stored_seconds)
  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_seconds + math.floor(nanoseconds / 1000000000)
  local fraction = nanoseconds % 1000000000

  local format = miax_miaxoptions_topofmarket_mach_v1_9.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Timestamp: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
miax_miaxoptions_topofmarket_mach_v1_9.timestamp.composite = function(buffer, offset, stored_seconds, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_9.nanoseconds.size
  local range = buffer(offset, length)
  local nanoseconds = range:le_uint()
  local value = miax_miaxoptions_topofmarket_mach_v1_9.timestamp.translate(nanoseconds, stored_seconds)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.timestamp.display(nanoseconds, stored_seconds, packet)
  parent = tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.timestamp, range, value, display)

  miax_miaxoptions_topofmarket_mach_v1_9.seconds.generated(stored_seconds, range, packet, parent)

  display = miax_miaxoptions_topofmarket_mach_v1_9.nanoseconds.display(nanoseconds)
  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.nanoseconds, range, nanoseconds, display)

  return offset + length, value
end

-- Dissect: Timestamp
miax_miaxoptions_topofmarket_mach_v1_9.timestamp.dissect = function(buffer, offset, packet, parent)
  if miax_miaxoptions_topofmarket_mach_v1_9.timestamp_format ~= 0 then
    local stored_seconds = miax_miaxoptions_topofmarket_mach_v1_9.seconds.current

    if stored_seconds ~= nil then
      return miax_miaxoptions_topofmarket_mach_v1_9.timestamp.composite(buffer, offset, stored_seconds, packet, parent)
    end
  end

  return miax_miaxoptions_topofmarket_mach_v1_9.nanoseconds.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Miax MiaxOptions TopOfMarket Mach 1.9
-----------------------------------------------------------------------

-- ***********************************************************************
-- Underlying Trading Status Message: This message format will be used to notify firms of changes to
-- the trading status of all the options of an underlying

miax_miaxoptions_topofmarket_mach_v1_9.underlying_trading_status_message = {}

-- Size: Underlying Trading Status Message
miax_miaxoptions_topofmarket_mach_v1_9.underlying_trading_status_message.size =
  miax_miaxoptions_topofmarket_mach_v1_9.nanoseconds.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.underlying_symbol.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.trading_status.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.event_reason.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.expected_event_time_seconds_part.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.expected_event_time_nano_seconds_part.size

-- Display: Underlying Trading Status Message
miax_miaxoptions_topofmarket_mach_v1_9.underlying_trading_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Underlying Trading Status Message
miax_miaxoptions_topofmarket_mach_v1_9.underlying_trading_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_topofmarket_mach_v1_9.timestamp.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_miaxoptions_topofmarket_mach_v1_9.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Trading Status: Alphanumeric
  index, trading_status = miax_miaxoptions_topofmarket_mach_v1_9.trading_status.dissect(buffer, index, packet, parent)

  -- Event Reason: Alphanumeric
  index, event_reason = miax_miaxoptions_topofmarket_mach_v1_9.event_reason.dissect(buffer, index, packet, parent)

  -- Expected Event Time Seconds Part: SecTime
  index, expected_event_time_seconds_part = miax_miaxoptions_topofmarket_mach_v1_9.expected_event_time_seconds_part.dissect(buffer, index, packet, parent)

  -- Expected Event Time Nano Seconds Part: BinaryU
  index, expected_event_time_nano_seconds_part = miax_miaxoptions_topofmarket_mach_v1_9.expected_event_time_nano_seconds_part.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Underlying Trading Status Message
miax_miaxoptions_topofmarket_mach_v1_9.underlying_trading_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.underlying_trading_status_message, buffer(offset, 0))
    local index = miax_miaxoptions_topofmarket_mach_v1_9.underlying_trading_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_topofmarket_mach_v1_9.underlying_trading_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_topofmarket_mach_v1_9.underlying_trading_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Cancel Message: This is the message format that will be used to disseminate canceled Trades
-- that are resulting from Trade cancellations or corrections on MIAX during the current trading
-- session

miax_miaxoptions_topofmarket_mach_v1_9.trade_cancel_message = {}

-- Size: Trade Cancel Message
miax_miaxoptions_topofmarket_mach_v1_9.trade_cancel_message.size =
  miax_miaxoptions_topofmarket_mach_v1_9.nanoseconds.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.product_id.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.trade_id.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.correction_number.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.trade_price.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.trade_size.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.trade_condition.size

-- Display: Trade Cancel Message
miax_miaxoptions_topofmarket_mach_v1_9.trade_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Cancel Message
miax_miaxoptions_topofmarket_mach_v1_9.trade_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_topofmarket_mach_v1_9.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_miaxoptions_topofmarket_mach_v1_9.product_id.dissect(buffer, index, packet, parent)

  -- Trade Id: BinaryU
  index, trade_id = miax_miaxoptions_topofmarket_mach_v1_9.trade_id.dissect(buffer, index, packet, parent)

  -- Correction Number: BinaryU
  index, correction_number = miax_miaxoptions_topofmarket_mach_v1_9.correction_number.dissect(buffer, index, packet, parent)

  -- Trade Price: BinaryPrc4U
  index, trade_price = miax_miaxoptions_topofmarket_mach_v1_9.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Size: BinaryU
  index, trade_size = miax_miaxoptions_topofmarket_mach_v1_9.trade_size.dissect(buffer, index, packet, parent)

  -- Trade Condition: Alphanumeric
  index, trade_condition = miax_miaxoptions_topofmarket_mach_v1_9.trade_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Cancel Message
miax_miaxoptions_topofmarket_mach_v1_9.trade_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.trade_cancel_message, buffer(offset, 0))
    local index = miax_miaxoptions_topofmarket_mach_v1_9.trade_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_topofmarket_mach_v1_9.trade_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_topofmarket_mach_v1_9.trade_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Message: This is the message format that will be used to disseminate Trades that are
-- resulting from executions on MIAX during the current trading session.

miax_miaxoptions_topofmarket_mach_v1_9.trade_message = {}

-- Size: Trade Message
miax_miaxoptions_topofmarket_mach_v1_9.trade_message.size =
  miax_miaxoptions_topofmarket_mach_v1_9.nanoseconds.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.product_id.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.trade_id.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.correction_number.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.reference_trade_id.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.reference_correction_number.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.trade_price.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.trade_size.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.trade_condition.size

-- Display: Trade Message
miax_miaxoptions_topofmarket_mach_v1_9.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
miax_miaxoptions_topofmarket_mach_v1_9.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_topofmarket_mach_v1_9.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_miaxoptions_topofmarket_mach_v1_9.product_id.dissect(buffer, index, packet, parent)

  -- Trade Id: BinaryU
  index, trade_id = miax_miaxoptions_topofmarket_mach_v1_9.trade_id.dissect(buffer, index, packet, parent)

  -- Correction Number: BinaryU
  index, correction_number = miax_miaxoptions_topofmarket_mach_v1_9.correction_number.dissect(buffer, index, packet, parent)

  -- Reference Trade Id: BinaryU
  index, reference_trade_id = miax_miaxoptions_topofmarket_mach_v1_9.reference_trade_id.dissect(buffer, index, packet, parent)

  -- Reference Correction Number: BinaryU
  index, reference_correction_number = miax_miaxoptions_topofmarket_mach_v1_9.reference_correction_number.dissect(buffer, index, packet, parent)

  -- Trade Price: BinaryPrc4U
  index, trade_price = miax_miaxoptions_topofmarket_mach_v1_9.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Size: BinaryU
  index, trade_size = miax_miaxoptions_topofmarket_mach_v1_9.trade_size.dissect(buffer, index, packet, parent)

  -- Trade Condition: Alphanumeric
  index, trade_condition = miax_miaxoptions_topofmarket_mach_v1_9.trade_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Message
miax_miaxoptions_topofmarket_mach_v1_9.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.trade_message, buffer(offset, 0))
    local index = miax_miaxoptions_topofmarket_mach_v1_9.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_topofmarket_mach_v1_9.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_topofmarket_mach_v1_9.trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Wide Double Sided Top Of Market Message: This is the message format that will be used, in the
-- refresh service only, to disseminate both sides of the MIAX Top of Market for options with high
-- premiums or large aggregate MIAX Best Bid or Offer (MBBO) sizes.

miax_miaxoptions_topofmarket_mach_v1_9.wide_double_sided_top_of_market_message = {}

-- Size: Wide Double Sided Top Of Market Message
miax_miaxoptions_topofmarket_mach_v1_9.wide_double_sided_top_of_market_message.size =
  miax_miaxoptions_topofmarket_mach_v1_9.nanoseconds.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.product_id.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.bid_price_4.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.bid_size_4.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.bid_priority_customer_size_4.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.bid_condition.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.offer_price_4.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.offer_size_4.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.offer_priority_customer_size_4.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.offer_condition.size

-- Display: Wide Double Sided Top Of Market Message
miax_miaxoptions_topofmarket_mach_v1_9.wide_double_sided_top_of_market_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Wide Double Sided Top Of Market Message
miax_miaxoptions_topofmarket_mach_v1_9.wide_double_sided_top_of_market_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_topofmarket_mach_v1_9.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_miaxoptions_topofmarket_mach_v1_9.product_id.dissect(buffer, index, packet, parent)

  -- Bid Price 4: BinaryPrc2U
  index, bid_price_4 = miax_miaxoptions_topofmarket_mach_v1_9.bid_price_4.dissect(buffer, index, packet, parent)

  -- Bid Size 4: BinaryU
  index, bid_size_4 = miax_miaxoptions_topofmarket_mach_v1_9.bid_size_4.dissect(buffer, index, packet, parent)

  -- Bid Priority Customer Size 4: BinaryU
  index, bid_priority_customer_size_4 = miax_miaxoptions_topofmarket_mach_v1_9.bid_priority_customer_size_4.dissect(buffer, index, packet, parent)

  -- Bid Condition: Alphanumeric
  index, bid_condition = miax_miaxoptions_topofmarket_mach_v1_9.bid_condition.dissect(buffer, index, packet, parent)

  -- Offer Price 4: BinaryPrc2U
  index, offer_price_4 = miax_miaxoptions_topofmarket_mach_v1_9.offer_price_4.dissect(buffer, index, packet, parent)

  -- Offer Size 4: BinaryU
  index, offer_size_4 = miax_miaxoptions_topofmarket_mach_v1_9.offer_size_4.dissect(buffer, index, packet, parent)

  -- Offer Priority Customer Size 4: BinaryU
  index, offer_priority_customer_size_4 = miax_miaxoptions_topofmarket_mach_v1_9.offer_priority_customer_size_4.dissect(buffer, index, packet, parent)

  -- Offer Condition: Alphanumeric
  index, offer_condition = miax_miaxoptions_topofmarket_mach_v1_9.offer_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Wide Double Sided Top Of Market Message
miax_miaxoptions_topofmarket_mach_v1_9.wide_double_sided_top_of_market_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.wide_double_sided_top_of_market_message, buffer(offset, 0))
    local index = miax_miaxoptions_topofmarket_mach_v1_9.wide_double_sided_top_of_market_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_topofmarket_mach_v1_9.wide_double_sided_top_of_market_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_topofmarket_mach_v1_9.wide_double_sided_top_of_market_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Double Sided Top Of Market Compact Message: This is the message format that will be used, in the
-- refresh service only, to disseminate both sides of the MIAX Top of Market for options with low
-- premiums and small aggregate MIAX Best Bid or Offer (MBBO) size.

miax_miaxoptions_topofmarket_mach_v1_9.double_sided_top_of_market_compact_message = {}

-- Size: Double Sided Top Of Market Compact Message
miax_miaxoptions_topofmarket_mach_v1_9.double_sided_top_of_market_compact_message.size =
  miax_miaxoptions_topofmarket_mach_v1_9.nanoseconds.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.product_id.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.bid_price_2.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.bid_size_2.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.bid_priority_customer_size_2.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.bid_condition.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.offer_price_2.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.offer_size_2.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.offer_priority_customer_size_2.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.offer_condition.size

-- Display: Double Sided Top Of Market Compact Message
miax_miaxoptions_topofmarket_mach_v1_9.double_sided_top_of_market_compact_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Double Sided Top Of Market Compact Message
miax_miaxoptions_topofmarket_mach_v1_9.double_sided_top_of_market_compact_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_topofmarket_mach_v1_9.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_miaxoptions_topofmarket_mach_v1_9.product_id.dissect(buffer, index, packet, parent)

  -- Bid Price 2: BinaryPrc2U
  index, bid_price_2 = miax_miaxoptions_topofmarket_mach_v1_9.bid_price_2.dissect(buffer, index, packet, parent)

  -- Bid Size 2: BinaryU
  index, bid_size_2 = miax_miaxoptions_topofmarket_mach_v1_9.bid_size_2.dissect(buffer, index, packet, parent)

  -- Bid Priority Customer Size 2: BinaryU
  index, bid_priority_customer_size_2 = miax_miaxoptions_topofmarket_mach_v1_9.bid_priority_customer_size_2.dissect(buffer, index, packet, parent)

  -- Bid Condition: Alphanumeric
  index, bid_condition = miax_miaxoptions_topofmarket_mach_v1_9.bid_condition.dissect(buffer, index, packet, parent)

  -- Offer Price 2: BinaryPrc2U
  index, offer_price_2 = miax_miaxoptions_topofmarket_mach_v1_9.offer_price_2.dissect(buffer, index, packet, parent)

  -- Offer Size 2: BinaryU
  index, offer_size_2 = miax_miaxoptions_topofmarket_mach_v1_9.offer_size_2.dissect(buffer, index, packet, parent)

  -- Offer Priority Customer Size 2: BinaryU
  index, offer_priority_customer_size_2 = miax_miaxoptions_topofmarket_mach_v1_9.offer_priority_customer_size_2.dissect(buffer, index, packet, parent)

  -- Offer Condition: Alphanumeric
  index, offer_condition = miax_miaxoptions_topofmarket_mach_v1_9.offer_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Double Sided Top Of Market Compact Message
miax_miaxoptions_topofmarket_mach_v1_9.double_sided_top_of_market_compact_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.double_sided_top_of_market_compact_message, buffer(offset, 0))
    local index = miax_miaxoptions_topofmarket_mach_v1_9.double_sided_top_of_market_compact_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_topofmarket_mach_v1_9.double_sided_top_of_market_compact_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_topofmarket_mach_v1_9.double_sided_top_of_market_compact_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Wide Top Of Market Offer Message: This is the message format that will be used to disseminate
-- MIAX Top of Market for options with high premiums or large aggregate MIAX Best Bid or Offer
-- (MBBO) size.

miax_miaxoptions_topofmarket_mach_v1_9.wide_top_of_market_offer_message = {}

-- Size: Wide Top Of Market Offer Message
miax_miaxoptions_topofmarket_mach_v1_9.wide_top_of_market_offer_message.size =
  miax_miaxoptions_topofmarket_mach_v1_9.nanoseconds.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.product_id.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.mbbo_price_4.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.mbbo_size_4.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.mbbo_priority_customer_size_4.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.mbbo_condition.size

-- Display: Wide Top Of Market Offer Message
miax_miaxoptions_topofmarket_mach_v1_9.wide_top_of_market_offer_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Wide Top Of Market Offer Message
miax_miaxoptions_topofmarket_mach_v1_9.wide_top_of_market_offer_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_topofmarket_mach_v1_9.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_miaxoptions_topofmarket_mach_v1_9.product_id.dissect(buffer, index, packet, parent)

  -- Mbbo Price 4: BinaryPrc4U
  index, mbbo_price_4 = miax_miaxoptions_topofmarket_mach_v1_9.mbbo_price_4.dissect(buffer, index, packet, parent)

  -- Mbbo Size 4: BinaryU
  index, mbbo_size_4 = miax_miaxoptions_topofmarket_mach_v1_9.mbbo_size_4.dissect(buffer, index, packet, parent)

  -- Mbbo Priority Customer Size 4: BinaryU
  index, mbbo_priority_customer_size_4 = miax_miaxoptions_topofmarket_mach_v1_9.mbbo_priority_customer_size_4.dissect(buffer, index, packet, parent)

  -- Mbbo Condition: Alphanumeric
  index, mbbo_condition = miax_miaxoptions_topofmarket_mach_v1_9.mbbo_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Wide Top Of Market Offer Message
miax_miaxoptions_topofmarket_mach_v1_9.wide_top_of_market_offer_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.wide_top_of_market_offer_message, buffer(offset, 0))
    local index = miax_miaxoptions_topofmarket_mach_v1_9.wide_top_of_market_offer_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_topofmarket_mach_v1_9.wide_top_of_market_offer_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_topofmarket_mach_v1_9.wide_top_of_market_offer_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Wide Top Of Market Bid Message: This is the message format that will be used to disseminate MIAX
-- Top of Market for options with high premiums or large aggregate MIAX Best Bid or Offer (MBBO)
-- size.

miax_miaxoptions_topofmarket_mach_v1_9.wide_top_of_market_bid_message = {}

-- Size: Wide Top Of Market Bid Message
miax_miaxoptions_topofmarket_mach_v1_9.wide_top_of_market_bid_message.size =
  miax_miaxoptions_topofmarket_mach_v1_9.nanoseconds.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.product_id.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.mbbo_price_4.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.mbbo_size_4.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.mbbo_priority_customer_size_4.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.mbbo_condition.size

-- Display: Wide Top Of Market Bid Message
miax_miaxoptions_topofmarket_mach_v1_9.wide_top_of_market_bid_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Wide Top Of Market Bid Message
miax_miaxoptions_topofmarket_mach_v1_9.wide_top_of_market_bid_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_topofmarket_mach_v1_9.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_miaxoptions_topofmarket_mach_v1_9.product_id.dissect(buffer, index, packet, parent)

  -- Mbbo Price 4: BinaryPrc4U
  index, mbbo_price_4 = miax_miaxoptions_topofmarket_mach_v1_9.mbbo_price_4.dissect(buffer, index, packet, parent)

  -- Mbbo Size 4: BinaryU
  index, mbbo_size_4 = miax_miaxoptions_topofmarket_mach_v1_9.mbbo_size_4.dissect(buffer, index, packet, parent)

  -- Mbbo Priority Customer Size 4: BinaryU
  index, mbbo_priority_customer_size_4 = miax_miaxoptions_topofmarket_mach_v1_9.mbbo_priority_customer_size_4.dissect(buffer, index, packet, parent)

  -- Mbbo Condition: Alphanumeric
  index, mbbo_condition = miax_miaxoptions_topofmarket_mach_v1_9.mbbo_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Wide Top Of Market Bid Message
miax_miaxoptions_topofmarket_mach_v1_9.wide_top_of_market_bid_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.wide_top_of_market_bid_message, buffer(offset, 0))
    local index = miax_miaxoptions_topofmarket_mach_v1_9.wide_top_of_market_bid_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_topofmarket_mach_v1_9.wide_top_of_market_bid_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_topofmarket_mach_v1_9.wide_top_of_market_bid_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Top Of Market Offer Compact Message: This is the message format that will be used to disseminate
-- each side of the MIAX Top of Market for options with low premiums and small aggregate MIAX Best
-- Bid or Offer (MBBO) size

miax_miaxoptions_topofmarket_mach_v1_9.top_of_market_offer_compact_message = {}

-- Size: Top Of Market Offer Compact Message
miax_miaxoptions_topofmarket_mach_v1_9.top_of_market_offer_compact_message.size =
  miax_miaxoptions_topofmarket_mach_v1_9.nanoseconds.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.product_id.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.mbbo_price_2.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.mbbo_size_2.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.mbbo_priority_customer_size_2.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.mbbo_condition.size

-- Display: Top Of Market Offer Compact Message
miax_miaxoptions_topofmarket_mach_v1_9.top_of_market_offer_compact_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Top Of Market Offer Compact Message
miax_miaxoptions_topofmarket_mach_v1_9.top_of_market_offer_compact_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_topofmarket_mach_v1_9.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_miaxoptions_topofmarket_mach_v1_9.product_id.dissect(buffer, index, packet, parent)

  -- Mbbo Price 2: BinaryPrc2U
  index, mbbo_price_2 = miax_miaxoptions_topofmarket_mach_v1_9.mbbo_price_2.dissect(buffer, index, packet, parent)

  -- Mbbo Size 2: BinaryU
  index, mbbo_size_2 = miax_miaxoptions_topofmarket_mach_v1_9.mbbo_size_2.dissect(buffer, index, packet, parent)

  -- Mbbo Priority Customer Size 2: BinaryU
  index, mbbo_priority_customer_size_2 = miax_miaxoptions_topofmarket_mach_v1_9.mbbo_priority_customer_size_2.dissect(buffer, index, packet, parent)

  -- Mbbo Condition: Alphanumeric
  index, mbbo_condition = miax_miaxoptions_topofmarket_mach_v1_9.mbbo_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Top Of Market Offer Compact Message
miax_miaxoptions_topofmarket_mach_v1_9.top_of_market_offer_compact_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.top_of_market_offer_compact_message, buffer(offset, 0))
    local index = miax_miaxoptions_topofmarket_mach_v1_9.top_of_market_offer_compact_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_topofmarket_mach_v1_9.top_of_market_offer_compact_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_topofmarket_mach_v1_9.top_of_market_offer_compact_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Top Of Market Bid Compact Message: This is the message format that will be used to disseminate
-- each side of the MIAX Top of Market for options with low premiums and small aggregate MIAX Best
-- Bid or Offer (MBBO) size

miax_miaxoptions_topofmarket_mach_v1_9.top_of_market_bid_compact_message = {}

-- Size: Top Of Market Bid Compact Message
miax_miaxoptions_topofmarket_mach_v1_9.top_of_market_bid_compact_message.size =
  miax_miaxoptions_topofmarket_mach_v1_9.nanoseconds.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.product_id.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.mbbo_price_2.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.mbbo_size_2.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.mbbo_priority_customer_size_2.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.mbbo_condition.size

-- Display: Top Of Market Bid Compact Message
miax_miaxoptions_topofmarket_mach_v1_9.top_of_market_bid_compact_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Top Of Market Bid Compact Message
miax_miaxoptions_topofmarket_mach_v1_9.top_of_market_bid_compact_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_topofmarket_mach_v1_9.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_miaxoptions_topofmarket_mach_v1_9.product_id.dissect(buffer, index, packet, parent)

  -- Mbbo Price 2: BinaryPrc2U
  index, mbbo_price_2 = miax_miaxoptions_topofmarket_mach_v1_9.mbbo_price_2.dissect(buffer, index, packet, parent)

  -- Mbbo Size 2: BinaryU
  index, mbbo_size_2 = miax_miaxoptions_topofmarket_mach_v1_9.mbbo_size_2.dissect(buffer, index, packet, parent)

  -- Mbbo Priority Customer Size 2: BinaryU
  index, mbbo_priority_customer_size_2 = miax_miaxoptions_topofmarket_mach_v1_9.mbbo_priority_customer_size_2.dissect(buffer, index, packet, parent)

  -- Mbbo Condition: Alphanumeric
  index, mbbo_condition = miax_miaxoptions_topofmarket_mach_v1_9.mbbo_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Top Of Market Bid Compact Message
miax_miaxoptions_topofmarket_mach_v1_9.top_of_market_bid_compact_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.top_of_market_bid_compact_message, buffer(offset, 0))
    local index = miax_miaxoptions_topofmarket_mach_v1_9.top_of_market_bid_compact_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_topofmarket_mach_v1_9.top_of_market_bid_compact_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_topofmarket_mach_v1_9.top_of_market_bid_compact_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System State Message: This message format is used to notify the firms of the state changes of the
-- system. This is a notification that applies to each Underlying group. Firms can use notifications
-- as triggers in their system to ensure electronic synchronization of systems.

miax_miaxoptions_topofmarket_mach_v1_9.system_state_message = {}

-- Size: System State Message
miax_miaxoptions_topofmarket_mach_v1_9.system_state_message.size =
  miax_miaxoptions_topofmarket_mach_v1_9.nanoseconds.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.to_m_version.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.session_id.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.system_status.size

-- Display: System State Message
miax_miaxoptions_topofmarket_mach_v1_9.system_state_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System State Message
miax_miaxoptions_topofmarket_mach_v1_9.system_state_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_topofmarket_mach_v1_9.timestamp.dissect(buffer, index, packet, parent)

  -- To M Version: Alphanumeric
  index, to_m_version = miax_miaxoptions_topofmarket_mach_v1_9.to_m_version.dissect(buffer, index, packet, parent)

  -- Session Id: BinaryU
  index, session_id = miax_miaxoptions_topofmarket_mach_v1_9.session_id.dissect(buffer, index, packet, parent)

  -- System Status: Alphanumeric
  index, system_status = miax_miaxoptions_topofmarket_mach_v1_9.system_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System State Message
miax_miaxoptions_topofmarket_mach_v1_9.system_state_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.system_state_message, buffer(offset, 0))
    local index = miax_miaxoptions_topofmarket_mach_v1_9.system_state_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_topofmarket_mach_v1_9.system_state_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_topofmarket_mach_v1_9.system_state_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Series Update: This is the message format that will be used to disseminate all Option series
-- traded on MIAX for the current session. The product ID sent in this message is what will be
-- disseminated in Top of Market BBO and Last Sale messages.

miax_miaxoptions_topofmarket_mach_v1_9.series_update = {}

-- Size: Series Update
miax_miaxoptions_topofmarket_mach_v1_9.series_update.size =
  miax_miaxoptions_topofmarket_mach_v1_9.nanoseconds.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.product_id.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.underlying_symbol.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.security_symbol.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.expiration_date.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.strike_price.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.call_or_put.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.opening_time.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.closing_time.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.restricted_option.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.long_term_option.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.active_on_miax.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.miax_bbo_posting_increment_indicator.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.liquidity_acceptance_increment_indicator.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.opening_underlying_market_code.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.priority_quote_width.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.reserved_8.size

-- Display: Series Update
miax_miaxoptions_topofmarket_mach_v1_9.series_update.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Series Update
miax_miaxoptions_topofmarket_mach_v1_9.series_update.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_topofmarket_mach_v1_9.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_miaxoptions_topofmarket_mach_v1_9.product_id.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_miaxoptions_topofmarket_mach_v1_9.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = miax_miaxoptions_topofmarket_mach_v1_9.security_symbol.dissect(buffer, index, packet, parent)

  -- Expiration Date: Alphanumeric
  index, expiration_date = miax_miaxoptions_topofmarket_mach_v1_9.expiration_date.dissect(buffer, index, packet, parent)

  -- Strike Price: BinaryPrc4U
  index, strike_price = miax_miaxoptions_topofmarket_mach_v1_9.strike_price.dissect(buffer, index, packet, parent)

  -- Call Or Put: Alphanumeric
  index, call_or_put = miax_miaxoptions_topofmarket_mach_v1_9.call_or_put.dissect(buffer, index, packet, parent)

  -- Opening Time: Alphanumeric
  index, opening_time = miax_miaxoptions_topofmarket_mach_v1_9.opening_time.dissect(buffer, index, packet, parent)

  -- Closing Time: Alphanumeric
  index, closing_time = miax_miaxoptions_topofmarket_mach_v1_9.closing_time.dissect(buffer, index, packet, parent)

  -- Restricted Option: Alphanumeric
  index, restricted_option = miax_miaxoptions_topofmarket_mach_v1_9.restricted_option.dissect(buffer, index, packet, parent)

  -- Long Term Option: Alphanumeric
  index, long_term_option = miax_miaxoptions_topofmarket_mach_v1_9.long_term_option.dissect(buffer, index, packet, parent)

  -- Active On Miax: Alphanumeric
  index, active_on_miax = miax_miaxoptions_topofmarket_mach_v1_9.active_on_miax.dissect(buffer, index, packet, parent)

  -- Miax Bbo Posting Increment Indicator: Alphanumeric
  index, miax_bbo_posting_increment_indicator = miax_miaxoptions_topofmarket_mach_v1_9.miax_bbo_posting_increment_indicator.dissect(buffer, index, packet, parent)

  -- Liquidity Acceptance Increment Indicator: Alphanumeric
  index, liquidity_acceptance_increment_indicator = miax_miaxoptions_topofmarket_mach_v1_9.liquidity_acceptance_increment_indicator.dissect(buffer, index, packet, parent)

  -- Opening Underlying Market Code: Alphanumeric
  index, opening_underlying_market_code = miax_miaxoptions_topofmarket_mach_v1_9.opening_underlying_market_code.dissect(buffer, index, packet, parent)

  -- Priority Quote Width: BinaryPrc4U
  index, priority_quote_width = miax_miaxoptions_topofmarket_mach_v1_9.priority_quote_width.dissect(buffer, index, packet, parent)

  -- Reserved 8: BinaryU
  if show.padding then
    index, reserved_8 = miax_miaxoptions_topofmarket_mach_v1_9.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + miax_miaxoptions_topofmarket_mach_v1_9.reserved_8.size
  end

  return index
end

-- Dissect: Series Update
miax_miaxoptions_topofmarket_mach_v1_9.series_update.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.series_update, buffer(offset, 0))
    local index = miax_miaxoptions_topofmarket_mach_v1_9.series_update.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_topofmarket_mach_v1_9.series_update.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_topofmarket_mach_v1_9.series_update.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Time Message: This is the message format that will be used to disseminate the “seconds”
-- part of the timestamp that is applicable to all messages that are sent in the current second.

miax_miaxoptions_topofmarket_mach_v1_9.system_time_message = {}

-- Size: System Time Message
miax_miaxoptions_topofmarket_mach_v1_9.system_time_message.size =
  miax_miaxoptions_topofmarket_mach_v1_9.seconds.size

-- Display: System Time Message
miax_miaxoptions_topofmarket_mach_v1_9.system_time_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Time Message
miax_miaxoptions_topofmarket_mach_v1_9.system_time_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: SecTime
  index, seconds = miax_miaxoptions_topofmarket_mach_v1_9.seconds.dissect(buffer, index, packet, parent)

  -- Store Seconds Value
  miax_miaxoptions_topofmarket_mach_v1_9.seconds.current = seconds

  if not packet.visited then
    miax_miaxoptions_topofmarket_mach_v1_9.conversation.current.seconds.last = seconds
  end

  return index
end

-- Dissect: System Time Message
miax_miaxoptions_topofmarket_mach_v1_9.system_time_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.system_time_message, buffer(offset, 0))
    local index = miax_miaxoptions_topofmarket_mach_v1_9.system_time_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_topofmarket_mach_v1_9.system_time_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_topofmarket_mach_v1_9.system_time_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Data: Branch

miax_miaxoptions_topofmarket_mach_v1_9.data = {}

-- Dispatch: Data
miax_miaxoptions_topofmarket_mach_v1_9.data.dispatch = {
  ["1"] = miax_miaxoptions_topofmarket_mach_v1_9.system_time_message.dissect,
  ["P"] = miax_miaxoptions_topofmarket_mach_v1_9.series_update.dissect,
  ["S"] = miax_miaxoptions_topofmarket_mach_v1_9.system_state_message.dissect,
  ["B"] = miax_miaxoptions_topofmarket_mach_v1_9.top_of_market_bid_compact_message.dissect,
  ["O"] = miax_miaxoptions_topofmarket_mach_v1_9.top_of_market_offer_compact_message.dissect,
  ["W"] = miax_miaxoptions_topofmarket_mach_v1_9.wide_top_of_market_bid_message.dissect,
  ["A"] = miax_miaxoptions_topofmarket_mach_v1_9.wide_top_of_market_offer_message.dissect,
  ["d"] = miax_miaxoptions_topofmarket_mach_v1_9.double_sided_top_of_market_compact_message.dissect,
  ["D"] = miax_miaxoptions_topofmarket_mach_v1_9.wide_double_sided_top_of_market_message.dissect,
  ["T"] = miax_miaxoptions_topofmarket_mach_v1_9.trade_message.dissect,
  ["X"] = miax_miaxoptions_topofmarket_mach_v1_9.trade_cancel_message.dissect,
  ["H"] = miax_miaxoptions_topofmarket_mach_v1_9.underlying_trading_status_message.dissect,
}

-- Dissect: Data
miax_miaxoptions_topofmarket_mach_v1_9.data.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = miax_miaxoptions_topofmarket_mach_v1_9.data.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Application Message

miax_miaxoptions_topofmarket_mach_v1_9.application_message = {}

-- Read runtime size of: Application Message
miax_miaxoptions_topofmarket_mach_v1_9.application_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 4, 2):le_uint()

  return packet_length - 12
end

-- Display: Application Message
miax_miaxoptions_topofmarket_mach_v1_9.application_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Application Message
miax_miaxoptions_topofmarket_mach_v1_9.application_message.fields = function(buffer, offset, packet, parent, size_of_application_message)
  local index = offset

  -- Message Type: 1 Byte Ascii String Enum with 12 values
  index, message_type = miax_miaxoptions_topofmarket_mach_v1_9.message_type.dissect(buffer, index, packet, parent)

  -- Data: Runtime Type with 12 branches
  index = miax_miaxoptions_topofmarket_mach_v1_9.data.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Application Message
miax_miaxoptions_topofmarket_mach_v1_9.application_message.dissect = function(buffer, offset, packet, parent, size_of_application_message)
  local size_of_application_message = miax_miaxoptions_topofmarket_mach_v1_9.application_message.size(buffer, offset)
  local index = offset + size_of_application_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.application_message, buffer(offset, 0))
    local current = miax_miaxoptions_topofmarket_mach_v1_9.application_message.fields(buffer, offset, packet, parent, size_of_application_message)
    tree.set_len(parent, size_of_application_message)
    local display = miax_miaxoptions_topofmarket_mach_v1_9.application_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    miax_miaxoptions_topofmarket_mach_v1_9.application_message.fields(buffer, offset, packet, parent, size_of_application_message)

    return index
  end
end

-- ***********************************************************************
-- End Of Session: Mach end of session

miax_miaxoptions_topofmarket_mach_v1_9.end_of_session = {}

-- Display: End Of Session
miax_miaxoptions_topofmarket_mach_v1_9.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
miax_miaxoptions_topofmarket_mach_v1_9.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Start Of Session: Mach Start of session

miax_miaxoptions_topofmarket_mach_v1_9.start_of_session = {}

-- Display: Start Of Session
miax_miaxoptions_topofmarket_mach_v1_9.start_of_session.display = function(packet, parent, length)
  return "Start Of Session"
end


-- Dissect: Start Of Session
miax_miaxoptions_topofmarket_mach_v1_9.start_of_session.dissect = function(buffer, offset, packet, parent)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.start_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Heartbeat: Mach heartbeat packet

miax_miaxoptions_topofmarket_mach_v1_9.heartbeat = {}

-- Display: Heartbeat
miax_miaxoptions_topofmarket_mach_v1_9.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
miax_miaxoptions_topofmarket_mach_v1_9.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = miax_miaxoptions_topofmarket_mach_v1_9.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Payload: Branch

miax_miaxoptions_topofmarket_mach_v1_9.payload = {}

-- Dispatch: Payload
miax_miaxoptions_topofmarket_mach_v1_9.payload.dispatch = {
  [0] = miax_miaxoptions_topofmarket_mach_v1_9.heartbeat.dissect,
  [1] = miax_miaxoptions_topofmarket_mach_v1_9.start_of_session.dissect,
  [2] = miax_miaxoptions_topofmarket_mach_v1_9.end_of_session.dissect,
  [3] = miax_miaxoptions_topofmarket_mach_v1_9.application_message.dissect,
}

-- Dissect: Payload
miax_miaxoptions_topofmarket_mach_v1_9.payload.dissect = function(buffer, offset, packet, parent, packet_type)
  local dissect = miax_miaxoptions_topofmarket_mach_v1_9.payload.dispatch[packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Mach Packet Header: Mach packet header (12 bytes)

miax_miaxoptions_topofmarket_mach_v1_9.mach_packet_header = {}

-- Size: Mach Packet Header
miax_miaxoptions_topofmarket_mach_v1_9.mach_packet_header.size =
  miax_miaxoptions_topofmarket_mach_v1_9.sequence_number.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.packet_length.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.packet_type.size + 
  miax_miaxoptions_topofmarket_mach_v1_9.session_number.size

-- Display: Mach Packet Header
miax_miaxoptions_topofmarket_mach_v1_9.mach_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mach Packet Header
miax_miaxoptions_topofmarket_mach_v1_9.mach_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = miax_miaxoptions_topofmarket_mach_v1_9.sequence_number.dissect(buffer, index, packet, parent)

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = miax_miaxoptions_topofmarket_mach_v1_9.packet_length.dissect(buffer, index, packet, parent)

  -- Packet Type: 1 Byte Unsigned Fixed Width Integer Enum with 4 values
  index, packet_type = miax_miaxoptions_topofmarket_mach_v1_9.packet_type.dissect(buffer, index, packet, parent)

  -- Session Number: 1 Byte Unsigned Fixed Width Integer
  index, session_number = miax_miaxoptions_topofmarket_mach_v1_9.session_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mach Packet Header
miax_miaxoptions_topofmarket_mach_v1_9.mach_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.mach_packet_header, buffer(offset, 0))
    local index = miax_miaxoptions_topofmarket_mach_v1_9.mach_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_topofmarket_mach_v1_9.mach_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_topofmarket_mach_v1_9.mach_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mach Message

miax_miaxoptions_topofmarket_mach_v1_9.mach_message = {}

-- Display: Mach Message
miax_miaxoptions_topofmarket_mach_v1_9.mach_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mach Message
miax_miaxoptions_topofmarket_mach_v1_9.mach_message.fields = function(buffer, offset, packet, parent, size_of_mach_message)
  local index = offset

  -- Mach Packet Header: Struct of 4 fields
  index, mach_packet_header = miax_miaxoptions_topofmarket_mach_v1_9.mach_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Packet Type
  local packet_type = buffer(index - 2, 1):uint()

  -- Payload: Runtime Type with 4 branches
  index = miax_miaxoptions_topofmarket_mach_v1_9.payload.dissect(buffer, index, packet, parent, packet_type)

  return index
end

-- Dissect: Mach Message
miax_miaxoptions_topofmarket_mach_v1_9.mach_message.dissect = function(buffer, offset, packet, parent, size_of_mach_message)
  local index = offset + size_of_mach_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.fields.mach_message, buffer(offset, 0))
    local decoded, failure = pcall(miax_miaxoptions_topofmarket_mach_v1_9.mach_message.fields, bounded, offset, packet, parent, size_of_mach_message)
    if not decoded then
      undecoded(failure, parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.experts.undecoded, "Mach Message does not decode within its "..size_of_mach_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_miaxoptions_topofmarket_mach_v1_9.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Mach Message reads "..(failure - offset).." of its "..size_of_mach_message.." bytes")
    end
    tree.set_len(parent, size_of_mach_message)
    local display = miax_miaxoptions_topofmarket_mach_v1_9.mach_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(miax_miaxoptions_topofmarket_mach_v1_9.mach_message.fields, bounded, offset, packet, parent, size_of_mach_message)
    if not decoded then
      undecoded(failure, parent, omi_miax_miaxoptions_topofmarket_mach_v1_9.experts.undecoded, "Mach Message does not decode within its "..size_of_mach_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_miaxoptions_topofmarket_mach_v1_9.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Mach Message reads "..(failure - offset).." of its "..size_of_mach_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Packet

miax_miaxoptions_topofmarket_mach_v1_9.packet = {}

-- Verify required size of Udp packet
miax_miaxoptions_topofmarket_mach_v1_9.packet.requiredsize = function(buffer)
  return buffer:len() >= miax_miaxoptions_topofmarket_mach_v1_9.mach_packet_header.size
end

-- Dissect Packet
miax_miaxoptions_topofmarket_mach_v1_9.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = miax_miaxoptions_topofmarket_mach_v1_9.conversation.data(packet)
  if not packet.visited then
    data.seconds.frames[packet.number] = data.seconds.last
  end
  miax_miaxoptions_topofmarket_mach_v1_9.seconds.current = data.seconds.frames[packet.number]
  miax_miaxoptions_topofmarket_mach_v1_9.conversation.current = data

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
      parent:add_proto_expert_info(omi_miax_miaxoptions_topofmarket_mach_v1_9.experts.undecoded, "Packet Length runs past the end of the payload")
      break
    end

    -- Dependency element: Packet Length
    local packet_length = buffer(index + 8, 2):le_uint()

    -- Stop where the size cannot hold what it is read from
    if packet_length < 12 then
      parent:add_proto_expert_info(omi_miax_miaxoptions_topofmarket_mach_v1_9.experts.packet_length_too_small, "Mach Message of "..packet_length.." bytes ends inside its Mach Packet Header")
      break
    end

    -- Runtime Size Of: Mach Message
    index, mach_message = miax_miaxoptions_topofmarket_mach_v1_9.mach_message.dissect(buffer, index, packet, parent, packet_length)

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
function omi_miax_miaxoptions_topofmarket_mach_v1_9.init()
  miax_miaxoptions_topofmarket_mach_v1_9.seconds.current = nil
  miax_miaxoptions_topofmarket_mach_v1_9.conversation.current = nil
  miax_miaxoptions_topofmarket_mach_v1_9.conversation.flows = {}
end

-- Dissector for Miax MiaxOptions TopOfMarket Mach 1.9
function omi_miax_miaxoptions_topofmarket_mach_v1_9.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_miax_miaxoptions_topofmarket_mach_v1_9.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_9, buffer(), omi_miax_miaxoptions_topofmarket_mach_v1_9.description, "("..buffer:len().." Bytes)")
  return miax_miaxoptions_topofmarket_mach_v1_9.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
miax_miaxoptions_topofmarket_mach_v1_9.packet.fingerprint = function(buffer)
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

-- Dissector Heuristic for Miax MiaxOptions TopOfMarket Mach 1.9 (Udp)
local function omi_miax_miaxoptions_topofmarket_mach_v1_9_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not miax_miaxoptions_topofmarket_mach_v1_9.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not miax_miaxoptions_topofmarket_mach_v1_9.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_miax_miaxoptions_topofmarket_mach_v1_9
  omi_miax_miaxoptions_topofmarket_mach_v1_9.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Miax MiaxOptions TopOfMarket Mach 1.9
omi_miax_miaxoptions_topofmarket_mach_v1_9:register_heuristic("udp", omi_miax_miaxoptions_topofmarket_mach_v1_9_udp_heuristic)

-- Register Miax MiaxOptions TopOfMarket Mach 1.9 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_miax_miaxoptions_topofmarket_mach_v1_9)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Miami International Holdings
--   Version: 1.9
--   Date: Friday, January 15, 2016
--   Specification: Top Of Market Feed ToM v1_9.pdf
--   Specification: MIAX_MACH_Protocol_v1_2d_re.pdf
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
