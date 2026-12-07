-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Miax MiaxOptions TopOfMarket Mach 1.3.a Protocol
local omi_miax_miaxoptions_topofmarket_mach_v1_3_a = Proto("Omi.Miax.MiaxOptions.TopOfMarket.Mach.v1.3.a", "Miax MiaxOptions TopOfMarket Mach 1.3.a")

-- Protocol table
local miax_miaxoptions_topofmarket_mach_v1_3_a = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Miax MiaxOptions TopOfMarket Mach 1.3.a Fields
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.active_on_miax = ProtoField.new("Active On Miax", "miax.miaxoptions.topofmarket.mach.v1.3.a.activeonmiax", ftypes.STRING, nil, nil, nil, "Indicates if this symbol is tradable on MIAX in the current session")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.application_message = ProtoField.new("Application Message", "miax.miaxoptions.topofmarket.mach.v1.3.a.applicationmessage", ftypes.STRING)
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.call_or_put = ProtoField.new("Call Or Put", "miax.miaxoptions.topofmarket.mach.v1.3.a.callorput", ftypes.STRING, nil, nil, nil, "Option Type")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.closing_time = ProtoField.new("Closing Time", "miax.miaxoptions.topofmarket.mach.v1.3.a.closingtime", ftypes.STRING, nil, nil, nil, "Expressed in HH:MM:SS format. Eg: 16:15:00")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.correction_number = ProtoField.new("Correction Number", "miax.miaxoptions.topofmarket.mach.v1.3.a.correctionnumber", ftypes.UINT8, nil, nil, nil, "Trade correction number. 0 for New trades. Greater than or equal to 0 for trades resulting from corrections/adjustments.")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.event_id = ProtoField.new("Event Id", "miax.miaxoptions.topofmarket.mach.v1.3.a.eventid", ftypes.UINT32, nil, nil, nil, "When Event Type is “O”: always 0. When Event Type is “L” or “R”: Unique Event ID for the current event.")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.event_type = ProtoField.new("Event Type", "miax.miaxoptions.topofmarket.mach.v1.3.a.eventtype", ftypes.STRING, nil, nil, nil, "Type of Event")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.expiration_date = ProtoField.new("Expiration Date", "miax.miaxoptions.topofmarket.mach.v1.3.a.expirationdate", ftypes.STRING, nil, nil, nil, "Expiration date of the option in YYYYMMDD format")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.imbalance_side = ProtoField.new("Imbalance Side", "miax.miaxoptions.topofmarket.mach.v1.3.a.imbalanceside", ftypes.STRING, nil, nil, nil, "This is the side of the excess liquidity that is waiting to get matched. When Event Type is “O”: Imbalance Side. When Event Type is “R”: Side that will be routed. When Event Type is “L”: Side of oversized order initiating liquidity refresh.")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.liquidity_acceptance_increment_indicator = ProtoField.new("Liquidity Acceptance Increment Indicator", "miax.miaxoptions.topofmarket.mach.v1.3.a.liquidityacceptanceincrementindicator", ftypes.STRING, nil, nil, nil, "This is the Minimum Price Variation for Quote/Order acceptance as per MIAX rules")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.long_term_option = ProtoField.new("Long Term Option", "miax.miaxoptions.topofmarket.mach.v1.3.a.longtermoption", ftypes.STRING, nil, nil, nil, "“Y” = Far month expiration, “N” = Near month expiration (as defined by MIAX rules)")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.mbbo_condition = ProtoField.new("Mbbo Condition", "miax.miaxoptions.topofmarket.mach.v1.3.a.mbbocondition", ftypes.STRING, nil, nil, nil, "MBBO Condition Values")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.mbbo_price_2 = ProtoField.new("Mbbo Price 2", "miax.miaxoptions.topofmarket.mach.v1.3.a.mbboprice2", ftypes.DOUBLE, nil, nil, nil, "MIAX Best price at the time stated in Timestamp and side specified in Message Type")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.mbbo_price_4 = ProtoField.new("Mbbo Price 4", "miax.miaxoptions.topofmarket.mach.v1.3.a.mbboprice4", ftypes.DOUBLE, nil, nil, nil, "MIAX Best price at the time stated in Timestamp and side specified in Message Type")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.mbbo_size_2 = ProtoField.new("Mbbo Size 2", "miax.miaxoptions.topofmarket.mach.v1.3.a.mbbosize2", ftypes.UINT16, nil, nil, nil, "Aggregate size at MIAX Best Price at the time stated in Timestamp and side specified in Message Type")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.mbbo_size_4 = ProtoField.new("Mbbo Size 4", "miax.miaxoptions.topofmarket.mach.v1.3.a.mbbosize4", ftypes.UINT32, nil, nil, nil, "Aggregate size at MIAX Best Price at the time stated in Timestamp and side specified in Message Type")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.message_type = ProtoField.new("Message Type", "miax.miaxoptions.topofmarket.mach.v1.3.a.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.miax_bbo_posting_increment_indicator = ProtoField.new("Miax Bbo Posting Increment Indicator", "miax.miaxoptions.topofmarket.mach.v1.3.a.miaxbbopostingincrementindicator", ftypes.STRING, nil, nil, nil, "This is the Minimum Price Variation as agreed to by the Options industry (penny pilot program) and as published by MIAX")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.nanoseconds = ProtoField.new("Nanoseconds", "miax.miaxoptions.topofmarket.mach.v1.3.a.nanoseconds", ftypes.UINT32, nil, nil, nil, "Time at which this product is added/updated on MIAX system today.")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.opening_time = ProtoField.new("Opening Time", "miax.miaxoptions.topofmarket.mach.v1.3.a.openingtime", ftypes.STRING, nil, nil, nil, "Expressed in HH:MM:SS format. Eg: 09:30:00")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.opening_underlying_market_code = ProtoField.new("Opening Underlying Market Code", "miax.miaxoptions.topofmarket.mach.v1.3.a.openingunderlyingmarketcode", ftypes.STRING, nil, nil, nil, "Options opening will be triggered on receipt of Opening quote/trade from this Underlying market:")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.packet_length = ProtoField.new("Packet Length", "miax.miaxoptions.topofmarket.mach.v1.3.a.packetlength", ftypes.UINT16, nil, nil, nil, "Length of the packet, including the header and application data")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.packet_type = ProtoField.new("Packet Type", "miax.miaxoptions.topofmarket.mach.v1.3.a.packettype", ftypes.UINT8, nil, nil, nil, "Mach protocol packet type")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.price = ProtoField.new("Price", "miax.miaxoptions.topofmarket.mach.v1.3.a.price", ftypes.DOUBLE, nil, nil, nil, "Current price of the Event. Usage: Please refer to Appendix D for details.")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.priority_quote_width = ProtoField.new("Priority Quote Width", "miax.miaxoptions.topofmarket.mach.v1.3.a.priorityquotewidth", ftypes.DOUBLE, nil, nil, nil, "Maximum allowable width for a quote for this Option during regular trading in order to be considered as Priority Quote. 0 when Priority Quote Width is not applicable.")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.product_id = ProtoField.new("Product Id", "miax.miaxoptions.topofmarket.mach.v1.3.a.productid", ftypes.UINT32, nil, nil, nil, "MIAX Product ID mapped to a given option. It is assigned per trading session and is valid for that session.")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.quantity_1 = ProtoField.new("Quantity 1", "miax.miaxoptions.topofmarket.mach.v1.3.a.quantity1", ftypes.UINT32, nil, nil, nil, "When Event Type is “O”, “L” or “R”: MatchQty - Number of contracts ready to be matched (both buyers and sellers already present). Other Event Types: 0 (zero)")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.quantity_2 = ProtoField.new("Quantity 2", "miax.miaxoptions.topofmarket.mach.v1.3.a.quantity2", ftypes.UINT32, nil, nil, nil, "When Event Type is “O”, “L” or “R”: Routable Quantity. Number of contracts that may be routed. Other Event Types: 0 (zero)")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.quantity_3 = ProtoField.new("Quantity 3", "miax.miaxoptions.topofmarket.mach.v1.3.a.quantity3", ftypes.UINT32, nil, nil, nil, "When Event Type is “O”, “L” or “R”: Imbalance Quantity. Number of contracts on the Imbalance Side that cannot be matched. Other Event Types: 0 (zero)")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.quantity_4 = ProtoField.new("Quantity 4", "miax.miaxoptions.topofmarket.mach.v1.3.a.quantity4", ftypes.UINT32, nil, nil, nil, "When Event Type is “O”, “L” or “R”: Must Fill Quantity. Number of contracts, on the provided Side, that must be matched at the provided Price. These contracts are crossing the provided Price and MIAX is seeking liquidity for these contracts. Other Event Types: 0 (zero)")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.reference_correction_number = ProtoField.new("Reference Correction Number", "miax.miaxoptions.topofmarket.mach.v1.3.a.referencecorrectionnumber", ftypes.UINT8, nil, nil, nil, "Correction Number of the trade that was just corrected/adjusted. 0 for new trades.")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.reference_trade_id = ProtoField.new("Reference Trade Id", "miax.miaxoptions.topofmarket.mach.v1.3.a.referencetradeid", ftypes.UINT32, nil, nil, nil, "0 (zero) if new trade. Trade ID of the original trade if this trade originated as a correction of the original trade.")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.reserved_12 = ProtoField.new("Reserved 12", "miax.miaxoptions.topofmarket.mach.v1.3.a.reserved12", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.reserved_2 = ProtoField.new("Reserved 2", "miax.miaxoptions.topofmarket.mach.v1.3.a.reserved2", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.reserved_4 = ProtoField.new("Reserved 4", "miax.miaxoptions.topofmarket.mach.v1.3.a.reserved4", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.reserved_8 = ProtoField.new("Reserved 8", "miax.miaxoptions.topofmarket.mach.v1.3.a.reserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.restricted_option = ProtoField.new("Restricted Option", "miax.miaxoptions.topofmarket.mach.v1.3.a.restrictedoption", ftypes.STRING, nil, nil, nil, "Restricted Option value")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.seconds_utc = ProtoField.new("Seconds", "miax.miaxoptions.topofmarket.mach.v1.3.a.seconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Seconds part of the time that applies to all messages that gets disseminated until this message gets sent again.")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.seconds = ProtoField.new("Seconds", "miax.miaxoptions.topofmarket.mach.v1.3.a.seconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Seconds part of the time that applies to all messages that gets disseminated until this message gets sent again.")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.security_symbol = ProtoField.new("Security Symbol", "miax.miaxoptions.topofmarket.mach.v1.3.a.securitysymbol", ftypes.STRING, nil, nil, nil, "Option Security Symbol")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.sequence_number = ProtoField.new("Sequence Number", "miax.miaxoptions.topofmarket.mach.v1.3.a.sequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of this data packet")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.session_id = ProtoField.new("Session Id", "miax.miaxoptions.topofmarket.mach.v1.3.a.sessionid", ftypes.UINT32, nil, nil, nil, "MIAX assigned ID for the current trading session")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.session_number = ProtoField.new("Session Number", "miax.miaxoptions.topofmarket.mach.v1.3.a.sessionnumber", ftypes.UINT8, nil, nil, nil, "The Session this packet was generated from")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.strike_price = ProtoField.new("Strike Price", "miax.miaxoptions.topofmarket.mach.v1.3.a.strikeprice", ftypes.DOUBLE, nil, nil, nil, "Explicit strike price of the option. Refer to data types for field processing notes")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.system_status = ProtoField.new("System Status", "miax.miaxoptions.topofmarket.mach.v1.3.a.systemstatus", ftypes.STRING, nil, nil, nil, "Current system status")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.to_m_version = ProtoField.new("To M Version", "miax.miaxoptions.topofmarket.mach.v1.3.a.tomversion", ftypes.STRING, nil, nil, nil, "Eg: ToM01.01")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.trade_condition = ProtoField.new("Trade Condition", "miax.miaxoptions.topofmarket.mach.v1.3.a.tradecondition", ftypes.STRING, nil, nil, nil, "Trade Condition Value")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.trade_id = ProtoField.new("Trade Id", "miax.miaxoptions.topofmarket.mach.v1.3.a.tradeid", ftypes.UINT32, nil, nil, nil, "Unique Trade ID assigned to every Trade.")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.trade_price = ProtoField.new("Trade Price", "miax.miaxoptions.topofmarket.mach.v1.3.a.tradeprice", ftypes.DOUBLE, nil, nil, nil, "Price at which this product traded")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.trade_size = ProtoField.new("Trade Size", "miax.miaxoptions.topofmarket.mach.v1.3.a.tradesize", ftypes.UINT32, nil, nil, nil, "Number of contracts executed in this trade")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.underlying_symbol = ProtoField.new("Underlying Symbol", "miax.miaxoptions.topofmarket.mach.v1.3.a.underlyingsymbol", ftypes.STRING, nil, nil, nil, "Stock Symbol for the option.")

-- Miax MiaxOptions TopOfMarket Mach 1.3.a Framing
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.mach_message = ProtoField.new("Mach Message", "miax.miaxoptions.topofmarket.mach.v1.3.a.machmessage", ftypes.STRING)
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.mach_packet_header = ProtoField.new("Mach Packet Header", "miax.miaxoptions.topofmarket.mach.v1.3.a.machpacketheader", ftypes.STRING, nil, nil, nil, "Mach packet header (12 bytes)")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.packet = ProtoField.new("Packet", "miax.miaxoptions.topofmarket.mach.v1.3.a.packet", ftypes.STRING)

-- Miax MiaxOptions TopOfMarket 1.3.a Session Messages
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.end_of_session = ProtoField.new("End Of Session", "miax.miaxoptions.topofmarket.mach.v1.3.a.endofsession", ftypes.BYTES, nil, nil, nil, "Mach end of session")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.heartbeat = ProtoField.new("Heartbeat", "miax.miaxoptions.topofmarket.mach.v1.3.a.heartbeat", ftypes.BYTES, nil, nil, nil, "Mach heartbeat packet")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.start_of_session = ProtoField.new("Start Of Session", "miax.miaxoptions.topofmarket.mach.v1.3.a.startofsession", ftypes.BYTES, nil, nil, nil, "Mach Start of session")

-- Miax MiaxOptions TopOfMarket 1.3.a Application Messages
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.last_sale_message = ProtoField.new("Last Sale Message", "miax.miaxoptions.topofmarket.mach.v1.3.a.lastsalemessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate Trades that are resulting from executions on MIAX during the current trading session.")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.liquidity_seeking_event_notification_message = ProtoField.new("Liquidity Seeking Event Notification Message", "miax.miaxoptions.topofmarket.mach.v1.3.a.liquidityseekingeventnotificationmessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate information each time a Liquidity seeking event (defined in Event Type field below) starts at MIAX.")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.series_update_message = ProtoField.new("Series Update Message", "miax.miaxoptions.topofmarket.mach.v1.3.a.seriesupdatemessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate all Option series traded on MIAX for the current session. The product ID sent in this message is what will be disseminated in Top of Market BBO and Last Sale messages.")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.system_state_message = ProtoField.new("System State Message", "miax.miaxoptions.topofmarket.mach.v1.3.a.systemstatemessage", ftypes.STRING, nil, nil, nil, "This message format is used to notify the firms of the state changes of the system. This is a notification that applies to each Underlying group. Firms can use notifications as triggers in their system to ensure electronic synchronization of systems.")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.system_time_message = ProtoField.new("System Time Message", "miax.miaxoptions.topofmarket.mach.v1.3.a.systemtimemessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate the “seconds” part of the timestamp that is applicable to all messages that are sent in the current second.")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.top_of_market_bid_compact_message = ProtoField.new("Top Of Market Bid Compact Message", "miax.miaxoptions.topofmarket.mach.v1.3.a.topofmarketbidcompactmessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate each side of the MIAX Top of Market for options with low premiums and small aggregate MIAX Best Bid or Offer (MBBO) size.")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.top_of_market_bid_wide_message = ProtoField.new("Top Of Market Bid Wide Message", "miax.miaxoptions.topofmarket.mach.v1.3.a.topofmarketbidwidemessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate MIAX Top of Market for options with high premiums or large aggregate MIAX Best Bid or Offer (MBBO) size.")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.top_of_market_offer_compact_message = ProtoField.new("Top Of Market Offer Compact Message", "miax.miaxoptions.topofmarket.mach.v1.3.a.topofmarketoffercompactmessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate each side of the MIAX Top of Market for options with low premiums and small aggregate MIAX Best Bid or Offer (MBBO) size.")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.top_of_market_offer_wide_message = ProtoField.new("Top Of Market Offer Wide Message", "miax.miaxoptions.topofmarket.mach.v1.3.a.topofmarketofferwidemessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate MIAX Top of Market for options with high premiums or large aggregate MIAX Best Bid or Offer (MBBO) size.")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.trade_cancel_message = ProtoField.new("Trade Cancel Message", "miax.miaxoptions.topofmarket.mach.v1.3.a.tradecancelmessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate canceled Trades that are resulting from Trade cancellations or corrections on MIAX during the current trading session")

-- Miax MiaxOptions TopOfMarket Mach 1.3.a Generated Fields
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.timestamp = ProtoField.new("Timestamp", "miax.miaxoptions.topofmarket.mach.v1.3.a.timestamp", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_miax_miaxoptions_topofmarket_mach_v1_3_a.experts.undecoded = ProtoExpert.new("miax.miaxoptions.topofmarket.mach.v1.3.a.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.experts.trailing_bytes = ProtoExpert.new("miax.miaxoptions.topofmarket.mach.v1.3.a.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.experts.packet_length_too_small = ProtoExpert.new("miax.miaxoptions.topofmarket.mach.v1.3.a.packetlengthtoosmall", "Packet Length too small to reach the end of its Mach Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Miax MiaxOptions TopOfMarket Mach 1.3.a Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "DateTime Local", 2 },
  { 3, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
miax_miaxoptions_topofmarket_mach_v1_3_a.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Miax MiaxOptions TopOfMarket Mach 1.3.a Element Dissection Options
show.structs = true
show.application_messages = true
show.headers = true
show.padding = false

-- Register Miax MiaxOptions TopOfMarket Mach 1.3.a Show Options
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_miax_miaxoptions_topofmarket_mach_v1_3_a.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")

omi_miax_miaxoptions_topofmarket_mach_v1_3_a.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_miax_miaxoptions_topofmarket_mach_v1_3_a.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_miax_miaxoptions_topofmarket_mach_v1_3_a.prefs.show_application_messages then
    show.application_messages = omi_miax_miaxoptions_topofmarket_mach_v1_3_a.prefs.show_application_messages
  end
  if show.headers ~= omi_miax_miaxoptions_topofmarket_mach_v1_3_a.prefs.show_headers then
    show.headers = omi_miax_miaxoptions_topofmarket_mach_v1_3_a.prefs.show_headers
  end
  if show.padding ~= omi_miax_miaxoptions_topofmarket_mach_v1_3_a.prefs.show_padding then
    show.padding = omi_miax_miaxoptions_topofmarket_mach_v1_3_a.prefs.show_padding
  end
  if show.structs ~= omi_miax_miaxoptions_topofmarket_mach_v1_3_a.prefs.show_structs then
    show.structs = omi_miax_miaxoptions_topofmarket_mach_v1_3_a.prefs.show_structs
  end
  if miax_miaxoptions_topofmarket_mach_v1_3_a.timestamp_format ~= omi_miax_miaxoptions_topofmarket_mach_v1_3_a.prefs.timestamp_format then
    miax_miaxoptions_topofmarket_mach_v1_3_a.timestamp_format = omi_miax_miaxoptions_topofmarket_mach_v1_3_a.prefs.timestamp_format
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
miax_miaxoptions_topofmarket_mach_v1_3_a.conversation = {}
miax_miaxoptions_topofmarket_mach_v1_3_a.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
miax_miaxoptions_topofmarket_mach_v1_3_a.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
miax_miaxoptions_topofmarket_mach_v1_3_a.conversation.data = function(packet)
  local key = miax_miaxoptions_topofmarket_mach_v1_3_a.conversation.key(packet)
  local data = miax_miaxoptions_topofmarket_mach_v1_3_a.conversation.flows[key]
  if data == nil then
    data = { seconds = { last = nil, frames = {} } }
    miax_miaxoptions_topofmarket_mach_v1_3_a.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
miax_miaxoptions_topofmarket_mach_v1_3_a.conversation.current = nil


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
-- Miax MiaxOptions TopOfMarket Mach 1.3.a Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Active On Miax: Indicates if this symbol is tradable on MIAX in the current session

miax_miaxoptions_topofmarket_mach_v1_3_a.active_on_miax = {}

-- Size: Active On Miax
miax_miaxoptions_topofmarket_mach_v1_3_a.active_on_miax.size = 1

-- Parse: Active On Miax
miax_miaxoptions_topofmarket_mach_v1_3_a.active_on_miax.parse = TvbRange.string

-- Display: Active On Miax
miax_miaxoptions_topofmarket_mach_v1_3_a.active_on_miax.labels = {
  ["A"] = "Active On Miax: Active (A)",
  ["I"] = "Active On Miax: Inactive (I)",
}

miax_miaxoptions_topofmarket_mach_v1_3_a.active_on_miax.display = function(value)
  return miax_miaxoptions_topofmarket_mach_v1_3_a.active_on_miax.labels[value] or "Active On Miax: Unknown("..value..")"
end

-- Dissect: Active On Miax
miax_miaxoptions_topofmarket_mach_v1_3_a.active_on_miax.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.active_on_miax.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.active_on_miax.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.active_on_miax.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.active_on_miax, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Call Or Put: Option Type

miax_miaxoptions_topofmarket_mach_v1_3_a.call_or_put = {}

-- Size: Call Or Put
miax_miaxoptions_topofmarket_mach_v1_3_a.call_or_put.size = 1

-- Parse: Call Or Put
miax_miaxoptions_topofmarket_mach_v1_3_a.call_or_put.parse = TvbRange.string

-- Display: Call Or Put
miax_miaxoptions_topofmarket_mach_v1_3_a.call_or_put.labels = {
  ["C"] = "Call Or Put: Call (C)",
  ["P"] = "Call Or Put: Put (P)",
}

miax_miaxoptions_topofmarket_mach_v1_3_a.call_or_put.display = function(value)
  return miax_miaxoptions_topofmarket_mach_v1_3_a.call_or_put.labels[value] or "Call Or Put: Unknown("..value..")"
end

-- Dissect: Call Or Put
miax_miaxoptions_topofmarket_mach_v1_3_a.call_or_put.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.call_or_put.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.call_or_put.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.call_or_put.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.call_or_put, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Closing Time: Expressed in HH:MM:SS format. Eg: 16:15:00

miax_miaxoptions_topofmarket_mach_v1_3_a.closing_time = {}

-- Size: Closing Time
miax_miaxoptions_topofmarket_mach_v1_3_a.closing_time.size = 8

-- Display: Closing Time
miax_miaxoptions_topofmarket_mach_v1_3_a.closing_time.display = function(value)
  return "Closing Time: "..value
end

-- Dissect: Closing Time
miax_miaxoptions_topofmarket_mach_v1_3_a.closing_time.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.closing_time.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.closing_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.closing_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Correction Number: Trade correction number. 0 for New trades. Greater than or equal to 0 for
-- trades resulting from corrections/adjustments.

miax_miaxoptions_topofmarket_mach_v1_3_a.correction_number = {}

-- Size: Correction Number
miax_miaxoptions_topofmarket_mach_v1_3_a.correction_number.size = 1

-- Parse: Correction Number
miax_miaxoptions_topofmarket_mach_v1_3_a.correction_number.parse = TvbRange.uint

-- Display: Correction Number
miax_miaxoptions_topofmarket_mach_v1_3_a.correction_number.display = function(value)
  return "Correction Number: "..value
end

-- Dissect: Correction Number
miax_miaxoptions_topofmarket_mach_v1_3_a.correction_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.correction_number.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.correction_number.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.correction_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.correction_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Id: When Event Type is “O”: always 0. When Event Type is “L” or “R”: Unique Event ID for
-- the current event.

miax_miaxoptions_topofmarket_mach_v1_3_a.event_id = {}

-- Size: Event Id
miax_miaxoptions_topofmarket_mach_v1_3_a.event_id.size = 4

-- Parse: Event Id
miax_miaxoptions_topofmarket_mach_v1_3_a.event_id.parse = TvbRange.le_uint

-- Display: Event Id
miax_miaxoptions_topofmarket_mach_v1_3_a.event_id.display = function(value)
  return "Event Id: "..value
end

-- Dissect: Event Id
miax_miaxoptions_topofmarket_mach_v1_3_a.event_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.event_id.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.event_id.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.event_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.event_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Type: Type of Event

miax_miaxoptions_topofmarket_mach_v1_3_a.event_type = {}

-- Size: Event Type
miax_miaxoptions_topofmarket_mach_v1_3_a.event_type.size = 1

-- Parse: Event Type
miax_miaxoptions_topofmarket_mach_v1_3_a.event_type.parse = TvbRange.string

-- Display: Event Type
miax_miaxoptions_topofmarket_mach_v1_3_a.event_type.labels = {
  ["L"] = "Event Type: Liquidity Refresh Mechanism (L)",
  ["O"] = "Event Type: Opening Reopening Imbalance Mechanism (O)",
  ["R"] = "Event Type: Route Mechanism (R)",
}

miax_miaxoptions_topofmarket_mach_v1_3_a.event_type.display = function(value)
  return miax_miaxoptions_topofmarket_mach_v1_3_a.event_type.labels[value] or "Event Type: Unknown("..value..")"
end

-- Dissect: Event Type
miax_miaxoptions_topofmarket_mach_v1_3_a.event_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.event_type.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.event_type.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.event_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.event_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Date: Expiration date of the option in YYYYMMDD format

miax_miaxoptions_topofmarket_mach_v1_3_a.expiration_date = {}

-- Size: Expiration Date
miax_miaxoptions_topofmarket_mach_v1_3_a.expiration_date.size = 8

-- Display: Expiration Date
miax_miaxoptions_topofmarket_mach_v1_3_a.expiration_date.display = function(value)
  if #value < 8 then
    return "Expiration Date: "..value
  end

  return "Expiration Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Expiration Date
miax_miaxoptions_topofmarket_mach_v1_3_a.expiration_date.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.expiration_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.expiration_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.expiration_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Imbalance Side: This is the side of the excess liquidity that is waiting to get matched. When
-- Event Type is “O”: Imbalance Side. When Event Type is “R”: Side that will be routed. When Event
-- Type is “L”: Side of oversized order initiating liquidity refresh.

miax_miaxoptions_topofmarket_mach_v1_3_a.imbalance_side = {}

-- Size: Imbalance Side
miax_miaxoptions_topofmarket_mach_v1_3_a.imbalance_side.size = 1

-- Parse: Imbalance Side
miax_miaxoptions_topofmarket_mach_v1_3_a.imbalance_side.parse = TvbRange.string

-- Display: Imbalance Side
miax_miaxoptions_topofmarket_mach_v1_3_a.imbalance_side.labels = {
  ["B"] = "Imbalance Side: Bid (B)",
  ["A"] = "Imbalance Side: Ask (A)",
}

miax_miaxoptions_topofmarket_mach_v1_3_a.imbalance_side.display = function(value)
  return miax_miaxoptions_topofmarket_mach_v1_3_a.imbalance_side.labels[value] or "Imbalance Side: Unknown("..value..")"
end

-- Dissect: Imbalance Side
miax_miaxoptions_topofmarket_mach_v1_3_a.imbalance_side.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.imbalance_side.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.imbalance_side.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.imbalance_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.imbalance_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Liquidity Acceptance Increment Indicator: This is the Minimum Price Variation for Quote/Order
-- acceptance as per MIAX rules

miax_miaxoptions_topofmarket_mach_v1_3_a.liquidity_acceptance_increment_indicator = {}

-- Size: Liquidity Acceptance Increment Indicator
miax_miaxoptions_topofmarket_mach_v1_3_a.liquidity_acceptance_increment_indicator.size = 1

-- Parse: Liquidity Acceptance Increment Indicator
miax_miaxoptions_topofmarket_mach_v1_3_a.liquidity_acceptance_increment_indicator.parse = TvbRange.string

-- Display: Liquidity Acceptance Increment Indicator
miax_miaxoptions_topofmarket_mach_v1_3_a.liquidity_acceptance_increment_indicator.labels = {
  ["P"] = "Liquidity Acceptance Increment Indicator: Penny (P)",
  ["N"] = "Liquidity Acceptance Increment Indicator: Penny Or Nickel (N)",
  ["D"] = "Liquidity Acceptance Increment Indicator: Nickel Or Dime (D)",
}

miax_miaxoptions_topofmarket_mach_v1_3_a.liquidity_acceptance_increment_indicator.display = function(value)
  return miax_miaxoptions_topofmarket_mach_v1_3_a.liquidity_acceptance_increment_indicator.labels[value] or "Liquidity Acceptance Increment Indicator: Unknown("..value..")"
end

-- Dissect: Liquidity Acceptance Increment Indicator
miax_miaxoptions_topofmarket_mach_v1_3_a.liquidity_acceptance_increment_indicator.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.liquidity_acceptance_increment_indicator.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.liquidity_acceptance_increment_indicator.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.liquidity_acceptance_increment_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.liquidity_acceptance_increment_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Long Term Option: “Y” = Far month expiration, “N” = Near month expiration (as defined by MIAX
-- rules)

miax_miaxoptions_topofmarket_mach_v1_3_a.long_term_option = {}

-- Size: Long Term Option
miax_miaxoptions_topofmarket_mach_v1_3_a.long_term_option.size = 1

-- Parse: Long Term Option
miax_miaxoptions_topofmarket_mach_v1_3_a.long_term_option.parse = TvbRange.string

-- Display: Long Term Option
miax_miaxoptions_topofmarket_mach_v1_3_a.long_term_option.labels = {
  ["Y"] = "Long Term Option: Far Month Expiration (Y)",
  ["N"] = "Long Term Option: Near Month Expiration (N)",
}

miax_miaxoptions_topofmarket_mach_v1_3_a.long_term_option.display = function(value)
  return miax_miaxoptions_topofmarket_mach_v1_3_a.long_term_option.labels[value] or "Long Term Option: Unknown("..value..")"
end

-- Dissect: Long Term Option
miax_miaxoptions_topofmarket_mach_v1_3_a.long_term_option.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.long_term_option.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.long_term_option.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.long_term_option.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.long_term_option, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mbbo Condition: MBBO Condition Values

miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_condition = {}

-- Size: Mbbo Condition
miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_condition.size = 1

-- Parse: Mbbo Condition
miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_condition.parse = TvbRange.string

-- Display: Mbbo Condition
miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_condition.labels = {
  ["A"] = "Mbbo Condition: Regular (A)",
  ["B"] = "Mbbo Condition: Public Customer Interest (B)",
  ["C"] = "Mbbo Condition: Not Firm (C)",
  ["R"] = "Mbbo Condition: Reserved (R)",
  ["T"] = "Mbbo Condition: Trading Halt (T)",
}

miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_condition.display = function(value)
  return miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_condition.labels[value] or "Mbbo Condition: Unknown("..value..")"
end

-- Dissect: Mbbo Condition
miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_condition.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_condition.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_condition.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.mbbo_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mbbo Price 2: MIAX Best price at the time stated in Timestamp and side specified in Message Type

miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_price_2 = {}

-- Size: Mbbo Price 2
miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_price_2.size = 2

-- Parse: Mbbo Price 2
miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_price_2.parse = TvbRange.le_uint

-- Display: Mbbo Price 2
miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_price_2.display = function(value)
  return "Mbbo Price 2: "..value
end

-- Translate: Mbbo Price 2
miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_price_2.translate = function(raw)
  return raw/100
end

-- Dissect: Mbbo Price 2
miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_price_2.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_price_2.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_price_2.parse(range)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_price_2.translate(raw)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_price_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.mbbo_price_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mbbo Price 4: MIAX Best price at the time stated in Timestamp and side specified in Message Type

miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_price_4 = {}

-- Size: Mbbo Price 4
miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_price_4.size = 4

-- Parse: Mbbo Price 4
miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_price_4.parse = TvbRange.le_uint

-- Display: Mbbo Price 4
miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_price_4.display = function(value)
  return "Mbbo Price 4: "..value
end

-- Translate: Mbbo Price 4
miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_price_4.translate = function(raw)
  return raw/10000
end

-- Dissect: Mbbo Price 4
miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_price_4.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_price_4.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_price_4.parse(range)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_price_4.translate(raw)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_price_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.mbbo_price_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mbbo Size 2: Aggregate size at MIAX Best Price at the time stated in Timestamp and side specified
-- in Message Type

miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_size_2 = {}

-- Size: Mbbo Size 2
miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_size_2.size = 2

-- Parse: Mbbo Size 2
miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_size_2.parse = TvbRange.le_uint

-- Display: Mbbo Size 2
miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_size_2.display = function(value)
  return "Mbbo Size 2: "..value
end

-- Dissect: Mbbo Size 2
miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_size_2.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_size_2.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_size_2.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_size_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.mbbo_size_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mbbo Size 4: Aggregate size at MIAX Best Price at the time stated in Timestamp and side specified
-- in Message Type

miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_size_4 = {}

-- Size: Mbbo Size 4
miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_size_4.size = 4

-- Parse: Mbbo Size 4
miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_size_4.parse = TvbRange.le_uint

-- Display: Mbbo Size 4
miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_size_4.display = function(value)
  return "Mbbo Size 4: "..value
end

-- Dissect: Mbbo Size 4
miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_size_4.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_size_4.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_size_4.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_size_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.mbbo_size_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

miax_miaxoptions_topofmarket_mach_v1_3_a.message_type = {}

-- Size: Message Type
miax_miaxoptions_topofmarket_mach_v1_3_a.message_type.size = 1

-- Parse: Message Type
miax_miaxoptions_topofmarket_mach_v1_3_a.message_type.parse = TvbRange.string

-- Display: Message Type
miax_miaxoptions_topofmarket_mach_v1_3_a.message_type.labels = {
  ["1"] = "Message Type: System Time Message (1)",
  ["P"] = "Message Type: Series Update Message (P)",
  ["S"] = "Message Type: System State Message (S)",
  ["B"] = "Message Type: Top Of Market Bid Compact Message (B)",
  ["O"] = "Message Type: Top Of Market Offer Compact Message (O)",
  ["W"] = "Message Type: Top Of Market Bid Wide Message (W)",
  ["A"] = "Message Type: Top Of Market Offer Wide Message (A)",
  ["T"] = "Message Type: Last Sale Message (T)",
  ["X"] = "Message Type: Trade Cancel Message (X)",
  ["L"] = "Message Type: Liquidity Seeking Event Notification Message (L)",
}

miax_miaxoptions_topofmarket_mach_v1_3_a.message_type.display = function(value)
  return miax_miaxoptions_topofmarket_mach_v1_3_a.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
miax_miaxoptions_topofmarket_mach_v1_3_a.message_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.message_type.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.message_type.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Miax Bbo Posting Increment Indicator: This is the Minimum Price Variation as agreed to by the
-- Options industry (penny pilot program) and as published by MIAX

miax_miaxoptions_topofmarket_mach_v1_3_a.miax_bbo_posting_increment_indicator = {}

-- Size: Miax Bbo Posting Increment Indicator
miax_miaxoptions_topofmarket_mach_v1_3_a.miax_bbo_posting_increment_indicator.size = 1

-- Parse: Miax Bbo Posting Increment Indicator
miax_miaxoptions_topofmarket_mach_v1_3_a.miax_bbo_posting_increment_indicator.parse = TvbRange.string

-- Display: Miax Bbo Posting Increment Indicator
miax_miaxoptions_topofmarket_mach_v1_3_a.miax_bbo_posting_increment_indicator.labels = {
  ["P"] = "Miax Bbo Posting Increment Indicator: Penny (P)",
  ["N"] = "Miax Bbo Posting Increment Indicator: Penny Or Nickel (N)",
  ["D"] = "Miax Bbo Posting Increment Indicator: Nickel Or Dime (D)",
}

miax_miaxoptions_topofmarket_mach_v1_3_a.miax_bbo_posting_increment_indicator.display = function(value)
  return miax_miaxoptions_topofmarket_mach_v1_3_a.miax_bbo_posting_increment_indicator.labels[value] or "Miax Bbo Posting Increment Indicator: Unknown("..value..")"
end

-- Dissect: Miax Bbo Posting Increment Indicator
miax_miaxoptions_topofmarket_mach_v1_3_a.miax_bbo_posting_increment_indicator.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.miax_bbo_posting_increment_indicator.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.miax_bbo_posting_increment_indicator.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.miax_bbo_posting_increment_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.miax_bbo_posting_increment_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nanoseconds: Time at which this product is added/updated on MIAX system today.

miax_miaxoptions_topofmarket_mach_v1_3_a.nanoseconds = {}

-- Size: Nanoseconds
miax_miaxoptions_topofmarket_mach_v1_3_a.nanoseconds.size = 4

-- Parse: Nanoseconds
miax_miaxoptions_topofmarket_mach_v1_3_a.nanoseconds.parse = TvbRange.le_uint

-- Display: Nanoseconds
miax_miaxoptions_topofmarket_mach_v1_3_a.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
miax_miaxoptions_topofmarket_mach_v1_3_a.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.nanoseconds.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.nanoseconds.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Opening Time: Expressed in HH:MM:SS format. Eg: 09:30:00

miax_miaxoptions_topofmarket_mach_v1_3_a.opening_time = {}

-- Size: Opening Time
miax_miaxoptions_topofmarket_mach_v1_3_a.opening_time.size = 8

-- Display: Opening Time
miax_miaxoptions_topofmarket_mach_v1_3_a.opening_time.display = function(value)
  return "Opening Time: "..value
end

-- Dissect: Opening Time
miax_miaxoptions_topofmarket_mach_v1_3_a.opening_time.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.opening_time.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.opening_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.opening_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Opening Underlying Market Code: Options opening will be triggered on receipt of Opening
-- quote/trade from this Underlying market:

miax_miaxoptions_topofmarket_mach_v1_3_a.opening_underlying_market_code = {}

-- Size: Opening Underlying Market Code
miax_miaxoptions_topofmarket_mach_v1_3_a.opening_underlying_market_code.size = 1

-- Parse: Opening Underlying Market Code
miax_miaxoptions_topofmarket_mach_v1_3_a.opening_underlying_market_code.parse = TvbRange.string

-- Display: Opening Underlying Market Code
miax_miaxoptions_topofmarket_mach_v1_3_a.opening_underlying_market_code.labels = {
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
  ["X"] = "Opening Underlying Market Code: Nasdaq Omx Phlx (X)",
  ["Y"] = "Opening Underlying Market Code: Bats Y (Y)",
  ["Z"] = "Opening Underlying Market Code: Bats (Z)",
}

miax_miaxoptions_topofmarket_mach_v1_3_a.opening_underlying_market_code.display = function(value)
  return miax_miaxoptions_topofmarket_mach_v1_3_a.opening_underlying_market_code.labels[value] or "Opening Underlying Market Code: Unknown("..value..")"
end

-- Dissect: Opening Underlying Market Code
miax_miaxoptions_topofmarket_mach_v1_3_a.opening_underlying_market_code.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.opening_underlying_market_code.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.opening_underlying_market_code.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.opening_underlying_market_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.opening_underlying_market_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Length: Length of the packet, including the header and application data

miax_miaxoptions_topofmarket_mach_v1_3_a.packet_length = {}

-- Size: Packet Length
miax_miaxoptions_topofmarket_mach_v1_3_a.packet_length.size = 2

-- Parse: Packet Length
miax_miaxoptions_topofmarket_mach_v1_3_a.packet_length.parse = TvbRange.le_uint

-- Display: Packet Length
miax_miaxoptions_topofmarket_mach_v1_3_a.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
miax_miaxoptions_topofmarket_mach_v1_3_a.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.packet_length.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.packet_length.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.packet_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Type: Mach protocol packet type

miax_miaxoptions_topofmarket_mach_v1_3_a.packet_type = {}

-- Size: Packet Type
miax_miaxoptions_topofmarket_mach_v1_3_a.packet_type.size = 1

-- Parse: Packet Type
miax_miaxoptions_topofmarket_mach_v1_3_a.packet_type.parse = TvbRange.uint

-- Display: Packet Type
miax_miaxoptions_topofmarket_mach_v1_3_a.packet_type.labels = {
  [0] = "Packet Type: Heartbeat (0)",
  [1] = "Packet Type: Start Of Session (1)",
  [2] = "Packet Type: End Of Session (2)",
  [3] = "Packet Type: Application Message (3)",
}

miax_miaxoptions_topofmarket_mach_v1_3_a.packet_type.display = function(value)
  return miax_miaxoptions_topofmarket_mach_v1_3_a.packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Packet Type
miax_miaxoptions_topofmarket_mach_v1_3_a.packet_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.packet_type.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.packet_type.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Current price of the Event. Usage: Please refer to Appendix D for details.

miax_miaxoptions_topofmarket_mach_v1_3_a.price = {}

-- Size: Price
miax_miaxoptions_topofmarket_mach_v1_3_a.price.size = 4

-- Parse: Price
miax_miaxoptions_topofmarket_mach_v1_3_a.price.parse = TvbRange.le_uint

-- Display: Price
miax_miaxoptions_topofmarket_mach_v1_3_a.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
miax_miaxoptions_topofmarket_mach_v1_3_a.price.translate = function(raw)
  return raw/10000
end

-- Dissect: Price
miax_miaxoptions_topofmarket_mach_v1_3_a.price.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.price.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_topofmarket_mach_v1_3_a.price.parse(range)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.price.translate(raw)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Priority Quote Width: Maximum allowable width for a quote for this Option during regular trading
-- in order to be considered as Priority Quote. 0 when Priority Quote Width is not applicable.

miax_miaxoptions_topofmarket_mach_v1_3_a.priority_quote_width = {}

-- Size: Priority Quote Width
miax_miaxoptions_topofmarket_mach_v1_3_a.priority_quote_width.size = 4

-- Parse: Priority Quote Width
miax_miaxoptions_topofmarket_mach_v1_3_a.priority_quote_width.parse = TvbRange.le_uint

-- Display: Priority Quote Width
miax_miaxoptions_topofmarket_mach_v1_3_a.priority_quote_width.display = function(value)
  return "Priority Quote Width: "..value
end

-- Translate: Priority Quote Width
miax_miaxoptions_topofmarket_mach_v1_3_a.priority_quote_width.translate = function(raw)
  return raw/10000
end

-- Dissect: Priority Quote Width
miax_miaxoptions_topofmarket_mach_v1_3_a.priority_quote_width.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.priority_quote_width.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_topofmarket_mach_v1_3_a.priority_quote_width.parse(range)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.priority_quote_width.translate(raw)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.priority_quote_width.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.priority_quote_width, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Id: MIAX Product ID mapped to a given option. It is assigned per trading session and is
-- valid for that session.

miax_miaxoptions_topofmarket_mach_v1_3_a.product_id = {}

-- Size: Product Id
miax_miaxoptions_topofmarket_mach_v1_3_a.product_id.size = 4

-- Parse: Product Id
miax_miaxoptions_topofmarket_mach_v1_3_a.product_id.parse = TvbRange.le_uint

-- Display: Product Id
miax_miaxoptions_topofmarket_mach_v1_3_a.product_id.display = function(value)
  return "Product Id: "..value
end

-- Dissect: Product Id
miax_miaxoptions_topofmarket_mach_v1_3_a.product_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.product_id.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.product_id.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.product_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.product_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity 1: When Event Type is “O”, “L” or “R”: MatchQty - Number of contracts ready to be
-- matched (both buyers and sellers already present). Other Event Types: 0 (zero)

miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_1 = {}

-- Size: Quantity 1
miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_1.size = 4

-- Parse: Quantity 1
miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_1.parse = TvbRange.le_uint

-- Display: Quantity 1
miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_1.display = function(value)
  return "Quantity 1: "..value
end

-- Dissect: Quantity 1
miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_1.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_1.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_1.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.quantity_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity 2: When Event Type is “O”, “L” or “R”: Routable Quantity. Number of contracts that may
-- be routed. Other Event Types: 0 (zero)

miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_2 = {}

-- Size: Quantity 2
miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_2.size = 4

-- Parse: Quantity 2
miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_2.parse = TvbRange.le_uint

-- Display: Quantity 2
miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_2.display = function(value)
  return "Quantity 2: "..value
end

-- Dissect: Quantity 2
miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_2.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_2.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_2.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.quantity_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity 3: When Event Type is “O”, “L” or “R”: Imbalance Quantity. Number of contracts on the
-- Imbalance Side that cannot be matched. Other Event Types: 0 (zero)

miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_3 = {}

-- Size: Quantity 3
miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_3.size = 4

-- Parse: Quantity 3
miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_3.parse = TvbRange.le_uint

-- Display: Quantity 3
miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_3.display = function(value)
  return "Quantity 3: "..value
end

-- Dissect: Quantity 3
miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_3.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_3.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_3.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.quantity_3, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity 4: When Event Type is “O”, “L” or “R”: Must Fill Quantity. Number of contracts, on the
-- provided Side, that must be matched at the provided Price. These contracts are crossing the
-- provided Price and MIAX is seeking liquidity for these contracts. Other Event Types: 0 (zero)

miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_4 = {}

-- Size: Quantity 4
miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_4.size = 4

-- Parse: Quantity 4
miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_4.parse = TvbRange.le_uint

-- Display: Quantity 4
miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_4.display = function(value)
  return "Quantity 4: "..value
end

-- Dissect: Quantity 4
miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_4.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_4.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_4.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.quantity_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Correction Number: Correction Number of the trade that was just corrected/adjusted. 0
-- for new trades.

miax_miaxoptions_topofmarket_mach_v1_3_a.reference_correction_number = {}

-- Size: Reference Correction Number
miax_miaxoptions_topofmarket_mach_v1_3_a.reference_correction_number.size = 1

-- Parse: Reference Correction Number
miax_miaxoptions_topofmarket_mach_v1_3_a.reference_correction_number.parse = TvbRange.uint

-- Display: Reference Correction Number
miax_miaxoptions_topofmarket_mach_v1_3_a.reference_correction_number.display = function(value)
  return "Reference Correction Number: "..value
end

-- Dissect: Reference Correction Number
miax_miaxoptions_topofmarket_mach_v1_3_a.reference_correction_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.reference_correction_number.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.reference_correction_number.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.reference_correction_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.reference_correction_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Trade Id: 0 (zero) if new trade. Trade ID of the original trade if this trade
-- originated as a correction of the original trade.

miax_miaxoptions_topofmarket_mach_v1_3_a.reference_trade_id = {}

-- Size: Reference Trade Id
miax_miaxoptions_topofmarket_mach_v1_3_a.reference_trade_id.size = 4

-- Parse: Reference Trade Id
miax_miaxoptions_topofmarket_mach_v1_3_a.reference_trade_id.parse = TvbRange.le_uint

-- Display: Reference Trade Id
miax_miaxoptions_topofmarket_mach_v1_3_a.reference_trade_id.display = function(value)
  return "Reference Trade Id: "..value
end

-- Dissect: Reference Trade Id
miax_miaxoptions_topofmarket_mach_v1_3_a.reference_trade_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.reference_trade_id.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.reference_trade_id.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.reference_trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.reference_trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 12: Reserved for future use.

miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_12 = {}

-- Size: Reserved 12
miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_12.size = 12

-- Parse: Reserved 12
miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_12.parse = TvbRange.bytes

-- Display: Reserved 12
miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_12.display = function(value)
  return "Reserved 12: "..value
end

-- Dissect: Reserved 12
miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_12.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_12.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_12.parse(range):tohex(false, " ")
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_12.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.reserved_12, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 2: Reserved for future use

miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_2 = {}

-- Size: Reserved 2
miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_2.size = 2

-- Parse: Reserved 2
miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_2.parse = TvbRange.bytes

-- Display: Reserved 2
miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_2.display = function(value)
  return "Reserved 2: "..value
end

-- Dissect: Reserved 2
miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_2.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_2.parse(range):tohex(false, " ")
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.reserved_2, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 4: Reserved for future use

miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_4 = {}

-- Size: Reserved 4
miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_4.size = 4

-- Parse: Reserved 4
miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_4.parse = TvbRange.bytes

-- Display: Reserved 4
miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_4.display = function(value)
  return "Reserved 4: "..value
end

-- Dissect: Reserved 4
miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_4.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_4.parse(range):tohex(false, " ")
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.reserved_4, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 8: Reserved for future use

miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_8 = {}

-- Size: Reserved 8
miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_8.size = 8

-- Parse: Reserved 8
miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_8.parse = TvbRange.bytes

-- Display: Reserved 8
miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_8.display = function(value)
  return "Reserved 8: "..value
end

-- Dissect: Reserved 8
miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_8.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_8.parse(range):tohex(false, " ")
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.reserved_8, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Restricted Option: Restricted Option value

miax_miaxoptions_topofmarket_mach_v1_3_a.restricted_option = {}

-- Size: Restricted Option
miax_miaxoptions_topofmarket_mach_v1_3_a.restricted_option.size = 1

-- Parse: Restricted Option
miax_miaxoptions_topofmarket_mach_v1_3_a.restricted_option.parse = TvbRange.string

-- Display: Restricted Option
miax_miaxoptions_topofmarket_mach_v1_3_a.restricted_option.labels = {
  ["Y"] = "Restricted Option: Accept Position Closing (Y)",
  ["N"] = "Restricted Option: Accept Open And Close (N)",
}

miax_miaxoptions_topofmarket_mach_v1_3_a.restricted_option.display = function(value)
  return miax_miaxoptions_topofmarket_mach_v1_3_a.restricted_option.labels[value] or "Restricted Option: Unknown("..value..")"
end

-- Dissect: Restricted Option
miax_miaxoptions_topofmarket_mach_v1_3_a.restricted_option.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.restricted_option.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.restricted_option.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.restricted_option.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.restricted_option, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Seconds: Seconds part of the time that applies to all messages that gets disseminated until this
-- message gets sent again.

miax_miaxoptions_topofmarket_mach_v1_3_a.seconds = {}

-- Size: Seconds
miax_miaxoptions_topofmarket_mach_v1_3_a.seconds.size = 4

-- Parse: Seconds
miax_miaxoptions_topofmarket_mach_v1_3_a.seconds.parse = TvbRange.le_uint

-- Store: Seconds
miax_miaxoptions_topofmarket_mach_v1_3_a.seconds.current = nil

-- Generated: Seconds
miax_miaxoptions_topofmarket_mach_v1_3_a.seconds.generated = function(value, range, packet, parent)
  -- The preference picks the field declared in its time base
  local field = omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.seconds
  if miax_miaxoptions_topofmarket_mach_v1_3_a.timestamp_format == 3 then field = omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.seconds_utc end
  local seconds = tree.add(parent, field, range, NSTime.new(value, 0))
  tree.set_generated(seconds)
end

-- Dissect: Seconds
miax_miaxoptions_topofmarket_mach_v1_3_a.seconds.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.seconds.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.seconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.seconds
  if miax_miaxoptions_topofmarket_mach_v1_3_a.timestamp_format == 3 then field = omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.seconds_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol: Option Security Symbol

miax_miaxoptions_topofmarket_mach_v1_3_a.security_symbol = {}

-- Size: Security Symbol
miax_miaxoptions_topofmarket_mach_v1_3_a.security_symbol.size = 6

-- Display: Security Symbol
miax_miaxoptions_topofmarket_mach_v1_3_a.security_symbol.display = function(value)
  return "Security Symbol: "..value
end

-- Dissect: Security Symbol
miax_miaxoptions_topofmarket_mach_v1_3_a.security_symbol.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.security_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.security_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.security_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of this data packet

miax_miaxoptions_topofmarket_mach_v1_3_a.sequence_number = {}

-- Size: Sequence Number
miax_miaxoptions_topofmarket_mach_v1_3_a.sequence_number.size = 8

-- Parse: Sequence Number
miax_miaxoptions_topofmarket_mach_v1_3_a.sequence_number.parse = TvbRange.le_uint64

-- Display: Sequence Number
miax_miaxoptions_topofmarket_mach_v1_3_a.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
miax_miaxoptions_topofmarket_mach_v1_3_a.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.sequence_number.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.sequence_number.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Id: MIAX assigned ID for the current trading session

miax_miaxoptions_topofmarket_mach_v1_3_a.session_id = {}

-- Size: Session Id
miax_miaxoptions_topofmarket_mach_v1_3_a.session_id.size = 4

-- Parse: Session Id
miax_miaxoptions_topofmarket_mach_v1_3_a.session_id.parse = TvbRange.le_uint

-- Display: Session Id
miax_miaxoptions_topofmarket_mach_v1_3_a.session_id.display = function(value)
  return "Session Id: "..value
end

-- Dissect: Session Id
miax_miaxoptions_topofmarket_mach_v1_3_a.session_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.session_id.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.session_id.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.session_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Number: The Session this packet was generated from

miax_miaxoptions_topofmarket_mach_v1_3_a.session_number = {}

-- Size: Session Number
miax_miaxoptions_topofmarket_mach_v1_3_a.session_number.size = 1

-- Parse: Session Number
miax_miaxoptions_topofmarket_mach_v1_3_a.session_number.parse = TvbRange.uint

-- Display: Session Number
miax_miaxoptions_topofmarket_mach_v1_3_a.session_number.display = function(value)
  return "Session Number: "..value
end

-- Dissect: Session Number
miax_miaxoptions_topofmarket_mach_v1_3_a.session_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.session_number.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.session_number.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.session_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.session_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price: Explicit strike price of the option. Refer to data types for field processing notes

miax_miaxoptions_topofmarket_mach_v1_3_a.strike_price = {}

-- Size: Strike Price
miax_miaxoptions_topofmarket_mach_v1_3_a.strike_price.size = 4

-- Parse: Strike Price
miax_miaxoptions_topofmarket_mach_v1_3_a.strike_price.parse = TvbRange.le_uint

-- Display: Strike Price
miax_miaxoptions_topofmarket_mach_v1_3_a.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Translate: Strike Price
miax_miaxoptions_topofmarket_mach_v1_3_a.strike_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Strike Price
miax_miaxoptions_topofmarket_mach_v1_3_a.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.strike_price.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_topofmarket_mach_v1_3_a.strike_price.parse(range)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.strike_price.translate(raw)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- System Status: Current system status

miax_miaxoptions_topofmarket_mach_v1_3_a.system_status = {}

-- Size: System Status
miax_miaxoptions_topofmarket_mach_v1_3_a.system_status.size = 1

-- Parse: System Status
miax_miaxoptions_topofmarket_mach_v1_3_a.system_status.parse = TvbRange.string

-- Display: System Status
miax_miaxoptions_topofmarket_mach_v1_3_a.system_status.labels = {
  ["S"] = "System Status: Start Of System Hours (S)",
  ["C"] = "System Status: End Of System Hours (C)",
  ["1"] = "System Status: Start Test Session (1)",
  ["2"] = "System Status: End Of Test Session (2)",
}

miax_miaxoptions_topofmarket_mach_v1_3_a.system_status.display = function(value)
  return miax_miaxoptions_topofmarket_mach_v1_3_a.system_status.labels[value] or "System Status: Unknown("..value..")"
end

-- Dissect: System Status
miax_miaxoptions_topofmarket_mach_v1_3_a.system_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.system_status.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.system_status.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.system_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.system_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- To M Version: Eg: ToM01.01

miax_miaxoptions_topofmarket_mach_v1_3_a.to_m_version = {}

-- Size: To M Version
miax_miaxoptions_topofmarket_mach_v1_3_a.to_m_version.size = 8

-- Display: To M Version
miax_miaxoptions_topofmarket_mach_v1_3_a.to_m_version.display = function(value)
  return "To M Version: "..value
end

-- Dissect: To M Version
miax_miaxoptions_topofmarket_mach_v1_3_a.to_m_version.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.to_m_version.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.to_m_version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.to_m_version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Condition: Trade Condition Value

miax_miaxoptions_topofmarket_mach_v1_3_a.trade_condition = {}

-- Size: Trade Condition
miax_miaxoptions_topofmarket_mach_v1_3_a.trade_condition.size = 1

-- Parse: Trade Condition
miax_miaxoptions_topofmarket_mach_v1_3_a.trade_condition.parse = TvbRange.string

-- Display: Trade Condition
miax_miaxoptions_topofmarket_mach_v1_3_a.trade_condition.display = function(value)
  if value == " " then
    return "Trade Condition: Regular (<whitespace>)"
  end
  if value == "A" then
    return "Trade Condition: Cancel Of Trade Previously Reported Other Than As The Last Or Opening (A)"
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
miax_miaxoptions_topofmarket_mach_v1_3_a.trade_condition.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.trade_condition.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.trade_condition.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.trade_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.trade_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Id: Unique Trade ID assigned to every Trade.

miax_miaxoptions_topofmarket_mach_v1_3_a.trade_id = {}

-- Size: Trade Id
miax_miaxoptions_topofmarket_mach_v1_3_a.trade_id.size = 4

-- Parse: Trade Id
miax_miaxoptions_topofmarket_mach_v1_3_a.trade_id.parse = TvbRange.le_uint

-- Display: Trade Id
miax_miaxoptions_topofmarket_mach_v1_3_a.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
miax_miaxoptions_topofmarket_mach_v1_3_a.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.trade_id.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.trade_id.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Price: Price at which this product traded

miax_miaxoptions_topofmarket_mach_v1_3_a.trade_price = {}

-- Size: Trade Price
miax_miaxoptions_topofmarket_mach_v1_3_a.trade_price.size = 4

-- Parse: Trade Price
miax_miaxoptions_topofmarket_mach_v1_3_a.trade_price.parse = TvbRange.le_uint

-- Display: Trade Price
miax_miaxoptions_topofmarket_mach_v1_3_a.trade_price.display = function(value)
  return "Trade Price: "..value
end

-- Translate: Trade Price
miax_miaxoptions_topofmarket_mach_v1_3_a.trade_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Trade Price
miax_miaxoptions_topofmarket_mach_v1_3_a.trade_price.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.trade_price.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_topofmarket_mach_v1_3_a.trade_price.parse(range)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.trade_price.translate(raw)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Size: Number of contracts executed in this trade

miax_miaxoptions_topofmarket_mach_v1_3_a.trade_size = {}

-- Size: Trade Size
miax_miaxoptions_topofmarket_mach_v1_3_a.trade_size.size = 4

-- Parse: Trade Size
miax_miaxoptions_topofmarket_mach_v1_3_a.trade_size.parse = TvbRange.le_uint

-- Display: Trade Size
miax_miaxoptions_topofmarket_mach_v1_3_a.trade_size.display = function(value)
  return "Trade Size: "..value
end

-- Dissect: Trade Size
miax_miaxoptions_topofmarket_mach_v1_3_a.trade_size.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.trade_size.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.trade_size.parse(range)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.trade_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.trade_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Symbol: Stock Symbol for the option.

miax_miaxoptions_topofmarket_mach_v1_3_a.underlying_symbol = {}

-- Size: Underlying Symbol
miax_miaxoptions_topofmarket_mach_v1_3_a.underlying_symbol.size = 11

-- Display: Underlying Symbol
miax_miaxoptions_topofmarket_mach_v1_3_a.underlying_symbol.display = function(value)
  return "Underlying Symbol: "..value
end

-- Dissect: Underlying Symbol
miax_miaxoptions_topofmarket_mach_v1_3_a.underlying_symbol.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.underlying_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.underlying_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.underlying_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp

miax_miaxoptions_topofmarket_mach_v1_3_a.timestamp = {}

-- Translate: Timestamp
miax_miaxoptions_topofmarket_mach_v1_3_a.timestamp.translate = function(nanoseconds, stored_seconds)
  return UInt64.new(stored_seconds) * 1000000000 + nanoseconds
end

-- Display: Timestamp
miax_miaxoptions_topofmarket_mach_v1_3_a.timestamp.display = function(nanoseconds, stored_seconds)
  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_seconds + math.floor(nanoseconds / 1000000000)
  local fraction = nanoseconds % 1000000000

  local format = miax_miaxoptions_topofmarket_mach_v1_3_a.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Timestamp: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
miax_miaxoptions_topofmarket_mach_v1_3_a.timestamp.composite = function(buffer, offset, stored_seconds, packet, parent)
  local length = miax_miaxoptions_topofmarket_mach_v1_3_a.nanoseconds.size
  local range = buffer(offset, length)
  local nanoseconds = range:le_uint()
  local value = miax_miaxoptions_topofmarket_mach_v1_3_a.timestamp.translate(nanoseconds, stored_seconds)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.timestamp.display(nanoseconds, stored_seconds, packet)
  parent = tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.timestamp, range, value, display)

  miax_miaxoptions_topofmarket_mach_v1_3_a.seconds.generated(stored_seconds, range, packet, parent)

  display = miax_miaxoptions_topofmarket_mach_v1_3_a.nanoseconds.display(nanoseconds)
  tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.nanoseconds, range, nanoseconds, display)

  return offset + length, value
end

-- Dissect: Timestamp
miax_miaxoptions_topofmarket_mach_v1_3_a.timestamp.dissect = function(buffer, offset, packet, parent)
  if miax_miaxoptions_topofmarket_mach_v1_3_a.timestamp_format ~= 0 then
    local stored_seconds = miax_miaxoptions_topofmarket_mach_v1_3_a.seconds.current

    if stored_seconds ~= nil then
      return miax_miaxoptions_topofmarket_mach_v1_3_a.timestamp.composite(buffer, offset, stored_seconds, packet, parent)
    end
  end

  return miax_miaxoptions_topofmarket_mach_v1_3_a.nanoseconds.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Miax MiaxOptions TopOfMarket Mach 1.3.a
-----------------------------------------------------------------------

-- ***********************************************************************
-- Liquidity Seeking Event Notification Message: This is the message format that will be used to
-- disseminate information each time a Liquidity seeking event (defined in Event Type field below)
-- starts at MIAX.

miax_miaxoptions_topofmarket_mach_v1_3_a.liquidity_seeking_event_notification_message = {}

-- Size: Liquidity Seeking Event Notification Message
miax_miaxoptions_topofmarket_mach_v1_3_a.liquidity_seeking_event_notification_message.size =
  miax_miaxoptions_topofmarket_mach_v1_3_a.nanoseconds.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.product_id.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.event_type.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.event_id.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.price.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.imbalance_side.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_1.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_2.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_3.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_4.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_12.size

-- Display: Liquidity Seeking Event Notification Message
miax_miaxoptions_topofmarket_mach_v1_3_a.liquidity_seeking_event_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Liquidity Seeking Event Notification Message
miax_miaxoptions_topofmarket_mach_v1_3_a.liquidity_seeking_event_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_topofmarket_mach_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_miaxoptions_topofmarket_mach_v1_3_a.product_id.dissect(buffer, index, packet, parent)

  -- Event Type: Alphanumeric
  index, event_type = miax_miaxoptions_topofmarket_mach_v1_3_a.event_type.dissect(buffer, index, packet, parent)

  -- Event Id: BinaryU
  index, event_id = miax_miaxoptions_topofmarket_mach_v1_3_a.event_id.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrc4U
  index, price = miax_miaxoptions_topofmarket_mach_v1_3_a.price.dissect(buffer, index, packet, parent)

  -- Imbalance Side: Alphanumeric
  index, imbalance_side = miax_miaxoptions_topofmarket_mach_v1_3_a.imbalance_side.dissect(buffer, index, packet, parent)

  -- Quantity 1: BinaryU
  index, quantity_1 = miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_1.dissect(buffer, index, packet, parent)

  -- Quantity 2: BinaryU
  index, quantity_2 = miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_2.dissect(buffer, index, packet, parent)

  -- Quantity 3: BinaryU
  index, quantity_3 = miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_3.dissect(buffer, index, packet, parent)

  -- Quantity 4: BinaryU
  index, quantity_4 = miax_miaxoptions_topofmarket_mach_v1_3_a.quantity_4.dissect(buffer, index, packet, parent)

  -- Reserved 12: BinaryU
  if show.padding then
    index, reserved_12 = miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_12.dissect(buffer, index, packet, parent)
  else
    index = index + miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_12.size
  end

  return index
end

-- Dissect: Liquidity Seeking Event Notification Message
miax_miaxoptions_topofmarket_mach_v1_3_a.liquidity_seeking_event_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.liquidity_seeking_event_notification_message, buffer(offset, 0))
    local index = miax_miaxoptions_topofmarket_mach_v1_3_a.liquidity_seeking_event_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_topofmarket_mach_v1_3_a.liquidity_seeking_event_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_topofmarket_mach_v1_3_a.liquidity_seeking_event_notification_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Cancel Message: This is the message format that will be used to disseminate canceled Trades
-- that are resulting from Trade cancellations or corrections on MIAX during the current trading
-- session

miax_miaxoptions_topofmarket_mach_v1_3_a.trade_cancel_message = {}

-- Size: Trade Cancel Message
miax_miaxoptions_topofmarket_mach_v1_3_a.trade_cancel_message.size =
  miax_miaxoptions_topofmarket_mach_v1_3_a.nanoseconds.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.product_id.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.trade_id.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.correction_number.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.trade_price.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.trade_size.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.trade_condition.size

-- Display: Trade Cancel Message
miax_miaxoptions_topofmarket_mach_v1_3_a.trade_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Cancel Message
miax_miaxoptions_topofmarket_mach_v1_3_a.trade_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_topofmarket_mach_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_miaxoptions_topofmarket_mach_v1_3_a.product_id.dissect(buffer, index, packet, parent)

  -- Trade Id: BinaryU
  index, trade_id = miax_miaxoptions_topofmarket_mach_v1_3_a.trade_id.dissect(buffer, index, packet, parent)

  -- Correction Number: BinaryU
  index, correction_number = miax_miaxoptions_topofmarket_mach_v1_3_a.correction_number.dissect(buffer, index, packet, parent)

  -- Trade Price: BinaryPrc4U
  index, trade_price = miax_miaxoptions_topofmarket_mach_v1_3_a.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Size: BinaryU
  index, trade_size = miax_miaxoptions_topofmarket_mach_v1_3_a.trade_size.dissect(buffer, index, packet, parent)

  -- Trade Condition: Alphanumeric
  index, trade_condition = miax_miaxoptions_topofmarket_mach_v1_3_a.trade_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Cancel Message
miax_miaxoptions_topofmarket_mach_v1_3_a.trade_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.trade_cancel_message, buffer(offset, 0))
    local index = miax_miaxoptions_topofmarket_mach_v1_3_a.trade_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_topofmarket_mach_v1_3_a.trade_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_topofmarket_mach_v1_3_a.trade_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Last Sale Message: This is the message format that will be used to disseminate Trades that are
-- resulting from executions on MIAX during the current trading session.

miax_miaxoptions_topofmarket_mach_v1_3_a.last_sale_message = {}

-- Size: Last Sale Message
miax_miaxoptions_topofmarket_mach_v1_3_a.last_sale_message.size =
  miax_miaxoptions_topofmarket_mach_v1_3_a.nanoseconds.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.product_id.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.trade_id.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.correction_number.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.reference_trade_id.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.reference_correction_number.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.trade_price.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.trade_size.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.trade_condition.size

-- Display: Last Sale Message
miax_miaxoptions_topofmarket_mach_v1_3_a.last_sale_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Last Sale Message
miax_miaxoptions_topofmarket_mach_v1_3_a.last_sale_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_topofmarket_mach_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_miaxoptions_topofmarket_mach_v1_3_a.product_id.dissect(buffer, index, packet, parent)

  -- Trade Id: BinaryU
  index, trade_id = miax_miaxoptions_topofmarket_mach_v1_3_a.trade_id.dissect(buffer, index, packet, parent)

  -- Correction Number: BinaryU
  index, correction_number = miax_miaxoptions_topofmarket_mach_v1_3_a.correction_number.dissect(buffer, index, packet, parent)

  -- Reference Trade Id: BinaryU
  index, reference_trade_id = miax_miaxoptions_topofmarket_mach_v1_3_a.reference_trade_id.dissect(buffer, index, packet, parent)

  -- Reference Correction Number: BinaryU
  index, reference_correction_number = miax_miaxoptions_topofmarket_mach_v1_3_a.reference_correction_number.dissect(buffer, index, packet, parent)

  -- Trade Price: BinaryPrc4U
  index, trade_price = miax_miaxoptions_topofmarket_mach_v1_3_a.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Size: BinaryU
  index, trade_size = miax_miaxoptions_topofmarket_mach_v1_3_a.trade_size.dissect(buffer, index, packet, parent)

  -- Trade Condition: Alphanumeric
  index, trade_condition = miax_miaxoptions_topofmarket_mach_v1_3_a.trade_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Last Sale Message
miax_miaxoptions_topofmarket_mach_v1_3_a.last_sale_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.last_sale_message, buffer(offset, 0))
    local index = miax_miaxoptions_topofmarket_mach_v1_3_a.last_sale_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_topofmarket_mach_v1_3_a.last_sale_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_topofmarket_mach_v1_3_a.last_sale_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Top Of Market Offer Wide Message: This is the message format that will be used to disseminate
-- MIAX Top of Market for options with high premiums or large aggregate MIAX Best Bid or Offer
-- (MBBO) size.

miax_miaxoptions_topofmarket_mach_v1_3_a.top_of_market_offer_wide_message = {}

-- Size: Top Of Market Offer Wide Message
miax_miaxoptions_topofmarket_mach_v1_3_a.top_of_market_offer_wide_message.size =
  miax_miaxoptions_topofmarket_mach_v1_3_a.nanoseconds.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.product_id.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_price_4.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_size_4.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_4.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_condition.size

-- Display: Top Of Market Offer Wide Message
miax_miaxoptions_topofmarket_mach_v1_3_a.top_of_market_offer_wide_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Top Of Market Offer Wide Message
miax_miaxoptions_topofmarket_mach_v1_3_a.top_of_market_offer_wide_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_topofmarket_mach_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_miaxoptions_topofmarket_mach_v1_3_a.product_id.dissect(buffer, index, packet, parent)

  -- Mbbo Price 4: BinaryPrc4U
  index, mbbo_price_4 = miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_price_4.dissect(buffer, index, packet, parent)

  -- Mbbo Size 4: BinaryU
  index, mbbo_size_4 = miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_size_4.dissect(buffer, index, packet, parent)

  -- Reserved 4: BinaryU
  if show.padding then
    index, reserved_4 = miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_4.size
  end

  -- Mbbo Condition: Alphanumeric
  index, mbbo_condition = miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Top Of Market Offer Wide Message
miax_miaxoptions_topofmarket_mach_v1_3_a.top_of_market_offer_wide_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.top_of_market_offer_wide_message, buffer(offset, 0))
    local index = miax_miaxoptions_topofmarket_mach_v1_3_a.top_of_market_offer_wide_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_topofmarket_mach_v1_3_a.top_of_market_offer_wide_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_topofmarket_mach_v1_3_a.top_of_market_offer_wide_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Top Of Market Bid Wide Message: This is the message format that will be used to disseminate MIAX
-- Top of Market for options with high premiums or large aggregate MIAX Best Bid or Offer (MBBO)
-- size.

miax_miaxoptions_topofmarket_mach_v1_3_a.top_of_market_bid_wide_message = {}

-- Size: Top Of Market Bid Wide Message
miax_miaxoptions_topofmarket_mach_v1_3_a.top_of_market_bid_wide_message.size =
  miax_miaxoptions_topofmarket_mach_v1_3_a.nanoseconds.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.product_id.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_price_4.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_size_4.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_4.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_condition.size

-- Display: Top Of Market Bid Wide Message
miax_miaxoptions_topofmarket_mach_v1_3_a.top_of_market_bid_wide_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Top Of Market Bid Wide Message
miax_miaxoptions_topofmarket_mach_v1_3_a.top_of_market_bid_wide_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_topofmarket_mach_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_miaxoptions_topofmarket_mach_v1_3_a.product_id.dissect(buffer, index, packet, parent)

  -- Mbbo Price 4: BinaryPrc4U
  index, mbbo_price_4 = miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_price_4.dissect(buffer, index, packet, parent)

  -- Mbbo Size 4: BinaryU
  index, mbbo_size_4 = miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_size_4.dissect(buffer, index, packet, parent)

  -- Reserved 4: BinaryU
  if show.padding then
    index, reserved_4 = miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_4.size
  end

  -- Mbbo Condition: Alphanumeric
  index, mbbo_condition = miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Top Of Market Bid Wide Message
miax_miaxoptions_topofmarket_mach_v1_3_a.top_of_market_bid_wide_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.top_of_market_bid_wide_message, buffer(offset, 0))
    local index = miax_miaxoptions_topofmarket_mach_v1_3_a.top_of_market_bid_wide_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_topofmarket_mach_v1_3_a.top_of_market_bid_wide_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_topofmarket_mach_v1_3_a.top_of_market_bid_wide_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Top Of Market Offer Compact Message: This is the message format that will be used to disseminate
-- each side of the MIAX Top of Market for options with low premiums and small aggregate MIAX Best
-- Bid or Offer (MBBO) size.

miax_miaxoptions_topofmarket_mach_v1_3_a.top_of_market_offer_compact_message = {}

-- Size: Top Of Market Offer Compact Message
miax_miaxoptions_topofmarket_mach_v1_3_a.top_of_market_offer_compact_message.size =
  miax_miaxoptions_topofmarket_mach_v1_3_a.nanoseconds.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.product_id.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_price_2.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_size_2.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_2.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_condition.size

-- Display: Top Of Market Offer Compact Message
miax_miaxoptions_topofmarket_mach_v1_3_a.top_of_market_offer_compact_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Top Of Market Offer Compact Message
miax_miaxoptions_topofmarket_mach_v1_3_a.top_of_market_offer_compact_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_topofmarket_mach_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_miaxoptions_topofmarket_mach_v1_3_a.product_id.dissect(buffer, index, packet, parent)

  -- Mbbo Price 2: BinaryPrc2U
  index, mbbo_price_2 = miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_price_2.dissect(buffer, index, packet, parent)

  -- Mbbo Size 2: BinaryU
  index, mbbo_size_2 = miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_size_2.dissect(buffer, index, packet, parent)

  -- Reserved 2: BinaryU
  if show.padding then
    index, reserved_2 = miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_2.size
  end

  -- Mbbo Condition: Alphanumeric
  index, mbbo_condition = miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Top Of Market Offer Compact Message
miax_miaxoptions_topofmarket_mach_v1_3_a.top_of_market_offer_compact_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.top_of_market_offer_compact_message, buffer(offset, 0))
    local index = miax_miaxoptions_topofmarket_mach_v1_3_a.top_of_market_offer_compact_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_topofmarket_mach_v1_3_a.top_of_market_offer_compact_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_topofmarket_mach_v1_3_a.top_of_market_offer_compact_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Top Of Market Bid Compact Message: This is the message format that will be used to disseminate
-- each side of the MIAX Top of Market for options with low premiums and small aggregate MIAX Best
-- Bid or Offer (MBBO) size.

miax_miaxoptions_topofmarket_mach_v1_3_a.top_of_market_bid_compact_message = {}

-- Size: Top Of Market Bid Compact Message
miax_miaxoptions_topofmarket_mach_v1_3_a.top_of_market_bid_compact_message.size =
  miax_miaxoptions_topofmarket_mach_v1_3_a.nanoseconds.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.product_id.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_price_2.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_size_2.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_2.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_condition.size

-- Display: Top Of Market Bid Compact Message
miax_miaxoptions_topofmarket_mach_v1_3_a.top_of_market_bid_compact_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Top Of Market Bid Compact Message
miax_miaxoptions_topofmarket_mach_v1_3_a.top_of_market_bid_compact_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_topofmarket_mach_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_miaxoptions_topofmarket_mach_v1_3_a.product_id.dissect(buffer, index, packet, parent)

  -- Mbbo Price 2: BinaryPrc2U
  index, mbbo_price_2 = miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_price_2.dissect(buffer, index, packet, parent)

  -- Mbbo Size 2: BinaryU
  index, mbbo_size_2 = miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_size_2.dissect(buffer, index, packet, parent)

  -- Reserved 2: BinaryU
  if show.padding then
    index, reserved_2 = miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_2.size
  end

  -- Mbbo Condition: Alphanumeric
  index, mbbo_condition = miax_miaxoptions_topofmarket_mach_v1_3_a.mbbo_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Top Of Market Bid Compact Message
miax_miaxoptions_topofmarket_mach_v1_3_a.top_of_market_bid_compact_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.top_of_market_bid_compact_message, buffer(offset, 0))
    local index = miax_miaxoptions_topofmarket_mach_v1_3_a.top_of_market_bid_compact_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_topofmarket_mach_v1_3_a.top_of_market_bid_compact_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_topofmarket_mach_v1_3_a.top_of_market_bid_compact_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System State Message: This message format is used to notify the firms of the state changes of the
-- system. This is a notification that applies to each Underlying group. Firms can use notifications
-- as triggers in their system to ensure electronic synchronization of systems.

miax_miaxoptions_topofmarket_mach_v1_3_a.system_state_message = {}

-- Size: System State Message
miax_miaxoptions_topofmarket_mach_v1_3_a.system_state_message.size =
  miax_miaxoptions_topofmarket_mach_v1_3_a.nanoseconds.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.to_m_version.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.session_id.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.system_status.size

-- Display: System State Message
miax_miaxoptions_topofmarket_mach_v1_3_a.system_state_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System State Message
miax_miaxoptions_topofmarket_mach_v1_3_a.system_state_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_topofmarket_mach_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- To M Version: Alphanumeric
  index, to_m_version = miax_miaxoptions_topofmarket_mach_v1_3_a.to_m_version.dissect(buffer, index, packet, parent)

  -- Session Id: BinaryU
  index, session_id = miax_miaxoptions_topofmarket_mach_v1_3_a.session_id.dissect(buffer, index, packet, parent)

  -- System Status: Alphanumeric
  index, system_status = miax_miaxoptions_topofmarket_mach_v1_3_a.system_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System State Message
miax_miaxoptions_topofmarket_mach_v1_3_a.system_state_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.system_state_message, buffer(offset, 0))
    local index = miax_miaxoptions_topofmarket_mach_v1_3_a.system_state_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_topofmarket_mach_v1_3_a.system_state_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_topofmarket_mach_v1_3_a.system_state_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Series Update Message: This is the message format that will be used to disseminate all Option
-- series traded on MIAX for the current session. The product ID sent in this message is what will
-- be disseminated in Top of Market BBO and Last Sale messages.

miax_miaxoptions_topofmarket_mach_v1_3_a.series_update_message = {}

-- Size: Series Update Message
miax_miaxoptions_topofmarket_mach_v1_3_a.series_update_message.size =
  miax_miaxoptions_topofmarket_mach_v1_3_a.nanoseconds.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.product_id.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.underlying_symbol.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.security_symbol.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.expiration_date.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.strike_price.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.call_or_put.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.opening_time.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.closing_time.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.restricted_option.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.long_term_option.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.active_on_miax.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.miax_bbo_posting_increment_indicator.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.liquidity_acceptance_increment_indicator.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.opening_underlying_market_code.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.priority_quote_width.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_8.size

-- Display: Series Update Message
miax_miaxoptions_topofmarket_mach_v1_3_a.series_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Series Update Message
miax_miaxoptions_topofmarket_mach_v1_3_a.series_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_topofmarket_mach_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_miaxoptions_topofmarket_mach_v1_3_a.product_id.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_miaxoptions_topofmarket_mach_v1_3_a.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = miax_miaxoptions_topofmarket_mach_v1_3_a.security_symbol.dissect(buffer, index, packet, parent)

  -- Expiration Date: Alphanumeric
  index, expiration_date = miax_miaxoptions_topofmarket_mach_v1_3_a.expiration_date.dissect(buffer, index, packet, parent)

  -- Strike Price: BinaryPrc4U
  index, strike_price = miax_miaxoptions_topofmarket_mach_v1_3_a.strike_price.dissect(buffer, index, packet, parent)

  -- Call Or Put: Alphanumeric
  index, call_or_put = miax_miaxoptions_topofmarket_mach_v1_3_a.call_or_put.dissect(buffer, index, packet, parent)

  -- Opening Time: Alphanumeric
  index, opening_time = miax_miaxoptions_topofmarket_mach_v1_3_a.opening_time.dissect(buffer, index, packet, parent)

  -- Closing Time: Alphanumeric
  index, closing_time = miax_miaxoptions_topofmarket_mach_v1_3_a.closing_time.dissect(buffer, index, packet, parent)

  -- Restricted Option: Alphanumeric
  index, restricted_option = miax_miaxoptions_topofmarket_mach_v1_3_a.restricted_option.dissect(buffer, index, packet, parent)

  -- Long Term Option: Alphanumeric
  index, long_term_option = miax_miaxoptions_topofmarket_mach_v1_3_a.long_term_option.dissect(buffer, index, packet, parent)

  -- Active On Miax: Alphanumeric
  index, active_on_miax = miax_miaxoptions_topofmarket_mach_v1_3_a.active_on_miax.dissect(buffer, index, packet, parent)

  -- Miax Bbo Posting Increment Indicator: Alphanumeric
  index, miax_bbo_posting_increment_indicator = miax_miaxoptions_topofmarket_mach_v1_3_a.miax_bbo_posting_increment_indicator.dissect(buffer, index, packet, parent)

  -- Liquidity Acceptance Increment Indicator: Alphanumeric
  index, liquidity_acceptance_increment_indicator = miax_miaxoptions_topofmarket_mach_v1_3_a.liquidity_acceptance_increment_indicator.dissect(buffer, index, packet, parent)

  -- Opening Underlying Market Code: Alphanumeric
  index, opening_underlying_market_code = miax_miaxoptions_topofmarket_mach_v1_3_a.opening_underlying_market_code.dissect(buffer, index, packet, parent)

  -- Priority Quote Width: BinaryPrc4U
  index, priority_quote_width = miax_miaxoptions_topofmarket_mach_v1_3_a.priority_quote_width.dissect(buffer, index, packet, parent)

  -- Reserved 8: BinaryU
  if show.padding then
    index, reserved_8 = miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + miax_miaxoptions_topofmarket_mach_v1_3_a.reserved_8.size
  end

  return index
end

-- Dissect: Series Update Message
miax_miaxoptions_topofmarket_mach_v1_3_a.series_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.series_update_message, buffer(offset, 0))
    local index = miax_miaxoptions_topofmarket_mach_v1_3_a.series_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_topofmarket_mach_v1_3_a.series_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_topofmarket_mach_v1_3_a.series_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Time Message: This is the message format that will be used to disseminate the “seconds”
-- part of the timestamp that is applicable to all messages that are sent in the current second.

miax_miaxoptions_topofmarket_mach_v1_3_a.system_time_message = {}

-- Size: System Time Message
miax_miaxoptions_topofmarket_mach_v1_3_a.system_time_message.size =
  miax_miaxoptions_topofmarket_mach_v1_3_a.seconds.size

-- Display: System Time Message
miax_miaxoptions_topofmarket_mach_v1_3_a.system_time_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Time Message
miax_miaxoptions_topofmarket_mach_v1_3_a.system_time_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: SecTime
  index, seconds = miax_miaxoptions_topofmarket_mach_v1_3_a.seconds.dissect(buffer, index, packet, parent)

  -- Store Seconds Value
  miax_miaxoptions_topofmarket_mach_v1_3_a.seconds.current = seconds

  if not packet.visited then
    miax_miaxoptions_topofmarket_mach_v1_3_a.conversation.current.seconds.last = seconds
  end

  return index
end

-- Dissect: System Time Message
miax_miaxoptions_topofmarket_mach_v1_3_a.system_time_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.system_time_message, buffer(offset, 0))
    local index = miax_miaxoptions_topofmarket_mach_v1_3_a.system_time_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_topofmarket_mach_v1_3_a.system_time_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_topofmarket_mach_v1_3_a.system_time_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Data: Branch

miax_miaxoptions_topofmarket_mach_v1_3_a.data = {}

-- Dispatch: Data
miax_miaxoptions_topofmarket_mach_v1_3_a.data.dispatch = {
  ["1"] = miax_miaxoptions_topofmarket_mach_v1_3_a.system_time_message.dissect,
  ["P"] = miax_miaxoptions_topofmarket_mach_v1_3_a.series_update_message.dissect,
  ["S"] = miax_miaxoptions_topofmarket_mach_v1_3_a.system_state_message.dissect,
  ["B"] = miax_miaxoptions_topofmarket_mach_v1_3_a.top_of_market_bid_compact_message.dissect,
  ["O"] = miax_miaxoptions_topofmarket_mach_v1_3_a.top_of_market_offer_compact_message.dissect,
  ["W"] = miax_miaxoptions_topofmarket_mach_v1_3_a.top_of_market_bid_wide_message.dissect,
  ["A"] = miax_miaxoptions_topofmarket_mach_v1_3_a.top_of_market_offer_wide_message.dissect,
  ["T"] = miax_miaxoptions_topofmarket_mach_v1_3_a.last_sale_message.dissect,
  ["X"] = miax_miaxoptions_topofmarket_mach_v1_3_a.trade_cancel_message.dissect,
  ["L"] = miax_miaxoptions_topofmarket_mach_v1_3_a.liquidity_seeking_event_notification_message.dissect,
}

-- Dissect: Data
miax_miaxoptions_topofmarket_mach_v1_3_a.data.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = miax_miaxoptions_topofmarket_mach_v1_3_a.data.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Application Message

miax_miaxoptions_topofmarket_mach_v1_3_a.application_message = {}

-- Read runtime size of: Application Message
miax_miaxoptions_topofmarket_mach_v1_3_a.application_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 4, 2):le_uint()

  return packet_length - 12
end

-- Display: Application Message
miax_miaxoptions_topofmarket_mach_v1_3_a.application_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Application Message
miax_miaxoptions_topofmarket_mach_v1_3_a.application_message.fields = function(buffer, offset, packet, parent, size_of_application_message)
  local index = offset

  -- Message Type: 1 Byte Ascii String Enum with 10 values
  index, message_type = miax_miaxoptions_topofmarket_mach_v1_3_a.message_type.dissect(buffer, index, packet, parent)

  -- Data: Runtime Type with 10 branches
  index = miax_miaxoptions_topofmarket_mach_v1_3_a.data.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Application Message
miax_miaxoptions_topofmarket_mach_v1_3_a.application_message.dissect = function(buffer, offset, packet, parent, size_of_application_message)
  local size_of_application_message = miax_miaxoptions_topofmarket_mach_v1_3_a.application_message.size(buffer, offset)
  local index = offset + size_of_application_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.application_message, buffer(offset, 0))
    local current = miax_miaxoptions_topofmarket_mach_v1_3_a.application_message.fields(buffer, offset, packet, parent, size_of_application_message)
    tree.set_len(parent, size_of_application_message)
    local display = miax_miaxoptions_topofmarket_mach_v1_3_a.application_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    miax_miaxoptions_topofmarket_mach_v1_3_a.application_message.fields(buffer, offset, packet, parent, size_of_application_message)

    return index
  end
end

-- ***********************************************************************
-- End Of Session: Mach end of session

miax_miaxoptions_topofmarket_mach_v1_3_a.end_of_session = {}

-- Display: End Of Session
miax_miaxoptions_topofmarket_mach_v1_3_a.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
miax_miaxoptions_topofmarket_mach_v1_3_a.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Start Of Session: Mach Start of session

miax_miaxoptions_topofmarket_mach_v1_3_a.start_of_session = {}

-- Display: Start Of Session
miax_miaxoptions_topofmarket_mach_v1_3_a.start_of_session.display = function(packet, parent, length)
  return "Start Of Session"
end


-- Dissect: Start Of Session
miax_miaxoptions_topofmarket_mach_v1_3_a.start_of_session.dissect = function(buffer, offset, packet, parent)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.start_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Heartbeat: Mach heartbeat packet

miax_miaxoptions_topofmarket_mach_v1_3_a.heartbeat = {}

-- Display: Heartbeat
miax_miaxoptions_topofmarket_mach_v1_3_a.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
miax_miaxoptions_topofmarket_mach_v1_3_a.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = miax_miaxoptions_topofmarket_mach_v1_3_a.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Payload: Branch

miax_miaxoptions_topofmarket_mach_v1_3_a.payload = {}

-- Dispatch: Payload
miax_miaxoptions_topofmarket_mach_v1_3_a.payload.dispatch = {
  [0] = miax_miaxoptions_topofmarket_mach_v1_3_a.heartbeat.dissect,
  [1] = miax_miaxoptions_topofmarket_mach_v1_3_a.start_of_session.dissect,
  [2] = miax_miaxoptions_topofmarket_mach_v1_3_a.end_of_session.dissect,
  [3] = miax_miaxoptions_topofmarket_mach_v1_3_a.application_message.dissect,
}

-- Dissect: Payload
miax_miaxoptions_topofmarket_mach_v1_3_a.payload.dissect = function(buffer, offset, packet, parent, packet_type)
  local dissect = miax_miaxoptions_topofmarket_mach_v1_3_a.payload.dispatch[packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Mach Packet Header: Mach packet header (12 bytes)

miax_miaxoptions_topofmarket_mach_v1_3_a.mach_packet_header = {}

-- Size: Mach Packet Header
miax_miaxoptions_topofmarket_mach_v1_3_a.mach_packet_header.size =
  miax_miaxoptions_topofmarket_mach_v1_3_a.sequence_number.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.packet_length.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.packet_type.size + 
  miax_miaxoptions_topofmarket_mach_v1_3_a.session_number.size

-- Display: Mach Packet Header
miax_miaxoptions_topofmarket_mach_v1_3_a.mach_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mach Packet Header
miax_miaxoptions_topofmarket_mach_v1_3_a.mach_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = miax_miaxoptions_topofmarket_mach_v1_3_a.sequence_number.dissect(buffer, index, packet, parent)

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = miax_miaxoptions_topofmarket_mach_v1_3_a.packet_length.dissect(buffer, index, packet, parent)

  -- Packet Type: 1 Byte Unsigned Fixed Width Integer Enum with 4 values
  index, packet_type = miax_miaxoptions_topofmarket_mach_v1_3_a.packet_type.dissect(buffer, index, packet, parent)

  -- Session Number: 1 Byte Unsigned Fixed Width Integer
  index, session_number = miax_miaxoptions_topofmarket_mach_v1_3_a.session_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mach Packet Header
miax_miaxoptions_topofmarket_mach_v1_3_a.mach_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.mach_packet_header, buffer(offset, 0))
    local index = miax_miaxoptions_topofmarket_mach_v1_3_a.mach_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_topofmarket_mach_v1_3_a.mach_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_topofmarket_mach_v1_3_a.mach_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mach Message

miax_miaxoptions_topofmarket_mach_v1_3_a.mach_message = {}

-- Display: Mach Message
miax_miaxoptions_topofmarket_mach_v1_3_a.mach_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mach Message
miax_miaxoptions_topofmarket_mach_v1_3_a.mach_message.fields = function(buffer, offset, packet, parent, size_of_mach_message)
  local index = offset

  -- Mach Packet Header: Struct of 4 fields
  index, mach_packet_header = miax_miaxoptions_topofmarket_mach_v1_3_a.mach_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Packet Type
  local packet_type = buffer(index - 2, 1):uint()

  -- Payload: Runtime Type with 4 branches
  index = miax_miaxoptions_topofmarket_mach_v1_3_a.payload.dissect(buffer, index, packet, parent, packet_type)

  return index
end

-- Dissect: Mach Message
miax_miaxoptions_topofmarket_mach_v1_3_a.mach_message.dissect = function(buffer, offset, packet, parent, size_of_mach_message)
  local index = offset + size_of_mach_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.fields.mach_message, buffer(offset, 0))
    local decoded, failure = pcall(miax_miaxoptions_topofmarket_mach_v1_3_a.mach_message.fields, bounded, offset, packet, parent, size_of_mach_message)
    if not decoded then
      undecoded(failure, parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.experts.undecoded, "Mach Message does not decode within its "..size_of_mach_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_miaxoptions_topofmarket_mach_v1_3_a.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Mach Message reads "..(failure - offset).." of its "..size_of_mach_message.." bytes")
    end
    tree.set_len(parent, size_of_mach_message)
    local display = miax_miaxoptions_topofmarket_mach_v1_3_a.mach_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(miax_miaxoptions_topofmarket_mach_v1_3_a.mach_message.fields, bounded, offset, packet, parent, size_of_mach_message)
    if not decoded then
      undecoded(failure, parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a.experts.undecoded, "Mach Message does not decode within its "..size_of_mach_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_miaxoptions_topofmarket_mach_v1_3_a.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Mach Message reads "..(failure - offset).." of its "..size_of_mach_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Packet

miax_miaxoptions_topofmarket_mach_v1_3_a.packet = {}

-- Verify required size of Udp packet
miax_miaxoptions_topofmarket_mach_v1_3_a.packet.requiredsize = function(buffer)
  return buffer:len() >= miax_miaxoptions_topofmarket_mach_v1_3_a.mach_packet_header.size
end

-- Dissect Packet
miax_miaxoptions_topofmarket_mach_v1_3_a.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = miax_miaxoptions_topofmarket_mach_v1_3_a.conversation.data(packet)
  if not packet.visited then
    data.seconds.frames[packet.number] = data.seconds.last
  end
  miax_miaxoptions_topofmarket_mach_v1_3_a.seconds.current = data.seconds.frames[packet.number]
  miax_miaxoptions_topofmarket_mach_v1_3_a.conversation.current = data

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
      parent:add_proto_expert_info(omi_miax_miaxoptions_topofmarket_mach_v1_3_a.experts.undecoded, "Packet Length runs past the end of the payload")
      break
    end

    -- Dependency element: Packet Length
    local packet_length = buffer(index + 8, 2):le_uint()

    -- Stop where the size cannot hold what it is read from
    if packet_length < 12 then
      parent:add_proto_expert_info(omi_miax_miaxoptions_topofmarket_mach_v1_3_a.experts.packet_length_too_small, "Mach Message of "..packet_length.." bytes ends inside its Mach Packet Header")
      break
    end

    -- Runtime Size Of: Mach Message
    index, mach_message = miax_miaxoptions_topofmarket_mach_v1_3_a.mach_message.dissect(buffer, index, packet, parent, packet_length)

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
function omi_miax_miaxoptions_topofmarket_mach_v1_3_a.init()
  miax_miaxoptions_topofmarket_mach_v1_3_a.seconds.current = nil
  miax_miaxoptions_topofmarket_mach_v1_3_a.conversation.current = nil
  miax_miaxoptions_topofmarket_mach_v1_3_a.conversation.flows = {}
end

-- Dissector for Miax MiaxOptions TopOfMarket Mach 1.3.a
function omi_miax_miaxoptions_topofmarket_mach_v1_3_a.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_miax_miaxoptions_topofmarket_mach_v1_3_a.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_miax_miaxoptions_topofmarket_mach_v1_3_a, buffer(), omi_miax_miaxoptions_topofmarket_mach_v1_3_a.description, "("..buffer:len().." Bytes)")
  return miax_miaxoptions_topofmarket_mach_v1_3_a.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
miax_miaxoptions_topofmarket_mach_v1_3_a.packet.fingerprint = function(buffer)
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

-- Dissector Heuristic for Miax MiaxOptions TopOfMarket Mach 1.3.a (Udp)
local function omi_miax_miaxoptions_topofmarket_mach_v1_3_a_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not miax_miaxoptions_topofmarket_mach_v1_3_a.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not miax_miaxoptions_topofmarket_mach_v1_3_a.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_miax_miaxoptions_topofmarket_mach_v1_3_a
  omi_miax_miaxoptions_topofmarket_mach_v1_3_a.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Miax MiaxOptions TopOfMarket Mach 1.3.a
omi_miax_miaxoptions_topofmarket_mach_v1_3_a:register_heuristic("udp", omi_miax_miaxoptions_topofmarket_mach_v1_3_a_udp_heuristic)

-- Register Miax MiaxOptions TopOfMarket Mach 1.3.a for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_miax_miaxoptions_topofmarket_mach_v1_3_a)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Miami International Holdings
--   Version: 1.3.a
--   Date: Friday, February 8, 2013
--   Specification: Top_Of_Market_Feed_ToM_v1_3a.pdf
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
