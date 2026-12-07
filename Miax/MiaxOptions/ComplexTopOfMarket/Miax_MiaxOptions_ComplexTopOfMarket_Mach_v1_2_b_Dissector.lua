-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Miax MiaxOptions ComplexTopOfMarket Mach 1.2.b Protocol
local omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b = Proto("Omi.Miax.MiaxOptions.ComplexTopOfMarket.Mach.v1.2.b", "Miax MiaxOptions ComplexTopOfMarket Mach 1.2.b")

-- Protocol table
local miax_miaxoptions_complextopofmarket_mach_v1_2_b = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Miax MiaxOptions ComplexTopOfMarket Mach 1.2.b Fields
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.active_on_miax = ProtoField.new("Active On Miax", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.activeonmiax", ftypes.STRING, nil, nil, nil, "Indicates if this symbol is tradable on MIAX in the current session")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.application_message = ProtoField.new("Application Message", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.applicationmessage", ftypes.STRING)
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.bid_condition = ProtoField.new("Bid Condition", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.bidcondition", ftypes.STRING, nil, nil, nil, "Top of Strategy Market Quote Conditions")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.bid_price_2 = ProtoField.new("Bid Price 2", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.bidprice2", ftypes.DOUBLE, nil, nil, nil, "MIAX Best Bid net price.")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.bid_price_8 = ProtoField.new("Bid Price 8", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.bidprice8", ftypes.DOUBLE, nil, nil, nil, "MIAX Best Bid net price.")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.bid_priority_customer_size_2 = ProtoField.new("Bid Priority Customer Size 2", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.bidprioritycustomersize2", ftypes.UINT16, nil, nil, nil, "Aggregate size of Priority Customer contracts at MIAX Best Bid Price for the Complex Strategy")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.bid_priority_customer_size_4 = ProtoField.new("Bid Priority Customer Size 4", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.bidprioritycustomersize4", ftypes.UINT32, nil, nil, nil, "Aggregate size of Priority Customer contracts at MIAX Best Bid Price for the Complex Strategy")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.bid_size_2 = ProtoField.new("Bid Size 2", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.bidsize2", ftypes.UINT16, nil, nil, nil, "Aggregate size at MIAX Best Bid Net Price")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.bid_size_4 = ProtoField.new("Bid Size 4", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.bidsize4", ftypes.UINT32, nil, nil, nil, "Aggregate size at MIAX Best Bid Net Price")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.call_or_put = ProtoField.new("Call Or Put", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.callorput", ftypes.STRING, nil, nil, nil, "Option Type")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.closing_time = ProtoField.new("Closing Time", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.closingtime", ftypes.STRING, nil, nil, nil, "Expressed in HH:MM:SS format. Eg: 16:15:00")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.event_reason = ProtoField.new("Event Reason", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.eventreason", ftypes.STRING, nil, nil, nil, "Event Reason value")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.expected_event_time_nano_seconds = ProtoField.new("Expected Event Time Nano Seconds", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.expectedeventtimenanoseconds", ftypes.UINT32, nil, nil, nil, "Nano-seconds portion of the expected time of the event. Specifies number of nano-seconds since the seconds specified in “Expected Event Time Seconds” field.")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.expected_event_time_seconds_utc = ProtoField.new("Expected Event Time Seconds", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.expectedeventtimeseconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Seconds portion of the expected time of the event. Always use in conjunction with the Nano-seconds part field.")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.expected_event_time_seconds = ProtoField.new("Expected Event Time Seconds", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.expectedeventtimeseconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Seconds portion of the expected time of the event. Always use in conjunction with the Nano-seconds part field.")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.expiration_date = ProtoField.new("Expiration Date", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.expirationdate", ftypes.STRING, nil, nil, nil, "Expiration date of the option in YYYYMMDD format")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.leg_definition = ProtoField.new("Leg Definition", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.legdefinition", ftypes.STRING, nil, nil, nil, "Complex Strategy Number of Legs")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.leg_ratio_qty = ProtoField.new("Leg Ratio Qty", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.legratioqty", ftypes.UINT16, nil, nil, nil, "The ratio of this individual leg. Number of contracts for this leg is: LegRatioQty * OrderQty")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.leg_side = ProtoField.new("Leg Side", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.legside", ftypes.STRING, nil, nil, nil, "The side of this individual leg")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.liquidity_acceptance_increment_indicator = ProtoField.new("Liquidity Acceptance Increment Indicator", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.liquidityacceptanceincrementindicator", ftypes.STRING, nil, nil, nil, "This is the Minimum Price Variation for Quote/Order acceptance as per MIAX rules")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.long_term_option = ProtoField.new("Long Term Option", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.longtermoption", ftypes.STRING, nil, nil, nil, "Long Term Option value")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.message_type = ProtoField.new("Message Type", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.miax_bbo_posting_increment_indicator = ProtoField.new("Miax Bbo Posting Increment Indicator", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.miaxbbopostingincrementindicator", ftypes.STRING, nil, nil, nil, "This is the Minimum Price Variation as agreed to by the Options industry (penny pilot program) and as published by MIAX")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.nanoseconds = ProtoField.new("Nanoseconds", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.nanoseconds", ftypes.UINT32, nil, nil, nil, "Time at which this product is added/updated on MIAX system today.")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.net_price = ProtoField.new("Net Price", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.netprice", ftypes.DOUBLE, nil, nil, nil, "The net transaction price of the complex package. (Leg component prices times base sizes +/- other leg component prices times their base sizes, split pricing accounted for)")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.number_of_legs = ProtoField.new("Number Of Legs", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.numberoflegs", ftypes.UINT8, nil, nil, nil, "Number of Legs. Variable from 2 to 8")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.offer_condition = ProtoField.new("Offer Condition", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.offercondition", ftypes.STRING, nil, nil, nil, "Top of Strategy Market Quote Conditions")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.offer_price_2 = ProtoField.new("Offer Price 2", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.offerprice2", ftypes.DOUBLE, nil, nil, nil, "MIAX Best Offer net price")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.offer_price_8 = ProtoField.new("Offer Price 8", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.offerprice8", ftypes.DOUBLE, nil, nil, nil, "MIAX Best Offer net price")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.offer_priority_customer_size_2 = ProtoField.new("Offer Priority Customer Size 2", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.offerprioritycustomersize2", ftypes.UINT16, nil, nil, nil, "Aggregate size of Priority Customer contracts at MIAX Best Offer Price for the Complex Strategy")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.offer_priority_customer_size_4 = ProtoField.new("Offer Priority Customer Size 4", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.offerprioritycustomersize4", ftypes.UINT32, nil, nil, nil, "Aggregate size of Priority Customer contracts at MIAX Best Offer Price for the Complex Strategy")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.offer_size_2 = ProtoField.new("Offer Size 2", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.offersize2", ftypes.UINT16, nil, nil, nil, "Aggregate size at MIAX Best Bid Net Price")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.offer_size_4 = ProtoField.new("Offer Size 4", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.offersize4", ftypes.UINT32, nil, nil, nil, "Aggregate size at MIAX Best Bid Net Price")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.opening_time = ProtoField.new("Opening Time", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.openingtime", ftypes.STRING, nil, nil, nil, "Expressed in HH:MM:SS format. Eg: 09:30:00")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.opening_underlying_market_code = ProtoField.new("Opening Underlying Market Code", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.openingunderlyingmarketcode", ftypes.STRING, nil, nil, nil, "Options opening will be triggered on receipt of Opening quote/trade from this Underlying market:")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.packet_length = ProtoField.new("Packet Length", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.packetlength", ftypes.UINT16, nil, nil, nil, "Length of the packet, including the header and application data")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.packet_type = ProtoField.new("Packet Type", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.packettype", ftypes.UINT8, nil, nil, nil, "Mach protocol packet type")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.price_2 = ProtoField.new("Price 2", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.price2", ftypes.DOUBLE, nil, nil, nil, "MIAX Best price at the time stated in Timestamp and side specified in Message Type.")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.price_8 = ProtoField.new("Price 8", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.price8", ftypes.DOUBLE, nil, nil, nil, "MIAX Best price at the time stated in Timestamp and side specified in Message Type.")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.priority_customer_size_2 = ProtoField.new("Priority Customer Size 2", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.prioritycustomersize2", ftypes.UINT16, nil, nil, nil, "Aggregate size of Priority Customer contracts at MIAX Best Price for the Complex Strategy")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.priority_customer_size_4 = ProtoField.new("Priority Customer Size 4", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.prioritycustomersize4", ftypes.UINT32, nil, nil, nil, "Aggregate size of Priority Customer contracts at MIAX Best Price for the Complex Strategy")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.priority_quote_width = ProtoField.new("Priority Quote Width", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.priorityquotewidth", ftypes.DOUBLE, nil, nil, nil, "Maximum allowable width for a quote for this Option during regular trading in order to be considered as Priority Quote. 0 when Priority Quote Width is not applicable.")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.product_id = ProtoField.new("Product Id", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.productid", ftypes.UINT32, nil, nil, nil, "MIAX Product ID mapped to a given option. It is assigned per trading session and is valid for that session.")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.reserved_1 = ProtoField.new("Reserved 1", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.reserved1", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.reserved_10 = ProtoField.new("Reserved 10", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.reserved10", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.reserved_16 = ProtoField.new("Reserved 16", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.reserved16", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.reserved_8 = ProtoField.new("Reserved 8", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.reserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.restricted_option = ProtoField.new("Restricted Option", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.restrictedoption", ftypes.STRING, nil, nil, nil, "Restricted Option value")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.seconds_utc = ProtoField.new("Seconds", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.seconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Seconds part of the time that applies to all messages that gets disseminated until this message gets sent again.")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.seconds = ProtoField.new("Seconds", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.seconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Seconds part of the time that applies to all messages that gets disseminated until this message gets sent again.")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.security_symbol = ProtoField.new("Security Symbol", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.securitysymbol", ftypes.STRING, nil, nil, nil, "Option Security Symbol")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.sequence_number = ProtoField.new("Sequence Number", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.sequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of this data packet")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.session_id = ProtoField.new("Session Id", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.sessionid", ftypes.UINT32, nil, nil, nil, "MIAX assigned ID for the current trading session")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.session_number = ProtoField.new("Session Number", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.sessionnumber", ftypes.UINT8, nil, nil, nil, "The Session this packet was generated from")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.size_2 = ProtoField.new("Size 2", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.size2", ftypes.UINT16, nil, nil, nil, "Aggregate size at MIAX Best Price at the time stated in Timestamp and side specified in Message Type")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.size_4 = ProtoField.new("Size 4", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.size4", ftypes.UINT32, nil, nil, nil, "Aggregate size at MIAX Best Price at the time stated in Timestamp and side specified in Message Type")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.strategy_id = ProtoField.new("Strategy Id", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.strategyid", ftypes.UINT32, nil, nil, nil, "MIAX Strategy ID is assigned per trading day and is valid only for that day.")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.strike_price = ProtoField.new("Strike Price", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.strikeprice", ftypes.DOUBLE, nil, nil, nil, "Explicit strike price of the option. Refer to data types for field processing notes")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.system_status = ProtoField.new("System Status", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.systemstatus", ftypes.STRING, nil, nil, nil, "Current system status")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.top_of_market_quote_condition = ProtoField.new("Top Of Market Quote Condition", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.topofmarketquotecondition", ftypes.STRING, nil, nil, nil, "Top of Strategy Market Quote Conditions")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.trade_condition = ProtoField.new("Trade Condition", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.tradecondition", ftypes.STRING, nil, nil, nil, "Trade Condition Type")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.trade_id = ProtoField.new("Trade Id", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.tradeid", ftypes.UINT32, nil, nil, nil, "Unique Complex Trade ID assigned to every trade.")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.trade_size = ProtoField.new("Trade Size", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.tradesize", ftypes.UINT32, nil, nil, nil, "Number of strategies executed in this trade")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.trading_status = ProtoField.new("Trading Status", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.tradingstatus", ftypes.STRING, nil, nil, nil, "Trading Status value")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.underlying_symbol = ProtoField.new("Underlying Symbol", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.underlyingsymbol", ftypes.STRING, nil, nil, nil, "Stock Symbol for the option.")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.update_reason = ProtoField.new("Update Reason", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.updatereason", ftypes.STRING, nil, nil, nil, "Update Reason value")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.version = ProtoField.new("Version", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.version", ftypes.STRING, nil, nil, nil, "Eg: CTOM01.01")

-- Miax MiaxOptions ComplexTopOfMarket Mach 1.2.b Framing
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.mach_message = ProtoField.new("Mach Message", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.machmessage", ftypes.STRING)
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.mach_packet_header = ProtoField.new("Mach Packet Header", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.machpacketheader", ftypes.STRING, nil, nil, nil, "Mach packet header (12 bytes)")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.packet = ProtoField.new("Packet", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.packet", ftypes.STRING)

-- Miax MiaxOptions ComplexTopOfMarket 1.2.b Application Messages
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.complex_double_sided_top_of_market_compact_message = ProtoField.new("Complex Double Sided Top Of Market Compact Message", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.complexdoublesidedtopofmarketcompactmessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate both sides of the MIAX top of market for strategies (cMBBO) with low net price and small aggregate size.")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.complex_double_sided_top_of_market_wide_message = ProtoField.new("Complex Double Sided Top Of Market Wide Message", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.complexdoublesidedtopofmarketwidemessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate both sides of the MIAX top of market for strategies (cMBBO) with net prices or aggregate sizes which cannot be specified in the compact format.")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.complex_strategy_definition_message = ProtoField.new("Complex Strategy Definition Message", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.complexstrategydefinitionmessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate stock option strategies traded on MIAX for the current session.")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.complex_top_of_market_bid_compact_message = ProtoField.new("Complex Top Of Market Bid Compact Message", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.complextopofmarketbidcompactmessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate each side of the MIAX Complex Top of Market for options with low Net Price and small aggregate MIAX Best Bid or Offer (MBBO) size")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.complex_top_of_market_bid_wide_message = ProtoField.new("Complex Top Of Market Bid Wide Message", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.complextopofmarketbidwidemessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate MIAX Complex Top of Market for strategies with high net price or large aggregate MIAX Best Bid or Offer (MBBO) size.")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.complex_top_of_market_offer_compact_message = ProtoField.new("Complex Top Of Market Offer Compact Message", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.complextopofmarketoffercompactmessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate each side of the MIAX Complex Top of Market for options with low Net Price and small aggregate MIAX Best Bid or Offer (MBBO) size")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.complex_top_of_market_offer_wide_message = ProtoField.new("Complex Top Of Market Offer Wide Message", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.complextopofmarketofferwidemessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate MIAX Complex Top of Market for strategies with high net price or large aggregate MIAX Best Bid or Offer (MBBO) size.")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.simple_series_update_message = ProtoField.new("Simple Series Update Message", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.simpleseriesupdatemessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate all Option series traded on MIAX for the current session. The product ID sent in this message is what will be disseminated in Top of Market BBO and Last Sale messages.")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.strategy_last_sale_message = ProtoField.new("Strategy Last Sale Message", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.strategylastsalemessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate Trades that are resulting from executions on MIAX during the current trading session")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.system_state_message = ProtoField.new("System State Message", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.systemstatemessage", ftypes.STRING, nil, nil, nil, "This message format is used to notify the firms of the state changes of the system. This is a notification that applies to each Underlying group. Firms can use notifications as triggers in their system to ensure electronic synchronization of systems.")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.system_time_message = ProtoField.new("System Time Message", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.systemtimemessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate the “seconds” part of the timestamp that is applicable to all messages that are sent in the current second.")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.underlying_trading_status_notification_message = ProtoField.new("Underlying Trading Status Notification Message", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.underlyingtradingstatusnotificationmessage", ftypes.STRING, nil, nil, nil, "This message format will be used to notify firms of changes to the trading status of all the options of an underlying")

-- Miax MiaxOptions ComplexTopOfMarket 1.2.b Session Messages
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.end_of_session = ProtoField.new("End Of Session", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.endofsession", ftypes.BYTES, nil, nil, nil, "Mach end of session")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.heartbeat = ProtoField.new("Heartbeat", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.heartbeat", ftypes.BYTES, nil, nil, nil, "Mach heartbeat packet")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.start_of_session = ProtoField.new("Start Of Session", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.startofsession", ftypes.BYTES, nil, nil, nil, "Mach Start of session")

-- Miax MiaxOptions ComplexTopOfMarket Mach 1.2.b Generated Fields
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.leg_definition_index = ProtoField.new("Leg Definition Index", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.legdefinitionindex", ftypes.UINT16)
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.timestamp = ProtoField.new("Timestamp", "miax.miaxoptions.complextopofmarket.mach.v1.2.b.timestamp", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.experts.undecoded = ProtoExpert.new("miax.miaxoptions.complextopofmarket.mach.v1.2.b.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.experts.trailing_bytes = ProtoExpert.new("miax.miaxoptions.complextopofmarket.mach.v1.2.b.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.experts.packet_length_too_small = ProtoExpert.new("miax.miaxoptions.complextopofmarket.mach.v1.2.b.packetlengthtoosmall", "Packet Length too small to reach the end of its Mach Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Miax MiaxOptions ComplexTopOfMarket Mach 1.2.b Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "DateTime Local", 2 },
  { 3, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
miax_miaxoptions_complextopofmarket_mach_v1_2_b.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Miax MiaxOptions ComplexTopOfMarket Mach 1.2.b Element Dissection Options
show.structs = true
show.application_messages = true
show.repeating_groups = true
show.headers = true
show.padding = false
show.indexes = true

-- Register Miax MiaxOptions ComplexTopOfMarket Mach 1.2.b Show Options
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.prefs.show_application_messages then
    show.application_messages = omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.prefs.show_application_messages
  end
  if show.headers ~= omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.prefs.show_headers then
    show.headers = omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.prefs.show_headers
  end
  if show.padding ~= omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.prefs.show_padding then
    show.padding = omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.prefs.show_padding
  end
  if show.repeating_groups ~= omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.prefs.show_repeating_groups then
    show.repeating_groups = omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.prefs.show_repeating_groups
  end
  if show.structs ~= omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.prefs.show_structs then
    show.structs = omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.prefs.show_structs
  end
  if show.indexes ~= omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.prefs.show_indexes then
    show.indexes = omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.prefs.show_indexes
  end
  if miax_miaxoptions_complextopofmarket_mach_v1_2_b.timestamp_format ~= omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.prefs.timestamp_format then
    miax_miaxoptions_complextopofmarket_mach_v1_2_b.timestamp_format = omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.prefs.timestamp_format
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
miax_miaxoptions_complextopofmarket_mach_v1_2_b.conversation = {}
miax_miaxoptions_complextopofmarket_mach_v1_2_b.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
miax_miaxoptions_complextopofmarket_mach_v1_2_b.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
miax_miaxoptions_complextopofmarket_mach_v1_2_b.conversation.data = function(packet)
  local key = miax_miaxoptions_complextopofmarket_mach_v1_2_b.conversation.key(packet)
  local data = miax_miaxoptions_complextopofmarket_mach_v1_2_b.conversation.flows[key]
  if data == nil then
    data = { seconds = { last = nil, frames = {} } }
    miax_miaxoptions_complextopofmarket_mach_v1_2_b.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
miax_miaxoptions_complextopofmarket_mach_v1_2_b.conversation.current = nil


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
-- Miax MiaxOptions ComplexTopOfMarket Mach 1.2.b Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Active On Miax: Indicates if this symbol is tradable on MIAX in the current session

miax_miaxoptions_complextopofmarket_mach_v1_2_b.active_on_miax = {}

-- Size: Active On Miax
miax_miaxoptions_complextopofmarket_mach_v1_2_b.active_on_miax.size = 1

-- Parse: Active On Miax
miax_miaxoptions_complextopofmarket_mach_v1_2_b.active_on_miax.parse = TvbRange.string

-- Display: Active On Miax
miax_miaxoptions_complextopofmarket_mach_v1_2_b.active_on_miax.labels = {
  ["A"] = "Active On Miax: Active (A)",
  ["I"] = "Active On Miax: Inactive (I)",
}

miax_miaxoptions_complextopofmarket_mach_v1_2_b.active_on_miax.display = function(value)
  return miax_miaxoptions_complextopofmarket_mach_v1_2_b.active_on_miax.labels[value] or "Active On Miax: Unknown("..value..")"
end

-- Dissect: Active On Miax
miax_miaxoptions_complextopofmarket_mach_v1_2_b.active_on_miax.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.active_on_miax.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.active_on_miax.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.active_on_miax.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.active_on_miax, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Condition: Top of Strategy Market Quote Conditions

miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_condition = {}

-- Size: Bid Condition
miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_condition.size = 1

-- Parse: Bid Condition
miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_condition.parse = TvbRange.string

-- Display: Bid Condition
miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_condition.labels = {
  ["A"] = "Bid Condition: Regular (A)",
  ["T"] = "Bid Condition: Trading Halt (T)",
  ["W"] = "Bid Condition: Wide (W)",
  ["S"] = "Bid Condition: Simple Auction (S)",
  ["C"] = "Bid Condition: Complex Auction (C)",
  ["M"] = "Bid Condition: Simple Market Protection (M)",
  ["L"] = "Bid Condition: Leg Market Protection (L)",
}

miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_condition.display = function(value)
  return miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_condition.labels[value] or "Bid Condition: Unknown("..value..")"
end

-- Dissect: Bid Condition
miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_condition.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_condition.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_condition.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.bid_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price 2: MIAX Best Bid net price.

miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_price_2 = {}

-- Size: Bid Price 2
miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_price_2.size = 2

-- Parse: Bid Price 2
miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_price_2.parse = TvbRange.le_int

-- Display: Bid Price 2
miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_price_2.display = function(value)
  return "Bid Price 2: "..value
end

-- Translate: Bid Price 2
miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_price_2.translate = function(raw)
  return raw/100
end

-- Dissect: Bid Price 2
miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_price_2.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_price_2.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_price_2.parse(range)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_price_2.translate(raw)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_price_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.bid_price_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price 8: MIAX Best Bid net price.

miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_price_8 = {}

-- Size: Bid Price 8
miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_price_8.size = 8

-- Parse: Bid Price 8
miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_price_8.parse = TvbRange.le_int64

-- Display: Bid Price 8
miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_price_8.display = function(value)
  return "Bid Price 8: "..value
end

-- Translate: Bid Price 8
miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_price_8.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Bid Price 8
miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_price_8.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_price_8.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_price_8.parse(range)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_price_8.translate(raw)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_price_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.bid_price_8, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Priority Customer Size 2: Aggregate size of Priority Customer contracts at MIAX Best Bid
-- Price for the Complex Strategy

miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_priority_customer_size_2 = {}

-- Size: Bid Priority Customer Size 2
miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_priority_customer_size_2.size = 2

-- Parse: Bid Priority Customer Size 2
miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_priority_customer_size_2.parse = TvbRange.le_uint

-- Display: Bid Priority Customer Size 2
miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_priority_customer_size_2.display = function(value)
  return "Bid Priority Customer Size 2: "..value
end

-- Dissect: Bid Priority Customer Size 2
miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_priority_customer_size_2.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_priority_customer_size_2.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_priority_customer_size_2.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_priority_customer_size_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.bid_priority_customer_size_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Priority Customer Size 4: Aggregate size of Priority Customer contracts at MIAX Best Bid
-- Price for the Complex Strategy

miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_priority_customer_size_4 = {}

-- Size: Bid Priority Customer Size 4
miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_priority_customer_size_4.size = 4

-- Parse: Bid Priority Customer Size 4
miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_priority_customer_size_4.parse = TvbRange.le_uint

-- Display: Bid Priority Customer Size 4
miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_priority_customer_size_4.display = function(value)
  return "Bid Priority Customer Size 4: "..value
end

-- Dissect: Bid Priority Customer Size 4
miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_priority_customer_size_4.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_priority_customer_size_4.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_priority_customer_size_4.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_priority_customer_size_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.bid_priority_customer_size_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size 2: Aggregate size at MIAX Best Bid Net Price

miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_size_2 = {}

-- Size: Bid Size 2
miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_size_2.size = 2

-- Parse: Bid Size 2
miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_size_2.parse = TvbRange.le_uint

-- Display: Bid Size 2
miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_size_2.display = function(value)
  return "Bid Size 2: "..value
end

-- Dissect: Bid Size 2
miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_size_2.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_size_2.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_size_2.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_size_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.bid_size_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size 4: Aggregate size at MIAX Best Bid Net Price

miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_size_4 = {}

-- Size: Bid Size 4
miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_size_4.size = 4

-- Parse: Bid Size 4
miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_size_4.parse = TvbRange.le_uint

-- Display: Bid Size 4
miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_size_4.display = function(value)
  return "Bid Size 4: "..value
end

-- Dissect: Bid Size 4
miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_size_4.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_size_4.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_size_4.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_size_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.bid_size_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Call Or Put: Option Type

miax_miaxoptions_complextopofmarket_mach_v1_2_b.call_or_put = {}

-- Size: Call Or Put
miax_miaxoptions_complextopofmarket_mach_v1_2_b.call_or_put.size = 1

-- Parse: Call Or Put
miax_miaxoptions_complextopofmarket_mach_v1_2_b.call_or_put.parse = TvbRange.string

-- Display: Call Or Put
miax_miaxoptions_complextopofmarket_mach_v1_2_b.call_or_put.labels = {
  ["C"] = "Call Or Put: Call (C)",
  ["P"] = "Call Or Put: Put (P)",
}

miax_miaxoptions_complextopofmarket_mach_v1_2_b.call_or_put.display = function(value)
  return miax_miaxoptions_complextopofmarket_mach_v1_2_b.call_or_put.labels[value] or "Call Or Put: Unknown("..value..")"
end

-- Dissect: Call Or Put
miax_miaxoptions_complextopofmarket_mach_v1_2_b.call_or_put.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.call_or_put.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.call_or_put.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.call_or_put.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.call_or_put, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Closing Time: Expressed in HH:MM:SS format. Eg: 16:15:00

miax_miaxoptions_complextopofmarket_mach_v1_2_b.closing_time = {}

-- Size: Closing Time
miax_miaxoptions_complextopofmarket_mach_v1_2_b.closing_time.size = 8

-- Display: Closing Time
miax_miaxoptions_complextopofmarket_mach_v1_2_b.closing_time.display = function(value)
  return "Closing Time: "..value
end

-- Dissect: Closing Time
miax_miaxoptions_complextopofmarket_mach_v1_2_b.closing_time.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.closing_time.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.closing_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.closing_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Reason: Event Reason value

miax_miaxoptions_complextopofmarket_mach_v1_2_b.event_reason = {}

-- Size: Event Reason
miax_miaxoptions_complextopofmarket_mach_v1_2_b.event_reason.size = 1

-- Parse: Event Reason
miax_miaxoptions_complextopofmarket_mach_v1_2_b.event_reason.parse = TvbRange.string

-- Display: Event Reason
miax_miaxoptions_complextopofmarket_mach_v1_2_b.event_reason.labels = {
  ["A"] = "Event Reason: Automatic (A)",
  ["M"] = "Event Reason: Manual (M)",
}

miax_miaxoptions_complextopofmarket_mach_v1_2_b.event_reason.display = function(value)
  return miax_miaxoptions_complextopofmarket_mach_v1_2_b.event_reason.labels[value] or "Event Reason: Unknown("..value..")"
end

-- Dissect: Event Reason
miax_miaxoptions_complextopofmarket_mach_v1_2_b.event_reason.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.event_reason.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.event_reason.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.event_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.event_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expected Event Time Nano Seconds: Nano-seconds portion of the expected time of the event.
-- Specifies number of nano-seconds since the seconds specified in “Expected Event Time Seconds”
-- field.

miax_miaxoptions_complextopofmarket_mach_v1_2_b.expected_event_time_nano_seconds = {}

-- Size: Expected Event Time Nano Seconds
miax_miaxoptions_complextopofmarket_mach_v1_2_b.expected_event_time_nano_seconds.size = 4

-- Parse: Expected Event Time Nano Seconds
miax_miaxoptions_complextopofmarket_mach_v1_2_b.expected_event_time_nano_seconds.parse = TvbRange.le_uint

-- Display: Expected Event Time Nano Seconds
miax_miaxoptions_complextopofmarket_mach_v1_2_b.expected_event_time_nano_seconds.display = function(value)
  return "Expected Event Time Nano Seconds: "..value
end

-- Dissect: Expected Event Time Nano Seconds
miax_miaxoptions_complextopofmarket_mach_v1_2_b.expected_event_time_nano_seconds.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.expected_event_time_nano_seconds.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.expected_event_time_nano_seconds.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.expected_event_time_nano_seconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.expected_event_time_nano_seconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expected Event Time Seconds: Seconds portion of the expected time of the event. Always use in
-- conjunction with the Nano-seconds part field.

miax_miaxoptions_complextopofmarket_mach_v1_2_b.expected_event_time_seconds = {}

-- Size: Expected Event Time Seconds
miax_miaxoptions_complextopofmarket_mach_v1_2_b.expected_event_time_seconds.size = 4

-- Parse: Expected Event Time Seconds
miax_miaxoptions_complextopofmarket_mach_v1_2_b.expected_event_time_seconds.parse = TvbRange.le_uint

-- Dissect: Expected Event Time Seconds
miax_miaxoptions_complextopofmarket_mach_v1_2_b.expected_event_time_seconds.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.expected_event_time_seconds.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.expected_event_time_seconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.expected_event_time_seconds
  if miax_miaxoptions_complextopofmarket_mach_v1_2_b.timestamp_format == 3 then field = omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.expected_event_time_seconds_utc end

  if value == 0 then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Expected Event Time Seconds: Not Applicable")
    return offset + length, value
  end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Date: Expiration date of the option in YYYYMMDD format

miax_miaxoptions_complextopofmarket_mach_v1_2_b.expiration_date = {}

-- Size: Expiration Date
miax_miaxoptions_complextopofmarket_mach_v1_2_b.expiration_date.size = 8

-- Display: Expiration Date
miax_miaxoptions_complextopofmarket_mach_v1_2_b.expiration_date.display = function(value)
  if #value < 8 then
    return "Expiration Date: "..value
  end

  return "Expiration Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Expiration Date
miax_miaxoptions_complextopofmarket_mach_v1_2_b.expiration_date.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.expiration_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.expiration_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.expiration_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Ratio Qty: The ratio of this individual leg. Number of contracts for this leg is: LegRatioQty
-- * OrderQty

miax_miaxoptions_complextopofmarket_mach_v1_2_b.leg_ratio_qty = {}

-- Size: Leg Ratio Qty
miax_miaxoptions_complextopofmarket_mach_v1_2_b.leg_ratio_qty.size = 2

-- Parse: Leg Ratio Qty
miax_miaxoptions_complextopofmarket_mach_v1_2_b.leg_ratio_qty.parse = TvbRange.le_uint

-- Display: Leg Ratio Qty
miax_miaxoptions_complextopofmarket_mach_v1_2_b.leg_ratio_qty.display = function(value)
  return "Leg Ratio Qty: "..value
end

-- Dissect: Leg Ratio Qty
miax_miaxoptions_complextopofmarket_mach_v1_2_b.leg_ratio_qty.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.leg_ratio_qty.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.leg_ratio_qty.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.leg_ratio_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.leg_ratio_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Side: The side of this individual leg

miax_miaxoptions_complextopofmarket_mach_v1_2_b.leg_side = {}

-- Size: Leg Side
miax_miaxoptions_complextopofmarket_mach_v1_2_b.leg_side.size = 1

-- Parse: Leg Side
miax_miaxoptions_complextopofmarket_mach_v1_2_b.leg_side.parse = TvbRange.string

-- Display: Leg Side
miax_miaxoptions_complextopofmarket_mach_v1_2_b.leg_side.labels = {
  ["B"] = "Leg Side: Bid (B)",
  ["A"] = "Leg Side: Ask (A)",
}

miax_miaxoptions_complextopofmarket_mach_v1_2_b.leg_side.display = function(value)
  return miax_miaxoptions_complextopofmarket_mach_v1_2_b.leg_side.labels[value] or "Leg Side: Unknown("..value..")"
end

-- Dissect: Leg Side
miax_miaxoptions_complextopofmarket_mach_v1_2_b.leg_side.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.leg_side.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.leg_side.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.leg_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.leg_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Liquidity Acceptance Increment Indicator: This is the Minimum Price Variation for Quote/Order
-- acceptance as per MIAX rules

miax_miaxoptions_complextopofmarket_mach_v1_2_b.liquidity_acceptance_increment_indicator = {}

-- Size: Liquidity Acceptance Increment Indicator
miax_miaxoptions_complextopofmarket_mach_v1_2_b.liquidity_acceptance_increment_indicator.size = 1

-- Parse: Liquidity Acceptance Increment Indicator
miax_miaxoptions_complextopofmarket_mach_v1_2_b.liquidity_acceptance_increment_indicator.parse = TvbRange.string

-- Display: Liquidity Acceptance Increment Indicator
miax_miaxoptions_complextopofmarket_mach_v1_2_b.liquidity_acceptance_increment_indicator.labels = {
  ["P"] = "Liquidity Acceptance Increment Indicator: Penny (P)",
  ["N"] = "Liquidity Acceptance Increment Indicator: Penny Or Nickel (N)",
  ["D"] = "Liquidity Acceptance Increment Indicator: Nickel Or Dime (D)",
}

miax_miaxoptions_complextopofmarket_mach_v1_2_b.liquidity_acceptance_increment_indicator.display = function(value)
  return miax_miaxoptions_complextopofmarket_mach_v1_2_b.liquidity_acceptance_increment_indicator.labels[value] or "Liquidity Acceptance Increment Indicator: Unknown("..value..")"
end

-- Dissect: Liquidity Acceptance Increment Indicator
miax_miaxoptions_complextopofmarket_mach_v1_2_b.liquidity_acceptance_increment_indicator.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.liquidity_acceptance_increment_indicator.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.liquidity_acceptance_increment_indicator.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.liquidity_acceptance_increment_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.liquidity_acceptance_increment_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Long Term Option: Long Term Option value

miax_miaxoptions_complextopofmarket_mach_v1_2_b.long_term_option = {}

-- Size: Long Term Option
miax_miaxoptions_complextopofmarket_mach_v1_2_b.long_term_option.size = 1

-- Parse: Long Term Option
miax_miaxoptions_complextopofmarket_mach_v1_2_b.long_term_option.parse = TvbRange.string

-- Display: Long Term Option
miax_miaxoptions_complextopofmarket_mach_v1_2_b.long_term_option.labels = {
  ["Y"] = "Long Term Option: Yes (Y)",
  ["N"] = "Long Term Option: No (N)",
}

miax_miaxoptions_complextopofmarket_mach_v1_2_b.long_term_option.display = function(value)
  return miax_miaxoptions_complextopofmarket_mach_v1_2_b.long_term_option.labels[value] or "Long Term Option: Unknown("..value..")"
end

-- Dissect: Long Term Option
miax_miaxoptions_complextopofmarket_mach_v1_2_b.long_term_option.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.long_term_option.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.long_term_option.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.long_term_option.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.long_term_option, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

miax_miaxoptions_complextopofmarket_mach_v1_2_b.message_type = {}

-- Size: Message Type
miax_miaxoptions_complextopofmarket_mach_v1_2_b.message_type.size = 1

-- Parse: Message Type
miax_miaxoptions_complextopofmarket_mach_v1_2_b.message_type.parse = TvbRange.string

-- Display: Message Type
miax_miaxoptions_complextopofmarket_mach_v1_2_b.message_type.labels = {
  ["1"] = "Message Type: System Time Message (1)",
  ["P"] = "Message Type: Simple Series Update Message (P)",
  ["C"] = "Message Type: Complex Strategy Definition Message (C)",
  ["S"] = "Message Type: System State Message (S)",
  ["b"] = "Message Type: Complex Top Of Market Bid Compact Message (b)",
  ["o"] = "Message Type: Complex Top Of Market Offer Compact Message (o)",
  ["e"] = "Message Type: Complex Top Of Market Bid Wide Message (e)",
  ["f"] = "Message Type: Complex Top Of Market Offer Wide Message (f)",
  ["m"] = "Message Type: Complex Double Sided Top Of Market Compact Message (m)",
  ["w"] = "Message Type: Complex Double Sided Top Of Market Wide Message (w)",
  ["t"] = "Message Type: Strategy Last Sale Message (t)",
  ["H"] = "Message Type: Underlying Trading Status Notification Message (H)",
}

miax_miaxoptions_complextopofmarket_mach_v1_2_b.message_type.display = function(value)
  return miax_miaxoptions_complextopofmarket_mach_v1_2_b.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
miax_miaxoptions_complextopofmarket_mach_v1_2_b.message_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.message_type.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.message_type.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Miax Bbo Posting Increment Indicator: This is the Minimum Price Variation as agreed to by the
-- Options industry (penny pilot program) and as published by MIAX

miax_miaxoptions_complextopofmarket_mach_v1_2_b.miax_bbo_posting_increment_indicator = {}

-- Size: Miax Bbo Posting Increment Indicator
miax_miaxoptions_complextopofmarket_mach_v1_2_b.miax_bbo_posting_increment_indicator.size = 1

-- Parse: Miax Bbo Posting Increment Indicator
miax_miaxoptions_complextopofmarket_mach_v1_2_b.miax_bbo_posting_increment_indicator.parse = TvbRange.string

-- Display: Miax Bbo Posting Increment Indicator
miax_miaxoptions_complextopofmarket_mach_v1_2_b.miax_bbo_posting_increment_indicator.labels = {
  ["P"] = "Miax Bbo Posting Increment Indicator: Penny (P)",
  ["N"] = "Miax Bbo Posting Increment Indicator: Penny Or Nickel (N)",
  ["D"] = "Miax Bbo Posting Increment Indicator: Nickel Or Dime (D)",
}

miax_miaxoptions_complextopofmarket_mach_v1_2_b.miax_bbo_posting_increment_indicator.display = function(value)
  return miax_miaxoptions_complextopofmarket_mach_v1_2_b.miax_bbo_posting_increment_indicator.labels[value] or "Miax Bbo Posting Increment Indicator: Unknown("..value..")"
end

-- Dissect: Miax Bbo Posting Increment Indicator
miax_miaxoptions_complextopofmarket_mach_v1_2_b.miax_bbo_posting_increment_indicator.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.miax_bbo_posting_increment_indicator.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.miax_bbo_posting_increment_indicator.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.miax_bbo_posting_increment_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.miax_bbo_posting_increment_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nanoseconds: Time at which this product is added/updated on MIAX system today.

miax_miaxoptions_complextopofmarket_mach_v1_2_b.nanoseconds = {}

-- Size: Nanoseconds
miax_miaxoptions_complextopofmarket_mach_v1_2_b.nanoseconds.size = 4

-- Parse: Nanoseconds
miax_miaxoptions_complextopofmarket_mach_v1_2_b.nanoseconds.parse = TvbRange.le_uint

-- Display: Nanoseconds
miax_miaxoptions_complextopofmarket_mach_v1_2_b.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
miax_miaxoptions_complextopofmarket_mach_v1_2_b.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.nanoseconds.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.nanoseconds.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Net Price: The net transaction price of the complex package. (Leg component prices times base
-- sizes +/- other leg component prices times their base sizes, split pricing accounted for)

miax_miaxoptions_complextopofmarket_mach_v1_2_b.net_price = {}

-- Size: Net Price
miax_miaxoptions_complextopofmarket_mach_v1_2_b.net_price.size = 8

-- Parse: Net Price
miax_miaxoptions_complextopofmarket_mach_v1_2_b.net_price.parse = TvbRange.le_int64

-- Display: Net Price
miax_miaxoptions_complextopofmarket_mach_v1_2_b.net_price.display = function(value)
  return "Net Price: "..value
end

-- Translate: Net Price
miax_miaxoptions_complextopofmarket_mach_v1_2_b.net_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Net Price
miax_miaxoptions_complextopofmarket_mach_v1_2_b.net_price.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.net_price.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_complextopofmarket_mach_v1_2_b.net_price.parse(range)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.net_price.translate(raw)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.net_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.net_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Legs: Number of Legs. Variable from 2 to 8

miax_miaxoptions_complextopofmarket_mach_v1_2_b.number_of_legs = {}

-- Size: Number Of Legs
miax_miaxoptions_complextopofmarket_mach_v1_2_b.number_of_legs.size = 1

-- Parse: Number Of Legs
miax_miaxoptions_complextopofmarket_mach_v1_2_b.number_of_legs.parse = TvbRange.uint

-- Display: Number Of Legs
miax_miaxoptions_complextopofmarket_mach_v1_2_b.number_of_legs.display = function(value)
  return "Number Of Legs: "..value
end

-- Dissect: Number Of Legs
miax_miaxoptions_complextopofmarket_mach_v1_2_b.number_of_legs.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.number_of_legs.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.number_of_legs.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.number_of_legs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.number_of_legs, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Condition: Top of Strategy Market Quote Conditions

miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_condition = {}

-- Size: Offer Condition
miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_condition.size = 1

-- Parse: Offer Condition
miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_condition.parse = TvbRange.string

-- Display: Offer Condition
miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_condition.labels = {
  ["A"] = "Offer Condition: Regular (A)",
  ["T"] = "Offer Condition: Trading Halt (T)",
  ["W"] = "Offer Condition: Wide (W)",
  ["S"] = "Offer Condition: Simple Auction (S)",
  ["C"] = "Offer Condition: Complex Auction (C)",
  ["M"] = "Offer Condition: Simple Market Protection (M)",
  ["L"] = "Offer Condition: Leg Market Protection (L)",
}

miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_condition.display = function(value)
  return miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_condition.labels[value] or "Offer Condition: Unknown("..value..")"
end

-- Dissect: Offer Condition
miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_condition.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_condition.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_condition.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.offer_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Price 2: MIAX Best Offer net price

miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_price_2 = {}

-- Size: Offer Price 2
miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_price_2.size = 2

-- Parse: Offer Price 2
miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_price_2.parse = TvbRange.le_int

-- Display: Offer Price 2
miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_price_2.display = function(value)
  return "Offer Price 2: "..value
end

-- Translate: Offer Price 2
miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_price_2.translate = function(raw)
  return raw/100
end

-- Dissect: Offer Price 2
miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_price_2.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_price_2.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_price_2.parse(range)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_price_2.translate(raw)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_price_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.offer_price_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Price 8: MIAX Best Offer net price

miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_price_8 = {}

-- Size: Offer Price 8
miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_price_8.size = 8

-- Parse: Offer Price 8
miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_price_8.parse = TvbRange.le_int64

-- Display: Offer Price 8
miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_price_8.display = function(value)
  return "Offer Price 8: "..value
end

-- Translate: Offer Price 8
miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_price_8.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Offer Price 8
miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_price_8.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_price_8.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_price_8.parse(range)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_price_8.translate(raw)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_price_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.offer_price_8, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Priority Customer Size 2: Aggregate size of Priority Customer contracts at MIAX Best Offer
-- Price for the Complex Strategy

miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_priority_customer_size_2 = {}

-- Size: Offer Priority Customer Size 2
miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_priority_customer_size_2.size = 2

-- Parse: Offer Priority Customer Size 2
miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_priority_customer_size_2.parse = TvbRange.le_uint

-- Display: Offer Priority Customer Size 2
miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_priority_customer_size_2.display = function(value)
  return "Offer Priority Customer Size 2: "..value
end

-- Dissect: Offer Priority Customer Size 2
miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_priority_customer_size_2.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_priority_customer_size_2.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_priority_customer_size_2.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_priority_customer_size_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.offer_priority_customer_size_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Priority Customer Size 4: Aggregate size of Priority Customer contracts at MIAX Best Offer
-- Price for the Complex Strategy

miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_priority_customer_size_4 = {}

-- Size: Offer Priority Customer Size 4
miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_priority_customer_size_4.size = 4

-- Parse: Offer Priority Customer Size 4
miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_priority_customer_size_4.parse = TvbRange.le_uint

-- Display: Offer Priority Customer Size 4
miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_priority_customer_size_4.display = function(value)
  return "Offer Priority Customer Size 4: "..value
end

-- Dissect: Offer Priority Customer Size 4
miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_priority_customer_size_4.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_priority_customer_size_4.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_priority_customer_size_4.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_priority_customer_size_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.offer_priority_customer_size_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Size 2: Aggregate size at MIAX Best Bid Net Price

miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_size_2 = {}

-- Size: Offer Size 2
miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_size_2.size = 2

-- Parse: Offer Size 2
miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_size_2.parse = TvbRange.le_uint

-- Display: Offer Size 2
miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_size_2.display = function(value)
  return "Offer Size 2: "..value
end

-- Dissect: Offer Size 2
miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_size_2.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_size_2.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_size_2.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_size_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.offer_size_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Size 4: Aggregate size at MIAX Best Bid Net Price

miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_size_4 = {}

-- Size: Offer Size 4
miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_size_4.size = 4

-- Parse: Offer Size 4
miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_size_4.parse = TvbRange.le_uint

-- Display: Offer Size 4
miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_size_4.display = function(value)
  return "Offer Size 4: "..value
end

-- Dissect: Offer Size 4
miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_size_4.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_size_4.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_size_4.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_size_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.offer_size_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Opening Time: Expressed in HH:MM:SS format. Eg: 09:30:00

miax_miaxoptions_complextopofmarket_mach_v1_2_b.opening_time = {}

-- Size: Opening Time
miax_miaxoptions_complextopofmarket_mach_v1_2_b.opening_time.size = 8

-- Display: Opening Time
miax_miaxoptions_complextopofmarket_mach_v1_2_b.opening_time.display = function(value)
  return "Opening Time: "..value
end

-- Dissect: Opening Time
miax_miaxoptions_complextopofmarket_mach_v1_2_b.opening_time.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.opening_time.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.opening_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.opening_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Opening Underlying Market Code: Options opening will be triggered on receipt of Opening
-- quote/trade from this Underlying market:

miax_miaxoptions_complextopofmarket_mach_v1_2_b.opening_underlying_market_code = {}

-- Size: Opening Underlying Market Code
miax_miaxoptions_complextopofmarket_mach_v1_2_b.opening_underlying_market_code.size = 1

-- Parse: Opening Underlying Market Code
miax_miaxoptions_complextopofmarket_mach_v1_2_b.opening_underlying_market_code.parse = TvbRange.string

-- Display: Opening Underlying Market Code
miax_miaxoptions_complextopofmarket_mach_v1_2_b.opening_underlying_market_code.labels = {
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

miax_miaxoptions_complextopofmarket_mach_v1_2_b.opening_underlying_market_code.display = function(value)
  return miax_miaxoptions_complextopofmarket_mach_v1_2_b.opening_underlying_market_code.labels[value] or "Opening Underlying Market Code: Unknown("..value..")"
end

-- Dissect: Opening Underlying Market Code
miax_miaxoptions_complextopofmarket_mach_v1_2_b.opening_underlying_market_code.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.opening_underlying_market_code.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.opening_underlying_market_code.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.opening_underlying_market_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.opening_underlying_market_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Length: Length of the packet, including the header and application data

miax_miaxoptions_complextopofmarket_mach_v1_2_b.packet_length = {}

-- Size: Packet Length
miax_miaxoptions_complextopofmarket_mach_v1_2_b.packet_length.size = 2

-- Parse: Packet Length
miax_miaxoptions_complextopofmarket_mach_v1_2_b.packet_length.parse = TvbRange.le_uint

-- Display: Packet Length
miax_miaxoptions_complextopofmarket_mach_v1_2_b.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
miax_miaxoptions_complextopofmarket_mach_v1_2_b.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.packet_length.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.packet_length.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.packet_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Type: Mach protocol packet type

miax_miaxoptions_complextopofmarket_mach_v1_2_b.packet_type = {}

-- Size: Packet Type
miax_miaxoptions_complextopofmarket_mach_v1_2_b.packet_type.size = 1

-- Parse: Packet Type
miax_miaxoptions_complextopofmarket_mach_v1_2_b.packet_type.parse = TvbRange.uint

-- Display: Packet Type
miax_miaxoptions_complextopofmarket_mach_v1_2_b.packet_type.labels = {
  [0] = "Packet Type: Heartbeat (0)",
  [1] = "Packet Type: Start Of Session (1)",
  [2] = "Packet Type: End Of Session (2)",
  [3] = "Packet Type: Application Message (3)",
}

miax_miaxoptions_complextopofmarket_mach_v1_2_b.packet_type.display = function(value)
  return miax_miaxoptions_complextopofmarket_mach_v1_2_b.packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Packet Type
miax_miaxoptions_complextopofmarket_mach_v1_2_b.packet_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.packet_type.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.packet_type.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price 2: MIAX Best price at the time stated in Timestamp and side specified in Message Type.

miax_miaxoptions_complextopofmarket_mach_v1_2_b.price_2 = {}

-- Size: Price 2
miax_miaxoptions_complextopofmarket_mach_v1_2_b.price_2.size = 2

-- Parse: Price 2
miax_miaxoptions_complextopofmarket_mach_v1_2_b.price_2.parse = TvbRange.le_int

-- Display: Price 2
miax_miaxoptions_complextopofmarket_mach_v1_2_b.price_2.display = function(value)
  return "Price 2: "..value
end

-- Translate: Price 2
miax_miaxoptions_complextopofmarket_mach_v1_2_b.price_2.translate = function(raw)
  return raw/100
end

-- Dissect: Price 2
miax_miaxoptions_complextopofmarket_mach_v1_2_b.price_2.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.price_2.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_complextopofmarket_mach_v1_2_b.price_2.parse(range)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.price_2.translate(raw)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.price_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.price_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price 8: MIAX Best price at the time stated in Timestamp and side specified in Message Type.

miax_miaxoptions_complextopofmarket_mach_v1_2_b.price_8 = {}

-- Size: Price 8
miax_miaxoptions_complextopofmarket_mach_v1_2_b.price_8.size = 8

-- Parse: Price 8
miax_miaxoptions_complextopofmarket_mach_v1_2_b.price_8.parse = TvbRange.le_int64

-- Display: Price 8
miax_miaxoptions_complextopofmarket_mach_v1_2_b.price_8.display = function(value)
  return "Price 8: "..value
end

-- Translate: Price 8
miax_miaxoptions_complextopofmarket_mach_v1_2_b.price_8.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Price 8
miax_miaxoptions_complextopofmarket_mach_v1_2_b.price_8.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.price_8.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_complextopofmarket_mach_v1_2_b.price_8.parse(range)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.price_8.translate(raw)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.price_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.price_8, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Priority Customer Size 2: Aggregate size of Priority Customer contracts at MIAX Best Price for
-- the Complex Strategy

miax_miaxoptions_complextopofmarket_mach_v1_2_b.priority_customer_size_2 = {}

-- Size: Priority Customer Size 2
miax_miaxoptions_complextopofmarket_mach_v1_2_b.priority_customer_size_2.size = 2

-- Parse: Priority Customer Size 2
miax_miaxoptions_complextopofmarket_mach_v1_2_b.priority_customer_size_2.parse = TvbRange.le_uint

-- Display: Priority Customer Size 2
miax_miaxoptions_complextopofmarket_mach_v1_2_b.priority_customer_size_2.display = function(value)
  return "Priority Customer Size 2: "..value
end

-- Dissect: Priority Customer Size 2
miax_miaxoptions_complextopofmarket_mach_v1_2_b.priority_customer_size_2.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.priority_customer_size_2.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.priority_customer_size_2.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.priority_customer_size_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.priority_customer_size_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Priority Customer Size 4: Aggregate size of Priority Customer contracts at MIAX Best Price for
-- the Complex Strategy

miax_miaxoptions_complextopofmarket_mach_v1_2_b.priority_customer_size_4 = {}

-- Size: Priority Customer Size 4
miax_miaxoptions_complextopofmarket_mach_v1_2_b.priority_customer_size_4.size = 4

-- Parse: Priority Customer Size 4
miax_miaxoptions_complextopofmarket_mach_v1_2_b.priority_customer_size_4.parse = TvbRange.le_uint

-- Display: Priority Customer Size 4
miax_miaxoptions_complextopofmarket_mach_v1_2_b.priority_customer_size_4.display = function(value)
  return "Priority Customer Size 4: "..value
end

-- Dissect: Priority Customer Size 4
miax_miaxoptions_complextopofmarket_mach_v1_2_b.priority_customer_size_4.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.priority_customer_size_4.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.priority_customer_size_4.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.priority_customer_size_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.priority_customer_size_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Priority Quote Width: Maximum allowable width for a quote for this Option during regular trading
-- in order to be considered as Priority Quote. 0 when Priority Quote Width is not applicable.

miax_miaxoptions_complextopofmarket_mach_v1_2_b.priority_quote_width = {}

-- Size: Priority Quote Width
miax_miaxoptions_complextopofmarket_mach_v1_2_b.priority_quote_width.size = 4

-- Parse: Priority Quote Width
miax_miaxoptions_complextopofmarket_mach_v1_2_b.priority_quote_width.parse = TvbRange.le_uint

-- Display: Priority Quote Width
miax_miaxoptions_complextopofmarket_mach_v1_2_b.priority_quote_width.display = function(value)
  return "Priority Quote Width: "..value
end

-- Translate: Priority Quote Width
miax_miaxoptions_complextopofmarket_mach_v1_2_b.priority_quote_width.translate = function(raw)
  return raw/10000
end

-- Dissect: Priority Quote Width
miax_miaxoptions_complextopofmarket_mach_v1_2_b.priority_quote_width.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.priority_quote_width.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_complextopofmarket_mach_v1_2_b.priority_quote_width.parse(range)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.priority_quote_width.translate(raw)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.priority_quote_width.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.priority_quote_width, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Id: MIAX Product ID mapped to a given option. It is assigned per trading session and is
-- valid for that session.

miax_miaxoptions_complextopofmarket_mach_v1_2_b.product_id = {}

-- Size: Product Id
miax_miaxoptions_complextopofmarket_mach_v1_2_b.product_id.size = 4

-- Parse: Product Id
miax_miaxoptions_complextopofmarket_mach_v1_2_b.product_id.parse = TvbRange.le_uint

-- Display: Product Id
miax_miaxoptions_complextopofmarket_mach_v1_2_b.product_id.display = function(value)
  return "Product Id: "..value
end

-- Dissect: Product Id
miax_miaxoptions_complextopofmarket_mach_v1_2_b.product_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.product_id.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.product_id.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.product_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.product_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 1: Reserved for future use

miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_1 = {}

-- Size: Reserved 1
miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_1.size = 1

-- Parse: Reserved 1
miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_1.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_1.parse(range):tohex(false, " ")
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 10: Reserved for future use

miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_10 = {}

-- Size: Reserved 10
miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_10.size = 10

-- Parse: Reserved 10
miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_10.parse = TvbRange.bytes

-- Display: Reserved 10
miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_10.display = function(value)
  return "Reserved 10: "..value
end

-- Dissect: Reserved 10
miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_10.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_10.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_10.parse(range):tohex(false, " ")
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_10.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.reserved_10, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 16: Reserved for future use

miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_16 = {}

-- Size: Reserved 16
miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_16.size = 16

-- Parse: Reserved 16
miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_16.parse = TvbRange.bytes

-- Display: Reserved 16
miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_16.display = function(value)
  return "Reserved 16: "..value
end

-- Dissect: Reserved 16
miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_16.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_16.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_16.parse(range):tohex(false, " ")
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_16.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.reserved_16, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 8: Reserved for future use

miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_8 = {}

-- Size: Reserved 8
miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_8.size = 8

-- Parse: Reserved 8
miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_8.parse = TvbRange.bytes

-- Display: Reserved 8
miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_8.display = function(value)
  return "Reserved 8: "..value
end

-- Dissect: Reserved 8
miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_8.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_8.parse(range):tohex(false, " ")
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.reserved_8, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Restricted Option: Restricted Option value

miax_miaxoptions_complextopofmarket_mach_v1_2_b.restricted_option = {}

-- Size: Restricted Option
miax_miaxoptions_complextopofmarket_mach_v1_2_b.restricted_option.size = 1

-- Parse: Restricted Option
miax_miaxoptions_complextopofmarket_mach_v1_2_b.restricted_option.parse = TvbRange.string

-- Display: Restricted Option
miax_miaxoptions_complextopofmarket_mach_v1_2_b.restricted_option.labels = {
  ["Y"] = "Restricted Option: Yes (Y)",
  ["N"] = "Restricted Option: No (N)",
}

miax_miaxoptions_complextopofmarket_mach_v1_2_b.restricted_option.display = function(value)
  return miax_miaxoptions_complextopofmarket_mach_v1_2_b.restricted_option.labels[value] or "Restricted Option: Unknown("..value..")"
end

-- Dissect: Restricted Option
miax_miaxoptions_complextopofmarket_mach_v1_2_b.restricted_option.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.restricted_option.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.restricted_option.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.restricted_option.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.restricted_option, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Seconds: Seconds part of the time that applies to all messages that gets disseminated until this
-- message gets sent again.

miax_miaxoptions_complextopofmarket_mach_v1_2_b.seconds = {}

-- Size: Seconds
miax_miaxoptions_complextopofmarket_mach_v1_2_b.seconds.size = 4

-- Parse: Seconds
miax_miaxoptions_complextopofmarket_mach_v1_2_b.seconds.parse = TvbRange.le_uint

-- Store: Seconds
miax_miaxoptions_complextopofmarket_mach_v1_2_b.seconds.current = nil

-- Generated: Seconds
miax_miaxoptions_complextopofmarket_mach_v1_2_b.seconds.generated = function(value, range, packet, parent)
  -- The preference picks the field declared in its time base
  local field = omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.seconds
  if miax_miaxoptions_complextopofmarket_mach_v1_2_b.timestamp_format == 3 then field = omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.seconds_utc end
  local seconds = tree.add(parent, field, range, NSTime.new(value, 0))
  tree.set_generated(seconds)
end

-- Dissect: Seconds
miax_miaxoptions_complextopofmarket_mach_v1_2_b.seconds.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.seconds.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.seconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.seconds
  if miax_miaxoptions_complextopofmarket_mach_v1_2_b.timestamp_format == 3 then field = omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.seconds_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol: Option Security Symbol

miax_miaxoptions_complextopofmarket_mach_v1_2_b.security_symbol = {}

-- Size: Security Symbol
miax_miaxoptions_complextopofmarket_mach_v1_2_b.security_symbol.size = 6

-- Display: Security Symbol
miax_miaxoptions_complextopofmarket_mach_v1_2_b.security_symbol.display = function(value)
  return "Security Symbol: "..value
end

-- Dissect: Security Symbol
miax_miaxoptions_complextopofmarket_mach_v1_2_b.security_symbol.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.security_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.security_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.security_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of this data packet

miax_miaxoptions_complextopofmarket_mach_v1_2_b.sequence_number = {}

-- Size: Sequence Number
miax_miaxoptions_complextopofmarket_mach_v1_2_b.sequence_number.size = 8

-- Parse: Sequence Number
miax_miaxoptions_complextopofmarket_mach_v1_2_b.sequence_number.parse = TvbRange.le_uint64

-- Display: Sequence Number
miax_miaxoptions_complextopofmarket_mach_v1_2_b.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
miax_miaxoptions_complextopofmarket_mach_v1_2_b.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.sequence_number.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.sequence_number.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Id: MIAX assigned ID for the current trading session

miax_miaxoptions_complextopofmarket_mach_v1_2_b.session_id = {}

-- Size: Session Id
miax_miaxoptions_complextopofmarket_mach_v1_2_b.session_id.size = 4

-- Parse: Session Id
miax_miaxoptions_complextopofmarket_mach_v1_2_b.session_id.parse = TvbRange.le_uint

-- Display: Session Id
miax_miaxoptions_complextopofmarket_mach_v1_2_b.session_id.display = function(value)
  return "Session Id: "..value
end

-- Dissect: Session Id
miax_miaxoptions_complextopofmarket_mach_v1_2_b.session_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.session_id.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.session_id.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.session_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Number: The Session this packet was generated from

miax_miaxoptions_complextopofmarket_mach_v1_2_b.session_number = {}

-- Size: Session Number
miax_miaxoptions_complextopofmarket_mach_v1_2_b.session_number.size = 1

-- Parse: Session Number
miax_miaxoptions_complextopofmarket_mach_v1_2_b.session_number.parse = TvbRange.uint

-- Display: Session Number
miax_miaxoptions_complextopofmarket_mach_v1_2_b.session_number.display = function(value)
  return "Session Number: "..value
end

-- Dissect: Session Number
miax_miaxoptions_complextopofmarket_mach_v1_2_b.session_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.session_number.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.session_number.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.session_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.session_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Size 2: Aggregate size at MIAX Best Price at the time stated in Timestamp and side specified in
-- Message Type

miax_miaxoptions_complextopofmarket_mach_v1_2_b.size_2 = {}

-- Size: Size 2
miax_miaxoptions_complextopofmarket_mach_v1_2_b.size_2.size = 2

-- Parse: Size 2
miax_miaxoptions_complextopofmarket_mach_v1_2_b.size_2.parse = TvbRange.le_uint

-- Display: Size 2
miax_miaxoptions_complextopofmarket_mach_v1_2_b.size_2.display = function(value)
  return "Size 2: "..value
end

-- Dissect: Size 2
miax_miaxoptions_complextopofmarket_mach_v1_2_b.size_2.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.size_2.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.size_2.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.size_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.size_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Size 4: Aggregate size at MIAX Best Price at the time stated in Timestamp and side specified in
-- Message Type

miax_miaxoptions_complextopofmarket_mach_v1_2_b.size_4 = {}

-- Size: Size 4
miax_miaxoptions_complextopofmarket_mach_v1_2_b.size_4.size = 4

-- Parse: Size 4
miax_miaxoptions_complextopofmarket_mach_v1_2_b.size_4.parse = TvbRange.le_uint

-- Display: Size 4
miax_miaxoptions_complextopofmarket_mach_v1_2_b.size_4.display = function(value)
  return "Size 4: "..value
end

-- Dissect: Size 4
miax_miaxoptions_complextopofmarket_mach_v1_2_b.size_4.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.size_4.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.size_4.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.size_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.size_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strategy Id: MIAX Strategy ID is assigned per trading day and is valid only for that day.

miax_miaxoptions_complextopofmarket_mach_v1_2_b.strategy_id = {}

-- Size: Strategy Id
miax_miaxoptions_complextopofmarket_mach_v1_2_b.strategy_id.size = 4

-- Parse: Strategy Id
miax_miaxoptions_complextopofmarket_mach_v1_2_b.strategy_id.parse = TvbRange.le_uint

-- Display: Strategy Id
miax_miaxoptions_complextopofmarket_mach_v1_2_b.strategy_id.display = function(value)
  return "Strategy Id: "..value
end

-- Dissect: Strategy Id
miax_miaxoptions_complextopofmarket_mach_v1_2_b.strategy_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.strategy_id.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.strategy_id.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.strategy_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.strategy_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price: Explicit strike price of the option. Refer to data types for field processing notes

miax_miaxoptions_complextopofmarket_mach_v1_2_b.strike_price = {}

-- Size: Strike Price
miax_miaxoptions_complextopofmarket_mach_v1_2_b.strike_price.size = 4

-- Parse: Strike Price
miax_miaxoptions_complextopofmarket_mach_v1_2_b.strike_price.parse = TvbRange.le_uint

-- Display: Strike Price
miax_miaxoptions_complextopofmarket_mach_v1_2_b.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Translate: Strike Price
miax_miaxoptions_complextopofmarket_mach_v1_2_b.strike_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Strike Price
miax_miaxoptions_complextopofmarket_mach_v1_2_b.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.strike_price.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_complextopofmarket_mach_v1_2_b.strike_price.parse(range)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.strike_price.translate(raw)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- System Status: Current system status

miax_miaxoptions_complextopofmarket_mach_v1_2_b.system_status = {}

-- Size: System Status
miax_miaxoptions_complextopofmarket_mach_v1_2_b.system_status.size = 1

-- Parse: System Status
miax_miaxoptions_complextopofmarket_mach_v1_2_b.system_status.parse = TvbRange.string

-- Display: System Status
miax_miaxoptions_complextopofmarket_mach_v1_2_b.system_status.labels = {
  ["S"] = "System Status: Start Of System Hours (S)",
  ["C"] = "System Status: End Of System Hours (C)",
  ["1"] = "System Status: Start Test Session (1)",
  ["2"] = "System Status: End Of Test Session (2)",
}

miax_miaxoptions_complextopofmarket_mach_v1_2_b.system_status.display = function(value)
  return miax_miaxoptions_complextopofmarket_mach_v1_2_b.system_status.labels[value] or "System Status: Unknown("..value..")"
end

-- Dissect: System Status
miax_miaxoptions_complextopofmarket_mach_v1_2_b.system_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.system_status.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.system_status.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.system_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.system_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Top Of Market Quote Condition: Top of Strategy Market Quote Conditions

miax_miaxoptions_complextopofmarket_mach_v1_2_b.top_of_market_quote_condition = {}

-- Size: Top Of Market Quote Condition
miax_miaxoptions_complextopofmarket_mach_v1_2_b.top_of_market_quote_condition.size = 1

-- Parse: Top Of Market Quote Condition
miax_miaxoptions_complextopofmarket_mach_v1_2_b.top_of_market_quote_condition.parse = TvbRange.string

-- Display: Top Of Market Quote Condition
miax_miaxoptions_complextopofmarket_mach_v1_2_b.top_of_market_quote_condition.labels = {
  ["A"] = "Top Of Market Quote Condition: Regular (A)",
  ["T"] = "Top Of Market Quote Condition: Trading Halt (T)",
  ["W"] = "Top Of Market Quote Condition: Wide (W)",
  ["S"] = "Top Of Market Quote Condition: Simple Auction (S)",
  ["C"] = "Top Of Market Quote Condition: Complex Auction (C)",
  ["M"] = "Top Of Market Quote Condition: Simple Market Protection (M)",
  ["L"] = "Top Of Market Quote Condition: Leg Market Protection (L)",
}

miax_miaxoptions_complextopofmarket_mach_v1_2_b.top_of_market_quote_condition.display = function(value)
  return miax_miaxoptions_complextopofmarket_mach_v1_2_b.top_of_market_quote_condition.labels[value] or "Top Of Market Quote Condition: Unknown("..value..")"
end

-- Dissect: Top Of Market Quote Condition
miax_miaxoptions_complextopofmarket_mach_v1_2_b.top_of_market_quote_condition.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.top_of_market_quote_condition.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.top_of_market_quote_condition.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.top_of_market_quote_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.top_of_market_quote_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Condition: Trade Condition Type

miax_miaxoptions_complextopofmarket_mach_v1_2_b.trade_condition = {}

-- Size: Trade Condition
miax_miaxoptions_complextopofmarket_mach_v1_2_b.trade_condition.size = 1

-- Parse: Trade Condition
miax_miaxoptions_complextopofmarket_mach_v1_2_b.trade_condition.parse = TvbRange.string

-- Display: Trade Condition
miax_miaxoptions_complextopofmarket_mach_v1_2_b.trade_condition.labels = {
  ["S"] = "Trade Condition: Matched (S)",
  ["L"] = "Trade Condition: Legged (L)",
}

miax_miaxoptions_complextopofmarket_mach_v1_2_b.trade_condition.display = function(value)
  return miax_miaxoptions_complextopofmarket_mach_v1_2_b.trade_condition.labels[value] or "Trade Condition: Unknown("..value..")"
end

-- Dissect: Trade Condition
miax_miaxoptions_complextopofmarket_mach_v1_2_b.trade_condition.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.trade_condition.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.trade_condition.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.trade_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.trade_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Id: Unique Complex Trade ID assigned to every trade.

miax_miaxoptions_complextopofmarket_mach_v1_2_b.trade_id = {}

-- Size: Trade Id
miax_miaxoptions_complextopofmarket_mach_v1_2_b.trade_id.size = 4

-- Parse: Trade Id
miax_miaxoptions_complextopofmarket_mach_v1_2_b.trade_id.parse = TvbRange.le_uint

-- Display: Trade Id
miax_miaxoptions_complextopofmarket_mach_v1_2_b.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
miax_miaxoptions_complextopofmarket_mach_v1_2_b.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.trade_id.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.trade_id.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Size: Number of strategies executed in this trade

miax_miaxoptions_complextopofmarket_mach_v1_2_b.trade_size = {}

-- Size: Trade Size
miax_miaxoptions_complextopofmarket_mach_v1_2_b.trade_size.size = 4

-- Parse: Trade Size
miax_miaxoptions_complextopofmarket_mach_v1_2_b.trade_size.parse = TvbRange.le_uint

-- Display: Trade Size
miax_miaxoptions_complextopofmarket_mach_v1_2_b.trade_size.display = function(value)
  return "Trade Size: "..value
end

-- Dissect: Trade Size
miax_miaxoptions_complextopofmarket_mach_v1_2_b.trade_size.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.trade_size.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.trade_size.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.trade_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.trade_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Status: Trading Status value

miax_miaxoptions_complextopofmarket_mach_v1_2_b.trading_status = {}

-- Size: Trading Status
miax_miaxoptions_complextopofmarket_mach_v1_2_b.trading_status.size = 1

-- Parse: Trading Status
miax_miaxoptions_complextopofmarket_mach_v1_2_b.trading_status.parse = TvbRange.string

-- Display: Trading Status
miax_miaxoptions_complextopofmarket_mach_v1_2_b.trading_status.labels = {
  ["H"] = "Trading Status: Halted (H)",
  ["R"] = "Trading Status: Resumed (R)",
  ["O"] = "Trading Status: Opened (O)",
}

miax_miaxoptions_complextopofmarket_mach_v1_2_b.trading_status.display = function(value)
  return miax_miaxoptions_complextopofmarket_mach_v1_2_b.trading_status.labels[value] or "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
miax_miaxoptions_complextopofmarket_mach_v1_2_b.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.trading_status.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.trading_status.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Symbol: Stock Symbol for the option.

miax_miaxoptions_complextopofmarket_mach_v1_2_b.underlying_symbol = {}

-- Size: Underlying Symbol
miax_miaxoptions_complextopofmarket_mach_v1_2_b.underlying_symbol.size = 11

-- Display: Underlying Symbol
miax_miaxoptions_complextopofmarket_mach_v1_2_b.underlying_symbol.display = function(value)
  return "Underlying Symbol: "..value
end

-- Dissect: Underlying Symbol
miax_miaxoptions_complextopofmarket_mach_v1_2_b.underlying_symbol.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.underlying_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.underlying_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.underlying_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Update Reason: Update Reason value

miax_miaxoptions_complextopofmarket_mach_v1_2_b.update_reason = {}

-- Size: Update Reason
miax_miaxoptions_complextopofmarket_mach_v1_2_b.update_reason.size = 1

-- Parse: Update Reason
miax_miaxoptions_complextopofmarket_mach_v1_2_b.update_reason.parse = TvbRange.string

-- Display: Update Reason
miax_miaxoptions_complextopofmarket_mach_v1_2_b.update_reason.labels = {
  ["N"] = "Update Reason: New Strategy Created (N)",
  ["U"] = "Update Reason: Updated (U)",
}

miax_miaxoptions_complextopofmarket_mach_v1_2_b.update_reason.display = function(value)
  return miax_miaxoptions_complextopofmarket_mach_v1_2_b.update_reason.labels[value] or "Update Reason: Unknown("..value..")"
end

-- Dissect: Update Reason
miax_miaxoptions_complextopofmarket_mach_v1_2_b.update_reason.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.update_reason.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.update_reason.parse(range)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.update_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.update_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: Eg: CTOM01.01

miax_miaxoptions_complextopofmarket_mach_v1_2_b.version = {}

-- Size: Version
miax_miaxoptions_complextopofmarket_mach_v1_2_b.version.size = 8

-- Display: Version
miax_miaxoptions_complextopofmarket_mach_v1_2_b.version.display = function(value)
  return "Version: "..value
end

-- Dissect: Version
miax_miaxoptions_complextopofmarket_mach_v1_2_b.version.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.version.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp

miax_miaxoptions_complextopofmarket_mach_v1_2_b.timestamp = {}

-- Translate: Timestamp
miax_miaxoptions_complextopofmarket_mach_v1_2_b.timestamp.translate = function(nanoseconds, stored_seconds)
  return UInt64.new(stored_seconds) * 1000000000 + nanoseconds
end

-- Display: Timestamp
miax_miaxoptions_complextopofmarket_mach_v1_2_b.timestamp.display = function(nanoseconds, stored_seconds)
  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_seconds + math.floor(nanoseconds / 1000000000)
  local fraction = nanoseconds % 1000000000

  local format = miax_miaxoptions_complextopofmarket_mach_v1_2_b.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Timestamp: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
miax_miaxoptions_complextopofmarket_mach_v1_2_b.timestamp.composite = function(buffer, offset, stored_seconds, packet, parent)
  local length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.nanoseconds.size
  local range = buffer(offset, length)
  local nanoseconds = range:le_uint()
  local value = miax_miaxoptions_complextopofmarket_mach_v1_2_b.timestamp.translate(nanoseconds, stored_seconds)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.timestamp.display(nanoseconds, stored_seconds, packet)
  parent = tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.timestamp, range, value, display)

  miax_miaxoptions_complextopofmarket_mach_v1_2_b.seconds.generated(stored_seconds, range, packet, parent)

  display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.nanoseconds.display(nanoseconds)
  tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.nanoseconds, range, nanoseconds, display)

  return offset + length, value
end

-- Dissect: Timestamp
miax_miaxoptions_complextopofmarket_mach_v1_2_b.timestamp.dissect = function(buffer, offset, packet, parent)
  if miax_miaxoptions_complextopofmarket_mach_v1_2_b.timestamp_format ~= 0 then
    local stored_seconds = miax_miaxoptions_complextopofmarket_mach_v1_2_b.seconds.current

    if stored_seconds ~= nil then
      return miax_miaxoptions_complextopofmarket_mach_v1_2_b.timestamp.composite(buffer, offset, stored_seconds, packet, parent)
    end
  end

  return miax_miaxoptions_complextopofmarket_mach_v1_2_b.nanoseconds.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Miax MiaxOptions ComplexTopOfMarket Mach 1.2.b
-----------------------------------------------------------------------

-- ***********************************************************************
-- Underlying Trading Status Notification Message: This message format will be used to notify firms
-- of changes to the trading status of all the options of an underlying

miax_miaxoptions_complextopofmarket_mach_v1_2_b.underlying_trading_status_notification_message = {}

-- Size: Underlying Trading Status Notification Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.underlying_trading_status_notification_message.size =
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.nanoseconds.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.underlying_symbol.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.trading_status.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.event_reason.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.expected_event_time_seconds.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.expected_event_time_nano_seconds.size

-- Display: Underlying Trading Status Notification Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.underlying_trading_status_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Underlying Trading Status Notification Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.underlying_trading_status_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_complextopofmarket_mach_v1_2_b.timestamp.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_miaxoptions_complextopofmarket_mach_v1_2_b.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Trading Status: Alphanumeric
  index, trading_status = miax_miaxoptions_complextopofmarket_mach_v1_2_b.trading_status.dissect(buffer, index, packet, parent)

  -- Event Reason: Alphanumeric
  index, event_reason = miax_miaxoptions_complextopofmarket_mach_v1_2_b.event_reason.dissect(buffer, index, packet, parent)

  -- Expected Event Time Seconds: SecTime
  index, expected_event_time_seconds = miax_miaxoptions_complextopofmarket_mach_v1_2_b.expected_event_time_seconds.dissect(buffer, index, packet, parent)

  -- Expected Event Time Nano Seconds: BinaryU
  index, expected_event_time_nano_seconds = miax_miaxoptions_complextopofmarket_mach_v1_2_b.expected_event_time_nano_seconds.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Underlying Trading Status Notification Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.underlying_trading_status_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.underlying_trading_status_notification_message, buffer(offset, 0))
    local index = miax_miaxoptions_complextopofmarket_mach_v1_2_b.underlying_trading_status_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.underlying_trading_status_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_complextopofmarket_mach_v1_2_b.underlying_trading_status_notification_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Strategy Last Sale Message: This is the message format that will be used to disseminate Trades
-- that are resulting from executions on MIAX during the current trading session

miax_miaxoptions_complextopofmarket_mach_v1_2_b.strategy_last_sale_message = {}

-- Size: Strategy Last Sale Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.strategy_last_sale_message.size =
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.nanoseconds.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.strategy_id.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.trade_id.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.net_price.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.trade_size.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.trade_condition.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_16.size

-- Display: Strategy Last Sale Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.strategy_last_sale_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Strategy Last Sale Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.strategy_last_sale_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_complextopofmarket_mach_v1_2_b.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: BinaryU
  index, strategy_id = miax_miaxoptions_complextopofmarket_mach_v1_2_b.strategy_id.dissect(buffer, index, packet, parent)

  -- Trade Id: BinaryU
  index, trade_id = miax_miaxoptions_complextopofmarket_mach_v1_2_b.trade_id.dissect(buffer, index, packet, parent)

  -- Net Price: BinaryPrc4S
  index, net_price = miax_miaxoptions_complextopofmarket_mach_v1_2_b.net_price.dissect(buffer, index, packet, parent)

  -- Trade Size: BinaryU
  index, trade_size = miax_miaxoptions_complextopofmarket_mach_v1_2_b.trade_size.dissect(buffer, index, packet, parent)

  -- Trade Condition: Alphanumeric
  index, trade_condition = miax_miaxoptions_complextopofmarket_mach_v1_2_b.trade_condition.dissect(buffer, index, packet, parent)

  -- Reserved 16: Alphanumeric
  if show.padding then
    index, reserved_16 = miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_16.size
  end

  return index
end

-- Dissect: Strategy Last Sale Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.strategy_last_sale_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.strategy_last_sale_message, buffer(offset, 0))
    local index = miax_miaxoptions_complextopofmarket_mach_v1_2_b.strategy_last_sale_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.strategy_last_sale_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_complextopofmarket_mach_v1_2_b.strategy_last_sale_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Double Sided Top Of Market Wide Message: This is the message format that will be used to
-- disseminate both sides of the MIAX top of market for strategies (cMBBO) with net prices or
-- aggregate sizes which cannot be specified in the compact format.

miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_double_sided_top_of_market_wide_message = {}

-- Size: Complex Double Sided Top Of Market Wide Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_double_sided_top_of_market_wide_message.size =
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.nanoseconds.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.strategy_id.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_price_8.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_size_4.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_priority_customer_size_4.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_condition.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_price_8.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_size_4.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_priority_customer_size_4.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_condition.size

-- Display: Complex Double Sided Top Of Market Wide Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_double_sided_top_of_market_wide_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Double Sided Top Of Market Wide Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_double_sided_top_of_market_wide_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_complextopofmarket_mach_v1_2_b.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: BinaryU
  index, strategy_id = miax_miaxoptions_complextopofmarket_mach_v1_2_b.strategy_id.dissect(buffer, index, packet, parent)

  -- Bid Price 8: BinaryPrc4S
  index, bid_price_8 = miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_price_8.dissect(buffer, index, packet, parent)

  -- Bid Size 4: BinaryU
  index, bid_size_4 = miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_size_4.dissect(buffer, index, packet, parent)

  -- Bid Priority Customer Size 4: BinaryU
  index, bid_priority_customer_size_4 = miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_priority_customer_size_4.dissect(buffer, index, packet, parent)

  -- Bid Condition: Alphanumeric
  index, bid_condition = miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_condition.dissect(buffer, index, packet, parent)

  -- Offer Price 8: BinaryPrc4S
  index, offer_price_8 = miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_price_8.dissect(buffer, index, packet, parent)

  -- Offer Size 4: BinaryU
  index, offer_size_4 = miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_size_4.dissect(buffer, index, packet, parent)

  -- Offer Priority Customer Size 4: BinaryU
  index, offer_priority_customer_size_4 = miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_priority_customer_size_4.dissect(buffer, index, packet, parent)

  -- Offer Condition: Alphanumeric
  index, offer_condition = miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Complex Double Sided Top Of Market Wide Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_double_sided_top_of_market_wide_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.complex_double_sided_top_of_market_wide_message, buffer(offset, 0))
    local index = miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_double_sided_top_of_market_wide_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_double_sided_top_of_market_wide_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_double_sided_top_of_market_wide_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Double Sided Top Of Market Compact Message: This is the message format that will be used
-- to disseminate both sides of the MIAX top of market for strategies (cMBBO) with low net price and
-- small aggregate size.

miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_double_sided_top_of_market_compact_message = {}

-- Size: Complex Double Sided Top Of Market Compact Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_double_sided_top_of_market_compact_message.size =
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.nanoseconds.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.strategy_id.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_price_2.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_size_2.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_priority_customer_size_2.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_condition.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_price_2.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_size_2.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_priority_customer_size_2.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_condition.size

-- Display: Complex Double Sided Top Of Market Compact Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_double_sided_top_of_market_compact_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Double Sided Top Of Market Compact Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_double_sided_top_of_market_compact_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_complextopofmarket_mach_v1_2_b.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: BinaryU
  index, strategy_id = miax_miaxoptions_complextopofmarket_mach_v1_2_b.strategy_id.dissect(buffer, index, packet, parent)

  -- Bid Price 2: BinaryPrc2S
  index, bid_price_2 = miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_price_2.dissect(buffer, index, packet, parent)

  -- Bid Size 2: BinaryU
  index, bid_size_2 = miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_size_2.dissect(buffer, index, packet, parent)

  -- Bid Priority Customer Size 2: BinaryU
  index, bid_priority_customer_size_2 = miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_priority_customer_size_2.dissect(buffer, index, packet, parent)

  -- Bid Condition: Alphanumeric
  index, bid_condition = miax_miaxoptions_complextopofmarket_mach_v1_2_b.bid_condition.dissect(buffer, index, packet, parent)

  -- Offer Price 2: BinaryPrc2S
  index, offer_price_2 = miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_price_2.dissect(buffer, index, packet, parent)

  -- Offer Size 2: BinaryU
  index, offer_size_2 = miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_size_2.dissect(buffer, index, packet, parent)

  -- Offer Priority Customer Size 2: BinaryU
  index, offer_priority_customer_size_2 = miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_priority_customer_size_2.dissect(buffer, index, packet, parent)

  -- Offer Condition: Alphanumeric
  index, offer_condition = miax_miaxoptions_complextopofmarket_mach_v1_2_b.offer_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Complex Double Sided Top Of Market Compact Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_double_sided_top_of_market_compact_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.complex_double_sided_top_of_market_compact_message, buffer(offset, 0))
    local index = miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_double_sided_top_of_market_compact_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_double_sided_top_of_market_compact_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_double_sided_top_of_market_compact_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Top Of Market Offer Wide Message: This is the message format that will be used to
-- disseminate MIAX Complex Top of Market for strategies with high net price or large aggregate MIAX
-- Best Bid or Offer (MBBO) size.

miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_top_of_market_offer_wide_message = {}

-- Size: Complex Top Of Market Offer Wide Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_top_of_market_offer_wide_message.size =
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.nanoseconds.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.strategy_id.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.price_8.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.size_4.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.priority_customer_size_4.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.top_of_market_quote_condition.size

-- Display: Complex Top Of Market Offer Wide Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_top_of_market_offer_wide_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Top Of Market Offer Wide Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_top_of_market_offer_wide_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_complextopofmarket_mach_v1_2_b.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: BinaryU
  index, strategy_id = miax_miaxoptions_complextopofmarket_mach_v1_2_b.strategy_id.dissect(buffer, index, packet, parent)

  -- Price 8: BinaryPrc4S
  index, price_8 = miax_miaxoptions_complextopofmarket_mach_v1_2_b.price_8.dissect(buffer, index, packet, parent)

  -- Size 4: BinaryU
  index, size_4 = miax_miaxoptions_complextopofmarket_mach_v1_2_b.size_4.dissect(buffer, index, packet, parent)

  -- Priority Customer Size 4: BinaryU
  index, priority_customer_size_4 = miax_miaxoptions_complextopofmarket_mach_v1_2_b.priority_customer_size_4.dissect(buffer, index, packet, parent)

  -- Top Of Market Quote Condition: Alphanumeric
  index, top_of_market_quote_condition = miax_miaxoptions_complextopofmarket_mach_v1_2_b.top_of_market_quote_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Complex Top Of Market Offer Wide Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_top_of_market_offer_wide_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.complex_top_of_market_offer_wide_message, buffer(offset, 0))
    local index = miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_top_of_market_offer_wide_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_top_of_market_offer_wide_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_top_of_market_offer_wide_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Top Of Market Bid Wide Message: This is the message format that will be used to
-- disseminate MIAX Complex Top of Market for strategies with high net price or large aggregate MIAX
-- Best Bid or Offer (MBBO) size.

miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_top_of_market_bid_wide_message = {}

-- Size: Complex Top Of Market Bid Wide Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_top_of_market_bid_wide_message.size =
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.nanoseconds.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.strategy_id.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.price_8.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.size_4.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.priority_customer_size_4.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.top_of_market_quote_condition.size

-- Display: Complex Top Of Market Bid Wide Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_top_of_market_bid_wide_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Top Of Market Bid Wide Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_top_of_market_bid_wide_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_complextopofmarket_mach_v1_2_b.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: BinaryU
  index, strategy_id = miax_miaxoptions_complextopofmarket_mach_v1_2_b.strategy_id.dissect(buffer, index, packet, parent)

  -- Price 8: BinaryPrc4S
  index, price_8 = miax_miaxoptions_complextopofmarket_mach_v1_2_b.price_8.dissect(buffer, index, packet, parent)

  -- Size 4: BinaryU
  index, size_4 = miax_miaxoptions_complextopofmarket_mach_v1_2_b.size_4.dissect(buffer, index, packet, parent)

  -- Priority Customer Size 4: BinaryU
  index, priority_customer_size_4 = miax_miaxoptions_complextopofmarket_mach_v1_2_b.priority_customer_size_4.dissect(buffer, index, packet, parent)

  -- Top Of Market Quote Condition: Alphanumeric
  index, top_of_market_quote_condition = miax_miaxoptions_complextopofmarket_mach_v1_2_b.top_of_market_quote_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Complex Top Of Market Bid Wide Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_top_of_market_bid_wide_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.complex_top_of_market_bid_wide_message, buffer(offset, 0))
    local index = miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_top_of_market_bid_wide_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_top_of_market_bid_wide_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_top_of_market_bid_wide_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Top Of Market Offer Compact Message: This is the message format that will be used to
-- disseminate each side of the MIAX Complex Top of Market for options with low Net Price and small
-- aggregate MIAX Best Bid or Offer (MBBO) size

miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_top_of_market_offer_compact_message = {}

-- Size: Complex Top Of Market Offer Compact Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_top_of_market_offer_compact_message.size =
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.nanoseconds.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.strategy_id.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.price_2.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.size_2.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.priority_customer_size_2.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.top_of_market_quote_condition.size

-- Display: Complex Top Of Market Offer Compact Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_top_of_market_offer_compact_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Top Of Market Offer Compact Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_top_of_market_offer_compact_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_complextopofmarket_mach_v1_2_b.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: BinaryU
  index, strategy_id = miax_miaxoptions_complextopofmarket_mach_v1_2_b.strategy_id.dissect(buffer, index, packet, parent)

  -- Price 2: BinaryPrc2S
  index, price_2 = miax_miaxoptions_complextopofmarket_mach_v1_2_b.price_2.dissect(buffer, index, packet, parent)

  -- Size 2: BinaryU
  index, size_2 = miax_miaxoptions_complextopofmarket_mach_v1_2_b.size_2.dissect(buffer, index, packet, parent)

  -- Priority Customer Size 2: BinaryU
  index, priority_customer_size_2 = miax_miaxoptions_complextopofmarket_mach_v1_2_b.priority_customer_size_2.dissect(buffer, index, packet, parent)

  -- Top Of Market Quote Condition: Alphanumeric
  index, top_of_market_quote_condition = miax_miaxoptions_complextopofmarket_mach_v1_2_b.top_of_market_quote_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Complex Top Of Market Offer Compact Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_top_of_market_offer_compact_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.complex_top_of_market_offer_compact_message, buffer(offset, 0))
    local index = miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_top_of_market_offer_compact_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_top_of_market_offer_compact_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_top_of_market_offer_compact_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Top Of Market Bid Compact Message: This is the message format that will be used to
-- disseminate each side of the MIAX Complex Top of Market for options with low Net Price and small
-- aggregate MIAX Best Bid or Offer (MBBO) size

miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_top_of_market_bid_compact_message = {}

-- Size: Complex Top Of Market Bid Compact Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_top_of_market_bid_compact_message.size =
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.nanoseconds.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.strategy_id.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.price_2.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.size_2.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.priority_customer_size_2.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.top_of_market_quote_condition.size

-- Display: Complex Top Of Market Bid Compact Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_top_of_market_bid_compact_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Top Of Market Bid Compact Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_top_of_market_bid_compact_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_complextopofmarket_mach_v1_2_b.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: BinaryU
  index, strategy_id = miax_miaxoptions_complextopofmarket_mach_v1_2_b.strategy_id.dissect(buffer, index, packet, parent)

  -- Price 2: BinaryPrc2S
  index, price_2 = miax_miaxoptions_complextopofmarket_mach_v1_2_b.price_2.dissect(buffer, index, packet, parent)

  -- Size 2: BinaryU
  index, size_2 = miax_miaxoptions_complextopofmarket_mach_v1_2_b.size_2.dissect(buffer, index, packet, parent)

  -- Priority Customer Size 2: BinaryU
  index, priority_customer_size_2 = miax_miaxoptions_complextopofmarket_mach_v1_2_b.priority_customer_size_2.dissect(buffer, index, packet, parent)

  -- Top Of Market Quote Condition: Alphanumeric
  index, top_of_market_quote_condition = miax_miaxoptions_complextopofmarket_mach_v1_2_b.top_of_market_quote_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Complex Top Of Market Bid Compact Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_top_of_market_bid_compact_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.complex_top_of_market_bid_compact_message, buffer(offset, 0))
    local index = miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_top_of_market_bid_compact_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_top_of_market_bid_compact_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_top_of_market_bid_compact_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System State Message: This message format is used to notify the firms of the state changes of the
-- system. This is a notification that applies to each Underlying group. Firms can use notifications
-- as triggers in their system to ensure electronic synchronization of systems.

miax_miaxoptions_complextopofmarket_mach_v1_2_b.system_state_message = {}

-- Size: System State Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.system_state_message.size =
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.nanoseconds.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.version.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.session_id.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.system_status.size

-- Display: System State Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.system_state_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System State Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.system_state_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_complextopofmarket_mach_v1_2_b.timestamp.dissect(buffer, index, packet, parent)

  -- Version: Alphanumeric
  index, version = miax_miaxoptions_complextopofmarket_mach_v1_2_b.version.dissect(buffer, index, packet, parent)

  -- Session Id: BinaryU
  index, session_id = miax_miaxoptions_complextopofmarket_mach_v1_2_b.session_id.dissect(buffer, index, packet, parent)

  -- System Status: Alphanumeric
  index, system_status = miax_miaxoptions_complextopofmarket_mach_v1_2_b.system_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System State Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.system_state_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.system_state_message, buffer(offset, 0))
    local index = miax_miaxoptions_complextopofmarket_mach_v1_2_b.system_state_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.system_state_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_complextopofmarket_mach_v1_2_b.system_state_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Leg Definition: Complex Strategy Number of Legs

miax_miaxoptions_complextopofmarket_mach_v1_2_b.leg_definition = {}

-- Size: Leg Definition
miax_miaxoptions_complextopofmarket_mach_v1_2_b.leg_definition.size =
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.product_id.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.leg_ratio_qty.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.leg_side.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_8.size

-- Display: Leg Definition
miax_miaxoptions_complextopofmarket_mach_v1_2_b.leg_definition.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Leg Definition
miax_miaxoptions_complextopofmarket_mach_v1_2_b.leg_definition.fields = function(buffer, offset, packet, parent, leg_definition_index)
  local index = offset

  -- Implicit Leg Definition Index
  if leg_definition_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.leg_definition_index, leg_definition_index)
    tree.set_generated(iteration)
  end

  -- Product Id: BinaryU
  index, product_id = miax_miaxoptions_complextopofmarket_mach_v1_2_b.product_id.dissect(buffer, index, packet, parent)

  -- Leg Ratio Qty: BinaryU
  index, leg_ratio_qty = miax_miaxoptions_complextopofmarket_mach_v1_2_b.leg_ratio_qty.dissect(buffer, index, packet, parent)

  -- Leg Side: Alphanumeric
  index, leg_side = miax_miaxoptions_complextopofmarket_mach_v1_2_b.leg_side.dissect(buffer, index, packet, parent)

  -- Reserved 8: BinaryU
  if show.padding then
    index, reserved_8 = miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_8.size
  end

  return index
end

-- Dissect: Leg Definition
miax_miaxoptions_complextopofmarket_mach_v1_2_b.leg_definition.dissect = function(buffer, offset, packet, parent, leg_definition_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.leg_definition, buffer(offset, 0))
    local index = miax_miaxoptions_complextopofmarket_mach_v1_2_b.leg_definition.fields(buffer, offset, packet, parent, leg_definition_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.leg_definition.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_complextopofmarket_mach_v1_2_b.leg_definition.fields(buffer, offset, packet, parent, leg_definition_index)
  end
end

-- ***********************************************************************
-- Complex Strategy Definition Message: This is the message format that will be used to disseminate
-- stock option strategies traded on MIAX for the current session.

miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_strategy_definition_message = {}

-- Calculate size of: Complex Strategy Definition Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_strategy_definition_message.size = function(buffer, offset)
  local index = 0

  index = index + miax_miaxoptions_complextopofmarket_mach_v1_2_b.nanoseconds.size

  index = index + miax_miaxoptions_complextopofmarket_mach_v1_2_b.strategy_id.size

  index = index + miax_miaxoptions_complextopofmarket_mach_v1_2_b.underlying_symbol.size

  index = index + miax_miaxoptions_complextopofmarket_mach_v1_2_b.active_on_miax.size

  index = index + miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_1.size

  index = index + miax_miaxoptions_complextopofmarket_mach_v1_2_b.update_reason.size

  index = index + miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_10.size

  index = index + miax_miaxoptions_complextopofmarket_mach_v1_2_b.number_of_legs.size

  -- Calculate field size from count
  local leg_definition_count = buffer(offset + index - 1, 1):uint()
  index = index + leg_definition_count * 15

  return index
end

-- Display: Complex Strategy Definition Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_strategy_definition_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Strategy Definition Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_strategy_definition_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_complextopofmarket_mach_v1_2_b.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: BinaryU
  index, strategy_id = miax_miaxoptions_complextopofmarket_mach_v1_2_b.strategy_id.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_miaxoptions_complextopofmarket_mach_v1_2_b.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Active On Miax: Alphanumeric
  index, active_on_miax = miax_miaxoptions_complextopofmarket_mach_v1_2_b.active_on_miax.dissect(buffer, index, packet, parent)

  -- Reserved 1: BinaryU
  if show.padding then
    index, reserved_1 = miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_1.size
  end

  -- Update Reason: Alphanumeric
  index, update_reason = miax_miaxoptions_complextopofmarket_mach_v1_2_b.update_reason.dissect(buffer, index, packet, parent)

  -- Reserved 10: BinaryU
  if show.padding then
    index, reserved_10 = miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_10.dissect(buffer, index, packet, parent)
  else
    index = index + miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_10.size
  end

  -- Number Of Legs: BinaryU
  index, number_of_legs = miax_miaxoptions_complextopofmarket_mach_v1_2_b.number_of_legs.dissect(buffer, index, packet, parent)

  -- Repeating: Leg Definition
  for leg_definition_index = 1, number_of_legs do
    index, leg_definition = miax_miaxoptions_complextopofmarket_mach_v1_2_b.leg_definition.dissect(buffer, index, packet, parent, leg_definition_index)
  end

  return index
end

-- Dissect: Complex Strategy Definition Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_strategy_definition_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.complex_strategy_definition_message, buffer(offset, 0))
    local index = miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_strategy_definition_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_strategy_definition_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_strategy_definition_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Simple Series Update Message: This is the message format that will be used to disseminate all
-- Option series traded on MIAX for the current session. The product ID sent in this message is what
-- will be disseminated in Top of Market BBO and Last Sale messages.

miax_miaxoptions_complextopofmarket_mach_v1_2_b.simple_series_update_message = {}

-- Size: Simple Series Update Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.simple_series_update_message.size =
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.nanoseconds.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.product_id.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.underlying_symbol.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.security_symbol.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.expiration_date.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.strike_price.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.call_or_put.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.opening_time.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.closing_time.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.restricted_option.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.long_term_option.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.active_on_miax.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.miax_bbo_posting_increment_indicator.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.liquidity_acceptance_increment_indicator.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.opening_underlying_market_code.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.priority_quote_width.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_8.size

-- Display: Simple Series Update Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.simple_series_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Simple Series Update Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.simple_series_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_complextopofmarket_mach_v1_2_b.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_miaxoptions_complextopofmarket_mach_v1_2_b.product_id.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_miaxoptions_complextopofmarket_mach_v1_2_b.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = miax_miaxoptions_complextopofmarket_mach_v1_2_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Expiration Date: Alphanumeric
  index, expiration_date = miax_miaxoptions_complextopofmarket_mach_v1_2_b.expiration_date.dissect(buffer, index, packet, parent)

  -- Strike Price: BinaryPrc4U
  index, strike_price = miax_miaxoptions_complextopofmarket_mach_v1_2_b.strike_price.dissect(buffer, index, packet, parent)

  -- Call Or Put: Alphanumeric
  index, call_or_put = miax_miaxoptions_complextopofmarket_mach_v1_2_b.call_or_put.dissect(buffer, index, packet, parent)

  -- Opening Time: Alphanumeric
  index, opening_time = miax_miaxoptions_complextopofmarket_mach_v1_2_b.opening_time.dissect(buffer, index, packet, parent)

  -- Closing Time: Alphanumeric
  index, closing_time = miax_miaxoptions_complextopofmarket_mach_v1_2_b.closing_time.dissect(buffer, index, packet, parent)

  -- Restricted Option: Alphanumeric
  index, restricted_option = miax_miaxoptions_complextopofmarket_mach_v1_2_b.restricted_option.dissect(buffer, index, packet, parent)

  -- Long Term Option: Alphanumeric
  index, long_term_option = miax_miaxoptions_complextopofmarket_mach_v1_2_b.long_term_option.dissect(buffer, index, packet, parent)

  -- Active On Miax: Alphanumeric
  index, active_on_miax = miax_miaxoptions_complextopofmarket_mach_v1_2_b.active_on_miax.dissect(buffer, index, packet, parent)

  -- Miax Bbo Posting Increment Indicator: Alphanumeric
  index, miax_bbo_posting_increment_indicator = miax_miaxoptions_complextopofmarket_mach_v1_2_b.miax_bbo_posting_increment_indicator.dissect(buffer, index, packet, parent)

  -- Liquidity Acceptance Increment Indicator: Alphanumeric
  index, liquidity_acceptance_increment_indicator = miax_miaxoptions_complextopofmarket_mach_v1_2_b.liquidity_acceptance_increment_indicator.dissect(buffer, index, packet, parent)

  -- Opening Underlying Market Code: Alphanumeric
  index, opening_underlying_market_code = miax_miaxoptions_complextopofmarket_mach_v1_2_b.opening_underlying_market_code.dissect(buffer, index, packet, parent)

  -- Priority Quote Width: BinaryPrc4U
  index, priority_quote_width = miax_miaxoptions_complextopofmarket_mach_v1_2_b.priority_quote_width.dissect(buffer, index, packet, parent)

  -- Reserved 8: BinaryU
  if show.padding then
    index, reserved_8 = miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + miax_miaxoptions_complextopofmarket_mach_v1_2_b.reserved_8.size
  end

  return index
end

-- Dissect: Simple Series Update Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.simple_series_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.simple_series_update_message, buffer(offset, 0))
    local index = miax_miaxoptions_complextopofmarket_mach_v1_2_b.simple_series_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.simple_series_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_complextopofmarket_mach_v1_2_b.simple_series_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Time Message: This is the message format that will be used to disseminate the “seconds”
-- part of the timestamp that is applicable to all messages that are sent in the current second.

miax_miaxoptions_complextopofmarket_mach_v1_2_b.system_time_message = {}

-- Size: System Time Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.system_time_message.size =
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.seconds.size

-- Display: System Time Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.system_time_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Time Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.system_time_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: SecTime
  index, seconds = miax_miaxoptions_complextopofmarket_mach_v1_2_b.seconds.dissect(buffer, index, packet, parent)

  -- Store Seconds Value
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.seconds.current = seconds

  if not packet.visited then
    miax_miaxoptions_complextopofmarket_mach_v1_2_b.conversation.current.seconds.last = seconds
  end

  return index
end

-- Dissect: System Time Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.system_time_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.system_time_message, buffer(offset, 0))
    local index = miax_miaxoptions_complextopofmarket_mach_v1_2_b.system_time_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.system_time_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_complextopofmarket_mach_v1_2_b.system_time_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Data: Branch

miax_miaxoptions_complextopofmarket_mach_v1_2_b.data = {}

-- Dispatch: Data
miax_miaxoptions_complextopofmarket_mach_v1_2_b.data.dispatch = {
  ["1"] = miax_miaxoptions_complextopofmarket_mach_v1_2_b.system_time_message.dissect,
  ["P"] = miax_miaxoptions_complextopofmarket_mach_v1_2_b.simple_series_update_message.dissect,
  ["C"] = miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_strategy_definition_message.dissect,
  ["S"] = miax_miaxoptions_complextopofmarket_mach_v1_2_b.system_state_message.dissect,
  ["b"] = miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_top_of_market_bid_compact_message.dissect,
  ["o"] = miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_top_of_market_offer_compact_message.dissect,
  ["e"] = miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_top_of_market_bid_wide_message.dissect,
  ["f"] = miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_top_of_market_offer_wide_message.dissect,
  ["m"] = miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_double_sided_top_of_market_compact_message.dissect,
  ["w"] = miax_miaxoptions_complextopofmarket_mach_v1_2_b.complex_double_sided_top_of_market_wide_message.dissect,
  ["t"] = miax_miaxoptions_complextopofmarket_mach_v1_2_b.strategy_last_sale_message.dissect,
  ["H"] = miax_miaxoptions_complextopofmarket_mach_v1_2_b.underlying_trading_status_notification_message.dissect,
}

-- Dissect: Data
miax_miaxoptions_complextopofmarket_mach_v1_2_b.data.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = miax_miaxoptions_complextopofmarket_mach_v1_2_b.data.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Application Message

miax_miaxoptions_complextopofmarket_mach_v1_2_b.application_message = {}

-- Read runtime size of: Application Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.application_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 4, 2):le_uint()

  return packet_length - 12
end

-- Display: Application Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.application_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Application Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.application_message.fields = function(buffer, offset, packet, parent, size_of_application_message)
  local index = offset

  -- Message Type: 1 Byte Ascii String Enum with 12 values
  index, message_type = miax_miaxoptions_complextopofmarket_mach_v1_2_b.message_type.dissect(buffer, index, packet, parent)

  -- Data: Runtime Type with 12 branches
  index = miax_miaxoptions_complextopofmarket_mach_v1_2_b.data.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Application Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.application_message.dissect = function(buffer, offset, packet, parent, size_of_application_message)
  local size_of_application_message = miax_miaxoptions_complextopofmarket_mach_v1_2_b.application_message.size(buffer, offset)
  local index = offset + size_of_application_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.application_message, buffer(offset, 0))
    local current = miax_miaxoptions_complextopofmarket_mach_v1_2_b.application_message.fields(buffer, offset, packet, parent, size_of_application_message)
    tree.set_len(parent, size_of_application_message)
    local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.application_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    miax_miaxoptions_complextopofmarket_mach_v1_2_b.application_message.fields(buffer, offset, packet, parent, size_of_application_message)

    return index
  end
end

-- ***********************************************************************
-- End Of Session: Mach end of session

miax_miaxoptions_complextopofmarket_mach_v1_2_b.end_of_session = {}

-- Display: End Of Session
miax_miaxoptions_complextopofmarket_mach_v1_2_b.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
miax_miaxoptions_complextopofmarket_mach_v1_2_b.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Start Of Session: Mach Start of session

miax_miaxoptions_complextopofmarket_mach_v1_2_b.start_of_session = {}

-- Display: Start Of Session
miax_miaxoptions_complextopofmarket_mach_v1_2_b.start_of_session.display = function(packet, parent, length)
  return "Start Of Session"
end


-- Dissect: Start Of Session
miax_miaxoptions_complextopofmarket_mach_v1_2_b.start_of_session.dissect = function(buffer, offset, packet, parent)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.start_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Heartbeat: Mach heartbeat packet

miax_miaxoptions_complextopofmarket_mach_v1_2_b.heartbeat = {}

-- Display: Heartbeat
miax_miaxoptions_complextopofmarket_mach_v1_2_b.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
miax_miaxoptions_complextopofmarket_mach_v1_2_b.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Payload: Branch

miax_miaxoptions_complextopofmarket_mach_v1_2_b.payload = {}

-- Dispatch: Payload
miax_miaxoptions_complextopofmarket_mach_v1_2_b.payload.dispatch = {
  [0] = miax_miaxoptions_complextopofmarket_mach_v1_2_b.heartbeat.dissect,
  [1] = miax_miaxoptions_complextopofmarket_mach_v1_2_b.start_of_session.dissect,
  [2] = miax_miaxoptions_complextopofmarket_mach_v1_2_b.end_of_session.dissect,
  [3] = miax_miaxoptions_complextopofmarket_mach_v1_2_b.application_message.dissect,
}

-- Dissect: Payload
miax_miaxoptions_complextopofmarket_mach_v1_2_b.payload.dissect = function(buffer, offset, packet, parent, packet_type)
  local dissect = miax_miaxoptions_complextopofmarket_mach_v1_2_b.payload.dispatch[packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Mach Packet Header: Mach packet header (12 bytes)

miax_miaxoptions_complextopofmarket_mach_v1_2_b.mach_packet_header = {}

-- Size: Mach Packet Header
miax_miaxoptions_complextopofmarket_mach_v1_2_b.mach_packet_header.size =
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.sequence_number.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.packet_length.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.packet_type.size + 
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.session_number.size

-- Display: Mach Packet Header
miax_miaxoptions_complextopofmarket_mach_v1_2_b.mach_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mach Packet Header
miax_miaxoptions_complextopofmarket_mach_v1_2_b.mach_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = miax_miaxoptions_complextopofmarket_mach_v1_2_b.sequence_number.dissect(buffer, index, packet, parent)

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = miax_miaxoptions_complextopofmarket_mach_v1_2_b.packet_length.dissect(buffer, index, packet, parent)

  -- Packet Type: 1 Byte Unsigned Fixed Width Integer Enum with 4 values
  index, packet_type = miax_miaxoptions_complextopofmarket_mach_v1_2_b.packet_type.dissect(buffer, index, packet, parent)

  -- Session Number: 1 Byte Unsigned Fixed Width Integer
  index, session_number = miax_miaxoptions_complextopofmarket_mach_v1_2_b.session_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mach Packet Header
miax_miaxoptions_complextopofmarket_mach_v1_2_b.mach_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.mach_packet_header, buffer(offset, 0))
    local index = miax_miaxoptions_complextopofmarket_mach_v1_2_b.mach_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.mach_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_complextopofmarket_mach_v1_2_b.mach_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mach Message

miax_miaxoptions_complextopofmarket_mach_v1_2_b.mach_message = {}

-- Display: Mach Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.mach_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mach Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.mach_message.fields = function(buffer, offset, packet, parent, size_of_mach_message)
  local index = offset

  -- Mach Packet Header: Struct of 4 fields
  index, mach_packet_header = miax_miaxoptions_complextopofmarket_mach_v1_2_b.mach_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Packet Type
  local packet_type = buffer(index - 2, 1):uint()

  -- Payload: Runtime Type with 4 branches
  index = miax_miaxoptions_complextopofmarket_mach_v1_2_b.payload.dissect(buffer, index, packet, parent, packet_type)

  return index
end

-- Dissect: Mach Message
miax_miaxoptions_complextopofmarket_mach_v1_2_b.mach_message.dissect = function(buffer, offset, packet, parent, size_of_mach_message)
  local index = offset + size_of_mach_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.fields.mach_message, buffer(offset, 0))
    local decoded, failure = pcall(miax_miaxoptions_complextopofmarket_mach_v1_2_b.mach_message.fields, bounded, offset, packet, parent, size_of_mach_message)
    if not decoded then
      undecoded(failure, parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.experts.undecoded, "Mach Message does not decode within its "..size_of_mach_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Mach Message reads "..(failure - offset).." of its "..size_of_mach_message.." bytes")
    end
    tree.set_len(parent, size_of_mach_message)
    local display = miax_miaxoptions_complextopofmarket_mach_v1_2_b.mach_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(miax_miaxoptions_complextopofmarket_mach_v1_2_b.mach_message.fields, bounded, offset, packet, parent, size_of_mach_message)
    if not decoded then
      undecoded(failure, parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.experts.undecoded, "Mach Message does not decode within its "..size_of_mach_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Mach Message reads "..(failure - offset).." of its "..size_of_mach_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Packet

miax_miaxoptions_complextopofmarket_mach_v1_2_b.packet = {}

-- Verify required size of Udp packet
miax_miaxoptions_complextopofmarket_mach_v1_2_b.packet.requiredsize = function(buffer)
  return buffer:len() >= miax_miaxoptions_complextopofmarket_mach_v1_2_b.mach_packet_header.size
end

-- Dissect Packet
miax_miaxoptions_complextopofmarket_mach_v1_2_b.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = miax_miaxoptions_complextopofmarket_mach_v1_2_b.conversation.data(packet)
  if not packet.visited then
    data.seconds.frames[packet.number] = data.seconds.last
  end
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.seconds.current = data.seconds.frames[packet.number]
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.conversation.current = data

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
      parent:add_proto_expert_info(omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.experts.undecoded, "Packet Length runs past the end of the payload")
      break
    end

    -- Dependency element: Packet Length
    local packet_length = buffer(index + 8, 2):le_uint()

    -- Stop where the size cannot hold what it is read from
    if packet_length < 12 then
      parent:add_proto_expert_info(omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.experts.packet_length_too_small, "Mach Message of "..packet_length.." bytes ends inside its Mach Packet Header")
      break
    end

    -- Runtime Size Of: Mach Message
    index, mach_message = miax_miaxoptions_complextopofmarket_mach_v1_2_b.mach_message.dissect(buffer, index, packet, parent, packet_length)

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
function omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.init()
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.seconds.current = nil
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.conversation.current = nil
  miax_miaxoptions_complextopofmarket_mach_v1_2_b.conversation.flows = {}
end

-- Dissector for Miax MiaxOptions ComplexTopOfMarket Mach 1.2.b
function omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b, buffer(), omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.description, "("..buffer:len().." Bytes)")
  return miax_miaxoptions_complextopofmarket_mach_v1_2_b.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
miax_miaxoptions_complextopofmarket_mach_v1_2_b.packet.fingerprint = function(buffer)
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

-- Dissector Heuristic for Miax MiaxOptions ComplexTopOfMarket Mach 1.2.b (Udp)
local function omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not miax_miaxoptions_complextopofmarket_mach_v1_2_b.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not miax_miaxoptions_complextopofmarket_mach_v1_2_b.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b
  omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Miax MiaxOptions ComplexTopOfMarket Mach 1.2.b
omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b:register_heuristic("udp", omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b_udp_heuristic)

-- Register Miax MiaxOptions ComplexTopOfMarket Mach 1.2.b for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_miax_miaxoptions_complextopofmarket_mach_v1_2_b)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Miami International Holdings
--   Version: 1.2.b
--   Date: Monday, April 3, 2017
--   Specification: Complex_Top_Of_Market_Feed_cToM_v1.2b.pdf
--   Specification: MIAX_MACH_Protocol_v1_2a.pdf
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
