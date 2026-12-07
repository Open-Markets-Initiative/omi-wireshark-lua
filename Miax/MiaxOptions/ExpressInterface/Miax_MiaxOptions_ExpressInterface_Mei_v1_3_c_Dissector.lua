-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Miax MiaxOptions ExpressInterface Mei 1.3.c Protocol
local omi_miax_miaxoptions_expressinterface_mei_v1_3_c = Proto("Omi.Miax.MiaxOptions.ExpressInterface.Mei.v1.3.c", "Miax MiaxOptions ExpressInterface Mei 1.3.c")

-- Protocol table
local miax_miaxoptions_expressinterface_mei_v1_3_c = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Miax MiaxOptions ExpressInterface Mei 1.3.c Fields
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.action = ProtoField.new("Action", "miax.miaxoptions.expressinterface.mei.v1.3.c.action", ftypes.STRING)
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.active_on_miax = ProtoField.new("Active On Miax", "miax.miaxoptions.expressinterface.mei.v1.3.c.activeonmiax", ftypes.STRING, nil, nil, nil, "Indicates if this symbol is tradable on MIAX in the current session")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.allowable_engagement_percentage = ProtoField.new("Allowable Engagement Percentage", "miax.miaxoptions.expressinterface.mei.v1.3.c.allowableengagementpercentage", ftypes.UINT32, nil, nil, nil, "Percentage of quote size at which the Market Maker wants MIAX to trigger ARM protection for this underlying. Please refer to the rules for details of ARM. Minimum value is 100 (100%). Maximum is 65,535 (65,535%).")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.application_protocol = ProtoField.new("Application Protocol", "miax.miaxoptions.expressinterface.mei.v1.3.c.applicationprotocol", ftypes.STRING, nil, nil, nil, "Eg: MEI1.0 (right padded with spaces)")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.arm_settings_update_status = ProtoField.new("Arm Settings Update Status", "miax.miaxoptions.expressinterface.mei.v1.3.c.armsettingsupdatestatus", ftypes.STRING)
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.bulk_quote_index = ProtoField.new("Bulk Quote Index", "miax.miaxoptions.expressinterface.mei.v1.3.c.bulkquoteindex", ftypes.UINT8, nil, nil, nil, "Bulk Quote Index assigned by MIAX to each quote in bulk quote (quote position in the bulk quote); 0 if status is not for a bulk quote")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.bulk_quote_status = ProtoField.new("Bulk Quote Status", "miax.miaxoptions.expressinterface.mei.v1.3.c.bulkquotestatus", ftypes.STRING)
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.call_or_put = ProtoField.new("Call Or Put", "miax.miaxoptions.expressinterface.mei.v1.3.c.callorput", ftypes.STRING, nil, nil, nil, "Option Type")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.cancel_reason = ProtoField.new("Cancel Reason", "miax.miaxoptions.expressinterface.mei.v1.3.c.cancelreason", ftypes.STRING)
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.client_message_id = ProtoField.new("Client Message Id", "miax.miaxoptions.expressinterface.mei.v1.3.c.clientmessageid", ftypes.UINT32, nil, nil, nil, "Unique message ID assigned by the firm")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.closing_time = ProtoField.new("Closing Time", "miax.miaxoptions.expressinterface.mei.v1.3.c.closingtime", ftypes.STRING, nil, nil, nil, "Expressed in HH:MM:SS format. Eg: 16:15:00")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.computer_id = ProtoField.new("Computer Id", "miax.miaxoptions.expressinterface.mei.v1.3.c.computerid", ftypes.STRING, nil, nil, nil, "ID issued by MIAX during initial setup")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.counting_period = ProtoField.new("Counting Period", "miax.miaxoptions.expressinterface.mei.v1.3.c.countingperiod", ftypes.UINT16, nil, nil, nil, "Duration (in number of milliseconds) in which Engagement percentage is calculated in order to determine if the MPID should be put on ARM protection for this underlying. Allowable Range: 100 to 15,000 milliseconds Must be a multiple of 100 milliseconds.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.e_quote_action = ProtoField.new("E Quote Action", "miax.miaxoptions.expressinterface.mei.v1.3.c.equoteaction", ftypes.STRING, nil, nil, nil, "eQuote Action")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.e_quote_id = ProtoField.new("E Quote Id", "miax.miaxoptions.expressinterface.mei.v1.3.c.equoteid", ftypes.UINT64, nil, nil, nil, "MIAX assigned ID for eQuote if accepted; Zero if eQuote was rejected. Replaced eQuote will have the same eQuote ID as original.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.e_quote_request_status = ProtoField.new("E Quote Request Status", "miax.miaxoptions.expressinterface.mei.v1.3.c.equoterequeststatus", ftypes.STRING, nil, nil, nil, "eQuote Request Status")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.e_quote_type = ProtoField.new("E Quote Type", "miax.miaxoptions.expressinterface.mei.v1.3.c.equotetype", ftypes.STRING, nil, nil, nil, "Type of eQuote")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.end_sequence_number = ProtoField.new("End Sequence Number", "miax.miaxoptions.expressinterface.mei.v1.3.c.endsequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the last packet to be retransmitted")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.engine_sequence_number = ProtoField.new("Engine Sequence Number", "miax.miaxoptions.expressinterface.mei.v1.3.c.enginesequencenumber", ftypes.UINT64, nil, nil, nil, "MIAX Engine sequence number of this cancel")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.event_id = ProtoField.new("Event Id", "miax.miaxoptions.expressinterface.mei.v1.3.c.eventid", ftypes.UINT32, nil, nil, nil, "When eQuote Type = “A”: - For Opening event, Event ID must be zero. Otherwise, eQuote will be rejected. - For other Auction/Timer events, Event ID must match the Event ID of the event in progress (MIAX Event ID that was published in the Liquidity seeking event notification) When eQuote Type is other than “A”: MIAX will ignore Event ID. Firms can send an Event ID of zero. This can be changed in a replacement eQuote.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.event_type = ProtoField.new("Event Type", "miax.miaxoptions.expressinterface.mei.v1.3.c.eventtype", ftypes.STRING, nil, nil, nil, "Type of Event: ‘L’: Liquidity Refresh Mechanism ‘O’: Opening/Reopening Imbalance Mechanism ‘R’: Route Mechanism")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.execution_id = ProtoField.new("Execution Id", "miax.miaxoptions.expressinterface.mei.v1.3.c.executionid", ftypes.UINT64, nil, nil, nil, "MIAX execution ID")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.expected_event_time = ProtoField.new("Expected Event Time", "miax.miaxoptions.expressinterface.mei.v1.3.c.expectedeventtime", ftypes.UINT64, nil, nil, nil, "Expected time of start of the event as specified below: When trading status=”H”, this will be 0 (zero). When trading status =”C”, this will be the time at which Closing rotation will start for this Product When trading status = “R”, this will be the time at which the reopening process will start for this Product")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.expiration_date = ProtoField.new("Expiration Date", "miax.miaxoptions.expressinterface.mei.v1.3.c.expirationdate", ftypes.STRING, nil, nil, nil, "Expiration date of the option in YYYYMMDD format")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.goodbye_reason = ProtoField.new("Goodbye Reason", "miax.miaxoptions.expressinterface.mei.v1.3.c.goodbyereason", ftypes.STRING, nil, nil, nil, "Reason")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.highest_sequence_number = ProtoField.new("Highest Sequence Number", "miax.miaxoptions.expressinterface.mei.v1.3.c.highestsequencenumber", ftypes.UINT64, nil, nil, nil, "The highest sequence number that the server currently has for the client")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.imbalance_side = ProtoField.new("Imbalance Side", "miax.miaxoptions.expressinterface.mei.v1.3.c.imbalanceside", ftypes.STRING, nil, nil, nil, "This is the side of the excess liquidity that is waiting to get matched. Usage: When Event Type is ‘O’: Imbalance Side. When Event Type is ‘R’: Side that will be routed. When Event Type is ‘L’: Side of oversized order initiating liquidity refresh. Please refer to Appendix D for details.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.invalid_quote_count = ProtoField.new("Invalid Quote Count", "miax.miaxoptions.expressinterface.mei.v1.3.c.invalidquotecount", ftypes.UINT8, nil, nil, nil, "Number of quotes that were rejected (quotes with status other than “ “)")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.last_price = ProtoField.new("Last Price", "miax.miaxoptions.expressinterface.mei.v1.3.c.lastprice", ftypes.DOUBLE, nil, nil, nil, "Price of this execution")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.last_size = ProtoField.new("Last Size", "miax.miaxoptions.expressinterface.mei.v1.3.c.lastsize", ftypes.UINT32, nil, nil, nil, "Number of contracts executed (not cumulative)")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.liquidity_type = ProtoField.new("Liquidity Type", "miax.miaxoptions.expressinterface.mei.v1.3.c.liquiditytype", ftypes.STRING)
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.login_status = ProtoField.new("Login Status", "miax.miaxoptions.expressinterface.mei.v1.3.c.loginstatus", ftypes.STRING)
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.logout_reason = ProtoField.new("Logout Reason", "miax.miaxoptions.expressinterface.mei.v1.3.c.logoutreason", ftypes.STRING, nil, nil, nil, "Reason")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.logout_text = ProtoField.new("Logout Text", "miax.miaxoptions.expressinterface.mei.v1.3.c.logouttext", ftypes.STRING, nil, nil, nil, "Free form human readable text to provide more details beyond the reasons mentioned above")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.long_term_option = ProtoField.new("Long Term Option", "miax.miaxoptions.expressinterface.mei.v1.3.c.longtermoption", ftypes.STRING)
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.long_term_option_multiplier = ProtoField.new("Long Term Option Multiplier", "miax.miaxoptions.expressinterface.mei.v1.3.c.longtermoptionmultiplier", ftypes.DOUBLE, nil, nil, nil, "Multiplier of the maximum quote width (specified in the previous field) for this range applicable for Long Term Options.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.low_end_of_applicable_range = ProtoField.new("Low End Of Applicable Range", "miax.miaxoptions.expressinterface.mei.v1.3.c.lowendofapplicablerange", ftypes.DOUBLE, nil, nil, nil, "Low end of the price range for which this valid width is applicable. The high end of the price range is up to, but not including the low end of next row or infinity for last row.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.mass_quote_cancel_status = ProtoField.new("Mass Quote Cancel Status", "miax.miaxoptions.expressinterface.mei.v1.3.c.massquotecancelstatus", ftypes.STRING)
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.maximum_quote_width = ProtoField.new("Maximum Quote Width", "miax.miaxoptions.expressinterface.mei.v1.3.c.maximumquotewidth", ftypes.DOUBLE, nil, nil, nil, "Quote width applicable for this range for Options that are not Long Term Options.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.mei_version = ProtoField.new("Mei Version", "miax.miaxoptions.expressinterface.mei.v1.3.c.meiversion", ftypes.STRING, nil, nil, nil, "Eg:MEI1.02")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.miax_bbo_posting_increment_indicator = ProtoField.new("Miax Bbo Posting Increment Indicator", "miax.miaxoptions.expressinterface.mei.v1.3.c.miaxbbopostingincrementindicator", ftypes.STRING, nil, nil, nil, "This is the Minimum Price Variation as agreed to by the Options industry (penny pilot program) and as published by MIAX")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.mpid = ProtoField.new("Mpid", "miax.miaxoptions.expressinterface.mei.v1.3.c.mpid", ftypes.STRING, nil, nil, nil, "MIAX assigned ID of the Market Maker")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.mpv_class = ProtoField.new("Mpv Class", "miax.miaxoptions.expressinterface.mei.v1.3.c.mpvclass", ftypes.STRING, nil, nil, nil, "This valid width record is applicable for Options in this MPV class")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.notification_time = ProtoField.new("Notification Time", "miax.miaxoptions.expressinterface.mei.v1.3.c.notificationtime", ftypes.UINT64, nil, nil, nil, "Time at which this was generated by MIAX system.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.opening_time = ProtoField.new("Opening Time", "miax.miaxoptions.expressinterface.mei.v1.3.c.openingtime", ftypes.STRING, nil, nil, nil, "Expressed in HH:MM:SS format. Eg: 09:30:00")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.opening_underlying_market_code = ProtoField.new("Opening Underlying Market Code", "miax.miaxoptions.expressinterface.mei.v1.3.c.openingunderlyingmarketcode", ftypes.STRING, nil, nil, nil, "Options opening will be triggered on receipt of Opening quote/trade from this Underlying market")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.price = ProtoField.new("Price", "miax.miaxoptions.expressinterface.mei.v1.3.c.price", ftypes.DOUBLE, nil, nil, nil, "Price up to which the Market Maker is willing to match. Max Price: 99,999.999 This can be changed in a replacement eQuote. This is ignored for eQuote cancels.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.priority_quote_width = ProtoField.new("Priority Quote Width", "miax.miaxoptions.expressinterface.mei.v1.3.c.priorityquotewidth", ftypes.DOUBLE, nil, nil, nil, "Maximum allowable width for a quote for this Option during regular trading in order to be considered as Priority Quote. 0 when Priority Quote Width is not applicable.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.product_add_update_time = ProtoField.new("Product Add Update Time", "miax.miaxoptions.expressinterface.mei.v1.3.c.productaddupdatetime", ftypes.UINT64, nil, nil, nil, "Time at which this product is added/updated on MIAX system today.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.product_id = ProtoField.new("Product Id", "miax.miaxoptions.expressinterface.mei.v1.3.c.productid", ftypes.UINT32, nil, nil, nil, "MIAX Product ID mapped to a given option. It is assigned per trading session and is valid for that session.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.quantity_1 = ProtoField.new("Quantity 1", "miax.miaxoptions.expressinterface.mei.v1.3.c.quantity1", ftypes.UINT32, nil, nil, nil, "Usage: When Event Type is ‘O’, ‘L’ or ‘R’: MatchQty - Number of contracts ready to be matched (both buyers and sellers already present). Other Event Types: 0 (zero) Please refer to Appendix D for details.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.quantity_2 = ProtoField.new("Quantity 2", "miax.miaxoptions.expressinterface.mei.v1.3.c.quantity2", ftypes.UINT32, nil, nil, nil, "Usage: When Event Type is ‘O’, ‘L’ or ‘R’: Routable Quantity. Number of contracts that may be routed. Other Event Types: 0 (zero) Please refer to Appendix D for details.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.quantity_3 = ProtoField.new("Quantity 3", "miax.miaxoptions.expressinterface.mei.v1.3.c.quantity3", ftypes.UINT32, nil, nil, nil, "Usage: When Event Type is ‘O’,‘L’ or ‘R’: Imbalance Quantity. Number of contracts on the Imbalance Side that cannot be matched. Other Event Types: 0 (zero) Please refer to Appendix D for details.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.quantity_4 = ProtoField.new("Quantity 4", "miax.miaxoptions.expressinterface.mei.v1.3.c.quantity4", ftypes.UINT32, nil, nil, nil, "Usage: When Event Type is ‘O’, ‘L’ or ‘R’: Must Fill Quantity. Number of contracts, on the provided Side, that must be matched at the provided Price. These contracts are crossing the provided Price and MIAX is seeking liquidity for these contracts. Other Event Types: 0 (zero) Please refer to Appendix D for details.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.quote_acceptance_increment_indicator = ProtoField.new("Quote Acceptance Increment Indicator", "miax.miaxoptions.expressinterface.mei.v1.3.c.quoteacceptanceincrementindicator", ftypes.STRING, nil, nil, nil, "This is the Minimum Price Variation for Quote acceptance as per MIAX rules")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.quote_ack_time = ProtoField.new("Quote Ack Time", "miax.miaxoptions.expressinterface.mei.v1.3.c.quoteacktime", ftypes.UINT64, nil, nil, nil, "Time at which MIAX engine generated this response.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.quote_count = ProtoField.new("Quote Count", "miax.miaxoptions.expressinterface.mei.v1.3.c.quotecount", ftypes.UINT8, nil, nil, nil, "Number of quotes in this bulk quote message.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.quote_protection_reset_status = ProtoField.new("Quote Protection Reset Status", "miax.miaxoptions.expressinterface.mei.v1.3.c.quoteprotectionresetstatus", ftypes.STRING)
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.quote_status = ProtoField.new("Quote Status", "miax.miaxoptions.expressinterface.mei.v1.3.c.quotestatus", ftypes.STRING)
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.quotee_quote_side = ProtoField.new("Quotee Quote Side", "miax.miaxoptions.expressinterface.mei.v1.3.c.quoteequoteside", ftypes.STRING, nil, nil, nil, "This is the side of the liquidity that is being canceled")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.relief_multiplier = ProtoField.new("Relief Multiplier", "miax.miaxoptions.expressinterface.mei.v1.3.c.reliefmultiplier", ftypes.DOUBLE, nil, nil, nil, "Relief is the multiplier times the regular acceptable quote width. Eg: For a series with quote width of $0.25, a relief multiplier of 2 implies that the acceptable quote width is $0.50.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "miax.miaxoptions.expressinterface.mei.v1.3.c.requestedsequencenumber", ftypes.UINT64, nil, nil, nil, "Specifies client requested sequence number: next sequence number the client wants to receive upon connection, or 0 to start receiving only new messages without any replay of old messages")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.requested_session = ProtoField.new("Requested Session", "miax.miaxoptions.expressinterface.mei.v1.3.c.requestedsession", ftypes.UINT8, nil, nil, nil, "Specifies the session the client would like to log into, or zero to log into the currently active session")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.reserved_1 = ProtoField.new("Reserved 1", "miax.miaxoptions.expressinterface.mei.v1.3.c.reserved1", ftypes.BYTES, nil, nil, nil, "* Reserved for future use *")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.reserved_12 = ProtoField.new("Reserved 12", "miax.miaxoptions.expressinterface.mei.v1.3.c.reserved12", ftypes.BYTES, nil, nil, nil, "** Reserved for future use. **")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.reserved_8 = ProtoField.new("Reserved 8", "miax.miaxoptions.expressinterface.mei.v1.3.c.reserved8", ftypes.BYTES, nil, nil, nil, "** Reserved for future use **")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.restricted_option = ProtoField.new("Restricted Option", "miax.miaxoptions.expressinterface.mei.v1.3.c.restrictedoption", ftypes.STRING)
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.security_symbol = ProtoField.new("Security Symbol", "miax.miaxoptions.expressinterface.mei.v1.3.c.securitysymbol", ftypes.STRING, nil, nil, nil, "Option Security Symbol")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.sequence_number = ProtoField.new("Sequence Number", "miax.miaxoptions.expressinterface.mei.v1.3.c.sequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of this sequenced data packet")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "miax.miaxoptions.expressinterface.mei.v1.3.c.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Server application can choose to use Sequenced data packets to send all messages that must be recoverable by the client in case of a connection loss")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.sequenced_message_type = ProtoField.new("Sequenced Message Type", "miax.miaxoptions.expressinterface.mei.v1.3.c.sequencedmessagetype", ftypes.STRING, nil, nil, nil, "Message type of the application message the sequenced data packet carries")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.sesm_packet_length = ProtoField.new("Sesm Packet Length", "miax.miaxoptions.expressinterface.mei.v1.3.c.sesmpacketlength", ftypes.UINT16, nil, nil, nil, "The length of rest of the packet")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.sesm_packet_type = ProtoField.new("Sesm Packet Type", "miax.miaxoptions.expressinterface.mei.v1.3.c.sesmpackettype", ftypes.STRING, nil, nil, nil, "SesM protocol packet type")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.sesm_version = ProtoField.new("Sesm Version", "miax.miaxoptions.expressinterface.mei.v1.3.c.sesmversion", ftypes.STRING, nil, nil, nil, "1.0 (right padded with spaces)")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.session_id = ProtoField.new("Session Id", "miax.miaxoptions.expressinterface.mei.v1.3.c.sessionid", ftypes.UINT8, nil, nil, nil, "MIAX assigned ID for the current trading session")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.side = ProtoField.new("Side", "miax.miaxoptions.expressinterface.mei.v1.3.c.side", ftypes.STRING, nil, nil, nil, "Side of this eQuote")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.single_side_quote = ProtoField.new("Single Side Quote", "miax.miaxoptions.expressinterface.mei.v1.3.c.singlesidequote", ftypes.STRING, nil, nil, nil, "1 to 50 single-side quotes")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.single_side_quote_response = ProtoField.new("Single Side Quote Response", "miax.miaxoptions.expressinterface.mei.v1.3.c.singlesidequoteresponse", ftypes.STRING, nil, nil, nil, "1 to 50 single-side quote responses")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.size = ProtoField.new("Size", "miax.miaxoptions.expressinterface.mei.v1.3.c.size", ftypes.UINT32, nil, nil, nil, "Number of contracts. Max Size: 999,999 This can be changed in a replacement eQuote. Not applicable for eQuote cancel because eQuote cancel request will result in entire remaining size to be canceled.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.source = ProtoField.new("Source", "miax.miaxoptions.expressinterface.mei.v1.3.c.source", ftypes.STRING)
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.start_sequence_number = ProtoField.new("Start Sequence Number", "miax.miaxoptions.expressinterface.mei.v1.3.c.startsequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the first packet to be retransmitted")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.strike_price = ProtoField.new("Strike Price", "miax.miaxoptions.expressinterface.mei.v1.3.c.strikeprice", ftypes.DOUBLE, nil, nil, nil, "Explicit strike price of the option. Refer to data types for field processing notes")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.system_status = ProtoField.new("System Status", "miax.miaxoptions.expressinterface.mei.v1.3.c.systemstatus", ftypes.STRING)
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.target_message_id = ProtoField.new("Target Message Id", "miax.miaxoptions.expressinterface.mei.v1.3.c.targetmessageid", ftypes.UINT32, nil, nil, nil, "Zero if this is a new request. Otherwise, Client Message ID of the pending eQuote that is being replaced.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.test_text = ProtoField.new("Test Text", "miax.miaxoptions.expressinterface.mei.v1.3.c.testtext", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.trade_id = ProtoField.new("Trade Id", "miax.miaxoptions.expressinterface.mei.v1.3.c.tradeid", ftypes.UINT32, nil, nil, nil, "MIAX Trade ID")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.trade_status = ProtoField.new("Trade Status", "miax.miaxoptions.expressinterface.mei.v1.3.c.tradestatus", ftypes.STRING)
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.trading_status = ProtoField.new("Trading Status", "miax.miaxoptions.expressinterface.mei.v1.3.c.tradingstatus", ftypes.STRING)
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.trigger_reason = ProtoField.new("Trigger Reason", "miax.miaxoptions.expressinterface.mei.v1.3.c.triggerreason", ftypes.STRING)
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.underlying_symbol = ProtoField.new("Underlying Symbol", "miax.miaxoptions.expressinterface.mei.v1.3.c.underlyingsymbol", ftypes.STRING, nil, nil, nil, "Stock Symbol for the option.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "miax.miaxoptions.expressinterface.mei.v1.3.c.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "Each unsequenced data packet carries one unsequenced message from the higher-level protocol")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.unsequenced_message_type = ProtoField.new("Unsequenced Message Type", "miax.miaxoptions.expressinterface.mei.v1.3.c.unsequencedmessagetype", ftypes.STRING, nil, nil, nil, "Message type of the application message the unsequenced data packet carries")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.username = ProtoField.new("Username", "miax.miaxoptions.expressinterface.mei.v1.3.c.username", ftypes.STRING, nil, nil, nil, "Username issued by MIAX during initial setup")

-- Miax MiaxOptions ExpressInterface Mei 1.3.c Framing
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.packet = ProtoField.new("Packet", "miax.miaxoptions.expressinterface.mei.v1.3.c.packet", ftypes.STRING, nil, nil, nil, "SesM Packet")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.sesm_packet_header = ProtoField.new("Sesm Packet Header", "miax.miaxoptions.expressinterface.mei.v1.3.c.sesmpacketheader", ftypes.STRING)
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.sesm_tcp_packet = ProtoField.new("Sesm Tcp Packet", "miax.miaxoptions.expressinterface.mei.v1.3.c.sesmtcppacket", ftypes.STRING)

-- Miax MiaxOptions ExpressInterface 1.3.c Application Messages
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.arm_protection_settings_notification = ProtoField.new("Arm Protection Settings Notification", "miax.miaxoptions.expressinterface.mei.v1.3.c.armprotectionsettingsnotification", ftypes.STRING, nil, nil, nil, "This message format will be used to notify firms of their ARM settings. All the ARM settings will be published upon system initialization and each subsequent change will also be published.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.arm_settings_update_request = ProtoField.new("Arm Settings Update Request", "miax.miaxoptions.expressinterface.mei.v1.3.c.armsettingsupdaterequest", ftypes.STRING, nil, nil, nil, "Firms can use this message format to set up their ARM protection settings for each session. Changes to these settings can be made throughout the day.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.arm_settings_update_response = ProtoField.new("Arm Settings Update Response", "miax.miaxoptions.expressinterface.mei.v1.3.c.armsettingsupdateresponse", ftypes.STRING, nil, nil, nil, "MIAX uses this format to respond to the firm with a status of their ARM protection settings request.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.bulk_quote_message = ProtoField.new("Bulk Quote Message", "miax.miaxoptions.expressinterface.mei.v1.3.c.bulkquotemessage", ftypes.STRING, nil, nil, nil, "Firms can use this message format to send up to 50 single sided quotes. Single sided quotes enables the firms to prioritize the update of more important quotes and sides ahead of other quotes.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.bulk_quote_response = ProtoField.new("Bulk Quote Response", "miax.miaxoptions.expressinterface.mei.v1.3.c.bulkquoteresponse", ftypes.STRING, nil, nil, nil, "This message format will be used to inform the firm of the status of quotes sent in the bulk quote request.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.cancel_notification = ProtoField.new("Cancel Notification", "miax.miaxoptions.expressinterface.mei.v1.3.c.cancelnotification", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to notify firms about system generated or firm requested quote and eQuote cancels.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.enhanced_quote_e_quote_message = ProtoField.new("Enhanced Quote E Quote Message", "miax.miaxoptions.expressinterface.mei.v1.3.c.enhancedquoteequotemessage", ftypes.STRING, nil, nil, nil, "This is the format for an eQuote message that can be sent either to match with orders and quotes on the MIAX book or when responding to a liquidity seeking event.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.enhanced_quote_e_quote_response = ProtoField.new("Enhanced Quote E Quote Response", "miax.miaxoptions.expressinterface.mei.v1.3.c.enhancedquoteequoteresponse", ftypes.STRING, nil, nil, nil, "This message indicates if the eQuote was accepted or rejected. Note that this message does not report executions. For executions, please refer to the Execution notification. For the unexecuted part that gets canceled, please refer to the Cancel notification.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.execution_notification = ProtoField.new("Execution Notification", "miax.miaxoptions.expressinterface.mei.v1.3.c.executionnotification", ftypes.STRING, nil, nil, nil, "This message format will be used to notify the firms of executions of their quotes and eQuotes.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.liquidity_seeking_event_notification = ProtoField.new("Liquidity Seeking Event Notification", "miax.miaxoptions.expressinterface.mei.v1.3.c.liquidityseekingeventnotification", ftypes.STRING, nil, nil, nil, "This message format will be used to notify firms of opening imbalances and auction initiation.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.mass_quote_cancel_request = ProtoField.new("Mass Quote Cancel Request", "miax.miaxoptions.expressinterface.mei.v1.3.c.massquotecancelrequest", ftypes.STRING, nil, nil, nil, "Firms can use this message format to request the cancelation of all quotes and eQuotes for an MPID, or all quotes and eQuotes for an MPID for all series for an underlying")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.mass_quote_cancel_response = ProtoField.new("Mass Quote Cancel Response", "miax.miaxoptions.expressinterface.mei.v1.3.c.massquotecancelresponse", ftypes.STRING, nil, nil, nil, "This message format will be used to inform the firm about the status of their previous mass quote cancel request.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.quote_protection_reset_request = ProtoField.new("Quote Protection Reset Request", "miax.miaxoptions.expressinterface.mei.v1.3.c.quoteprotectionresetrequest", ftypes.STRING, nil, nil, nil, "Following a quote protection being engaged for a given MPID and underlying, firms must use this message format to reset their Quote Protection in order to start quoting for any option of the specified underlying.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.quote_protection_reset_response = ProtoField.new("Quote Protection Reset Response", "miax.miaxoptions.expressinterface.mei.v1.3.c.quoteprotectionresetresponse", ftypes.STRING, nil, nil, nil, "This message format is used to inform the firms of the status of their Quote Protection Reset request.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.quote_protection_trigger_notification = ProtoField.new("Quote Protection Trigger Notification", "miax.miaxoptions.expressinterface.mei.v1.3.c.quoteprotectiontriggernotification", ftypes.STRING, nil, nil, nil, "This message format will be used to notify firms when an MPID is placed under quote protection. Quote protection can be triggered due to any one of the reasons listed in the message below.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.quote_width_relief_notification = ProtoField.new("Quote Width Relief Notification", "miax.miaxoptions.expressinterface.mei.v1.3.c.quotewidthreliefnotification", ftypes.STRING, nil, nil, nil, "This message format will be used to notify the firms if and when MIAX grants relief to the valid quote width parameters for Opening as specified in the rules and regulatory circulars of MIAX Options market.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.series_update = ProtoField.new("Series Update", "miax.miaxoptions.expressinterface.mei.v1.3.c.seriesupdate", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate all Option series traded on MIAX for the current session on the cloud associated for this connection.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.system_state_notification = ProtoField.new("System State Notification", "miax.miaxoptions.expressinterface.mei.v1.3.c.systemstatenotification", ftypes.STRING, nil, nil, nil, "This message format is used to notify the firms of the state changes of the system. This is an exchange-wide notification and not a symbol or member based notification.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.trading_status_notification = ProtoField.new("Trading Status Notification", "miax.miaxoptions.expressinterface.mei.v1.3.c.tradingstatusnotification", ftypes.STRING, nil, nil, nil, "This message format will be used to notify the firms of changes to the trading status of an option or trigger of market-wide circuit breakers on the MIAX Options market.")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.valid_quote_width_for_opening = ProtoField.new("Valid Quote Width For Opening", "miax.miaxoptions.expressinterface.mei.v1.3.c.validquotewidthforopening", ftypes.STRING, nil, nil, nil, "This message format will be used to convey to the firms the Valid Quote Width settings applicable to the Opening process of MIAX Options market. Each message describes a row of the Valid Quote Width table with a low end of the applicable price range and corresponding maximum quote width. The high end of the applicable price range is up to, but not including the next row's low end applicable price range if provided or infinity for the last row. If the table has to be reloaded, all rows will be resent. Refer to Appendix C for an example.")

-- Miax MiaxOptions ExpressInterface 1.3.c Session Messages
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.client_heartbeat = ProtoField.new("Client Heartbeat", "miax.miaxoptions.expressinterface.mei.v1.3.c.clientheartbeat", ftypes.BYTES, nil, nil, nil, "The client should send a Client Heartbeat packet anytime more than 1 second passes where no data has been sent to the server")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.end_of_session = ProtoField.new("End Of Session", "miax.miaxoptions.expressinterface.mei.v1.3.c.endofsession", ftypes.BYTES, nil, nil, nil, "The server will send an End of Session packet to denote that the current session is finished")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.goodbye_packet = ProtoField.new("Goodbye Packet", "miax.miaxoptions.expressinterface.mei.v1.3.c.goodbyepacket", ftypes.STRING, nil, nil, nil, "The server may send a GoodBye packet to inform the client a reason for termination of the connection just before it terminates the connection")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.login_request = ProtoField.new("Login Request", "miax.miaxoptions.expressinterface.mei.v1.3.c.loginrequest", ftypes.STRING, nil, nil, nil, "The SesM client uses this packet to allow the server to authenticate the client and to convey to the server the last sequenced packet that the client received")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.login_response = ProtoField.new("Login Response", "miax.miaxoptions.expressinterface.mei.v1.3.c.loginresponse", ftypes.STRING, nil, nil, nil, "The SesM server sends a Login response packet in response to a Login request packet from the client")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.logout_request = ProtoField.new("Logout Request", "miax.miaxoptions.expressinterface.mei.v1.3.c.logoutrequest", ftypes.STRING, nil, nil, nil, "The client may send a Logout request packet to request the connection be terminated")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.retransmission_request = ProtoField.new("Retransmission Request", "miax.miaxoptions.expressinterface.mei.v1.3.c.retransmissionrequest", ftypes.STRING, nil, nil, nil, "The SesM client uses this packet to request the server to retransmit a range of packets")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.server_heartbeat = ProtoField.new("Server Heartbeat", "miax.miaxoptions.expressinterface.mei.v1.3.c.serverheartbeat", ftypes.BYTES, nil, nil, nil, "The server should send a Server Heartbeat packet anytime more than 1 second passes where no data has been sent to the client")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.synchronization_complete = ProtoField.new("Synchronization Complete", "miax.miaxoptions.expressinterface.mei.v1.3.c.synchronizationcomplete", ftypes.BYTES, nil, nil, nil, "The server sends a Synchronization complete packet when it is done replaying all the old packets and is ready to start sending new packets")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.test_packet = ProtoField.new("Test Packet", "miax.miaxoptions.expressinterface.mei.v1.3.c.testpacket", ftypes.STRING, nil, nil, nil, "A Test packet can be sent by either side of a SesM connection at anytime; Test packets are intended to provide human readable text that may aid in debugging problems")

-- Miax MiaxOptions ExpressInterface Mei 1.3.c Generated Fields
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.single_side_quote_index = ProtoField.new("Single Side Quote Index", "miax.miaxoptions.expressinterface.mei.v1.3.c.singlesidequoteindex", ftypes.UINT16)
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.single_side_quote_response_index = ProtoField.new("Single Side Quote Response Index", "miax.miaxoptions.expressinterface.mei.v1.3.c.singlesidequoteresponseindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_miax_miaxoptions_expressinterface_mei_v1_3_c.experts.undecoded = ProtoExpert.new("miax.miaxoptions.expressinterface.mei.v1.3.c.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.experts.trailing_bytes = ProtoExpert.new("miax.miaxoptions.expressinterface.mei.v1.3.c.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.experts.sesm_packet_length_too_small = ProtoExpert.new("miax.miaxoptions.expressinterface.mei.v1.3.c.sesmpacketlengthtoosmall", "Sesm Packet Length too small to reach the end of its Sesm Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Miax MiaxOptions ExpressInterface Mei 1.3.c Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 },
  { 5, "DateTime America/New York", 4 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
miax_miaxoptions_expressinterface_mei_v1_3_c.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Miax MiaxOptions ExpressInterface Mei 1.3.c Element Dissection Options
show.application_messages = true
show.session_messages = true
show.structs = true
show.headers = true
show.repeating_groups = true
show.padding = false
show.indexes = true

-- Register Miax MiaxOptions ExpressInterface Mei 1.3.c Show Options
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_miax_miaxoptions_expressinterface_mei_v1_3_c.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_miax_miaxoptions_expressinterface_mei_v1_3_c.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_miax_miaxoptions_expressinterface_mei_v1_3_c.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_miax_miaxoptions_expressinterface_mei_v1_3_c.prefs.show_application_messages then
    show.application_messages = omi_miax_miaxoptions_expressinterface_mei_v1_3_c.prefs.show_application_messages
  end
  if show.headers ~= omi_miax_miaxoptions_expressinterface_mei_v1_3_c.prefs.show_headers then
    show.headers = omi_miax_miaxoptions_expressinterface_mei_v1_3_c.prefs.show_headers
  end
  if show.padding ~= omi_miax_miaxoptions_expressinterface_mei_v1_3_c.prefs.show_padding then
    show.padding = omi_miax_miaxoptions_expressinterface_mei_v1_3_c.prefs.show_padding
  end
  if show.repeating_groups ~= omi_miax_miaxoptions_expressinterface_mei_v1_3_c.prefs.show_repeating_groups then
    show.repeating_groups = omi_miax_miaxoptions_expressinterface_mei_v1_3_c.prefs.show_repeating_groups
  end
  if show.session_messages ~= omi_miax_miaxoptions_expressinterface_mei_v1_3_c.prefs.show_session_messages then
    show.session_messages = omi_miax_miaxoptions_expressinterface_mei_v1_3_c.prefs.show_session_messages
  end
  if show.structs ~= omi_miax_miaxoptions_expressinterface_mei_v1_3_c.prefs.show_structs then
    show.structs = omi_miax_miaxoptions_expressinterface_mei_v1_3_c.prefs.show_structs
  end
  if show.indexes ~= omi_miax_miaxoptions_expressinterface_mei_v1_3_c.prefs.show_indexes then
    show.indexes = omi_miax_miaxoptions_expressinterface_mei_v1_3_c.prefs.show_indexes
  end
  if miax_miaxoptions_expressinterface_mei_v1_3_c.timestamp_format ~= omi_miax_miaxoptions_expressinterface_mei_v1_3_c.prefs.timestamp_format then
    miax_miaxoptions_expressinterface_mei_v1_3_c.timestamp_format = omi_miax_miaxoptions_expressinterface_mei_v1_3_c.prefs.timestamp_format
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
-- Miax MiaxOptions ExpressInterface Mei 1.3.c Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Action

miax_miaxoptions_expressinterface_mei_v1_3_c.action = {}

-- Size: Action
miax_miaxoptions_expressinterface_mei_v1_3_c.action.size = 1

-- Parse: Action
miax_miaxoptions_expressinterface_mei_v1_3_c.action.parse = TvbRange.string

-- Display: Action
miax_miaxoptions_expressinterface_mei_v1_3_c.action.labels = {
  ["S"] = "Action: Set Add Or Update Arm Settings (S)",
  ["D"] = "Action: Delete Arm Settings (D)",
}

miax_miaxoptions_expressinterface_mei_v1_3_c.action.display = function(value)
  return miax_miaxoptions_expressinterface_mei_v1_3_c.action.labels[value] or "Action: Unknown("..value..")"
end

-- Dissect: Action
miax_miaxoptions_expressinterface_mei_v1_3_c.action.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.action.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.action.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Active On Miax: Indicates if this symbol is tradable on MIAX in the current session

miax_miaxoptions_expressinterface_mei_v1_3_c.active_on_miax = {}

-- Size: Active On Miax
miax_miaxoptions_expressinterface_mei_v1_3_c.active_on_miax.size = 1

-- Parse: Active On Miax
miax_miaxoptions_expressinterface_mei_v1_3_c.active_on_miax.parse = TvbRange.string

-- Display: Active On Miax
miax_miaxoptions_expressinterface_mei_v1_3_c.active_on_miax.labels = {
  ["A"] = "Active On Miax: Active Tradable On Miax (A)",
  ["I"] = "Active On Miax: Inactive Not Tradable On Miax (I)",
}

miax_miaxoptions_expressinterface_mei_v1_3_c.active_on_miax.display = function(value)
  return miax_miaxoptions_expressinterface_mei_v1_3_c.active_on_miax.labels[value] or "Active On Miax: Unknown("..value..")"
end

-- Dissect: Active On Miax
miax_miaxoptions_expressinterface_mei_v1_3_c.active_on_miax.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.active_on_miax.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.active_on_miax.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.active_on_miax.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.active_on_miax, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Allowable Engagement Percentage: Percentage of quote size at which the Market Maker wants MIAX to
-- trigger ARM protection for this underlying. Please refer to the rules for details of ARM. Minimum
-- value is 100 (100%). Maximum is 65,535 (65,535%).

miax_miaxoptions_expressinterface_mei_v1_3_c.allowable_engagement_percentage = {}

-- Size: Allowable Engagement Percentage
miax_miaxoptions_expressinterface_mei_v1_3_c.allowable_engagement_percentage.size = 4

-- Parse: Allowable Engagement Percentage
miax_miaxoptions_expressinterface_mei_v1_3_c.allowable_engagement_percentage.parse = TvbRange.le_uint

-- Display: Allowable Engagement Percentage
miax_miaxoptions_expressinterface_mei_v1_3_c.allowable_engagement_percentage.display = function(value)
  return "Allowable Engagement Percentage: "..value
end

-- Dissect: Allowable Engagement Percentage
miax_miaxoptions_expressinterface_mei_v1_3_c.allowable_engagement_percentage.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.allowable_engagement_percentage.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.allowable_engagement_percentage.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.allowable_engagement_percentage.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.allowable_engagement_percentage, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Application Protocol: Eg: MEI1.0 (right padded with spaces)

miax_miaxoptions_expressinterface_mei_v1_3_c.application_protocol = {}

-- Size: Application Protocol
miax_miaxoptions_expressinterface_mei_v1_3_c.application_protocol.size = 8

-- Display: Application Protocol
miax_miaxoptions_expressinterface_mei_v1_3_c.application_protocol.display = function(value)
  return "Application Protocol: "..value
end

-- Dissect: Application Protocol
miax_miaxoptions_expressinterface_mei_v1_3_c.application_protocol.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.application_protocol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.application_protocol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.application_protocol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Arm Settings Update Status

miax_miaxoptions_expressinterface_mei_v1_3_c.arm_settings_update_status = {}

-- Size: Arm Settings Update Status
miax_miaxoptions_expressinterface_mei_v1_3_c.arm_settings_update_status.size = 1

-- Parse: Arm Settings Update Status
miax_miaxoptions_expressinterface_mei_v1_3_c.arm_settings_update_status.parse = TvbRange.string

-- Display: Arm Settings Update Status
miax_miaxoptions_expressinterface_mei_v1_3_c.arm_settings_update_status.display = function(value)
  if value == " " then
    return "Arm Settings Update Status: Settings Applied Successfully (<whitespace>)"
  end
  if value == "A" then
    return "Arm Settings Update Status: Invalid Action (A)"
  end
  if value == "P" then
    return "Arm Settings Update Status: Invalid Allowable Engagement Percentage (P)"
  end
  if value == "D" then
    return "Arm Settings Update Status: Invalid Counting Period (D)"
  end
  if value == "M" then
    return "Arm Settings Update Status: Unknown Mpid (M)"
  end
  if value == "U" then
    return "Arm Settings Update Status: Invalid Underlying (U)"
  end
  if value == "X" then
    return "Arm Settings Update Status: Not Permitted (X)"
  end
  if value == "N" then
    return "Arm Settings Update Status: No Such Arm Settings (N)"
  end
  if value == "Z" then
    return "Arm Settings Update Status: Undefined Error (Z)"
  end

  return "Arm Settings Update Status: Unknown("..value..")"
end

-- Dissect: Arm Settings Update Status
miax_miaxoptions_expressinterface_mei_v1_3_c.arm_settings_update_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.arm_settings_update_status.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.arm_settings_update_status.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.arm_settings_update_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.arm_settings_update_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bulk Quote Index: Bulk Quote Index assigned by MIAX to each quote in bulk quote (quote position
-- in the bulk quote); 0 if status is not for a bulk quote

miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_index = {}

-- Size: Bulk Quote Index
miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_index.size = 1

-- Parse: Bulk Quote Index
miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_index.parse = TvbRange.uint

-- Display: Bulk Quote Index
miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_index.display = function(value)
  return "Bulk Quote Index: "..value
end

-- Dissect: Bulk Quote Index
miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_index.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_index.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_index.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.bulk_quote_index, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bulk Quote Status

miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_status = {}

-- Size: Bulk Quote Status
miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_status.size = 1

-- Parse: Bulk Quote Status
miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_status.parse = TvbRange.string

-- Display: Bulk Quote Status
miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_status.display = function(value)
  if value == " " then
    return "Bulk Quote Status: Bulk Quote Block Is Valid (<whitespace>)"
  end
  if value == "R" then
    return "Bulk Quote Status: Invalid Bulk Quote Block (R)"
  end
  if value == "Z" then
    return "Bulk Quote Status: Undefined Error (Z)"
  end

  return "Bulk Quote Status: Unknown("..value..")"
end

-- Dissect: Bulk Quote Status
miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_status.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_status.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.bulk_quote_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Call Or Put: Option Type

miax_miaxoptions_expressinterface_mei_v1_3_c.call_or_put = {}

-- Size: Call Or Put
miax_miaxoptions_expressinterface_mei_v1_3_c.call_or_put.size = 1

-- Parse: Call Or Put
miax_miaxoptions_expressinterface_mei_v1_3_c.call_or_put.parse = TvbRange.string

-- Display: Call Or Put
miax_miaxoptions_expressinterface_mei_v1_3_c.call_or_put.labels = {
  ["C"] = "Call Or Put: Call (C)",
  ["P"] = "Call Or Put: Put (P)",
}

miax_miaxoptions_expressinterface_mei_v1_3_c.call_or_put.display = function(value)
  return miax_miaxoptions_expressinterface_mei_v1_3_c.call_or_put.labels[value] or "Call Or Put: Unknown("..value..")"
end

-- Dissect: Call Or Put
miax_miaxoptions_expressinterface_mei_v1_3_c.call_or_put.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.call_or_put.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.call_or_put.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.call_or_put.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.call_or_put, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cancel Reason

miax_miaxoptions_expressinterface_mei_v1_3_c.cancel_reason = {}

-- Size: Cancel Reason
miax_miaxoptions_expressinterface_mei_v1_3_c.cancel_reason.size = 1

-- Parse: Cancel Reason
miax_miaxoptions_expressinterface_mei_v1_3_c.cancel_reason.parse = TvbRange.string

-- Display: Cancel Reason
miax_miaxoptions_expressinterface_mei_v1_3_c.cancel_reason.labels = {
  ["E"] = "Cancel Reason: Exchange Initiated Cancel (E)",
  ["U"] = "Cancel Reason: Firm Initiated Cancel (U)",
  ["I"] = "Cancel Reason: Canceled Due To Inactivation Of Option (I)",
  ["R"] = "Cancel Reason: Canceled Due To Arm Protection (R)",
  ["S"] = "Cancel Reason: Cancel For Unexecuted Part Of E Quote (S)",
  ["W"] = "Cancel Reason: Cancel For Quote Unused In Opening Reopening Or Closing (W)",
  ["C"] = "Cancel Reason: Cancel Of Resting Quote Crossed By Opposite Side Quote Of Same Mpid (C)",
  ["M"] = "Cancel Reason: Canceled Due To Deletion Of Mpid (M)",
  ["P"] = "Cancel Reason: Canceled Due To Deletion Of Mpid Underlying Permission (P)",
  ["T"] = "Cancel Reason: Canceled Due To Trading Halt (T)",
}

miax_miaxoptions_expressinterface_mei_v1_3_c.cancel_reason.display = function(value)
  return miax_miaxoptions_expressinterface_mei_v1_3_c.cancel_reason.labels[value] or "Cancel Reason: Unknown("..value..")"
end

-- Dissect: Cancel Reason
miax_miaxoptions_expressinterface_mei_v1_3_c.cancel_reason.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.cancel_reason.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.cancel_reason.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.cancel_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.cancel_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Message Id: Unique message ID assigned by the firm

miax_miaxoptions_expressinterface_mei_v1_3_c.client_message_id = {}

-- Size: Client Message Id
miax_miaxoptions_expressinterface_mei_v1_3_c.client_message_id.size = 4

-- Parse: Client Message Id
miax_miaxoptions_expressinterface_mei_v1_3_c.client_message_id.parse = TvbRange.le_uint

-- Display: Client Message Id
miax_miaxoptions_expressinterface_mei_v1_3_c.client_message_id.display = function(value)
  return "Client Message Id: "..value
end

-- Dissect: Client Message Id
miax_miaxoptions_expressinterface_mei_v1_3_c.client_message_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.client_message_id.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.client_message_id.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.client_message_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.client_message_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Closing Time: Expressed in HH:MM:SS format. Eg: 16:15:00

miax_miaxoptions_expressinterface_mei_v1_3_c.closing_time = {}

-- Size: Closing Time
miax_miaxoptions_expressinterface_mei_v1_3_c.closing_time.size = 8

-- Display: Closing Time
miax_miaxoptions_expressinterface_mei_v1_3_c.closing_time.display = function(value)
  return "Closing Time: "..value
end

-- Dissect: Closing Time
miax_miaxoptions_expressinterface_mei_v1_3_c.closing_time.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.closing_time.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.closing_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.closing_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Computer Id: ID issued by MIAX during initial setup

miax_miaxoptions_expressinterface_mei_v1_3_c.computer_id = {}

-- Size: Computer Id
miax_miaxoptions_expressinterface_mei_v1_3_c.computer_id.size = 8

-- Display: Computer Id
miax_miaxoptions_expressinterface_mei_v1_3_c.computer_id.display = function(value)
  return "Computer Id: "..value
end

-- Dissect: Computer Id
miax_miaxoptions_expressinterface_mei_v1_3_c.computer_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.computer_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.computer_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.computer_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Counting Period: Duration (in number of milliseconds) in which Engagement percentage is
-- calculated in order to determine if the MPID should be put on ARM protection for this underlying.
-- Allowable Range: 100 to 15,000 milliseconds Must be a multiple of 100 milliseconds.

miax_miaxoptions_expressinterface_mei_v1_3_c.counting_period = {}

-- Size: Counting Period
miax_miaxoptions_expressinterface_mei_v1_3_c.counting_period.size = 2

-- Parse: Counting Period
miax_miaxoptions_expressinterface_mei_v1_3_c.counting_period.parse = TvbRange.le_uint

-- Display: Counting Period
miax_miaxoptions_expressinterface_mei_v1_3_c.counting_period.display = function(value)
  return "Counting Period: "..value
end

-- Dissect: Counting Period
miax_miaxoptions_expressinterface_mei_v1_3_c.counting_period.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.counting_period.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.counting_period.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.counting_period.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.counting_period, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- E Quote Action

miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_action = {}

-- Size: E Quote Action
miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_action.size = 1

-- Parse: E Quote Action
miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_action.parse = TvbRange.string

-- Display: E Quote Action
miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_action.labels = {
  ["N"] = "E Quote Action: New E Quote (N)",
  ["C"] = "E Quote Action: Cancel E Quote (C)",
  ["R"] = "E Quote Action: Replace E Quote (R)",
}

miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_action.display = function(value)
  return miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_action.labels[value] or "E Quote Action: Unknown("..value..")"
end

-- Dissect: E Quote Action
miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_action.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_action.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_action.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.e_quote_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- E Quote Id: MIAX assigned ID for eQuote if accepted; Zero if eQuote was rejected. Replaced eQuote
-- will have the same eQuote ID as original.

miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_id = {}

-- Size: E Quote Id
miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_id.size = 8

-- Parse: E Quote Id
miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_id.parse = TvbRange.le_uint64

-- Display: E Quote Id
miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_id.display = function(value)
  return "E Quote Id: "..value
end

-- Dissect: E Quote Id
miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_id.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_id.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.e_quote_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- E Quote Request Status

miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_request_status = {}

-- Size: E Quote Request Status
miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_request_status.size = 1

-- Parse: E Quote Request Status
miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_request_status.parse = TvbRange.string

-- Display: E Quote Request Status
miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_request_status.display = function(value)
  if value == " " then
    return "E Quote Request Status: Request Accepted Successfully (<whitespace>)"
  end
  if value == "I" then
    return "E Quote Request Status: Invalid Product Id (I)"
  end
  if value == "A" then
    return "E Quote Request Status: No Event With Such Event Id (A)"
  end
  if value == "B" then
    return "E Quote Request Status: Invalid E Quote Action (B)"
  end
  if value == "V" then
    return "E Quote Request Status: Invalid Size (V)"
  end
  if value == "M" then
    return "E Quote Request Status: E Quote Size Minimum Required Size (M)"
  end
  if value == "P" then
    return "E Quote Request Status: Invalid Price (P)"
  end
  if value == "T" then
    return "E Quote Request Status: Invalid E Quote Type (T)"
  end
  if value == "S" then
    return "E Quote Request Status: Invalid Side (S)"
  end
  if value == "1" then
    return "E Quote Request Status: E Quote Not Permitted For This Price (1)"
  end
  if value == "2" then
    return "E Quote Request Status: E Quote Not Permitted For This Side (2)"
  end
  if value == "3" then
    return "E Quote Request Status: E Quote Represented By Target Message Id Was Not Found (3)"
  end
  if value == "4" then
    return "E Quote Request Status: Client Message Id Not Unique (4)"
  end
  if value == "U" then
    return "E Quote Request Status: Unknown Mpid (U)"
  end
  if value == "5" then
    return "E Quote Request Status: Rejected Due To Quote Protection (5)"
  end
  if value == "X" then
    return "E Quote Request Status: Not Permitted (X)"
  end
  if value == "K" then
    return "E Quote Request Status: Test E Quote Successfully Accepted Prior To Lqw But Not Placed On Miax Book (K)"
  end
  if value == "C" then
    return "E Quote Request Status: Miax Closed For Trading Of This Product Request Cannot Be Completed (C)"
  end
  if value == "Z" then
    return "E Quote Request Status: Undefined Error (Z)"
  end

  return "E Quote Request Status: Unknown("..value..")"
end

-- Dissect: E Quote Request Status
miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_request_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_request_status.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_request_status.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_request_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.e_quote_request_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- E Quote Type: Type of eQuote

miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_type = {}

-- Size: E Quote Type
miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_type.size = 1

-- Parse: E Quote Type
miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_type.parse = TvbRange.string

-- Display: E Quote Type
miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_type.labels = {
  ["O"] = "E Quote Type: Opg (O)",
  ["A"] = "E Quote Type: Aoc (A)",
  ["I"] = "E Quote Type: Ioc (I)",
  ["F"] = "E Quote Type: Fok (F)",
  ["S"] = "E Quote Type: Iso (S)",
}

miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_type.display = function(value)
  return miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_type.labels[value] or "E Quote Type: Unknown("..value..")"
end

-- Dissect: E Quote Type
miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_type.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_type.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.e_quote_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- End Sequence Number: Sequence number of the last packet to be retransmitted

miax_miaxoptions_expressinterface_mei_v1_3_c.end_sequence_number = {}

-- Size: End Sequence Number
miax_miaxoptions_expressinterface_mei_v1_3_c.end_sequence_number.size = 8

-- Parse: End Sequence Number
miax_miaxoptions_expressinterface_mei_v1_3_c.end_sequence_number.parse = TvbRange.le_uint64

-- Display: End Sequence Number
miax_miaxoptions_expressinterface_mei_v1_3_c.end_sequence_number.display = function(value)
  return "End Sequence Number: "..value
end

-- Dissect: End Sequence Number
miax_miaxoptions_expressinterface_mei_v1_3_c.end_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.end_sequence_number.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.end_sequence_number.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.end_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.end_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Engine Sequence Number: MIAX Engine sequence number of this cancel

miax_miaxoptions_expressinterface_mei_v1_3_c.engine_sequence_number = {}

-- Size: Engine Sequence Number
miax_miaxoptions_expressinterface_mei_v1_3_c.engine_sequence_number.size = 8

-- Parse: Engine Sequence Number
miax_miaxoptions_expressinterface_mei_v1_3_c.engine_sequence_number.parse = TvbRange.le_uint64

-- Display: Engine Sequence Number
miax_miaxoptions_expressinterface_mei_v1_3_c.engine_sequence_number.display = function(value)
  return "Engine Sequence Number: "..value
end

-- Dissect: Engine Sequence Number
miax_miaxoptions_expressinterface_mei_v1_3_c.engine_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.engine_sequence_number.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.engine_sequence_number.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.engine_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.engine_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Id: When eQuote Type = “A”: - For Opening event, Event ID must be zero. Otherwise, eQuote
-- will be rejected. - For other Auction/Timer events, Event ID must match the Event ID of the event
-- in progress (MIAX Event ID that was published in the Liquidity seeking event notification) When
-- eQuote Type is other than “A”: MIAX will ignore Event ID. Firms can send an Event ID of zero.
-- This can be changed in a replacement eQuote.

miax_miaxoptions_expressinterface_mei_v1_3_c.event_id = {}

-- Size: Event Id
miax_miaxoptions_expressinterface_mei_v1_3_c.event_id.size = 4

-- Parse: Event Id
miax_miaxoptions_expressinterface_mei_v1_3_c.event_id.parse = TvbRange.le_uint

-- Display: Event Id
miax_miaxoptions_expressinterface_mei_v1_3_c.event_id.display = function(value)
  return "Event Id: "..value
end

-- Dissect: Event Id
miax_miaxoptions_expressinterface_mei_v1_3_c.event_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.event_id.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.event_id.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.event_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.event_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Type: Type of Event: ‘L’: Liquidity Refresh Mechanism ‘O’: Opening/Reopening Imbalance
-- Mechanism ‘R’: Route Mechanism

miax_miaxoptions_expressinterface_mei_v1_3_c.event_type = {}

-- Size: Event Type
miax_miaxoptions_expressinterface_mei_v1_3_c.event_type.size = 1

-- Parse: Event Type
miax_miaxoptions_expressinterface_mei_v1_3_c.event_type.parse = TvbRange.string

-- Display: Event Type
miax_miaxoptions_expressinterface_mei_v1_3_c.event_type.display = function(value)
  return "Event Type: "..value
end

-- Dissect: Event Type
miax_miaxoptions_expressinterface_mei_v1_3_c.event_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.event_type.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.event_type.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.event_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.event_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution Id: MIAX execution ID

miax_miaxoptions_expressinterface_mei_v1_3_c.execution_id = {}

-- Size: Execution Id
miax_miaxoptions_expressinterface_mei_v1_3_c.execution_id.size = 8

-- Parse: Execution Id
miax_miaxoptions_expressinterface_mei_v1_3_c.execution_id.parse = TvbRange.le_uint64

-- Display: Execution Id
miax_miaxoptions_expressinterface_mei_v1_3_c.execution_id.display = function(value)
  return "Execution Id: "..value
end

-- Dissect: Execution Id
miax_miaxoptions_expressinterface_mei_v1_3_c.execution_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.execution_id.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.execution_id.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.execution_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.execution_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expected Event Time: Expected time of start of the event as specified below: When trading
-- status=”H”, this will be 0 (zero). When trading status =”C”, this will be the time at which
-- Closing rotation will start for this Product When trading status = “R”, this will be the time at
-- which the reopening process will start for this Product

miax_miaxoptions_expressinterface_mei_v1_3_c.expected_event_time = {}

-- Size: Expected Event Time
miax_miaxoptions_expressinterface_mei_v1_3_c.expected_event_time.size = 8

-- Parse: Expected Event Time
miax_miaxoptions_expressinterface_mei_v1_3_c.expected_event_time.parse = TvbRange.le_uint64

-- Display: Expected Event Time
miax_miaxoptions_expressinterface_mei_v1_3_c.expected_event_time.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if miax_miaxoptions_expressinterface_mei_v1_3_c.timestamp_format == 0 then
    return "Expected Event Time: "..value
  end

  -- Parse nanoseconds since midnight
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  -- Full datetime mode (the day the frame that carried it settled on)
  if miax_miaxoptions_expressinterface_mei_v1_3_c.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if miax_miaxoptions_expressinterface_mei_v1_3_c.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Expected Event Time: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%09d", nanoseconds).." America/New York"
      end

      local format = miax_miaxoptions_expressinterface_mei_v1_3_c.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Expected Event Time: "..os.date(format, settled + seconds)..string.format("%09d", nanoseconds)
    end
  end

  -- Time of day mode
  return "Expected Event Time: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", nanoseconds)
end

-- Dissect: Expected Event Time
miax_miaxoptions_expressinterface_mei_v1_3_c.expected_event_time.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.expected_event_time.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.expected_event_time.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.expected_event_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.expected_event_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Date: Expiration date of the option in YYYYMMDD format

miax_miaxoptions_expressinterface_mei_v1_3_c.expiration_date = {}

-- Size: Expiration Date
miax_miaxoptions_expressinterface_mei_v1_3_c.expiration_date.size = 8

-- Display: Expiration Date
miax_miaxoptions_expressinterface_mei_v1_3_c.expiration_date.display = function(value)
  if #value < 8 then
    return "Expiration Date: "..value
  end

  return "Expiration Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Expiration Date
miax_miaxoptions_expressinterface_mei_v1_3_c.expiration_date.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.expiration_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.expiration_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.expiration_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Goodbye Reason: Reason

miax_miaxoptions_expressinterface_mei_v1_3_c.goodbye_reason = {}

-- Size: Goodbye Reason
miax_miaxoptions_expressinterface_mei_v1_3_c.goodbye_reason.size = 1

-- Parse: Goodbye Reason
miax_miaxoptions_expressinterface_mei_v1_3_c.goodbye_reason.parse = TvbRange.string

-- Display: Goodbye Reason
miax_miaxoptions_expressinterface_mei_v1_3_c.goodbye_reason.labels = {
  ["B"] = "Goodbye Reason: Bad Sesm Packet (B)",
  ["L"] = "Goodbye Reason: Timed Out Waiting For Login Packet (L)",
  ["A"] = "Goodbye Reason: Application Terminating Connection (A)",
}

miax_miaxoptions_expressinterface_mei_v1_3_c.goodbye_reason.display = function(value)
  return miax_miaxoptions_expressinterface_mei_v1_3_c.goodbye_reason.labels[value] or "Goodbye Reason: Unknown("..value..")"
end

-- Dissect: Goodbye Reason
miax_miaxoptions_expressinterface_mei_v1_3_c.goodbye_reason.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.goodbye_reason.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.goodbye_reason.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.goodbye_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.goodbye_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Highest Sequence Number: The highest sequence number that the server currently has for the client

miax_miaxoptions_expressinterface_mei_v1_3_c.highest_sequence_number = {}

-- Size: Highest Sequence Number
miax_miaxoptions_expressinterface_mei_v1_3_c.highest_sequence_number.size = 8

-- Parse: Highest Sequence Number
miax_miaxoptions_expressinterface_mei_v1_3_c.highest_sequence_number.parse = TvbRange.le_uint64

-- Display: Highest Sequence Number
miax_miaxoptions_expressinterface_mei_v1_3_c.highest_sequence_number.display = function(value)
  return "Highest Sequence Number: "..value
end

-- Dissect: Highest Sequence Number
miax_miaxoptions_expressinterface_mei_v1_3_c.highest_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.highest_sequence_number.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.highest_sequence_number.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.highest_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.highest_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Imbalance Side: This is the side of the excess liquidity that is waiting to get matched. Usage:
-- When Event Type is ‘O’: Imbalance Side. When Event Type is ‘R’: Side that will be routed. When
-- Event Type is ‘L’: Side of oversized order initiating liquidity refresh. Please refer to Appendix
-- D for details.

miax_miaxoptions_expressinterface_mei_v1_3_c.imbalance_side = {}

-- Size: Imbalance Side
miax_miaxoptions_expressinterface_mei_v1_3_c.imbalance_side.size = 1

-- Parse: Imbalance Side
miax_miaxoptions_expressinterface_mei_v1_3_c.imbalance_side.parse = TvbRange.string

-- Display: Imbalance Side
miax_miaxoptions_expressinterface_mei_v1_3_c.imbalance_side.labels = {
  ["B"] = "Imbalance Side: Bid (B)",
  ["A"] = "Imbalance Side: Ask (A)",
}

miax_miaxoptions_expressinterface_mei_v1_3_c.imbalance_side.display = function(value)
  return miax_miaxoptions_expressinterface_mei_v1_3_c.imbalance_side.labels[value] or "Imbalance Side: Unknown("..value..")"
end

-- Dissect: Imbalance Side
miax_miaxoptions_expressinterface_mei_v1_3_c.imbalance_side.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.imbalance_side.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.imbalance_side.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.imbalance_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.imbalance_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Invalid Quote Count: Number of quotes that were rejected (quotes with status other than “ “)

miax_miaxoptions_expressinterface_mei_v1_3_c.invalid_quote_count = {}

-- Size: Invalid Quote Count
miax_miaxoptions_expressinterface_mei_v1_3_c.invalid_quote_count.size = 1

-- Parse: Invalid Quote Count
miax_miaxoptions_expressinterface_mei_v1_3_c.invalid_quote_count.parse = TvbRange.uint

-- Display: Invalid Quote Count
miax_miaxoptions_expressinterface_mei_v1_3_c.invalid_quote_count.display = function(value)
  return "Invalid Quote Count: "..value
end

-- Dissect: Invalid Quote Count
miax_miaxoptions_expressinterface_mei_v1_3_c.invalid_quote_count.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.invalid_quote_count.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.invalid_quote_count.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.invalid_quote_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.invalid_quote_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Price: Price of this execution

miax_miaxoptions_expressinterface_mei_v1_3_c.last_price = {}

-- Size: Last Price
miax_miaxoptions_expressinterface_mei_v1_3_c.last_price.size = 4

-- Parse: Last Price
miax_miaxoptions_expressinterface_mei_v1_3_c.last_price.parse = TvbRange.le_uint

-- Display: Last Price
miax_miaxoptions_expressinterface_mei_v1_3_c.last_price.display = function(value)
  return "Last Price: "..value
end

-- Translate: Last Price
miax_miaxoptions_expressinterface_mei_v1_3_c.last_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Last Price
miax_miaxoptions_expressinterface_mei_v1_3_c.last_price.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.last_price.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_expressinterface_mei_v1_3_c.last_price.parse(range)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.last_price.translate(raw)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.last_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.last_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Size: Number of contracts executed (not cumulative)

miax_miaxoptions_expressinterface_mei_v1_3_c.last_size = {}

-- Size: Last Size
miax_miaxoptions_expressinterface_mei_v1_3_c.last_size.size = 4

-- Parse: Last Size
miax_miaxoptions_expressinterface_mei_v1_3_c.last_size.parse = TvbRange.le_uint

-- Display: Last Size
miax_miaxoptions_expressinterface_mei_v1_3_c.last_size.display = function(value)
  return "Last Size: "..value
end

-- Dissect: Last Size
miax_miaxoptions_expressinterface_mei_v1_3_c.last_size.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.last_size.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.last_size.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.last_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.last_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Liquidity Type

miax_miaxoptions_expressinterface_mei_v1_3_c.liquidity_type = {}

-- Size: Liquidity Type
miax_miaxoptions_expressinterface_mei_v1_3_c.liquidity_type.size = 1

-- Parse: Liquidity Type
miax_miaxoptions_expressinterface_mei_v1_3_c.liquidity_type.parse = TvbRange.string

-- Display: Liquidity Type
miax_miaxoptions_expressinterface_mei_v1_3_c.liquidity_type.labels = {
  ["Q"] = "Liquidity Type: Quote (Q)",
  ["E"] = "Liquidity Type: E Quote (E)",
}

miax_miaxoptions_expressinterface_mei_v1_3_c.liquidity_type.display = function(value)
  return miax_miaxoptions_expressinterface_mei_v1_3_c.liquidity_type.labels[value] or "Liquidity Type: Unknown("..value..")"
end

-- Dissect: Liquidity Type
miax_miaxoptions_expressinterface_mei_v1_3_c.liquidity_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.liquidity_type.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.liquidity_type.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.liquidity_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.liquidity_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Login Status

miax_miaxoptions_expressinterface_mei_v1_3_c.login_status = {}

-- Size: Login Status
miax_miaxoptions_expressinterface_mei_v1_3_c.login_status.size = 1

-- Parse: Login Status
miax_miaxoptions_expressinterface_mei_v1_3_c.login_status.parse = TvbRange.string

-- Display: Login Status
miax_miaxoptions_expressinterface_mei_v1_3_c.login_status.display = function(value)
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
miax_miaxoptions_expressinterface_mei_v1_3_c.login_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.login_status.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.login_status.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.login_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.login_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Logout Reason: Reason

miax_miaxoptions_expressinterface_mei_v1_3_c.logout_reason = {}

-- Size: Logout Reason
miax_miaxoptions_expressinterface_mei_v1_3_c.logout_reason.size = 1

-- Parse: Logout Reason
miax_miaxoptions_expressinterface_mei_v1_3_c.logout_reason.parse = TvbRange.string

-- Display: Logout Reason
miax_miaxoptions_expressinterface_mei_v1_3_c.logout_reason.display = function(value)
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
miax_miaxoptions_expressinterface_mei_v1_3_c.logout_reason.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.logout_reason.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.logout_reason.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.logout_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.logout_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Logout Text: Free form human readable text to provide more details beyond the reasons mentioned
-- above

miax_miaxoptions_expressinterface_mei_v1_3_c.logout_text = {}

-- Display: Logout Text
miax_miaxoptions_expressinterface_mei_v1_3_c.logout_text.display = function(value)
  return "Logout Text: "..value
end

-- Dissect runtime sized field: Logout Text
miax_miaxoptions_expressinterface_mei_v1_3_c.logout_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.logout_text.display(value, packet, parent, size)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.logout_text, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Long Term Option

miax_miaxoptions_expressinterface_mei_v1_3_c.long_term_option = {}

-- Size: Long Term Option
miax_miaxoptions_expressinterface_mei_v1_3_c.long_term_option.size = 1

-- Parse: Long Term Option
miax_miaxoptions_expressinterface_mei_v1_3_c.long_term_option.parse = TvbRange.string

-- Display: Long Term Option
miax_miaxoptions_expressinterface_mei_v1_3_c.long_term_option.labels = {
  ["Y"] = "Long Term Option: Far Month Expiration As Defined By Miax Rules (Y)",
  ["N"] = "Long Term Option: Near Month Expiration As Defined By Miax Rules (N)",
}

miax_miaxoptions_expressinterface_mei_v1_3_c.long_term_option.display = function(value)
  return miax_miaxoptions_expressinterface_mei_v1_3_c.long_term_option.labels[value] or "Long Term Option: Unknown("..value..")"
end

-- Dissect: Long Term Option
miax_miaxoptions_expressinterface_mei_v1_3_c.long_term_option.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.long_term_option.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.long_term_option.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.long_term_option.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.long_term_option, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Long Term Option Multiplier: Multiplier of the maximum quote width (specified in the previous
-- field) for this range applicable for Long Term Options.

miax_miaxoptions_expressinterface_mei_v1_3_c.long_term_option_multiplier = {}

-- Size: Long Term Option Multiplier
miax_miaxoptions_expressinterface_mei_v1_3_c.long_term_option_multiplier.size = 4

-- Parse: Long Term Option Multiplier
miax_miaxoptions_expressinterface_mei_v1_3_c.long_term_option_multiplier.parse = TvbRange.le_uint

-- Display: Long Term Option Multiplier
miax_miaxoptions_expressinterface_mei_v1_3_c.long_term_option_multiplier.display = function(value)
  return "Long Term Option Multiplier: "..value
end

-- Translate: Long Term Option Multiplier
miax_miaxoptions_expressinterface_mei_v1_3_c.long_term_option_multiplier.translate = function(raw)
  return raw/10000
end

-- Dissect: Long Term Option Multiplier
miax_miaxoptions_expressinterface_mei_v1_3_c.long_term_option_multiplier.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.long_term_option_multiplier.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_expressinterface_mei_v1_3_c.long_term_option_multiplier.parse(range)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.long_term_option_multiplier.translate(raw)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.long_term_option_multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.long_term_option_multiplier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Low End Of Applicable Range: Low end of the price range for which this valid width is applicable.
-- The high end of the price range is up to, but not including the low end of next row or infinity
-- for last row.

miax_miaxoptions_expressinterface_mei_v1_3_c.low_end_of_applicable_range = {}

-- Size: Low End Of Applicable Range
miax_miaxoptions_expressinterface_mei_v1_3_c.low_end_of_applicable_range.size = 4

-- Parse: Low End Of Applicable Range
miax_miaxoptions_expressinterface_mei_v1_3_c.low_end_of_applicable_range.parse = TvbRange.le_uint

-- Display: Low End Of Applicable Range
miax_miaxoptions_expressinterface_mei_v1_3_c.low_end_of_applicable_range.display = function(value)
  return "Low End Of Applicable Range: "..value
end

-- Translate: Low End Of Applicable Range
miax_miaxoptions_expressinterface_mei_v1_3_c.low_end_of_applicable_range.translate = function(raw)
  return raw/10000
end

-- Dissect: Low End Of Applicable Range
miax_miaxoptions_expressinterface_mei_v1_3_c.low_end_of_applicable_range.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.low_end_of_applicable_range.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_expressinterface_mei_v1_3_c.low_end_of_applicable_range.parse(range)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.low_end_of_applicable_range.translate(raw)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.low_end_of_applicable_range.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.low_end_of_applicable_range, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mass Quote Cancel Status

miax_miaxoptions_expressinterface_mei_v1_3_c.mass_quote_cancel_status = {}

-- Size: Mass Quote Cancel Status
miax_miaxoptions_expressinterface_mei_v1_3_c.mass_quote_cancel_status.size = 1

-- Parse: Mass Quote Cancel Status
miax_miaxoptions_expressinterface_mei_v1_3_c.mass_quote_cancel_status.parse = TvbRange.string

-- Display: Mass Quote Cancel Status
miax_miaxoptions_expressinterface_mei_v1_3_c.mass_quote_cancel_status.display = function(value)
  if value == " " then
    return "Mass Quote Cancel Status: Cancel Successful (<whitespace>)"
  end
  if value == "U" then
    return "Mass Quote Cancel Status: Invalid Underlying (U)"
  end
  if value == "I" then
    return "Mass Quote Cancel Status: Mass Quote Cancel Still In Progress (I)"
  end
  if value == "H" then
    return "Mass Quote Cancel Status: Halt Triggered Cleanup Of Quotes Still In Progress (H)"
  end
  if value == "N" then
    return "Mass Quote Cancel Status: All Quote Have Already Been Canceled (N)"
  end
  if value == "X" then
    return "Mass Quote Cancel Status: Not Permitted (X)"
  end
  if value == "M" then
    return "Mass Quote Cancel Status: Unknown Mpid (M)"
  end
  if value == "C" then
    return "Mass Quote Cancel Status: Miax Closed Request Cannot Be Completed (C)"
  end
  if value == "Z" then
    return "Mass Quote Cancel Status: Undefined Error (Z)"
  end

  return "Mass Quote Cancel Status: Unknown("..value..")"
end

-- Dissect: Mass Quote Cancel Status
miax_miaxoptions_expressinterface_mei_v1_3_c.mass_quote_cancel_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.mass_quote_cancel_status.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.mass_quote_cancel_status.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.mass_quote_cancel_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.mass_quote_cancel_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Maximum Quote Width: Quote width applicable for this range for Options that are not Long Term
-- Options.

miax_miaxoptions_expressinterface_mei_v1_3_c.maximum_quote_width = {}

-- Size: Maximum Quote Width
miax_miaxoptions_expressinterface_mei_v1_3_c.maximum_quote_width.size = 4

-- Parse: Maximum Quote Width
miax_miaxoptions_expressinterface_mei_v1_3_c.maximum_quote_width.parse = TvbRange.le_uint

-- Display: Maximum Quote Width
miax_miaxoptions_expressinterface_mei_v1_3_c.maximum_quote_width.display = function(value)
  return "Maximum Quote Width: "..value
end

-- Translate: Maximum Quote Width
miax_miaxoptions_expressinterface_mei_v1_3_c.maximum_quote_width.translate = function(raw)
  return raw/10000
end

-- Dissect: Maximum Quote Width
miax_miaxoptions_expressinterface_mei_v1_3_c.maximum_quote_width.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.maximum_quote_width.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_expressinterface_mei_v1_3_c.maximum_quote_width.parse(range)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.maximum_quote_width.translate(raw)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.maximum_quote_width.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.maximum_quote_width, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mei Version: Eg:MEI1.02

miax_miaxoptions_expressinterface_mei_v1_3_c.mei_version = {}

-- Size: Mei Version
miax_miaxoptions_expressinterface_mei_v1_3_c.mei_version.size = 8

-- Display: Mei Version
miax_miaxoptions_expressinterface_mei_v1_3_c.mei_version.display = function(value)
  return "Mei Version: "..value
end

-- Dissect: Mei Version
miax_miaxoptions_expressinterface_mei_v1_3_c.mei_version.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.mei_version.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.mei_version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.mei_version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Miax Bbo Posting Increment Indicator: This is the Minimum Price Variation as agreed to by the
-- Options industry (penny pilot program) and as published by MIAX

miax_miaxoptions_expressinterface_mei_v1_3_c.miax_bbo_posting_increment_indicator = {}

-- Size: Miax Bbo Posting Increment Indicator
miax_miaxoptions_expressinterface_mei_v1_3_c.miax_bbo_posting_increment_indicator.size = 1

-- Parse: Miax Bbo Posting Increment Indicator
miax_miaxoptions_expressinterface_mei_v1_3_c.miax_bbo_posting_increment_indicator.parse = TvbRange.string

-- Display: Miax Bbo Posting Increment Indicator
miax_miaxoptions_expressinterface_mei_v1_3_c.miax_bbo_posting_increment_indicator.labels = {
  ["P"] = "Miax Bbo Posting Increment Indicator: Penny (P)",
  ["N"] = "Miax Bbo Posting Increment Indicator: Penny Nickel (N)",
  ["D"] = "Miax Bbo Posting Increment Indicator: Nickel Dime (D)",
}

miax_miaxoptions_expressinterface_mei_v1_3_c.miax_bbo_posting_increment_indicator.display = function(value)
  return miax_miaxoptions_expressinterface_mei_v1_3_c.miax_bbo_posting_increment_indicator.labels[value] or "Miax Bbo Posting Increment Indicator: Unknown("..value..")"
end

-- Dissect: Miax Bbo Posting Increment Indicator
miax_miaxoptions_expressinterface_mei_v1_3_c.miax_bbo_posting_increment_indicator.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.miax_bbo_posting_increment_indicator.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.miax_bbo_posting_increment_indicator.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.miax_bbo_posting_increment_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.miax_bbo_posting_increment_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mpid: MIAX assigned ID of the Market Maker

miax_miaxoptions_expressinterface_mei_v1_3_c.mpid = {}

-- Size: Mpid
miax_miaxoptions_expressinterface_mei_v1_3_c.mpid.size = 4

-- Display: Mpid
miax_miaxoptions_expressinterface_mei_v1_3_c.mpid.display = function(value)
  return "Mpid: "..value
end

-- Dissect: Mpid
miax_miaxoptions_expressinterface_mei_v1_3_c.mpid.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.mpid.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.mpid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.mpid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mpv Class: This valid width record is applicable for Options in this MPV class

miax_miaxoptions_expressinterface_mei_v1_3_c.mpv_class = {}

-- Size: Mpv Class
miax_miaxoptions_expressinterface_mei_v1_3_c.mpv_class.size = 1

-- Parse: Mpv Class
miax_miaxoptions_expressinterface_mei_v1_3_c.mpv_class.parse = TvbRange.string

-- Display: Mpv Class
miax_miaxoptions_expressinterface_mei_v1_3_c.mpv_class.labels = {
  ["P"] = "Mpv Class: Penny (P)",
  ["N"] = "Mpv Class: Penny Nickel (N)",
  ["D"] = "Mpv Class: Nickel Dime (D)",
}

miax_miaxoptions_expressinterface_mei_v1_3_c.mpv_class.display = function(value)
  return miax_miaxoptions_expressinterface_mei_v1_3_c.mpv_class.labels[value] or "Mpv Class: Unknown("..value..")"
end

-- Dissect: Mpv Class
miax_miaxoptions_expressinterface_mei_v1_3_c.mpv_class.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.mpv_class.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.mpv_class.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.mpv_class.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.mpv_class, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Notification Time: Time at which this was generated by MIAX system.

miax_miaxoptions_expressinterface_mei_v1_3_c.notification_time = {}

-- Size: Notification Time
miax_miaxoptions_expressinterface_mei_v1_3_c.notification_time.size = 8

-- Parse: Notification Time
miax_miaxoptions_expressinterface_mei_v1_3_c.notification_time.parse = TvbRange.le_uint64

-- Display: Notification Time
miax_miaxoptions_expressinterface_mei_v1_3_c.notification_time.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if miax_miaxoptions_expressinterface_mei_v1_3_c.timestamp_format == 0 then
    return "Notification Time: "..value
  end

  -- Parse nanoseconds since midnight
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  -- Full datetime mode (the day the frame that carried it settled on)
  if miax_miaxoptions_expressinterface_mei_v1_3_c.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if miax_miaxoptions_expressinterface_mei_v1_3_c.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Notification Time: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%09d", nanoseconds).." America/New York"
      end

      local format = miax_miaxoptions_expressinterface_mei_v1_3_c.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Notification Time: "..os.date(format, settled + seconds)..string.format("%09d", nanoseconds)
    end
  end

  -- Time of day mode
  return "Notification Time: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", nanoseconds)
end

-- Dissect: Notification Time
miax_miaxoptions_expressinterface_mei_v1_3_c.notification_time.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.notification_time.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.notification_time.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.notification_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.notification_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Opening Time: Expressed in HH:MM:SS format. Eg: 09:30:00

miax_miaxoptions_expressinterface_mei_v1_3_c.opening_time = {}

-- Size: Opening Time
miax_miaxoptions_expressinterface_mei_v1_3_c.opening_time.size = 8

-- Display: Opening Time
miax_miaxoptions_expressinterface_mei_v1_3_c.opening_time.display = function(value)
  return "Opening Time: "..value
end

-- Dissect: Opening Time
miax_miaxoptions_expressinterface_mei_v1_3_c.opening_time.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.opening_time.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.opening_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.opening_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Opening Underlying Market Code: Options opening will be triggered on receipt of Opening
-- quote/trade from this Underlying market

miax_miaxoptions_expressinterface_mei_v1_3_c.opening_underlying_market_code = {}

-- Size: Opening Underlying Market Code
miax_miaxoptions_expressinterface_mei_v1_3_c.opening_underlying_market_code.size = 1

-- Parse: Opening Underlying Market Code
miax_miaxoptions_expressinterface_mei_v1_3_c.opening_underlying_market_code.parse = TvbRange.string

-- Display: Opening Underlying Market Code
miax_miaxoptions_expressinterface_mei_v1_3_c.opening_underlying_market_code.labels = {
  ["A"] = "Opening Underlying Market Code: Nyse Amex (A)",
  ["B"] = "Opening Underlying Market Code: Nasdaq Omx Bx (B)",
  ["C"] = "Opening Underlying Market Code: National Stock Exchange (C)",
  ["D"] = "Opening Underlying Market Code: Finra Adf (D)",
  ["E"] = "Opening Underlying Market Code: Market Independent Any Market That Opens First (E)",
  ["I"] = "Opening Underlying Market Code: International Securities Exchange (I)",
  ["J"] = "Opening Underlying Market Code: Edga Exchange Inc (J)",
  ["K"] = "Opening Underlying Market Code: Edgx Exchange Inc (K)",
  ["M"] = "Opening Underlying Market Code: Chicago Stock Exchange (M)",
  ["N"] = "Opening Underlying Market Code: Nyse Euronext (N)",
  ["P"] = "Opening Underlying Market Code: Nyse Arca Exchange (P)",
  ["Q"] = "Opening Underlying Market Code: Nasdaq Omx Via Utp Feed (Q)",
  ["T"] = "Opening Underlying Market Code: Nasdaq Omx Via Cta Feed (T)",
  ["W"] = "Opening Underlying Market Code: Chicago Board Options Exchange (W)",
  ["X"] = "Opening Underlying Market Code: Nasdaq Omx Phlx (X)",
  ["Y"] = "Opening Underlying Market Code: Bats Y Exchange Inc (Y)",
  ["Z"] = "Opening Underlying Market Code: Bats Exchange Inc (Z)",
}

miax_miaxoptions_expressinterface_mei_v1_3_c.opening_underlying_market_code.display = function(value)
  return miax_miaxoptions_expressinterface_mei_v1_3_c.opening_underlying_market_code.labels[value] or "Opening Underlying Market Code: Unknown("..value..")"
end

-- Dissect: Opening Underlying Market Code
miax_miaxoptions_expressinterface_mei_v1_3_c.opening_underlying_market_code.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.opening_underlying_market_code.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.opening_underlying_market_code.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.opening_underlying_market_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.opening_underlying_market_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Price up to which the Market Maker is willing to match. Max Price: 99,999.999 This can be
-- changed in a replacement eQuote. This is ignored for eQuote cancels.

miax_miaxoptions_expressinterface_mei_v1_3_c.price = {}

-- Size: Price
miax_miaxoptions_expressinterface_mei_v1_3_c.price.size = 4

-- Parse: Price
miax_miaxoptions_expressinterface_mei_v1_3_c.price.parse = TvbRange.le_uint

-- Display: Price
miax_miaxoptions_expressinterface_mei_v1_3_c.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
miax_miaxoptions_expressinterface_mei_v1_3_c.price.translate = function(raw)
  return raw/10000
end

-- Dissect: Price
miax_miaxoptions_expressinterface_mei_v1_3_c.price.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.price.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_expressinterface_mei_v1_3_c.price.parse(range)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.price.translate(raw)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Priority Quote Width: Maximum allowable width for a quote for this Option during regular trading
-- in order to be considered as Priority Quote. 0 when Priority Quote Width is not applicable.

miax_miaxoptions_expressinterface_mei_v1_3_c.priority_quote_width = {}

-- Size: Priority Quote Width
miax_miaxoptions_expressinterface_mei_v1_3_c.priority_quote_width.size = 4

-- Parse: Priority Quote Width
miax_miaxoptions_expressinterface_mei_v1_3_c.priority_quote_width.parse = TvbRange.le_uint

-- Display: Priority Quote Width
miax_miaxoptions_expressinterface_mei_v1_3_c.priority_quote_width.display = function(value)
  return "Priority Quote Width: "..value
end

-- Translate: Priority Quote Width
miax_miaxoptions_expressinterface_mei_v1_3_c.priority_quote_width.translate = function(raw)
  return raw/10000
end

-- Dissect: Priority Quote Width
miax_miaxoptions_expressinterface_mei_v1_3_c.priority_quote_width.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.priority_quote_width.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_expressinterface_mei_v1_3_c.priority_quote_width.parse(range)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.priority_quote_width.translate(raw)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.priority_quote_width.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.priority_quote_width, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Add Update Time: Time at which this product is added/updated on MIAX system today.

miax_miaxoptions_expressinterface_mei_v1_3_c.product_add_update_time = {}

-- Size: Product Add Update Time
miax_miaxoptions_expressinterface_mei_v1_3_c.product_add_update_time.size = 8

-- Parse: Product Add Update Time
miax_miaxoptions_expressinterface_mei_v1_3_c.product_add_update_time.parse = TvbRange.le_uint64

-- Display: Product Add Update Time
miax_miaxoptions_expressinterface_mei_v1_3_c.product_add_update_time.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if miax_miaxoptions_expressinterface_mei_v1_3_c.timestamp_format == 0 then
    return "Product Add Update Time: "..value
  end

  -- Parse nanoseconds since midnight
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  -- Full datetime mode (the day the frame that carried it settled on)
  if miax_miaxoptions_expressinterface_mei_v1_3_c.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if miax_miaxoptions_expressinterface_mei_v1_3_c.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Product Add Update Time: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%09d", nanoseconds).." America/New York"
      end

      local format = miax_miaxoptions_expressinterface_mei_v1_3_c.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Product Add Update Time: "..os.date(format, settled + seconds)..string.format("%09d", nanoseconds)
    end
  end

  -- Time of day mode
  return "Product Add Update Time: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", nanoseconds)
end

-- Dissect: Product Add Update Time
miax_miaxoptions_expressinterface_mei_v1_3_c.product_add_update_time.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.product_add_update_time.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.product_add_update_time.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.product_add_update_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.product_add_update_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Id: MIAX Product ID mapped to a given option. It is assigned per trading session and is
-- valid for that session.

miax_miaxoptions_expressinterface_mei_v1_3_c.product_id = {}

-- Size: Product Id
miax_miaxoptions_expressinterface_mei_v1_3_c.product_id.size = 4

-- Parse: Product Id
miax_miaxoptions_expressinterface_mei_v1_3_c.product_id.parse = TvbRange.le_uint

-- Display: Product Id
miax_miaxoptions_expressinterface_mei_v1_3_c.product_id.display = function(value)
  return "Product Id: "..value
end

-- Dissect: Product Id
miax_miaxoptions_expressinterface_mei_v1_3_c.product_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.product_id.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.product_id.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.product_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.product_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity 1: Usage: When Event Type is ‘O’, ‘L’ or ‘R’: MatchQty - Number of contracts ready to be
-- matched (both buyers and sellers already present). Other Event Types: 0 (zero) Please refer to
-- Appendix D for details.

miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_1 = {}

-- Size: Quantity 1
miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_1.size = 4

-- Parse: Quantity 1
miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_1.parse = TvbRange.le_uint

-- Display: Quantity 1
miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_1.display = function(value)
  return "Quantity 1: "..value
end

-- Dissect: Quantity 1
miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_1.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_1.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_1.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.quantity_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity 2: Usage: When Event Type is ‘O’, ‘L’ or ‘R’: Routable Quantity. Number of contracts
-- that may be routed. Other Event Types: 0 (zero) Please refer to Appendix D for details.

miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_2 = {}

-- Size: Quantity 2
miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_2.size = 4

-- Parse: Quantity 2
miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_2.parse = TvbRange.le_uint

-- Display: Quantity 2
miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_2.display = function(value)
  return "Quantity 2: "..value
end

-- Dissect: Quantity 2
miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_2.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_2.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_2.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.quantity_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity 3: Usage: When Event Type is ‘O’,‘L’ or ‘R’: Imbalance Quantity. Number of contracts on
-- the Imbalance Side that cannot be matched. Other Event Types: 0 (zero) Please refer to Appendix D
-- for details.

miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_3 = {}

-- Size: Quantity 3
miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_3.size = 4

-- Parse: Quantity 3
miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_3.parse = TvbRange.le_uint

-- Display: Quantity 3
miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_3.display = function(value)
  return "Quantity 3: "..value
end

-- Dissect: Quantity 3
miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_3.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_3.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_3.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.quantity_3, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity 4: Usage: When Event Type is ‘O’, ‘L’ or ‘R’: Must Fill Quantity. Number of contracts,
-- on the provided Side, that must be matched at the provided Price. These contracts are crossing
-- the provided Price and MIAX is seeking liquidity for these contracts. Other Event Types: 0 (zero)
-- Please refer to Appendix D for details.

miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_4 = {}

-- Size: Quantity 4
miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_4.size = 4

-- Parse: Quantity 4
miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_4.parse = TvbRange.le_uint

-- Display: Quantity 4
miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_4.display = function(value)
  return "Quantity 4: "..value
end

-- Dissect: Quantity 4
miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_4.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_4.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_4.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.quantity_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Acceptance Increment Indicator: This is the Minimum Price Variation for Quote acceptance as
-- per MIAX rules

miax_miaxoptions_expressinterface_mei_v1_3_c.quote_acceptance_increment_indicator = {}

-- Size: Quote Acceptance Increment Indicator
miax_miaxoptions_expressinterface_mei_v1_3_c.quote_acceptance_increment_indicator.size = 1

-- Parse: Quote Acceptance Increment Indicator
miax_miaxoptions_expressinterface_mei_v1_3_c.quote_acceptance_increment_indicator.parse = TvbRange.string

-- Display: Quote Acceptance Increment Indicator
miax_miaxoptions_expressinterface_mei_v1_3_c.quote_acceptance_increment_indicator.labels = {
  ["P"] = "Quote Acceptance Increment Indicator: Penny (P)",
  ["N"] = "Quote Acceptance Increment Indicator: Penny Nickel (N)",
  ["D"] = "Quote Acceptance Increment Indicator: Nickel Dime (D)",
}

miax_miaxoptions_expressinterface_mei_v1_3_c.quote_acceptance_increment_indicator.display = function(value)
  return miax_miaxoptions_expressinterface_mei_v1_3_c.quote_acceptance_increment_indicator.labels[value] or "Quote Acceptance Increment Indicator: Unknown("..value..")"
end

-- Dissect: Quote Acceptance Increment Indicator
miax_miaxoptions_expressinterface_mei_v1_3_c.quote_acceptance_increment_indicator.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.quote_acceptance_increment_indicator.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.quote_acceptance_increment_indicator.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.quote_acceptance_increment_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.quote_acceptance_increment_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Ack Time: Time at which MIAX engine generated this response.

miax_miaxoptions_expressinterface_mei_v1_3_c.quote_ack_time = {}

-- Size: Quote Ack Time
miax_miaxoptions_expressinterface_mei_v1_3_c.quote_ack_time.size = 8

-- Parse: Quote Ack Time
miax_miaxoptions_expressinterface_mei_v1_3_c.quote_ack_time.parse = TvbRange.le_uint64

-- Display: Quote Ack Time
miax_miaxoptions_expressinterface_mei_v1_3_c.quote_ack_time.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if miax_miaxoptions_expressinterface_mei_v1_3_c.timestamp_format == 0 then
    return "Quote Ack Time: "..value
  end

  -- Parse nanoseconds since midnight
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  -- Full datetime mode (the day the frame that carried it settled on)
  if miax_miaxoptions_expressinterface_mei_v1_3_c.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if miax_miaxoptions_expressinterface_mei_v1_3_c.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Quote Ack Time: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%09d", nanoseconds).." America/New York"
      end

      local format = miax_miaxoptions_expressinterface_mei_v1_3_c.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Quote Ack Time: "..os.date(format, settled + seconds)..string.format("%09d", nanoseconds)
    end
  end

  -- Time of day mode
  return "Quote Ack Time: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", nanoseconds)
end

-- Dissect: Quote Ack Time
miax_miaxoptions_expressinterface_mei_v1_3_c.quote_ack_time.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.quote_ack_time.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.quote_ack_time.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.quote_ack_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.quote_ack_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Count: Number of quotes in this bulk quote message.

miax_miaxoptions_expressinterface_mei_v1_3_c.quote_count = {}

-- Size: Quote Count
miax_miaxoptions_expressinterface_mei_v1_3_c.quote_count.size = 1

-- Parse: Quote Count
miax_miaxoptions_expressinterface_mei_v1_3_c.quote_count.parse = TvbRange.uint

-- Display: Quote Count
miax_miaxoptions_expressinterface_mei_v1_3_c.quote_count.display = function(value)
  return "Quote Count: "..value
end

-- Dissect: Quote Count
miax_miaxoptions_expressinterface_mei_v1_3_c.quote_count.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.quote_count.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.quote_count.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.quote_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.quote_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Protection Reset Status

miax_miaxoptions_expressinterface_mei_v1_3_c.quote_protection_reset_status = {}

-- Size: Quote Protection Reset Status
miax_miaxoptions_expressinterface_mei_v1_3_c.quote_protection_reset_status.size = 1

-- Parse: Quote Protection Reset Status
miax_miaxoptions_expressinterface_mei_v1_3_c.quote_protection_reset_status.parse = TvbRange.string

-- Display: Quote Protection Reset Status
miax_miaxoptions_expressinterface_mei_v1_3_c.quote_protection_reset_status.display = function(value)
  if value == " " then
    return "Quote Protection Reset Status: Quote Protection Reset Successful (<whitespace>)"
  end
  if value == "U" then
    return "Quote Protection Reset Status: Invalid Underlying (U)"
  end
  if value == "I" then
    return "Quote Protection Reset Status: Mass Quote Cancel Still In Progress (I)"
  end
  if value == "H" then
    return "Quote Protection Reset Status: Halt Triggered Cleanup Of Quotes Still In Progress (H)"
  end
  if value == "M" then
    return "Quote Protection Reset Status: Unknown Mpid (M)"
  end
  if value == "X" then
    return "Quote Protection Reset Status: Not Permitted (X)"
  end
  if value == "C" then
    return "Quote Protection Reset Status: Miax Closed Request Cannot Be Completed (C)"
  end
  if value == "Z" then
    return "Quote Protection Reset Status: Undefined Error (Z)"
  end

  return "Quote Protection Reset Status: Unknown("..value..")"
end

-- Dissect: Quote Protection Reset Status
miax_miaxoptions_expressinterface_mei_v1_3_c.quote_protection_reset_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.quote_protection_reset_status.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.quote_protection_reset_status.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.quote_protection_reset_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.quote_protection_reset_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Status

miax_miaxoptions_expressinterface_mei_v1_3_c.quote_status = {}

-- Size: Quote Status
miax_miaxoptions_expressinterface_mei_v1_3_c.quote_status.size = 1

-- Parse: Quote Status
miax_miaxoptions_expressinterface_mei_v1_3_c.quote_status.parse = TvbRange.string

-- Display: Quote Status
miax_miaxoptions_expressinterface_mei_v1_3_c.quote_status.display = function(value)
  if value == " " then
    return "Quote Status: Quote Successfully Accepted (<whitespace>)"
  end
  if value == "T" then
    return "Quote Status: Test Quote Successfully Accepted Prior To Lqw But Not Placed On Miax Book (T)"
  end
  if value == "C" then
    return "Quote Status: Miax Closed For Trading Of This Product Request Cannot Be Completed (C)"
  end
  if value == "O" then
    return "Quote Status: Invalid Product Id (O)"
  end
  if value == "P" then
    return "Quote Status: Invalid Price (P)"
  end
  if value == "Q" then
    return "Quote Status: Invalid Size (Q)"
  end
  if value == "S" then
    return "Quote Status: Invalid Side (S)"
  end
  if value == "U" then
    return "Quote Status: Unknown Mpid (U)"
  end
  if value == "X" then
    return "Quote Status: Not Permitted (X)"
  end
  if value == "M" then
    return "Quote Status: Quote Size Minimum Required Size (M)"
  end
  if value == "R" then
    return "Quote Status: Rejected Due To Quote Protection (R)"
  end
  if value == "Z" then
    return "Quote Status: Undefined Error (Z)"
  end

  return "Quote Status: Unknown("..value..")"
end

-- Dissect: Quote Status
miax_miaxoptions_expressinterface_mei_v1_3_c.quote_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.quote_status.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.quote_status.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.quote_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.quote_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quotee Quote Side: This is the side of the liquidity that is being canceled

miax_miaxoptions_expressinterface_mei_v1_3_c.quotee_quote_side = {}

-- Size: Quotee Quote Side
miax_miaxoptions_expressinterface_mei_v1_3_c.quotee_quote_side.size = 1

-- Parse: Quotee Quote Side
miax_miaxoptions_expressinterface_mei_v1_3_c.quotee_quote_side.parse = TvbRange.string

-- Display: Quotee Quote Side
miax_miaxoptions_expressinterface_mei_v1_3_c.quotee_quote_side.labels = {
  ["B"] = "Quotee Quote Side: Bid (B)",
  ["A"] = "Quotee Quote Side: Ask (A)",
}

miax_miaxoptions_expressinterface_mei_v1_3_c.quotee_quote_side.display = function(value)
  return miax_miaxoptions_expressinterface_mei_v1_3_c.quotee_quote_side.labels[value] or "Quotee Quote Side: Unknown("..value..")"
end

-- Dissect: Quotee Quote Side
miax_miaxoptions_expressinterface_mei_v1_3_c.quotee_quote_side.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.quotee_quote_side.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.quotee_quote_side.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.quotee_quote_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.quotee_quote_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Relief Multiplier: Relief is the multiplier times the regular acceptable quote width. Eg: For a
-- series with quote width of $0.25, a relief multiplier of 2 implies that the acceptable quote
-- width is $0.50.

miax_miaxoptions_expressinterface_mei_v1_3_c.relief_multiplier = {}

-- Size: Relief Multiplier
miax_miaxoptions_expressinterface_mei_v1_3_c.relief_multiplier.size = 4

-- Parse: Relief Multiplier
miax_miaxoptions_expressinterface_mei_v1_3_c.relief_multiplier.parse = TvbRange.le_uint

-- Display: Relief Multiplier
miax_miaxoptions_expressinterface_mei_v1_3_c.relief_multiplier.display = function(value)
  return "Relief Multiplier: "..value
end

-- Translate: Relief Multiplier
miax_miaxoptions_expressinterface_mei_v1_3_c.relief_multiplier.translate = function(raw)
  return raw/10000
end

-- Dissect: Relief Multiplier
miax_miaxoptions_expressinterface_mei_v1_3_c.relief_multiplier.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.relief_multiplier.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_expressinterface_mei_v1_3_c.relief_multiplier.parse(range)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.relief_multiplier.translate(raw)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.relief_multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.relief_multiplier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Sequence Number: Specifies client requested sequence number: next sequence number the
-- client wants to receive upon connection, or 0 to start receiving only new messages without any
-- replay of old messages

miax_miaxoptions_expressinterface_mei_v1_3_c.requested_sequence_number = {}

-- Size: Requested Sequence Number
miax_miaxoptions_expressinterface_mei_v1_3_c.requested_sequence_number.size = 8

-- Parse: Requested Sequence Number
miax_miaxoptions_expressinterface_mei_v1_3_c.requested_sequence_number.parse = TvbRange.le_uint64

-- Display: Requested Sequence Number
miax_miaxoptions_expressinterface_mei_v1_3_c.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
miax_miaxoptions_expressinterface_mei_v1_3_c.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.requested_sequence_number.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Session: Specifies the session the client would like to log into, or zero to log into
-- the currently active session

miax_miaxoptions_expressinterface_mei_v1_3_c.requested_session = {}

-- Size: Requested Session
miax_miaxoptions_expressinterface_mei_v1_3_c.requested_session.size = 1

-- Parse: Requested Session
miax_miaxoptions_expressinterface_mei_v1_3_c.requested_session.parse = TvbRange.uint

-- Display: Requested Session
miax_miaxoptions_expressinterface_mei_v1_3_c.requested_session.display = function(value)
  return "Requested Session: "..value
end

-- Dissect: Requested Session
miax_miaxoptions_expressinterface_mei_v1_3_c.requested_session.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.requested_session.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.requested_session.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.requested_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.requested_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 1: * Reserved for future use *

miax_miaxoptions_expressinterface_mei_v1_3_c.reserved_1 = {}

-- Size: Reserved 1
miax_miaxoptions_expressinterface_mei_v1_3_c.reserved_1.size = 1

-- Parse: Reserved 1
miax_miaxoptions_expressinterface_mei_v1_3_c.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
miax_miaxoptions_expressinterface_mei_v1_3_c.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
miax_miaxoptions_expressinterface_mei_v1_3_c.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.reserved_1.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.reserved_1.parse(range):tohex(false, " ")
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 12: ** Reserved for future use. **

miax_miaxoptions_expressinterface_mei_v1_3_c.reserved_12 = {}

-- Size: Reserved 12
miax_miaxoptions_expressinterface_mei_v1_3_c.reserved_12.size = 12

-- Parse: Reserved 12
miax_miaxoptions_expressinterface_mei_v1_3_c.reserved_12.parse = TvbRange.bytes

-- Display: Reserved 12
miax_miaxoptions_expressinterface_mei_v1_3_c.reserved_12.display = function(value)
  return "Reserved 12: "..value
end

-- Dissect: Reserved 12
miax_miaxoptions_expressinterface_mei_v1_3_c.reserved_12.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.reserved_12.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.reserved_12.parse(range):tohex(false, " ")
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.reserved_12.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.reserved_12, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 8: ** Reserved for future use **

miax_miaxoptions_expressinterface_mei_v1_3_c.reserved_8 = {}

-- Size: Reserved 8
miax_miaxoptions_expressinterface_mei_v1_3_c.reserved_8.size = 8

-- Parse: Reserved 8
miax_miaxoptions_expressinterface_mei_v1_3_c.reserved_8.parse = TvbRange.bytes

-- Display: Reserved 8
miax_miaxoptions_expressinterface_mei_v1_3_c.reserved_8.display = function(value)
  return "Reserved 8: "..value
end

-- Dissect: Reserved 8
miax_miaxoptions_expressinterface_mei_v1_3_c.reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.reserved_8.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.reserved_8.parse(range):tohex(false, " ")
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.reserved_8, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Restricted Option

miax_miaxoptions_expressinterface_mei_v1_3_c.restricted_option = {}

-- Size: Restricted Option
miax_miaxoptions_expressinterface_mei_v1_3_c.restricted_option.size = 1

-- Parse: Restricted Option
miax_miaxoptions_expressinterface_mei_v1_3_c.restricted_option.parse = TvbRange.string

-- Display: Restricted Option
miax_miaxoptions_expressinterface_mei_v1_3_c.restricted_option.labels = {
  ["Y"] = "Restricted Option: Miax Will Accept Position Closing Orders Only (Y)",
  ["N"] = "Restricted Option: Miax Will Accept Open And Close Positions (N)",
}

miax_miaxoptions_expressinterface_mei_v1_3_c.restricted_option.display = function(value)
  return miax_miaxoptions_expressinterface_mei_v1_3_c.restricted_option.labels[value] or "Restricted Option: Unknown("..value..")"
end

-- Dissect: Restricted Option
miax_miaxoptions_expressinterface_mei_v1_3_c.restricted_option.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.restricted_option.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.restricted_option.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.restricted_option.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.restricted_option, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol: Option Security Symbol

miax_miaxoptions_expressinterface_mei_v1_3_c.security_symbol = {}

-- Size: Security Symbol
miax_miaxoptions_expressinterface_mei_v1_3_c.security_symbol.size = 6

-- Display: Security Symbol
miax_miaxoptions_expressinterface_mei_v1_3_c.security_symbol.display = function(value)
  return "Security Symbol: "..value
end

-- Dissect: Security Symbol
miax_miaxoptions_expressinterface_mei_v1_3_c.security_symbol.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.security_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.security_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.security_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of this sequenced data packet

miax_miaxoptions_expressinterface_mei_v1_3_c.sequence_number = {}

-- Size: Sequence Number
miax_miaxoptions_expressinterface_mei_v1_3_c.sequence_number.size = 8

-- Parse: Sequence Number
miax_miaxoptions_expressinterface_mei_v1_3_c.sequence_number.parse = TvbRange.le_uint64

-- Display: Sequence Number
miax_miaxoptions_expressinterface_mei_v1_3_c.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
miax_miaxoptions_expressinterface_mei_v1_3_c.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.sequence_number.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.sequence_number.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequenced Message Type: Message type of the application message the sequenced data packet carries

miax_miaxoptions_expressinterface_mei_v1_3_c.sequenced_message_type = {}

-- Size: Sequenced Message Type
miax_miaxoptions_expressinterface_mei_v1_3_c.sequenced_message_type.size = 2

-- Parse: Sequenced Message Type
miax_miaxoptions_expressinterface_mei_v1_3_c.sequenced_message_type.parse = TvbRange.string

-- Display: Sequenced Message Type
miax_miaxoptions_expressinterface_mei_v1_3_c.sequenced_message_type.labels = {
  ["SU"] = "Sequenced Message Type: Series Update (SU)",
  ["QW"] = "Sequenced Message Type: Valid Quote Width For Opening (QW)",
  ["ER"] = "Sequenced Message Type: Enhanced Quote E Quote Response (ER)",
  ["SN"] = "Sequenced Message Type: System State Notification (SN)",
  ["TN"] = "Sequenced Message Type: Trading Status Notification (TN)",
  ["QN"] = "Sequenced Message Type: Quote Width Relief Notification (QN)",
  ["AN"] = "Sequenced Message Type: Arm Protection Settings Notification (AN)",
  ["XN"] = "Sequenced Message Type: Cancel Notification (XN)",
  ["EN"] = "Sequenced Message Type: Execution Notification (EN)",
}

miax_miaxoptions_expressinterface_mei_v1_3_c.sequenced_message_type.display = function(value)
  return miax_miaxoptions_expressinterface_mei_v1_3_c.sequenced_message_type.labels[value] or "Sequenced Message Type: Unknown("..value..")"
end

-- Dissect: Sequenced Message Type
miax_miaxoptions_expressinterface_mei_v1_3_c.sequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.sequenced_message_type.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.sequenced_message_type.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.sequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.sequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sesm Packet Length: The length of rest of the packet

miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_packet_length = {}

-- Size: Sesm Packet Length
miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_packet_length.size = 2

-- Parse: Sesm Packet Length
miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_packet_length.parse = TvbRange.le_uint

-- Display: Sesm Packet Length
miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_packet_length.display = function(value)
  return "Sesm Packet Length: "..value
end

-- Dissect: Sesm Packet Length
miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_packet_length.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_packet_length.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_packet_length.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.sesm_packet_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sesm Packet Type: SesM protocol packet type

miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_packet_type = {}

-- Size: Sesm Packet Type
miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_packet_type.size = 1

-- Parse: Sesm Packet Type
miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_packet_type.parse = TvbRange.string

-- Display: Sesm Packet Type
miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_packet_type.labels = {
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

miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_packet_type.display = function(value)
  return miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_packet_type.labels[value] or "Sesm Packet Type: Unknown("..value..")"
end

-- Dissect: Sesm Packet Type
miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_packet_type.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_packet_type.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.sesm_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sesm Version: 1.0 (right padded with spaces)

miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_version = {}

-- Size: Sesm Version
miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_version.size = 5

-- Display: Sesm Version
miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_version.display = function(value)
  return "Sesm Version: "..value
end

-- Dissect: Sesm Version
miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_version.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_version.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.sesm_version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Id: MIAX assigned ID for the current trading session

miax_miaxoptions_expressinterface_mei_v1_3_c.session_id = {}

-- Size: Session Id
miax_miaxoptions_expressinterface_mei_v1_3_c.session_id.size = 1

-- Parse: Session Id
miax_miaxoptions_expressinterface_mei_v1_3_c.session_id.parse = TvbRange.uint

-- Display: Session Id
miax_miaxoptions_expressinterface_mei_v1_3_c.session_id.display = function(value)
  return "Session Id: "..value
end

-- Dissect: Session Id
miax_miaxoptions_expressinterface_mei_v1_3_c.session_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.session_id.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.session_id.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.session_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: Side of this eQuote

miax_miaxoptions_expressinterface_mei_v1_3_c.side = {}

-- Size: Side
miax_miaxoptions_expressinterface_mei_v1_3_c.side.size = 1

-- Parse: Side
miax_miaxoptions_expressinterface_mei_v1_3_c.side.parse = TvbRange.string

-- Display: Side
miax_miaxoptions_expressinterface_mei_v1_3_c.side.labels = {
  ["B"] = "Side: Bid (B)",
  ["A"] = "Side: Ask (A)",
  ["S"] = "Side: Sold (S)",
}

miax_miaxoptions_expressinterface_mei_v1_3_c.side.display = function(value)
  return miax_miaxoptions_expressinterface_mei_v1_3_c.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
miax_miaxoptions_expressinterface_mei_v1_3_c.side.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.side.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.side.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Size: Number of contracts. Max Size: 999,999 This can be changed in a replacement eQuote. Not
-- applicable for eQuote cancel because eQuote cancel request will result in entire remaining size
-- to be canceled.

miax_miaxoptions_expressinterface_mei_v1_3_c.size = {}

-- Size: Size
miax_miaxoptions_expressinterface_mei_v1_3_c.size.size = 4

-- Parse: Size
miax_miaxoptions_expressinterface_mei_v1_3_c.size.parse = TvbRange.le_uint

-- Display: Size
miax_miaxoptions_expressinterface_mei_v1_3_c.size.display = function(value)
  return "Size: "..value
end

-- Dissect: Size
miax_miaxoptions_expressinterface_mei_v1_3_c.size.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.size.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.size.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Source

miax_miaxoptions_expressinterface_mei_v1_3_c.source = {}

-- Size: Source
miax_miaxoptions_expressinterface_mei_v1_3_c.source.size = 1

-- Parse: Source
miax_miaxoptions_expressinterface_mei_v1_3_c.source.parse = TvbRange.string

-- Display: Source
miax_miaxoptions_expressinterface_mei_v1_3_c.source.labels = {
  ["T"] = "Source: Changes Carried Out By The Firm Via Mei (T)",
  ["E"] = "Source: Changes Carried Out By The Exchange Global Default Changes Or Firm Requested Settings Applied Manually (E)",
}

miax_miaxoptions_expressinterface_mei_v1_3_c.source.display = function(value)
  return miax_miaxoptions_expressinterface_mei_v1_3_c.source.labels[value] or "Source: Unknown("..value..")"
end

-- Dissect: Source
miax_miaxoptions_expressinterface_mei_v1_3_c.source.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.source.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.source.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.source, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Start Sequence Number: Sequence number of the first packet to be retransmitted

miax_miaxoptions_expressinterface_mei_v1_3_c.start_sequence_number = {}

-- Size: Start Sequence Number
miax_miaxoptions_expressinterface_mei_v1_3_c.start_sequence_number.size = 8

-- Parse: Start Sequence Number
miax_miaxoptions_expressinterface_mei_v1_3_c.start_sequence_number.parse = TvbRange.le_uint64

-- Display: Start Sequence Number
miax_miaxoptions_expressinterface_mei_v1_3_c.start_sequence_number.display = function(value)
  return "Start Sequence Number: "..value
end

-- Dissect: Start Sequence Number
miax_miaxoptions_expressinterface_mei_v1_3_c.start_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.start_sequence_number.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.start_sequence_number.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.start_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.start_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price: Explicit strike price of the option. Refer to data types for field processing notes

miax_miaxoptions_expressinterface_mei_v1_3_c.strike_price = {}

-- Size: Strike Price
miax_miaxoptions_expressinterface_mei_v1_3_c.strike_price.size = 4

-- Parse: Strike Price
miax_miaxoptions_expressinterface_mei_v1_3_c.strike_price.parse = TvbRange.le_uint

-- Display: Strike Price
miax_miaxoptions_expressinterface_mei_v1_3_c.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Translate: Strike Price
miax_miaxoptions_expressinterface_mei_v1_3_c.strike_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Strike Price
miax_miaxoptions_expressinterface_mei_v1_3_c.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.strike_price.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_expressinterface_mei_v1_3_c.strike_price.parse(range)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.strike_price.translate(raw)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- System Status

miax_miaxoptions_expressinterface_mei_v1_3_c.system_status = {}

-- Size: System Status
miax_miaxoptions_expressinterface_mei_v1_3_c.system_status.size = 1

-- Parse: System Status
miax_miaxoptions_expressinterface_mei_v1_3_c.system_status.parse = TvbRange.string

-- Display: System Status
miax_miaxoptions_expressinterface_mei_v1_3_c.system_status.labels = {
  ["S"] = "System Status: Firm Interface Start Up Time Ready To Accept Application Messages (S)",
  ["P"] = "System Status: Lqw Ready To Accept Official Quotes (P)",
  ["C"] = "System Status: End Of System Hours (C)",
  ["L"] = "System Status: Pre Lqw Not Ready To Accept Official Quotes (L)",
  ["X"] = "System Status: System Currently Not Accepting Messages (X)",
  ["1"] = "System Status: Start Of Test Session Sent Before Tests (1)",
  ["2"] = "System Status: End Of Test Session (2)",
}

miax_miaxoptions_expressinterface_mei_v1_3_c.system_status.display = function(value)
  return miax_miaxoptions_expressinterface_mei_v1_3_c.system_status.labels[value] or "System Status: Unknown("..value..")"
end

-- Dissect: System Status
miax_miaxoptions_expressinterface_mei_v1_3_c.system_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.system_status.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.system_status.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.system_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.system_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Target Message Id: Zero if this is a new request. Otherwise, Client Message ID of the pending
-- eQuote that is being replaced.

miax_miaxoptions_expressinterface_mei_v1_3_c.target_message_id = {}

-- Size: Target Message Id
miax_miaxoptions_expressinterface_mei_v1_3_c.target_message_id.size = 4

-- Parse: Target Message Id
miax_miaxoptions_expressinterface_mei_v1_3_c.target_message_id.parse = TvbRange.le_uint

-- Display: Target Message Id
miax_miaxoptions_expressinterface_mei_v1_3_c.target_message_id.display = function(value)
  return "Target Message Id: "..value
end

-- Dissect: Target Message Id
miax_miaxoptions_expressinterface_mei_v1_3_c.target_message_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.target_message_id.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.target_message_id.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.target_message_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.target_message_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Test Text: Free form human readable text

miax_miaxoptions_expressinterface_mei_v1_3_c.test_text = {}

-- Display: Test Text
miax_miaxoptions_expressinterface_mei_v1_3_c.test_text.display = function(value)
  return "Test Text: "..value
end

-- Dissect runtime sized field: Test Text
miax_miaxoptions_expressinterface_mei_v1_3_c.test_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.test_text.display(value, packet, parent, size)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.test_text, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Trade Id: MIAX Trade ID

miax_miaxoptions_expressinterface_mei_v1_3_c.trade_id = {}

-- Size: Trade Id
miax_miaxoptions_expressinterface_mei_v1_3_c.trade_id.size = 4

-- Parse: Trade Id
miax_miaxoptions_expressinterface_mei_v1_3_c.trade_id.parse = TvbRange.le_uint

-- Display: Trade Id
miax_miaxoptions_expressinterface_mei_v1_3_c.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
miax_miaxoptions_expressinterface_mei_v1_3_c.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.trade_id.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.trade_id.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Status

miax_miaxoptions_expressinterface_mei_v1_3_c.trade_status = {}

-- Size: Trade Status
miax_miaxoptions_expressinterface_mei_v1_3_c.trade_status.size = 1

-- Parse: Trade Status
miax_miaxoptions_expressinterface_mei_v1_3_c.trade_status.parse = TvbRange.string

-- Display: Trade Status
miax_miaxoptions_expressinterface_mei_v1_3_c.trade_status.labels = {
  ["E"] = "Trade Status: New Execution (E)",
}

miax_miaxoptions_expressinterface_mei_v1_3_c.trade_status.display = function(value)
  return miax_miaxoptions_expressinterface_mei_v1_3_c.trade_status.labels[value] or "Trade Status: Unknown("..value..")"
end

-- Dissect: Trade Status
miax_miaxoptions_expressinterface_mei_v1_3_c.trade_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.trade_status.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.trade_status.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.trade_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.trade_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Status

miax_miaxoptions_expressinterface_mei_v1_3_c.trading_status = {}

-- Size: Trading Status
miax_miaxoptions_expressinterface_mei_v1_3_c.trading_status.size = 1

-- Parse: Trading Status
miax_miaxoptions_expressinterface_mei_v1_3_c.trading_status.parse = TvbRange.string

-- Display: Trading Status
miax_miaxoptions_expressinterface_mei_v1_3_c.trading_status.labels = {
  ["H"] = "Trading Status: Halted (H)",
  ["C"] = "Trading Status: Closing (C)",
  ["R"] = "Trading Status: Resume (R)",
}

miax_miaxoptions_expressinterface_mei_v1_3_c.trading_status.display = function(value)
  return miax_miaxoptions_expressinterface_mei_v1_3_c.trading_status.labels[value] or "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
miax_miaxoptions_expressinterface_mei_v1_3_c.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.trading_status.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.trading_status.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trigger Reason

miax_miaxoptions_expressinterface_mei_v1_3_c.trigger_reason = {}

-- Size: Trigger Reason
miax_miaxoptions_expressinterface_mei_v1_3_c.trigger_reason.size = 1

-- Parse: Trigger Reason
miax_miaxoptions_expressinterface_mei_v1_3_c.trigger_reason.parse = TvbRange.string

-- Display: Trigger Reason
miax_miaxoptions_expressinterface_mei_v1_3_c.trigger_reason.labels = {
  ["E"] = "Trigger Reason: Exchange Initiated Mass Quote Cancel (E)",
  ["U"] = "Trigger Reason: Firm Initiated Mass Quote Cancel (U)",
  ["R"] = "Trigger Reason: Arm Triggered Protection (R)",
  ["T"] = "Trigger Reason: Trading Halt (T)",
}

miax_miaxoptions_expressinterface_mei_v1_3_c.trigger_reason.display = function(value)
  return miax_miaxoptions_expressinterface_mei_v1_3_c.trigger_reason.labels[value] or "Trigger Reason: Unknown("..value..")"
end

-- Dissect: Trigger Reason
miax_miaxoptions_expressinterface_mei_v1_3_c.trigger_reason.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.trigger_reason.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.trigger_reason.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.trigger_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.trigger_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Symbol: Stock Symbol for the option.

miax_miaxoptions_expressinterface_mei_v1_3_c.underlying_symbol = {}

-- Size: Underlying Symbol
miax_miaxoptions_expressinterface_mei_v1_3_c.underlying_symbol.size = 11

-- Display: Underlying Symbol
miax_miaxoptions_expressinterface_mei_v1_3_c.underlying_symbol.display = function(value)
  return "Underlying Symbol: "..value
end

-- Dissect: Underlying Symbol
miax_miaxoptions_expressinterface_mei_v1_3_c.underlying_symbol.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.underlying_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.underlying_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.underlying_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unsequenced Message Type: Message type of the application message the unsequenced data packet
-- carries

miax_miaxoptions_expressinterface_mei_v1_3_c.unsequenced_message_type = {}

-- Size: Unsequenced Message Type
miax_miaxoptions_expressinterface_mei_v1_3_c.unsequenced_message_type.size = 2

-- Parse: Unsequenced Message Type
miax_miaxoptions_expressinterface_mei_v1_3_c.unsequenced_message_type.parse = TvbRange.string

-- Display: Unsequenced Message Type
miax_miaxoptions_expressinterface_mei_v1_3_c.unsequenced_message_type.labels = {
  ["AS"] = "Unsequenced Message Type: Arm Settings Update Request (AS)",
  ["AA"] = "Unsequenced Message Type: Arm Settings Update Response (AA)",
  ["QM"] = "Unsequenced Message Type: Bulk Quote Message (QM)",
  ["QR"] = "Unsequenced Message Type: Bulk Quote Response (QR)",
  ["EQ"] = "Unsequenced Message Type: Enhanced Quote E Quote Message (EQ)",
  ["XQ"] = "Unsequenced Message Type: Mass Quote Cancel Request (XQ)",
  ["XR"] = "Unsequenced Message Type: Mass Quote Cancel Response (XR)",
  ["PX"] = "Unsequenced Message Type: Quote Protection Reset Request (PX)",
  ["PR"] = "Unsequenced Message Type: Quote Protection Reset Response (PR)",
  ["QP"] = "Unsequenced Message Type: Quote Protection Trigger Notification (QP)",
  ["LN"] = "Unsequenced Message Type: Liquidity Seeking Event Notification (LN)",
  ["XN"] = "Unsequenced Message Type: Cancel Notification (XN)",
}

miax_miaxoptions_expressinterface_mei_v1_3_c.unsequenced_message_type.display = function(value)
  return miax_miaxoptions_expressinterface_mei_v1_3_c.unsequenced_message_type.labels[value] or "Unsequenced Message Type: Unknown("..value..")"
end

-- Dissect: Unsequenced Message Type
miax_miaxoptions_expressinterface_mei_v1_3_c.unsequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.unsequenced_message_type.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_expressinterface_mei_v1_3_c.unsequenced_message_type.parse(range)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.unsequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.unsequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: Username issued by MIAX during initial setup

miax_miaxoptions_expressinterface_mei_v1_3_c.username = {}

-- Size: Username
miax_miaxoptions_expressinterface_mei_v1_3_c.username.size = 5

-- Display: Username
miax_miaxoptions_expressinterface_mei_v1_3_c.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
miax_miaxoptions_expressinterface_mei_v1_3_c.username.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_expressinterface_mei_v1_3_c.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.username, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Miax MiaxOptions ExpressInterface Mei 1.3.c
-----------------------------------------------------------------------

-- ***********************************************************************
-- Test Packet: A Test packet can be sent by either side of a SesM connection at anytime; Test
-- packets are intended to provide human readable text that may aid in debugging problems

miax_miaxoptions_expressinterface_mei_v1_3_c.test_packet = {}

-- Calculate size of: Test Packet
miax_miaxoptions_expressinterface_mei_v1_3_c.test_packet.size = function(buffer, offset)
  local index = 0

  -- Parse runtime size of: Test Text
  local sesm_packet_length = buffer(offset + index - 3, 2):le_uint()
  index = index + sesm_packet_length - 1

  return index
end

-- Display: Test Packet
miax_miaxoptions_expressinterface_mei_v1_3_c.test_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Test Packet
miax_miaxoptions_expressinterface_mei_v1_3_c.test_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 3, 2):le_uint()

  -- Runtime Size Of: Test Text
  local size_of_test_text = sesm_packet_length - 1

  -- Test Text: 0 Byte Ascii String
  index, test_text = miax_miaxoptions_expressinterface_mei_v1_3_c.test_text.dissect(buffer, index, packet, parent, size_of_test_text)

  return index
end

-- Dissect: Test Packet
miax_miaxoptions_expressinterface_mei_v1_3_c.test_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.test_packet, buffer(offset, 0))
    local index = miax_miaxoptions_expressinterface_mei_v1_3_c.test_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_expressinterface_mei_v1_3_c.test_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_expressinterface_mei_v1_3_c.test_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Heartbeat: The client should send a Client Heartbeat packet anytime more than 1 second
-- passes where no data has been sent to the server

miax_miaxoptions_expressinterface_mei_v1_3_c.client_heartbeat = {}

-- Display: Client Heartbeat
miax_miaxoptions_expressinterface_mei_v1_3_c.client_heartbeat.display = function(packet, parent, length)
  return "Client Heartbeat"
end


-- Dissect: Client Heartbeat
miax_miaxoptions_expressinterface_mei_v1_3_c.client_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.client_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Server Heartbeat: The server should send a Server Heartbeat packet anytime more than 1 second
-- passes where no data has been sent to the client

miax_miaxoptions_expressinterface_mei_v1_3_c.server_heartbeat = {}

-- Display: Server Heartbeat
miax_miaxoptions_expressinterface_mei_v1_3_c.server_heartbeat.display = function(packet, parent, length)
  return "Server Heartbeat"
end


-- Dissect: Server Heartbeat
miax_miaxoptions_expressinterface_mei_v1_3_c.server_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.server_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- End Of Session: The server will send an End of Session packet to denote that the current session
-- is finished

miax_miaxoptions_expressinterface_mei_v1_3_c.end_of_session = {}

-- Display: End Of Session
miax_miaxoptions_expressinterface_mei_v1_3_c.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
miax_miaxoptions_expressinterface_mei_v1_3_c.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Goodbye Packet: The server may send a GoodBye packet to inform the client a reason for
-- termination of the connection just before it terminates the connection

miax_miaxoptions_expressinterface_mei_v1_3_c.goodbye_packet = {}

-- Calculate size of: Goodbye Packet
miax_miaxoptions_expressinterface_mei_v1_3_c.goodbye_packet.size = function(buffer, offset)
  local index = 0

  index = index + miax_miaxoptions_expressinterface_mei_v1_3_c.goodbye_reason.size

  -- Parse runtime size of: Logout Text
  local sesm_packet_length = buffer(offset + index - 4, 2):le_uint()
  index = index + sesm_packet_length - 2

  return index
end

-- Display: Goodbye Packet
miax_miaxoptions_expressinterface_mei_v1_3_c.goodbye_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Goodbye Packet
miax_miaxoptions_expressinterface_mei_v1_3_c.goodbye_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Goodbye Reason: 1 Byte Ascii String Enum with 3 values
  index, goodbye_reason = miax_miaxoptions_expressinterface_mei_v1_3_c.goodbye_reason.dissect(buffer, index, packet, parent)

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 3, 2):le_uint()

  -- Runtime Size Of: Logout Text
  local size_of_logout_text = sesm_packet_length - 2

  -- Logout Text: 0 Byte Ascii String
  index, logout_text = miax_miaxoptions_expressinterface_mei_v1_3_c.logout_text.dissect(buffer, index, packet, parent, size_of_logout_text)

  return index
end

-- Dissect: Goodbye Packet
miax_miaxoptions_expressinterface_mei_v1_3_c.goodbye_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.goodbye_packet, buffer(offset, 0))
    local index = miax_miaxoptions_expressinterface_mei_v1_3_c.goodbye_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_expressinterface_mei_v1_3_c.goodbye_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_expressinterface_mei_v1_3_c.goodbye_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logout Request: The client may send a Logout request packet to request the connection be
-- terminated

miax_miaxoptions_expressinterface_mei_v1_3_c.logout_request = {}

-- Calculate size of: Logout Request
miax_miaxoptions_expressinterface_mei_v1_3_c.logout_request.size = function(buffer, offset)
  local index = 0

  index = index + miax_miaxoptions_expressinterface_mei_v1_3_c.logout_reason.size

  -- Parse runtime size of: Logout Text
  local sesm_packet_length = buffer(offset + index - 4, 2):le_uint()
  index = index + sesm_packet_length - 2

  return index
end

-- Display: Logout Request
miax_miaxoptions_expressinterface_mei_v1_3_c.logout_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logout Request
miax_miaxoptions_expressinterface_mei_v1_3_c.logout_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Logout Reason: 1 Byte Ascii String Enum with 4 values
  index, logout_reason = miax_miaxoptions_expressinterface_mei_v1_3_c.logout_reason.dissect(buffer, index, packet, parent)

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 3, 2):le_uint()

  -- Runtime Size Of: Logout Text
  local size_of_logout_text = sesm_packet_length - 2

  -- Logout Text: 0 Byte Ascii String
  index, logout_text = miax_miaxoptions_expressinterface_mei_v1_3_c.logout_text.dissect(buffer, index, packet, parent, size_of_logout_text)

  return index
end

-- Dissect: Logout Request
miax_miaxoptions_expressinterface_mei_v1_3_c.logout_request.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.logout_request, buffer(offset, 0))
    local index = miax_miaxoptions_expressinterface_mei_v1_3_c.logout_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_expressinterface_mei_v1_3_c.logout_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_expressinterface_mei_v1_3_c.logout_request.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Retransmission Request: The SesM client uses this packet to request the server to retransmit a
-- range of packets

miax_miaxoptions_expressinterface_mei_v1_3_c.retransmission_request = {}

-- Size: Retransmission Request
miax_miaxoptions_expressinterface_mei_v1_3_c.retransmission_request.size =
  miax_miaxoptions_expressinterface_mei_v1_3_c.start_sequence_number.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.end_sequence_number.size

-- Display: Retransmission Request
miax_miaxoptions_expressinterface_mei_v1_3_c.retransmission_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retransmission Request
miax_miaxoptions_expressinterface_mei_v1_3_c.retransmission_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Start Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, start_sequence_number = miax_miaxoptions_expressinterface_mei_v1_3_c.start_sequence_number.dissect(buffer, index, packet, parent)

  -- End Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, end_sequence_number = miax_miaxoptions_expressinterface_mei_v1_3_c.end_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retransmission Request
miax_miaxoptions_expressinterface_mei_v1_3_c.retransmission_request.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.retransmission_request, buffer(offset, 0))
    local index = miax_miaxoptions_expressinterface_mei_v1_3_c.retransmission_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_expressinterface_mei_v1_3_c.retransmission_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_expressinterface_mei_v1_3_c.retransmission_request.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Synchronization Complete: The server sends a Synchronization complete packet when it is done
-- replaying all the old packets and is ready to start sending new packets

miax_miaxoptions_expressinterface_mei_v1_3_c.synchronization_complete = {}

-- Display: Synchronization Complete
miax_miaxoptions_expressinterface_mei_v1_3_c.synchronization_complete.display = function(packet, parent, length)
  return "Synchronization Complete"
end


-- Dissect: Synchronization Complete
miax_miaxoptions_expressinterface_mei_v1_3_c.synchronization_complete.dissect = function(buffer, offset, packet, parent)
  local display = miax_miaxoptions_expressinterface_mei_v1_3_c.synchronization_complete.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Login Response: The SesM server sends a Login response packet in response to a Login request
-- packet from the client

miax_miaxoptions_expressinterface_mei_v1_3_c.login_response = {}

-- Size: Login Response
miax_miaxoptions_expressinterface_mei_v1_3_c.login_response.size =
  miax_miaxoptions_expressinterface_mei_v1_3_c.login_status.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.session_id.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.highest_sequence_number.size

-- Display: Login Response
miax_miaxoptions_expressinterface_mei_v1_3_c.login_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Response
miax_miaxoptions_expressinterface_mei_v1_3_c.login_response.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Login Status: 1 Byte Ascii String Enum with 7 values
  index, login_status = miax_miaxoptions_expressinterface_mei_v1_3_c.login_status.dissect(buffer, index, packet, parent)

  -- Session Id: BinaryU
  index, session_id = miax_miaxoptions_expressinterface_mei_v1_3_c.session_id.dissect(buffer, index, packet, parent)

  -- Highest Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, highest_sequence_number = miax_miaxoptions_expressinterface_mei_v1_3_c.highest_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Response
miax_miaxoptions_expressinterface_mei_v1_3_c.login_response.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.login_response, buffer(offset, 0))
    local index = miax_miaxoptions_expressinterface_mei_v1_3_c.login_response.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_expressinterface_mei_v1_3_c.login_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_expressinterface_mei_v1_3_c.login_response.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Request: The SesM client uses this packet to allow the server to authenticate the client
-- and to convey to the server the last sequenced packet that the client received

miax_miaxoptions_expressinterface_mei_v1_3_c.login_request = {}

-- Size: Login Request
miax_miaxoptions_expressinterface_mei_v1_3_c.login_request.size =
  miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_version.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.username.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.computer_id.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.application_protocol.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.requested_session.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.requested_sequence_number.size

-- Display: Login Request
miax_miaxoptions_expressinterface_mei_v1_3_c.login_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request
miax_miaxoptions_expressinterface_mei_v1_3_c.login_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sesm Version: 5 Byte Ascii String
  index, sesm_version = miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_version.dissect(buffer, index, packet, parent)

  -- Username: 5 Byte Ascii String
  index, username = miax_miaxoptions_expressinterface_mei_v1_3_c.username.dissect(buffer, index, packet, parent)

  -- Computer Id: 8 Byte Ascii String
  index, computer_id = miax_miaxoptions_expressinterface_mei_v1_3_c.computer_id.dissect(buffer, index, packet, parent)

  -- Application Protocol: 8 Byte Ascii String
  index, application_protocol = miax_miaxoptions_expressinterface_mei_v1_3_c.application_protocol.dissect(buffer, index, packet, parent)

  -- Requested Session: 1 Byte Unsigned Fixed Width Integer
  index, requested_session = miax_miaxoptions_expressinterface_mei_v1_3_c.requested_session.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, requested_sequence_number = miax_miaxoptions_expressinterface_mei_v1_3_c.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request
miax_miaxoptions_expressinterface_mei_v1_3_c.login_request.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.login_request, buffer(offset, 0))
    local index = miax_miaxoptions_expressinterface_mei_v1_3_c.login_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_expressinterface_mei_v1_3_c.login_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_expressinterface_mei_v1_3_c.login_request.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Cancel Notification: This is the message format that will be used to notify firms about system
-- generated or firm requested quote and eQuote cancels.

miax_miaxoptions_expressinterface_mei_v1_3_c.cancel_notification = {}

-- Size: Cancel Notification
miax_miaxoptions_expressinterface_mei_v1_3_c.cancel_notification.size =
  miax_miaxoptions_expressinterface_mei_v1_3_c.notification_time.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.mpid.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.product_id.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.liquidity_type.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.client_message_id.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_index.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.quotee_quote_side.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.size.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.engine_sequence_number.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.cancel_reason.size

-- Display: Cancel Notification
miax_miaxoptions_expressinterface_mei_v1_3_c.cancel_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel Notification
miax_miaxoptions_expressinterface_mei_v1_3_c.cancel_notification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Notification Time: NanoTime
  index, notification_time = miax_miaxoptions_expressinterface_mei_v1_3_c.notification_time.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_miaxoptions_expressinterface_mei_v1_3_c.mpid.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_miaxoptions_expressinterface_mei_v1_3_c.product_id.dissect(buffer, index, packet, parent)

  -- Liquidity Type: Alphanumeric
  index, liquidity_type = miax_miaxoptions_expressinterface_mei_v1_3_c.liquidity_type.dissect(buffer, index, packet, parent)

  -- Client Message Id: BinaryU
  index, client_message_id = miax_miaxoptions_expressinterface_mei_v1_3_c.client_message_id.dissect(buffer, index, packet, parent)

  -- Bulk Quote Index: BinaryU
  index, bulk_quote_index = miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_index.dissect(buffer, index, packet, parent)

  -- Quotee Quote Side: Alphanumeric
  index, quotee_quote_side = miax_miaxoptions_expressinterface_mei_v1_3_c.quotee_quote_side.dissect(buffer, index, packet, parent)

  -- Size: BinaryU
  index, size = miax_miaxoptions_expressinterface_mei_v1_3_c.size.dissect(buffer, index, packet, parent)

  -- Engine Sequence Number: BinaryU
  index, engine_sequence_number = miax_miaxoptions_expressinterface_mei_v1_3_c.engine_sequence_number.dissect(buffer, index, packet, parent)

  -- Cancel Reason: Alphanumeric
  index, cancel_reason = miax_miaxoptions_expressinterface_mei_v1_3_c.cancel_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cancel Notification
miax_miaxoptions_expressinterface_mei_v1_3_c.cancel_notification.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.cancel_notification, buffer(offset, 0))
    local index = miax_miaxoptions_expressinterface_mei_v1_3_c.cancel_notification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_expressinterface_mei_v1_3_c.cancel_notification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_expressinterface_mei_v1_3_c.cancel_notification.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Liquidity Seeking Event Notification: This message format will be used to notify firms of opening
-- imbalances and auction initiation.

miax_miaxoptions_expressinterface_mei_v1_3_c.liquidity_seeking_event_notification = {}

-- Size: Liquidity Seeking Event Notification
miax_miaxoptions_expressinterface_mei_v1_3_c.liquidity_seeking_event_notification.size =
  miax_miaxoptions_expressinterface_mei_v1_3_c.notification_time.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.product_id.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.event_type.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.event_id.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.price.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.imbalance_side.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_1.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_2.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_3.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_4.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.reserved_12.size

-- Display: Liquidity Seeking Event Notification
miax_miaxoptions_expressinterface_mei_v1_3_c.liquidity_seeking_event_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Liquidity Seeking Event Notification
miax_miaxoptions_expressinterface_mei_v1_3_c.liquidity_seeking_event_notification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Notification Time: NanoTime
  index, notification_time = miax_miaxoptions_expressinterface_mei_v1_3_c.notification_time.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_miaxoptions_expressinterface_mei_v1_3_c.product_id.dissect(buffer, index, packet, parent)

  -- Event Type: Alphanumeric
  index, event_type = miax_miaxoptions_expressinterface_mei_v1_3_c.event_type.dissect(buffer, index, packet, parent)

  -- Event Id: BinaryU
  index, event_id = miax_miaxoptions_expressinterface_mei_v1_3_c.event_id.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrc4U
  index, price = miax_miaxoptions_expressinterface_mei_v1_3_c.price.dissect(buffer, index, packet, parent)

  -- Imbalance Side: Alphanumeric
  index, imbalance_side = miax_miaxoptions_expressinterface_mei_v1_3_c.imbalance_side.dissect(buffer, index, packet, parent)

  -- Quantity 1: BinaryU
  index, quantity_1 = miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_1.dissect(buffer, index, packet, parent)

  -- Quantity 2: BinaryU
  index, quantity_2 = miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_2.dissect(buffer, index, packet, parent)

  -- Quantity 3: BinaryU
  index, quantity_3 = miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_3.dissect(buffer, index, packet, parent)

  -- Quantity 4: BinaryU
  index, quantity_4 = miax_miaxoptions_expressinterface_mei_v1_3_c.quantity_4.dissect(buffer, index, packet, parent)

  -- Reserved 12: BinaryU
  if show.padding then
    index, reserved_12 = miax_miaxoptions_expressinterface_mei_v1_3_c.reserved_12.dissect(buffer, index, packet, parent)
  else
    index = index + miax_miaxoptions_expressinterface_mei_v1_3_c.reserved_12.size
  end

  return index
end

-- Dissect: Liquidity Seeking Event Notification
miax_miaxoptions_expressinterface_mei_v1_3_c.liquidity_seeking_event_notification.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.liquidity_seeking_event_notification, buffer(offset, 0))
    local index = miax_miaxoptions_expressinterface_mei_v1_3_c.liquidity_seeking_event_notification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_expressinterface_mei_v1_3_c.liquidity_seeking_event_notification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_expressinterface_mei_v1_3_c.liquidity_seeking_event_notification.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Quote Protection Trigger Notification: This message format will be used to notify firms when an
-- MPID is placed under quote protection. Quote protection can be triggered due to any one of the
-- reasons listed in the message below.

miax_miaxoptions_expressinterface_mei_v1_3_c.quote_protection_trigger_notification = {}

-- Size: Quote Protection Trigger Notification
miax_miaxoptions_expressinterface_mei_v1_3_c.quote_protection_trigger_notification.size =
  miax_miaxoptions_expressinterface_mei_v1_3_c.notification_time.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.mpid.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.underlying_symbol.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.trigger_reason.size

-- Display: Quote Protection Trigger Notification
miax_miaxoptions_expressinterface_mei_v1_3_c.quote_protection_trigger_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Protection Trigger Notification
miax_miaxoptions_expressinterface_mei_v1_3_c.quote_protection_trigger_notification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Notification Time: NanoTime
  index, notification_time = miax_miaxoptions_expressinterface_mei_v1_3_c.notification_time.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_miaxoptions_expressinterface_mei_v1_3_c.mpid.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_miaxoptions_expressinterface_mei_v1_3_c.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Trigger Reason: Alphanumeric
  index, trigger_reason = miax_miaxoptions_expressinterface_mei_v1_3_c.trigger_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Protection Trigger Notification
miax_miaxoptions_expressinterface_mei_v1_3_c.quote_protection_trigger_notification.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.quote_protection_trigger_notification, buffer(offset, 0))
    local index = miax_miaxoptions_expressinterface_mei_v1_3_c.quote_protection_trigger_notification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_expressinterface_mei_v1_3_c.quote_protection_trigger_notification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_expressinterface_mei_v1_3_c.quote_protection_trigger_notification.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Quote Protection Reset Response: This message format is used to inform the firms of the status of
-- their Quote Protection Reset request.

miax_miaxoptions_expressinterface_mei_v1_3_c.quote_protection_reset_response = {}

-- Size: Quote Protection Reset Response
miax_miaxoptions_expressinterface_mei_v1_3_c.quote_protection_reset_response.size =
  miax_miaxoptions_expressinterface_mei_v1_3_c.client_message_id.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.mpid.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.quote_protection_reset_status.size

-- Display: Quote Protection Reset Response
miax_miaxoptions_expressinterface_mei_v1_3_c.quote_protection_reset_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Protection Reset Response
miax_miaxoptions_expressinterface_mei_v1_3_c.quote_protection_reset_response.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_miaxoptions_expressinterface_mei_v1_3_c.client_message_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_miaxoptions_expressinterface_mei_v1_3_c.mpid.dissect(buffer, index, packet, parent)

  -- Quote Protection Reset Status: Alphanumeric
  index, quote_protection_reset_status = miax_miaxoptions_expressinterface_mei_v1_3_c.quote_protection_reset_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Protection Reset Response
miax_miaxoptions_expressinterface_mei_v1_3_c.quote_protection_reset_response.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.quote_protection_reset_response, buffer(offset, 0))
    local index = miax_miaxoptions_expressinterface_mei_v1_3_c.quote_protection_reset_response.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_expressinterface_mei_v1_3_c.quote_protection_reset_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_expressinterface_mei_v1_3_c.quote_protection_reset_response.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Quote Protection Reset Request: Following a quote protection being engaged for a given MPID and
-- underlying, firms must use this message format to reset their Quote Protection in order to start
-- quoting for any option of the specified underlying.

miax_miaxoptions_expressinterface_mei_v1_3_c.quote_protection_reset_request = {}

-- Size: Quote Protection Reset Request
miax_miaxoptions_expressinterface_mei_v1_3_c.quote_protection_reset_request.size =
  miax_miaxoptions_expressinterface_mei_v1_3_c.client_message_id.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.mpid.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.underlying_symbol.size

-- Display: Quote Protection Reset Request
miax_miaxoptions_expressinterface_mei_v1_3_c.quote_protection_reset_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Protection Reset Request
miax_miaxoptions_expressinterface_mei_v1_3_c.quote_protection_reset_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_miaxoptions_expressinterface_mei_v1_3_c.client_message_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_miaxoptions_expressinterface_mei_v1_3_c.mpid.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_miaxoptions_expressinterface_mei_v1_3_c.underlying_symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Protection Reset Request
miax_miaxoptions_expressinterface_mei_v1_3_c.quote_protection_reset_request.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.quote_protection_reset_request, buffer(offset, 0))
    local index = miax_miaxoptions_expressinterface_mei_v1_3_c.quote_protection_reset_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_expressinterface_mei_v1_3_c.quote_protection_reset_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_expressinterface_mei_v1_3_c.quote_protection_reset_request.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mass Quote Cancel Response: This message format will be used to inform the firm about the status
-- of their previous mass quote cancel request.

miax_miaxoptions_expressinterface_mei_v1_3_c.mass_quote_cancel_response = {}

-- Size: Mass Quote Cancel Response
miax_miaxoptions_expressinterface_mei_v1_3_c.mass_quote_cancel_response.size =
  miax_miaxoptions_expressinterface_mei_v1_3_c.client_message_id.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.mpid.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.mass_quote_cancel_status.size

-- Display: Mass Quote Cancel Response
miax_miaxoptions_expressinterface_mei_v1_3_c.mass_quote_cancel_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Cancel Response
miax_miaxoptions_expressinterface_mei_v1_3_c.mass_quote_cancel_response.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_miaxoptions_expressinterface_mei_v1_3_c.client_message_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_miaxoptions_expressinterface_mei_v1_3_c.mpid.dissect(buffer, index, packet, parent)

  -- Mass Quote Cancel Status: Alphanumeric
  index, mass_quote_cancel_status = miax_miaxoptions_expressinterface_mei_v1_3_c.mass_quote_cancel_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Quote Cancel Response
miax_miaxoptions_expressinterface_mei_v1_3_c.mass_quote_cancel_response.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.mass_quote_cancel_response, buffer(offset, 0))
    local index = miax_miaxoptions_expressinterface_mei_v1_3_c.mass_quote_cancel_response.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_expressinterface_mei_v1_3_c.mass_quote_cancel_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_expressinterface_mei_v1_3_c.mass_quote_cancel_response.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mass Quote Cancel Request: Firms can use this message format to request the cancelation of all
-- quotes and eQuotes for an MPID, or all quotes and eQuotes for an MPID for all series for an
-- underlying

miax_miaxoptions_expressinterface_mei_v1_3_c.mass_quote_cancel_request = {}

-- Size: Mass Quote Cancel Request
miax_miaxoptions_expressinterface_mei_v1_3_c.mass_quote_cancel_request.size =
  miax_miaxoptions_expressinterface_mei_v1_3_c.client_message_id.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.mpid.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.underlying_symbol.size

-- Display: Mass Quote Cancel Request
miax_miaxoptions_expressinterface_mei_v1_3_c.mass_quote_cancel_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Cancel Request
miax_miaxoptions_expressinterface_mei_v1_3_c.mass_quote_cancel_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_miaxoptions_expressinterface_mei_v1_3_c.client_message_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_miaxoptions_expressinterface_mei_v1_3_c.mpid.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_miaxoptions_expressinterface_mei_v1_3_c.underlying_symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Quote Cancel Request
miax_miaxoptions_expressinterface_mei_v1_3_c.mass_quote_cancel_request.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.mass_quote_cancel_request, buffer(offset, 0))
    local index = miax_miaxoptions_expressinterface_mei_v1_3_c.mass_quote_cancel_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_expressinterface_mei_v1_3_c.mass_quote_cancel_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_expressinterface_mei_v1_3_c.mass_quote_cancel_request.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Enhanced Quote E Quote Message: This is the format for an eQuote message that can be sent either
-- to match with orders and quotes on the MIAX book or when responding to a liquidity seeking event.

miax_miaxoptions_expressinterface_mei_v1_3_c.enhanced_quote_e_quote_message = {}

-- Size: Enhanced Quote E Quote Message
miax_miaxoptions_expressinterface_mei_v1_3_c.enhanced_quote_e_quote_message.size =
  miax_miaxoptions_expressinterface_mei_v1_3_c.client_message_id.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.mpid.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.product_id.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_action.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_type.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.event_id.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.target_message_id.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.price.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.size.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.side.size

-- Display: Enhanced Quote E Quote Message
miax_miaxoptions_expressinterface_mei_v1_3_c.enhanced_quote_e_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Enhanced Quote E Quote Message
miax_miaxoptions_expressinterface_mei_v1_3_c.enhanced_quote_e_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_miaxoptions_expressinterface_mei_v1_3_c.client_message_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_miaxoptions_expressinterface_mei_v1_3_c.mpid.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_miaxoptions_expressinterface_mei_v1_3_c.product_id.dissect(buffer, index, packet, parent)

  -- E Quote Action: Alphanumeric
  index, e_quote_action = miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_action.dissect(buffer, index, packet, parent)

  -- E Quote Type: Alphanumeric
  index, e_quote_type = miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_type.dissect(buffer, index, packet, parent)

  -- Event Id: BinaryU
  index, event_id = miax_miaxoptions_expressinterface_mei_v1_3_c.event_id.dissect(buffer, index, packet, parent)

  -- Target Message Id: BinaryU
  index, target_message_id = miax_miaxoptions_expressinterface_mei_v1_3_c.target_message_id.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrc4U
  index, price = miax_miaxoptions_expressinterface_mei_v1_3_c.price.dissect(buffer, index, packet, parent)

  -- Size: BinaryU
  index, size = miax_miaxoptions_expressinterface_mei_v1_3_c.size.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = miax_miaxoptions_expressinterface_mei_v1_3_c.side.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Enhanced Quote E Quote Message
miax_miaxoptions_expressinterface_mei_v1_3_c.enhanced_quote_e_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.enhanced_quote_e_quote_message, buffer(offset, 0))
    local index = miax_miaxoptions_expressinterface_mei_v1_3_c.enhanced_quote_e_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_expressinterface_mei_v1_3_c.enhanced_quote_e_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_expressinterface_mei_v1_3_c.enhanced_quote_e_quote_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Single Side Quote Response: 1 to 50 single-side quote responses

miax_miaxoptions_expressinterface_mei_v1_3_c.single_side_quote_response = {}

-- Size: Single Side Quote Response
miax_miaxoptions_expressinterface_mei_v1_3_c.single_side_quote_response.size =
  miax_miaxoptions_expressinterface_mei_v1_3_c.quote_status.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.engine_sequence_number.size

-- Display: Single Side Quote Response
miax_miaxoptions_expressinterface_mei_v1_3_c.single_side_quote_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Single Side Quote Response
miax_miaxoptions_expressinterface_mei_v1_3_c.single_side_quote_response.fields = function(buffer, offset, packet, parent, single_side_quote_response_index)
  local index = offset

  -- Implicit Single Side Quote Response Index
  if single_side_quote_response_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.single_side_quote_response_index, single_side_quote_response_index)
    tree.set_generated(iteration)
  end

  -- Quote Status: Alphanumeric
  index, quote_status = miax_miaxoptions_expressinterface_mei_v1_3_c.quote_status.dissect(buffer, index, packet, parent)

  -- Engine Sequence Number: BinaryU
  index, engine_sequence_number = miax_miaxoptions_expressinterface_mei_v1_3_c.engine_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Single Side Quote Response
miax_miaxoptions_expressinterface_mei_v1_3_c.single_side_quote_response.dissect = function(buffer, offset, packet, parent, single_side_quote_response_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.single_side_quote_response, buffer(offset, 0))
    local index = miax_miaxoptions_expressinterface_mei_v1_3_c.single_side_quote_response.fields(buffer, offset, packet, parent, single_side_quote_response_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_expressinterface_mei_v1_3_c.single_side_quote_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_expressinterface_mei_v1_3_c.single_side_quote_response.fields(buffer, offset, packet, parent, single_side_quote_response_index)
  end
end

-- ***********************************************************************
-- Bulk Quote Response: This message format will be used to inform the firm of the status of quotes
-- sent in the bulk quote request.

miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_response = {}

-- Calculate size of: Bulk Quote Response
miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_response.size = function(buffer, offset)
  local index = 0

  index = index + miax_miaxoptions_expressinterface_mei_v1_3_c.client_message_id.size

  index = index + miax_miaxoptions_expressinterface_mei_v1_3_c.mpid.size

  index = index + miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_status.size

  index = index + miax_miaxoptions_expressinterface_mei_v1_3_c.quote_count.size

  index = index + miax_miaxoptions_expressinterface_mei_v1_3_c.invalid_quote_count.size

  index = index + miax_miaxoptions_expressinterface_mei_v1_3_c.quote_ack_time.size

  -- Calculate field size from count
  local single_side_quote_response_count = buffer(offset + index - 10, 1):uint()
  index = index + single_side_quote_response_count * 9

  return index
end

-- Display: Bulk Quote Response
miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bulk Quote Response
miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_response.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_miaxoptions_expressinterface_mei_v1_3_c.client_message_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_miaxoptions_expressinterface_mei_v1_3_c.mpid.dissect(buffer, index, packet, parent)

  -- Bulk Quote Status: Alphanumeric
  index, bulk_quote_status = miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_status.dissect(buffer, index, packet, parent)

  -- Quote Count: BinaryU
  index, quote_count = miax_miaxoptions_expressinterface_mei_v1_3_c.quote_count.dissect(buffer, index, packet, parent)

  -- Invalid Quote Count: BinaryU
  index, invalid_quote_count = miax_miaxoptions_expressinterface_mei_v1_3_c.invalid_quote_count.dissect(buffer, index, packet, parent)

  -- Quote Ack Time: NanoTime
  index, quote_ack_time = miax_miaxoptions_expressinterface_mei_v1_3_c.quote_ack_time.dissect(buffer, index, packet, parent)

  -- Repeating: Single Side Quote Response
  for single_side_quote_response_index = 1, quote_count do
    index, single_side_quote_response = miax_miaxoptions_expressinterface_mei_v1_3_c.single_side_quote_response.dissect(buffer, index, packet, parent, single_side_quote_response_index)
  end

  return index
end

-- Dissect: Bulk Quote Response
miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_response.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.bulk_quote_response, buffer(offset, 0))
    local index = miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_response.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_response.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Single Side Quote: 1 to 50 single-side quotes

miax_miaxoptions_expressinterface_mei_v1_3_c.single_side_quote = {}

-- Size: Single Side Quote
miax_miaxoptions_expressinterface_mei_v1_3_c.single_side_quote.size =
  miax_miaxoptions_expressinterface_mei_v1_3_c.product_id.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.price.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.size.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.side.size

-- Display: Single Side Quote
miax_miaxoptions_expressinterface_mei_v1_3_c.single_side_quote.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Single Side Quote
miax_miaxoptions_expressinterface_mei_v1_3_c.single_side_quote.fields = function(buffer, offset, packet, parent, single_side_quote_index)
  local index = offset

  -- Implicit Single Side Quote Index
  if single_side_quote_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.single_side_quote_index, single_side_quote_index)
    tree.set_generated(iteration)
  end

  -- Product Id: BinaryU
  index, product_id = miax_miaxoptions_expressinterface_mei_v1_3_c.product_id.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrc4U
  index, price = miax_miaxoptions_expressinterface_mei_v1_3_c.price.dissect(buffer, index, packet, parent)

  -- Size: BinaryU
  index, size = miax_miaxoptions_expressinterface_mei_v1_3_c.size.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = miax_miaxoptions_expressinterface_mei_v1_3_c.side.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Single Side Quote
miax_miaxoptions_expressinterface_mei_v1_3_c.single_side_quote.dissect = function(buffer, offset, packet, parent, single_side_quote_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.single_side_quote, buffer(offset, 0))
    local index = miax_miaxoptions_expressinterface_mei_v1_3_c.single_side_quote.fields(buffer, offset, packet, parent, single_side_quote_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_expressinterface_mei_v1_3_c.single_side_quote.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_expressinterface_mei_v1_3_c.single_side_quote.fields(buffer, offset, packet, parent, single_side_quote_index)
  end
end

-- ***********************************************************************
-- Bulk Quote Message: Firms can use this message format to send up to 50 single sided quotes.
-- Single sided quotes enables the firms to prioritize the update of more important quotes and sides
-- ahead of other quotes.

miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_message = {}

-- Calculate size of: Bulk Quote Message
miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_message.size = function(buffer, offset)
  local index = 0

  index = index + miax_miaxoptions_expressinterface_mei_v1_3_c.client_message_id.size

  index = index + miax_miaxoptions_expressinterface_mei_v1_3_c.mpid.size

  index = index + miax_miaxoptions_expressinterface_mei_v1_3_c.quote_count.size

  -- Calculate field size from count
  local single_side_quote_count = buffer(offset + index - 1, 1):uint()
  index = index + single_side_quote_count * 13

  return index
end

-- Display: Bulk Quote Message
miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bulk Quote Message
miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_miaxoptions_expressinterface_mei_v1_3_c.client_message_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_miaxoptions_expressinterface_mei_v1_3_c.mpid.dissect(buffer, index, packet, parent)

  -- Quote Count: BinaryU
  index, quote_count = miax_miaxoptions_expressinterface_mei_v1_3_c.quote_count.dissect(buffer, index, packet, parent)

  -- Repeating: Single Side Quote
  for single_side_quote_index = 1, quote_count do
    index, single_side_quote = miax_miaxoptions_expressinterface_mei_v1_3_c.single_side_quote.dissect(buffer, index, packet, parent, single_side_quote_index)
  end

  return index
end

-- Dissect: Bulk Quote Message
miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.bulk_quote_message, buffer(offset, 0))
    local index = miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Arm Settings Update Response: MIAX uses this format to respond to the firm with a status of their
-- ARM protection settings request.

miax_miaxoptions_expressinterface_mei_v1_3_c.arm_settings_update_response = {}

-- Size: Arm Settings Update Response
miax_miaxoptions_expressinterface_mei_v1_3_c.arm_settings_update_response.size =
  miax_miaxoptions_expressinterface_mei_v1_3_c.client_message_id.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.mpid.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.underlying_symbol.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.arm_settings_update_status.size

-- Display: Arm Settings Update Response
miax_miaxoptions_expressinterface_mei_v1_3_c.arm_settings_update_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Arm Settings Update Response
miax_miaxoptions_expressinterface_mei_v1_3_c.arm_settings_update_response.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_miaxoptions_expressinterface_mei_v1_3_c.client_message_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_miaxoptions_expressinterface_mei_v1_3_c.mpid.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_miaxoptions_expressinterface_mei_v1_3_c.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Arm Settings Update Status: Alphanumeric
  index, arm_settings_update_status = miax_miaxoptions_expressinterface_mei_v1_3_c.arm_settings_update_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Arm Settings Update Response
miax_miaxoptions_expressinterface_mei_v1_3_c.arm_settings_update_response.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.arm_settings_update_response, buffer(offset, 0))
    local index = miax_miaxoptions_expressinterface_mei_v1_3_c.arm_settings_update_response.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_expressinterface_mei_v1_3_c.arm_settings_update_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_expressinterface_mei_v1_3_c.arm_settings_update_response.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Arm Settings Update Request: Firms can use this message format to set up their ARM protection
-- settings for each session. Changes to these settings can be made throughout the day.

miax_miaxoptions_expressinterface_mei_v1_3_c.arm_settings_update_request = {}

-- Size: Arm Settings Update Request
miax_miaxoptions_expressinterface_mei_v1_3_c.arm_settings_update_request.size =
  miax_miaxoptions_expressinterface_mei_v1_3_c.client_message_id.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.mpid.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.action.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.underlying_symbol.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.allowable_engagement_percentage.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.counting_period.size

-- Display: Arm Settings Update Request
miax_miaxoptions_expressinterface_mei_v1_3_c.arm_settings_update_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Arm Settings Update Request
miax_miaxoptions_expressinterface_mei_v1_3_c.arm_settings_update_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_miaxoptions_expressinterface_mei_v1_3_c.client_message_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_miaxoptions_expressinterface_mei_v1_3_c.mpid.dissect(buffer, index, packet, parent)

  -- Action: Alphanumeric
  index, action = miax_miaxoptions_expressinterface_mei_v1_3_c.action.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_miaxoptions_expressinterface_mei_v1_3_c.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Allowable Engagement Percentage: BinaryU
  index, allowable_engagement_percentage = miax_miaxoptions_expressinterface_mei_v1_3_c.allowable_engagement_percentage.dissect(buffer, index, packet, parent)

  -- Counting Period: BinaryU
  index, counting_period = miax_miaxoptions_expressinterface_mei_v1_3_c.counting_period.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Arm Settings Update Request
miax_miaxoptions_expressinterface_mei_v1_3_c.arm_settings_update_request.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.arm_settings_update_request, buffer(offset, 0))
    local index = miax_miaxoptions_expressinterface_mei_v1_3_c.arm_settings_update_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_expressinterface_mei_v1_3_c.arm_settings_update_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_expressinterface_mei_v1_3_c.arm_settings_update_request.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Unsequenced Message: Branch

miax_miaxoptions_expressinterface_mei_v1_3_c.unsequenced_message = {}

-- Dispatch: Unsequenced Message
miax_miaxoptions_expressinterface_mei_v1_3_c.unsequenced_message.dispatch = {
  ["AS"] = miax_miaxoptions_expressinterface_mei_v1_3_c.arm_settings_update_request.dissect,
  ["AA"] = miax_miaxoptions_expressinterface_mei_v1_3_c.arm_settings_update_response.dissect,
  ["QM"] = miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_message.dissect,
  ["QR"] = miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_response.dissect,
  ["EQ"] = miax_miaxoptions_expressinterface_mei_v1_3_c.enhanced_quote_e_quote_message.dissect,
  ["XQ"] = miax_miaxoptions_expressinterface_mei_v1_3_c.mass_quote_cancel_request.dissect,
  ["XR"] = miax_miaxoptions_expressinterface_mei_v1_3_c.mass_quote_cancel_response.dissect,
  ["PX"] = miax_miaxoptions_expressinterface_mei_v1_3_c.quote_protection_reset_request.dissect,
  ["PR"] = miax_miaxoptions_expressinterface_mei_v1_3_c.quote_protection_reset_response.dissect,
  ["QP"] = miax_miaxoptions_expressinterface_mei_v1_3_c.quote_protection_trigger_notification.dissect,
  ["LN"] = miax_miaxoptions_expressinterface_mei_v1_3_c.liquidity_seeking_event_notification.dissect,
  ["XN"] = miax_miaxoptions_expressinterface_mei_v1_3_c.cancel_notification.dissect,
}

-- Dissect: Unsequenced Message
miax_miaxoptions_expressinterface_mei_v1_3_c.unsequenced_message.dissect = function(buffer, offset, packet, parent, unsequenced_message_type)
  local dissect = miax_miaxoptions_expressinterface_mei_v1_3_c.unsequenced_message.dispatch[unsequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Unsequenced Data Packet: Each unsequenced data packet carries one unsequenced message from the
-- higher-level protocol

miax_miaxoptions_expressinterface_mei_v1_3_c.unsequenced_data_packet = {}

-- Read runtime size of: Unsequenced Data Packet
miax_miaxoptions_expressinterface_mei_v1_3_c.unsequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 3, 2):le_uint()

  return sesm_packet_length - 1
end

-- Display: Unsequenced Data Packet
miax_miaxoptions_expressinterface_mei_v1_3_c.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
miax_miaxoptions_expressinterface_mei_v1_3_c.unsequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local index = offset

  -- Unsequenced Message Type: 2 Byte Ascii String Enum with 12 values
  index, unsequenced_message_type = miax_miaxoptions_expressinterface_mei_v1_3_c.unsequenced_message_type.dissect(buffer, index, packet, parent)

  -- Unsequenced Message: Runtime Type with 12 branches
  index = miax_miaxoptions_expressinterface_mei_v1_3_c.unsequenced_message.dissect(buffer, index, packet, parent, unsequenced_message_type)

  return index
end

-- Dissect: Unsequenced Data Packet
miax_miaxoptions_expressinterface_mei_v1_3_c.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local size_of_unsequenced_data_packet = miax_miaxoptions_expressinterface_mei_v1_3_c.unsequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_unsequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.unsequenced_data_packet, buffer(offset, 0))
    local current = miax_miaxoptions_expressinterface_mei_v1_3_c.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
    tree.set_len(parent, size_of_unsequenced_data_packet)
    local display = miax_miaxoptions_expressinterface_mei_v1_3_c.unsequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    miax_miaxoptions_expressinterface_mei_v1_3_c.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Execution Notification: This message format will be used to notify the firms of executions of
-- their quotes and eQuotes.

miax_miaxoptions_expressinterface_mei_v1_3_c.execution_notification = {}

-- Size: Execution Notification
miax_miaxoptions_expressinterface_mei_v1_3_c.execution_notification.size =
  miax_miaxoptions_expressinterface_mei_v1_3_c.notification_time.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.mpid.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.product_id.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.liquidity_type.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.client_message_id.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_index.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.event_id.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.trade_id.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.execution_id.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.reserved_1.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.trade_status.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.last_price.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.side.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.last_size.size

-- Display: Execution Notification
miax_miaxoptions_expressinterface_mei_v1_3_c.execution_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Notification
miax_miaxoptions_expressinterface_mei_v1_3_c.execution_notification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Notification Time: NanoTime
  index, notification_time = miax_miaxoptions_expressinterface_mei_v1_3_c.notification_time.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_miaxoptions_expressinterface_mei_v1_3_c.mpid.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_miaxoptions_expressinterface_mei_v1_3_c.product_id.dissect(buffer, index, packet, parent)

  -- Liquidity Type: Alphanumeric
  index, liquidity_type = miax_miaxoptions_expressinterface_mei_v1_3_c.liquidity_type.dissect(buffer, index, packet, parent)

  -- Client Message Id: BinaryU
  index, client_message_id = miax_miaxoptions_expressinterface_mei_v1_3_c.client_message_id.dissect(buffer, index, packet, parent)

  -- Bulk Quote Index: BinaryU
  index, bulk_quote_index = miax_miaxoptions_expressinterface_mei_v1_3_c.bulk_quote_index.dissect(buffer, index, packet, parent)

  -- Event Id: BinaryU
  index, event_id = miax_miaxoptions_expressinterface_mei_v1_3_c.event_id.dissect(buffer, index, packet, parent)

  -- Trade Id: BinaryU
  index, trade_id = miax_miaxoptions_expressinterface_mei_v1_3_c.trade_id.dissect(buffer, index, packet, parent)

  -- Execution Id: BinaryU
  index, execution_id = miax_miaxoptions_expressinterface_mei_v1_3_c.execution_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: BinaryU
  if show.padding then
    index, reserved_1 = miax_miaxoptions_expressinterface_mei_v1_3_c.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + miax_miaxoptions_expressinterface_mei_v1_3_c.reserved_1.size
  end

  -- Trade Status: Alphanumeric
  index, trade_status = miax_miaxoptions_expressinterface_mei_v1_3_c.trade_status.dissect(buffer, index, packet, parent)

  -- Last Price: BinaryPrc4U
  index, last_price = miax_miaxoptions_expressinterface_mei_v1_3_c.last_price.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = miax_miaxoptions_expressinterface_mei_v1_3_c.side.dissect(buffer, index, packet, parent)

  -- Last Size: BinaryU
  index, last_size = miax_miaxoptions_expressinterface_mei_v1_3_c.last_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Notification
miax_miaxoptions_expressinterface_mei_v1_3_c.execution_notification.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.execution_notification, buffer(offset, 0))
    local index = miax_miaxoptions_expressinterface_mei_v1_3_c.execution_notification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_expressinterface_mei_v1_3_c.execution_notification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_expressinterface_mei_v1_3_c.execution_notification.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Arm Protection Settings Notification: This message format will be used to notify firms of their
-- ARM settings. All the ARM settings will be published upon system initialization and each
-- subsequent change will also be published.

miax_miaxoptions_expressinterface_mei_v1_3_c.arm_protection_settings_notification = {}

-- Size: Arm Protection Settings Notification
miax_miaxoptions_expressinterface_mei_v1_3_c.arm_protection_settings_notification.size =
  miax_miaxoptions_expressinterface_mei_v1_3_c.notification_time.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.mpid.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.underlying_symbol.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.allowable_engagement_percentage.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.counting_period.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.action.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.source.size

-- Display: Arm Protection Settings Notification
miax_miaxoptions_expressinterface_mei_v1_3_c.arm_protection_settings_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Arm Protection Settings Notification
miax_miaxoptions_expressinterface_mei_v1_3_c.arm_protection_settings_notification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Notification Time: NanoTime
  index, notification_time = miax_miaxoptions_expressinterface_mei_v1_3_c.notification_time.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_miaxoptions_expressinterface_mei_v1_3_c.mpid.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_miaxoptions_expressinterface_mei_v1_3_c.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Allowable Engagement Percentage: BinaryU
  index, allowable_engagement_percentage = miax_miaxoptions_expressinterface_mei_v1_3_c.allowable_engagement_percentage.dissect(buffer, index, packet, parent)

  -- Counting Period: BinaryU
  index, counting_period = miax_miaxoptions_expressinterface_mei_v1_3_c.counting_period.dissect(buffer, index, packet, parent)

  -- Action: Alphanumeric
  index, action = miax_miaxoptions_expressinterface_mei_v1_3_c.action.dissect(buffer, index, packet, parent)

  -- Source: Alphanumeric
  index, source = miax_miaxoptions_expressinterface_mei_v1_3_c.source.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Arm Protection Settings Notification
miax_miaxoptions_expressinterface_mei_v1_3_c.arm_protection_settings_notification.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.arm_protection_settings_notification, buffer(offset, 0))
    local index = miax_miaxoptions_expressinterface_mei_v1_3_c.arm_protection_settings_notification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_expressinterface_mei_v1_3_c.arm_protection_settings_notification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_expressinterface_mei_v1_3_c.arm_protection_settings_notification.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Quote Width Relief Notification: This message format will be used to notify the firms if and when
-- MIAX grants relief to the valid quote width parameters for Opening as specified in the rules and
-- regulatory circulars of MIAX Options market.

miax_miaxoptions_expressinterface_mei_v1_3_c.quote_width_relief_notification = {}

-- Size: Quote Width Relief Notification
miax_miaxoptions_expressinterface_mei_v1_3_c.quote_width_relief_notification.size =
  miax_miaxoptions_expressinterface_mei_v1_3_c.notification_time.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.underlying_symbol.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.relief_multiplier.size

-- Display: Quote Width Relief Notification
miax_miaxoptions_expressinterface_mei_v1_3_c.quote_width_relief_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Width Relief Notification
miax_miaxoptions_expressinterface_mei_v1_3_c.quote_width_relief_notification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Notification Time: NanoTime
  index, notification_time = miax_miaxoptions_expressinterface_mei_v1_3_c.notification_time.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_miaxoptions_expressinterface_mei_v1_3_c.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Relief Multiplier: BinaryPrc4U
  index, relief_multiplier = miax_miaxoptions_expressinterface_mei_v1_3_c.relief_multiplier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Width Relief Notification
miax_miaxoptions_expressinterface_mei_v1_3_c.quote_width_relief_notification.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.quote_width_relief_notification, buffer(offset, 0))
    local index = miax_miaxoptions_expressinterface_mei_v1_3_c.quote_width_relief_notification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_expressinterface_mei_v1_3_c.quote_width_relief_notification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_expressinterface_mei_v1_3_c.quote_width_relief_notification.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading Status Notification: This message format will be used to notify the firms of changes to
-- the trading status of an option or trigger of market-wide circuit breakers on the MIAX Options
-- market.

miax_miaxoptions_expressinterface_mei_v1_3_c.trading_status_notification = {}

-- Size: Trading Status Notification
miax_miaxoptions_expressinterface_mei_v1_3_c.trading_status_notification.size =
  miax_miaxoptions_expressinterface_mei_v1_3_c.notification_time.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.product_id.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.trading_status.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.expected_event_time.size

-- Display: Trading Status Notification
miax_miaxoptions_expressinterface_mei_v1_3_c.trading_status_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Status Notification
miax_miaxoptions_expressinterface_mei_v1_3_c.trading_status_notification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Notification Time: NanoTime
  index, notification_time = miax_miaxoptions_expressinterface_mei_v1_3_c.notification_time.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_miaxoptions_expressinterface_mei_v1_3_c.product_id.dissect(buffer, index, packet, parent)

  -- Trading Status: Alphanumeric
  index, trading_status = miax_miaxoptions_expressinterface_mei_v1_3_c.trading_status.dissect(buffer, index, packet, parent)

  -- Expected Event Time: NanoTime
  index, expected_event_time = miax_miaxoptions_expressinterface_mei_v1_3_c.expected_event_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading Status Notification
miax_miaxoptions_expressinterface_mei_v1_3_c.trading_status_notification.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.trading_status_notification, buffer(offset, 0))
    local index = miax_miaxoptions_expressinterface_mei_v1_3_c.trading_status_notification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_expressinterface_mei_v1_3_c.trading_status_notification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_expressinterface_mei_v1_3_c.trading_status_notification.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System State Notification: This message format is used to notify the firms of the state changes
-- of the system. This is an exchange-wide notification and not a symbol or member based
-- notification.

miax_miaxoptions_expressinterface_mei_v1_3_c.system_state_notification = {}

-- Size: System State Notification
miax_miaxoptions_expressinterface_mei_v1_3_c.system_state_notification.size =
  miax_miaxoptions_expressinterface_mei_v1_3_c.notification_time.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.mei_version.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.session_id.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.system_status.size

-- Display: System State Notification
miax_miaxoptions_expressinterface_mei_v1_3_c.system_state_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System State Notification
miax_miaxoptions_expressinterface_mei_v1_3_c.system_state_notification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Notification Time: NanoTime
  index, notification_time = miax_miaxoptions_expressinterface_mei_v1_3_c.notification_time.dissect(buffer, index, packet, parent)

  -- Mei Version: Alphanumeric
  index, mei_version = miax_miaxoptions_expressinterface_mei_v1_3_c.mei_version.dissect(buffer, index, packet, parent)

  -- Session Id: BinaryU
  index, session_id = miax_miaxoptions_expressinterface_mei_v1_3_c.session_id.dissect(buffer, index, packet, parent)

  -- System Status: Alphanumeric
  index, system_status = miax_miaxoptions_expressinterface_mei_v1_3_c.system_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System State Notification
miax_miaxoptions_expressinterface_mei_v1_3_c.system_state_notification.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.system_state_notification, buffer(offset, 0))
    local index = miax_miaxoptions_expressinterface_mei_v1_3_c.system_state_notification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_expressinterface_mei_v1_3_c.system_state_notification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_expressinterface_mei_v1_3_c.system_state_notification.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Enhanced Quote E Quote Response: This message indicates if the eQuote was accepted or rejected.
-- Note that this message does not report executions. For executions, please refer to the Execution
-- notification. For the unexecuted part that gets canceled, please refer to the Cancel
-- notification.

miax_miaxoptions_expressinterface_mei_v1_3_c.enhanced_quote_e_quote_response = {}

-- Size: Enhanced Quote E Quote Response
miax_miaxoptions_expressinterface_mei_v1_3_c.enhanced_quote_e_quote_response.size =
  miax_miaxoptions_expressinterface_mei_v1_3_c.client_message_id.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.mpid.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_id.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_request_status.size

-- Display: Enhanced Quote E Quote Response
miax_miaxoptions_expressinterface_mei_v1_3_c.enhanced_quote_e_quote_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Enhanced Quote E Quote Response
miax_miaxoptions_expressinterface_mei_v1_3_c.enhanced_quote_e_quote_response.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_miaxoptions_expressinterface_mei_v1_3_c.client_message_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_miaxoptions_expressinterface_mei_v1_3_c.mpid.dissect(buffer, index, packet, parent)

  -- E Quote Id: BinaryU
  index, e_quote_id = miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_id.dissect(buffer, index, packet, parent)

  -- E Quote Request Status: Alphanumeric
  index, e_quote_request_status = miax_miaxoptions_expressinterface_mei_v1_3_c.e_quote_request_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Enhanced Quote E Quote Response
miax_miaxoptions_expressinterface_mei_v1_3_c.enhanced_quote_e_quote_response.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.enhanced_quote_e_quote_response, buffer(offset, 0))
    local index = miax_miaxoptions_expressinterface_mei_v1_3_c.enhanced_quote_e_quote_response.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_expressinterface_mei_v1_3_c.enhanced_quote_e_quote_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_expressinterface_mei_v1_3_c.enhanced_quote_e_quote_response.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Valid Quote Width For Opening: This message format will be used to convey to the firms the Valid
-- Quote Width settings applicable to the Opening process of MIAX Options market. Each message
-- describes a row of the Valid Quote Width table with a low end of the applicable price range and
-- corresponding maximum quote width. The high end of the applicable price range is up to, but not
-- including the next row's low end applicable price range if provided or infinity for the last row.
-- If the table has to be reloaded, all rows will be resent. Refer to Appendix C for an example.

miax_miaxoptions_expressinterface_mei_v1_3_c.valid_quote_width_for_opening = {}

-- Size: Valid Quote Width For Opening
miax_miaxoptions_expressinterface_mei_v1_3_c.valid_quote_width_for_opening.size =
  miax_miaxoptions_expressinterface_mei_v1_3_c.notification_time.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.mpv_class.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.low_end_of_applicable_range.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.maximum_quote_width.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.long_term_option_multiplier.size

-- Display: Valid Quote Width For Opening
miax_miaxoptions_expressinterface_mei_v1_3_c.valid_quote_width_for_opening.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Valid Quote Width For Opening
miax_miaxoptions_expressinterface_mei_v1_3_c.valid_quote_width_for_opening.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Notification Time: NanoTime
  index, notification_time = miax_miaxoptions_expressinterface_mei_v1_3_c.notification_time.dissect(buffer, index, packet, parent)

  -- Mpv Class: Alphanumeric
  index, mpv_class = miax_miaxoptions_expressinterface_mei_v1_3_c.mpv_class.dissect(buffer, index, packet, parent)

  -- Low End Of Applicable Range: BinaryPrc4U
  index, low_end_of_applicable_range = miax_miaxoptions_expressinterface_mei_v1_3_c.low_end_of_applicable_range.dissect(buffer, index, packet, parent)

  -- Maximum Quote Width: BinaryPrc4U
  index, maximum_quote_width = miax_miaxoptions_expressinterface_mei_v1_3_c.maximum_quote_width.dissect(buffer, index, packet, parent)

  -- Long Term Option Multiplier: BinaryPrc4U
  index, long_term_option_multiplier = miax_miaxoptions_expressinterface_mei_v1_3_c.long_term_option_multiplier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Valid Quote Width For Opening
miax_miaxoptions_expressinterface_mei_v1_3_c.valid_quote_width_for_opening.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.valid_quote_width_for_opening, buffer(offset, 0))
    local index = miax_miaxoptions_expressinterface_mei_v1_3_c.valid_quote_width_for_opening.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_expressinterface_mei_v1_3_c.valid_quote_width_for_opening.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_expressinterface_mei_v1_3_c.valid_quote_width_for_opening.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Series Update: This is the message format that will be used to disseminate all Option series
-- traded on MIAX for the current session on the cloud associated for this connection.

miax_miaxoptions_expressinterface_mei_v1_3_c.series_update = {}

-- Size: Series Update
miax_miaxoptions_expressinterface_mei_v1_3_c.series_update.size =
  miax_miaxoptions_expressinterface_mei_v1_3_c.product_add_update_time.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.product_id.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.underlying_symbol.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.security_symbol.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.expiration_date.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.strike_price.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.call_or_put.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.opening_time.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.closing_time.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.restricted_option.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.long_term_option.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.active_on_miax.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.miax_bbo_posting_increment_indicator.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.quote_acceptance_increment_indicator.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.opening_underlying_market_code.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.priority_quote_width.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.reserved_8.size

-- Display: Series Update
miax_miaxoptions_expressinterface_mei_v1_3_c.series_update.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Series Update
miax_miaxoptions_expressinterface_mei_v1_3_c.series_update.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Product Add Update Time: NanoTime
  index, product_add_update_time = miax_miaxoptions_expressinterface_mei_v1_3_c.product_add_update_time.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_miaxoptions_expressinterface_mei_v1_3_c.product_id.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_miaxoptions_expressinterface_mei_v1_3_c.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = miax_miaxoptions_expressinterface_mei_v1_3_c.security_symbol.dissect(buffer, index, packet, parent)

  -- Expiration Date: Alphanumeric
  index, expiration_date = miax_miaxoptions_expressinterface_mei_v1_3_c.expiration_date.dissect(buffer, index, packet, parent)

  -- Strike Price: BinaryPrc4U
  index, strike_price = miax_miaxoptions_expressinterface_mei_v1_3_c.strike_price.dissect(buffer, index, packet, parent)

  -- Call Or Put: Alphanumeric
  index, call_or_put = miax_miaxoptions_expressinterface_mei_v1_3_c.call_or_put.dissect(buffer, index, packet, parent)

  -- Opening Time: Alphanumeric
  index, opening_time = miax_miaxoptions_expressinterface_mei_v1_3_c.opening_time.dissect(buffer, index, packet, parent)

  -- Closing Time: Alphanumeric
  index, closing_time = miax_miaxoptions_expressinterface_mei_v1_3_c.closing_time.dissect(buffer, index, packet, parent)

  -- Restricted Option: Alphanumeric
  index, restricted_option = miax_miaxoptions_expressinterface_mei_v1_3_c.restricted_option.dissect(buffer, index, packet, parent)

  -- Long Term Option: Alphanumeric
  index, long_term_option = miax_miaxoptions_expressinterface_mei_v1_3_c.long_term_option.dissect(buffer, index, packet, parent)

  -- Active On Miax: Alphanumeric
  index, active_on_miax = miax_miaxoptions_expressinterface_mei_v1_3_c.active_on_miax.dissect(buffer, index, packet, parent)

  -- Miax Bbo Posting Increment Indicator: Alphanumeric
  index, miax_bbo_posting_increment_indicator = miax_miaxoptions_expressinterface_mei_v1_3_c.miax_bbo_posting_increment_indicator.dissect(buffer, index, packet, parent)

  -- Quote Acceptance Increment Indicator: Alphanumeric
  index, quote_acceptance_increment_indicator = miax_miaxoptions_expressinterface_mei_v1_3_c.quote_acceptance_increment_indicator.dissect(buffer, index, packet, parent)

  -- Opening Underlying Market Code: Alphanumeric
  index, opening_underlying_market_code = miax_miaxoptions_expressinterface_mei_v1_3_c.opening_underlying_market_code.dissect(buffer, index, packet, parent)

  -- Priority Quote Width: BinaryPrc4U
  index, priority_quote_width = miax_miaxoptions_expressinterface_mei_v1_3_c.priority_quote_width.dissect(buffer, index, packet, parent)

  -- Reserved 8: BinaryU
  if show.padding then
    index, reserved_8 = miax_miaxoptions_expressinterface_mei_v1_3_c.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + miax_miaxoptions_expressinterface_mei_v1_3_c.reserved_8.size
  end

  return index
end

-- Dissect: Series Update
miax_miaxoptions_expressinterface_mei_v1_3_c.series_update.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.series_update, buffer(offset, 0))
    local index = miax_miaxoptions_expressinterface_mei_v1_3_c.series_update.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_expressinterface_mei_v1_3_c.series_update.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_expressinterface_mei_v1_3_c.series_update.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequenced Message: Branch

miax_miaxoptions_expressinterface_mei_v1_3_c.sequenced_message = {}

-- Dispatch: Sequenced Message
miax_miaxoptions_expressinterface_mei_v1_3_c.sequenced_message.dispatch = {
  ["SU"] = miax_miaxoptions_expressinterface_mei_v1_3_c.series_update.dissect,
  ["QW"] = miax_miaxoptions_expressinterface_mei_v1_3_c.valid_quote_width_for_opening.dissect,
  ["ER"] = miax_miaxoptions_expressinterface_mei_v1_3_c.enhanced_quote_e_quote_response.dissect,
  ["SN"] = miax_miaxoptions_expressinterface_mei_v1_3_c.system_state_notification.dissect,
  ["TN"] = miax_miaxoptions_expressinterface_mei_v1_3_c.trading_status_notification.dissect,
  ["QN"] = miax_miaxoptions_expressinterface_mei_v1_3_c.quote_width_relief_notification.dissect,
  ["AN"] = miax_miaxoptions_expressinterface_mei_v1_3_c.arm_protection_settings_notification.dissect,
  ["XN"] = miax_miaxoptions_expressinterface_mei_v1_3_c.cancel_notification.dissect,
  ["EN"] = miax_miaxoptions_expressinterface_mei_v1_3_c.execution_notification.dissect,
}

-- Dissect: Sequenced Message
miax_miaxoptions_expressinterface_mei_v1_3_c.sequenced_message.dissect = function(buffer, offset, packet, parent, sequenced_message_type)
  local dissect = miax_miaxoptions_expressinterface_mei_v1_3_c.sequenced_message.dispatch[sequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Sequenced Data Packet: The Server application can choose to use Sequenced data packets to send
-- all messages that must be recoverable by the client in case of a connection loss

miax_miaxoptions_expressinterface_mei_v1_3_c.sequenced_data_packet = {}

-- Read runtime size of: Sequenced Data Packet
miax_miaxoptions_expressinterface_mei_v1_3_c.sequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 3, 2):le_uint()

  return sesm_packet_length - 1
end

-- Display: Sequenced Data Packet
miax_miaxoptions_expressinterface_mei_v1_3_c.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
miax_miaxoptions_expressinterface_mei_v1_3_c.sequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local index = offset

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = miax_miaxoptions_expressinterface_mei_v1_3_c.sequence_number.dissect(buffer, index, packet, parent)

  -- Sequenced Message Type: 2 Byte Ascii String Enum with 9 values
  index, sequenced_message_type = miax_miaxoptions_expressinterface_mei_v1_3_c.sequenced_message_type.dissect(buffer, index, packet, parent)

  -- Sequenced Message: Runtime Type with 9 branches
  index = miax_miaxoptions_expressinterface_mei_v1_3_c.sequenced_message.dissect(buffer, index, packet, parent, sequenced_message_type)

  return index
end

-- Dissect: Sequenced Data Packet
miax_miaxoptions_expressinterface_mei_v1_3_c.sequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local size_of_sequenced_data_packet = miax_miaxoptions_expressinterface_mei_v1_3_c.sequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_sequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.sequenced_data_packet, buffer(offset, 0))
    local current = miax_miaxoptions_expressinterface_mei_v1_3_c.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)
    tree.set_len(parent, size_of_sequenced_data_packet)
    local display = miax_miaxoptions_expressinterface_mei_v1_3_c.sequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    miax_miaxoptions_expressinterface_mei_v1_3_c.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Sesm Payload: Branch

miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_payload = {}

-- Dispatch: Sesm Payload
miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_payload.dispatch = {
  ["S"] = miax_miaxoptions_expressinterface_mei_v1_3_c.sequenced_data_packet.dissect,
  ["U"] = miax_miaxoptions_expressinterface_mei_v1_3_c.unsequenced_data_packet.dissect,
  ["L"] = miax_miaxoptions_expressinterface_mei_v1_3_c.login_request.dissect,
  ["R"] = miax_miaxoptions_expressinterface_mei_v1_3_c.login_response.dissect,
  ["C"] = miax_miaxoptions_expressinterface_mei_v1_3_c.synchronization_complete.dissect,
  ["A"] = miax_miaxoptions_expressinterface_mei_v1_3_c.retransmission_request.dissect,
  ["X"] = miax_miaxoptions_expressinterface_mei_v1_3_c.logout_request.dissect,
  ["G"] = miax_miaxoptions_expressinterface_mei_v1_3_c.goodbye_packet.dissect,
  ["E"] = miax_miaxoptions_expressinterface_mei_v1_3_c.end_of_session.dissect,
  ["0"] = miax_miaxoptions_expressinterface_mei_v1_3_c.server_heartbeat.dissect,
  ["1"] = miax_miaxoptions_expressinterface_mei_v1_3_c.client_heartbeat.dissect,
  ["T"] = miax_miaxoptions_expressinterface_mei_v1_3_c.test_packet.dissect,
}

-- Dissect: Sesm Payload
miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_payload.dissect = function(buffer, offset, packet, parent, sesm_packet_type)
  local dissect = miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_payload.dispatch[sesm_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Sesm Packet Header

miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_packet_header = {}

-- Size: Sesm Packet Header
miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_packet_header.size =
  miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_packet_length.size + 
  miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_packet_type.size

-- Display: Sesm Packet Header
miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sesm Packet Header
miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sesm Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, sesm_packet_length = miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_packet_length.dissect(buffer, index, packet, parent)

  -- Sesm Packet Type: 1 Byte Ascii String Enum with 12 values
  index, sesm_packet_type = miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sesm Packet Header
miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.sesm_packet_header, buffer(offset, 0))
    local index = miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sesm Tcp Packet

miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_tcp_packet = {}

-- Display: Sesm Tcp Packet
miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sesm Tcp Packet
miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_sesm_tcp_packet)
  local index = offset

  -- Sesm Packet Header: Struct of 2 fields
  index, sesm_packet_header = miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Sesm Packet Type
  local sesm_packet_type = buffer(index - 1, 1):string()

  -- Sesm Payload: Runtime Type with 12 branches
  index = miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_payload.dissect(buffer, index, packet, parent, sesm_packet_type)

  return index
end

-- Dissect: Sesm Tcp Packet
miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_sesm_tcp_packet)
  local index = offset + size_of_sesm_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.fields.sesm_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_tcp_packet.fields, bounded, offset, packet, parent, size_of_sesm_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.experts.undecoded, "Sesm Tcp Packet does not decode within its "..size_of_sesm_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_miaxoptions_expressinterface_mei_v1_3_c.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Sesm Tcp Packet reads "..(failure - offset).." of its "..size_of_sesm_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_sesm_tcp_packet)
    local display = miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_tcp_packet.fields, bounded, offset, packet, parent, size_of_sesm_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c.experts.undecoded, "Sesm Tcp Packet does not decode within its "..size_of_sesm_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_miaxoptions_expressinterface_mei_v1_3_c.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Sesm Tcp Packet reads "..(failure - offset).." of its "..size_of_sesm_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Sesm Tcp Packet
local sesm_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_packet_header.size then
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

-- ***********************************************************************
-- Packet: SesM Packet

miax_miaxoptions_expressinterface_mei_v1_3_c.packet = {}

-- Verify required size of Tcp packet
miax_miaxoptions_expressinterface_mei_v1_3_c.packet.requiredsize = function(buffer)
  return buffer:len() >= miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_packet_header.size
end

-- Dissect Packet
miax_miaxoptions_expressinterface_mei_v1_3_c.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Sesm Tcp Packet
  local end_of_payload = buffer:len()

  -- Sesm Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_sesm_tcp_packet = sesm_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_sesm_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_miax_miaxoptions_expressinterface_mei_v1_3_c.experts.sesm_packet_length_too_small, "Sesm Tcp Packet of "..size_of_sesm_tcp_packet.." bytes ends inside its Sesm Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_sesm_tcp_packet):tvb()
      index = miax_miaxoptions_expressinterface_mei_v1_3_c.sesm_tcp_packet.dissect(frame, index, packet, parent, size_of_sesm_tcp_packet)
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
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_miax_miaxoptions_expressinterface_mei_v1_3_c.init()
end

-- Dissector for Miax MiaxOptions ExpressInterface Mei 1.3.c
function omi_miax_miaxoptions_expressinterface_mei_v1_3_c.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_miax_miaxoptions_expressinterface_mei_v1_3_c.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_miax_miaxoptions_expressinterface_mei_v1_3_c, buffer(), omi_miax_miaxoptions_expressinterface_mei_v1_3_c.description, "("..buffer:len().." Bytes)")
  return miax_miaxoptions_expressinterface_mei_v1_3_c.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Miax MiaxOptions ExpressInterface Mei 1.3.c (Tcp)
local function omi_miax_miaxoptions_expressinterface_mei_v1_3_c_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not miax_miaxoptions_expressinterface_mei_v1_3_c.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_miax_miaxoptions_expressinterface_mei_v1_3_c
  omi_miax_miaxoptions_expressinterface_mei_v1_3_c.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Miax MiaxOptions ExpressInterface Mei 1.3.c
omi_miax_miaxoptions_expressinterface_mei_v1_3_c:register_heuristic("tcp", omi_miax_miaxoptions_expressinterface_mei_v1_3_c_tcp_heuristic)

-- Register Miax MiaxOptions ExpressInterface Mei 1.3.c for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_miax_miaxoptions_expressinterface_mei_v1_3_c)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Miami International Holdings
--   Version: 1.3.c
--   Date: Tuesday, March 19, 2013
--   Specification: MIAX_Express_Interface_MEI_v1_3c.pdf
--   Specification: TcpSessionMgmt_SesM_v1_1a.pdf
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
