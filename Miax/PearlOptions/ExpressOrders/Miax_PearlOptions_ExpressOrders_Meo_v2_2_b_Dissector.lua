-----------------------------------------------------------------------
-- Miax PearlOptions ExpressOrders Meo v2.2.b Lua Wireshark Dissector
--
-- Protocol:
--   Organization: Miami International Holdings
--   Version: 2.2.b
--   Publication: Friday, January 16, 2026
--   Model: Miax.PearlOptions.ExpressOrders.Meo.v2.2.b
--   Specification: miax express orders meo v2.2b.pdf
--   Specification: MIAX_PEARL_TcpSessionMgmt_SesM_v1_1e_0.pdf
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

-- Miax PearlOptions ExpressOrders Meo 2.2.b Protocol
local omi_miax_pearloptions_expressorders_meo_v2_2_b = Proto("Omi.Miax.PearlOptions.ExpressOrders.Meo.v2.2.b", "Miax PearlOptions ExpressOrders Meo 2.2.b")

-- Protocol table
local miax_pearloptions_expressorders_meo_v2_2_b = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Miax PearlOptions ExpressOrders Meo 2.2.b Fields
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.account = ProtoField.new("Account", "miax.pearloptions.expressorders.meo.v2.2.b.account", ftypes.STRING, nil, nil, nil, "Customer ID defined by the firms")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.action = ProtoField.new("Action", "miax.pearloptions.expressorders.meo.v2.2.b.action", ftypes.STRING)
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.active_on_pearl = ProtoField.new("Active On Pearl", "miax.pearloptions.expressorders.meo.v2.2.b.activeonpearl", ftypes.STRING, nil, nil, nil, "Indicates if this symbol is tradable on Pearl in the current session")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.additional_text = ProtoField.new("Additional Text", "miax.pearloptions.expressorders.meo.v2.2.b.additionaltext", ftypes.STRING, nil, nil, nil, "Additional text that can hold billing, clearing or pertinent information that firms need. This will be passed through for clearing. Replaceable: N")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.allowable_engagement_percentage = ProtoField.new("Allowable Engagement Percentage", "miax.pearloptions.expressorders.meo.v2.2.b.allowableengagementpercentage", ftypes.UINT32, nil, nil, nil, "Percentage of order size at which the Member wants Pearl to trigger ARM protection for this underlying. Minimum value is 1 (1%). Maximum is 65,535 (65,535%)")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.application_protocol = ProtoField.new("Application Protocol", "miax.pearloptions.expressorders.meo.v2.2.b.applicationprotocol", ftypes.STRING, nil, nil, nil, "Eg: MEI1.0 (right padded with spaces)")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.arm_2_counting_period = ProtoField.new("Arm 2 Counting Period", "miax.pearloptions.expressorders.meo.v2.2.b.arm2countingperiod", ftypes.UINT32, nil, nil, nil, "Counting Period in milliseconds in which the number of unique ARM triggers cannot exceed the configured ARM Threshold Count specified for ARM2 protection")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.arm_2_settings_update_status = ProtoField.new("Arm 2 Settings Update Status", "miax.pearloptions.expressorders.meo.v2.2.b.arm2settingsupdatestatus", ftypes.STRING, nil, nil, nil, "ARM2 settings update status")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.arm_settings_update_status = ProtoField.new("Arm Settings Update Status", "miax.pearloptions.expressorders.meo.v2.2.b.armsettingsupdatestatus", ftypes.STRING)
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.arm_threshold_count = ProtoField.new("Arm Threshold Count", "miax.pearloptions.expressorders.meo.v2.2.b.armthresholdcount", ftypes.UINT32, nil, nil, nil, "Number of unique ARM triggers for the Counting Period that will trigger ARM2 Firm Level protection")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.assignment_settings_status = ProtoField.new("Assignment Settings Status", "miax.pearloptions.expressorders.meo.v2.2.b.assignmentsettingsstatus", ftypes.STRING)
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.auto_replace_order = ProtoField.new("Auto Replace Order", "miax.pearloptions.expressorders.meo.v2.2.b.autoreplaceorder", ftypes.STRING, nil, nil, nil, "Firms can use this format to send a single AutoReplace Order in the Liquidity Unit field of the Bulk Liquidity message")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.away_market_maker_origin_multiplier = ProtoField.new("Away Market Maker Origin Multiplier", "miax.pearloptions.expressorders.meo.v2.2.b.awaymarketmakeroriginmultiplier", ftypes.UINT16, nil, nil, nil, "Contra side Away Market Maker Origin Multiplier. Valid range: Please refer to Regulatory Circular")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.broker_dealer_origin_multiplier = ProtoField.new("Broker Dealer Origin Multiplier", "miax.pearloptions.expressorders.meo.v2.2.b.brokerdealeroriginmultiplier", ftypes.UINT16, nil, nil, nil, "Contra side Broker Dealer Origin Multiplier. Valid range: Please refer to Regulatory Circular")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.bulk_order_index = ProtoField.new("Bulk Order Index", "miax.pearloptions.expressorders.meo.v2.2.b.bulkorderindex", ftypes.UINT8, nil, nil, nil, "Bulk Liquidity Index assigned by Pearl to each Order in bulk Liquidity (order position in the bulk liquidity)")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.bulk_order_status = ProtoField.new("Bulk Order Status", "miax.pearloptions.expressorders.meo.v2.2.b.bulkorderstatus", ftypes.STRING)
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.call_or_put = ProtoField.new("Call Or Put", "miax.pearloptions.expressorders.meo.v2.2.b.callorput", ftypes.STRING, nil, nil, nil, "Option Type")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.cancel_reason = ProtoField.new("Cancel Reason", "miax.pearloptions.expressorders.meo.v2.2.b.cancelreason", ftypes.STRING)
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.clearing_account = ProtoField.new("Clearing Account", "miax.pearloptions.expressorders.meo.v2.2.b.clearingaccount", ftypes.STRING, nil, nil, nil, "OCC Sub account (Multi-account) for non-MM orders or MM MPID for EEMs sending MM orders (in which case MPID field above becomes Executing MPID)")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.client_message_id = ProtoField.new("Client Message Id", "miax.pearloptions.expressorders.meo.v2.2.b.clientmessageid", ftypes.UINT32, nil, nil, nil, "Unique message ID assigned by the firm")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.client_order_id = ProtoField.new("Client Order Id", "miax.pearloptions.expressorders.meo.v2.2.b.clientorderid", ftypes.UINT32)
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.client_send_time_utc = ProtoField.new("Client Send Time", "miax.pearloptions.expressorders.meo.v2.2.b.clientsendtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Firm's send time for the Liquidities. Nanoseconds since Epoch")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.client_send_time = ProtoField.new("Client Send Time", "miax.pearloptions.expressorders.meo.v2.2.b.clientsendtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Firm's send time for the Liquidities. Nanoseconds since Epoch")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.closing_time = ProtoField.new("Closing Time", "miax.pearloptions.expressorders.meo.v2.2.b.closingtime", ftypes.STRING, nil, nil, nil, "Expressed in HH:MM:SS format. Eg: 16:15:00")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.cmta = ProtoField.new("Cmta", "miax.pearloptions.expressorders.meo.v2.2.b.cmta", ftypes.UINT32, nil, nil, nil, "CMTA sent in the order")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.computer_id = ProtoField.new("Computer Id", "miax.pearloptions.expressorders.meo.v2.2.b.computerid", ftypes.STRING, nil, nil, nil, "ID issued by MIAX during initial setup")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.counting_period = ProtoField.new("Counting Period", "miax.pearloptions.expressorders.meo.v2.2.b.countingperiod", ftypes.UINT16, nil, nil, nil, "Duration (in number of milliseconds) in which Engagement percentage is calculated in order to determine if the MPID should be put on ARM protection for this underlying. Allowable Range: 100 to 15,000 milliseconds")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.covered_uncovered = ProtoField.new("Covered Uncovered", "miax.pearloptions.expressorders.meo.v2.2.b.covereduncovered", ftypes.STRING, nil, nil, nil, "Covered or uncovered")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.end_sequence_number = ProtoField.new("End Sequence Number", "miax.pearloptions.expressorders.meo.v2.2.b.endsequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the last packet to be retransmitted")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.engine_sequence_number = ProtoField.new("Engine Sequence Number", "miax.pearloptions.expressorders.meo.v2.2.b.enginesequencenumber", ftypes.UINT64, nil, nil, nil, "Pearl Engine sequence number of this cancel")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.event_reason = ProtoField.new("Event Reason", "miax.pearloptions.expressorders.meo.v2.2.b.eventreason", ftypes.STRING)
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.execution_id = ProtoField.new("Execution Id", "miax.pearloptions.expressorders.meo.v2.2.b.executionid", ftypes.UINT64, nil, nil, nil, "Pearl execution ID")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.expected_event_time = ProtoField.new("Expected Event Time", "miax.pearloptions.expressorders.meo.v2.2.b.expectedeventtime", ftypes.UINT64, nil, nil, nil, "Expected time of start of the event. When underlying trading status is H, this will be 0 (zero). When underlying trading status is R or O, this will be the time at which the opening/reopening process will start for this Underlying Symbol")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.expiration_date = ProtoField.new("Expiration Date", "miax.pearloptions.expressorders.meo.v2.2.b.expirationdate", ftypes.STRING, nil, nil, nil, "Expiration date of the option in YYYYMMDD format")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.firm_origin_multiplier = ProtoField.new("Firm Origin Multiplier", "miax.pearloptions.expressorders.meo.v2.2.b.firmoriginmultiplier", ftypes.UINT16, nil, nil, nil, "Contra side Firm Origin Multiplier. Valid range: Please refer to Regulatory Circular")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.goodbye_reason = ProtoField.new("Goodbye Reason", "miax.pearloptions.expressorders.meo.v2.2.b.goodbyereason", ftypes.STRING, nil, nil, nil, "Reason")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.highest_sequence_number = ProtoField.new("Highest Sequence Number", "miax.pearloptions.expressorders.meo.v2.2.b.highestsequencenumber", ftypes.UINT64, nil, nil, nil, "The highest sequence number that the server currently has for the client")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.invalid_order_count = ProtoField.new("Invalid Order Count", "miax.pearloptions.expressorders.meo.v2.2.b.invalidordercount", ftypes.UINT8, nil, nil, nil, "Number of orders that were rejected (orders with status other than space)")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.last_price = ProtoField.new("Last Price", "miax.pearloptions.expressorders.meo.v2.2.b.lastprice", ftypes.DOUBLE, nil, nil, nil, "Price of this execution")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.last_size = ProtoField.new("Last Size", "miax.pearloptions.expressorders.meo.v2.2.b.lastsize", ftypes.UINT32, nil, nil, nil, "Number of contracts executed (not cumulative)")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.liquidity_indicator = ProtoField.new("Liquidity Indicator", "miax.pearloptions.expressorders.meo.v2.2.b.liquidityindicator", ftypes.STRING, nil, nil, nil, "Order Traded as specified in this billing field")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.liquidity_type = ProtoField.new("Liquidity Type", "miax.pearloptions.expressorders.meo.v2.2.b.liquiditytype", ftypes.STRING)
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.liquidity_unit_bytes = ProtoField.new("Liquidity Unit Bytes", "miax.pearloptions.expressorders.meo.v2.2.b.liquidityunitbytes", ftypes.BYTES, nil, nil, nil, "Liquidity unit bytes after a type the document does not define")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.liquidity_unit_count = ProtoField.new("Liquidity Unit Count", "miax.pearloptions.expressorders.meo.v2.2.b.liquidityunitcount", ftypes.UINT8, nil, nil, nil, "Number of Orders, Cancels, Replaces in this bulk message")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.liquidity_unit_type = ProtoField.new("Liquidity Unit Type", "miax.pearloptions.expressorders.meo.v2.2.b.liquidityunittype", ftypes.STRING, nil, nil, nil, "Liquidity unit type: AutoReplace Order (A), Standard Order - New (O), Standard Order - Cancel/Replace (R) or Standard Order - Cancel (C)")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.liquidity_units = ProtoField.new("Liquidity Units", "miax.pearloptions.expressorders.meo.v2.2.b.liquidityunits", ftypes.STRING, nil, nil, nil, "1 to 25 single-side Order, cancel or replace")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.login_status = ProtoField.new("Login Status", "miax.pearloptions.expressorders.meo.v2.2.b.loginstatus", ftypes.STRING)
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.logout_reason = ProtoField.new("Logout Reason", "miax.pearloptions.expressorders.meo.v2.2.b.logoutreason", ftypes.STRING, nil, nil, nil, "Reason")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.logout_text = ProtoField.new("Logout Text", "miax.pearloptions.expressorders.meo.v2.2.b.logouttext", ftypes.STRING, nil, nil, nil, "Free form human readable text to provide more details beyond the reasons mentioned above")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.long_term_option = ProtoField.new("Long Term Option", "miax.pearloptions.expressorders.meo.v2.2.b.longtermoption", ftypes.STRING)
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.market_maker_origin_multiplier = ProtoField.new("Market Maker Origin Multiplier", "miax.pearloptions.expressorders.meo.v2.2.b.marketmakeroriginmultiplier", ftypes.UINT16, nil, nil, nil, "Contra side Market Maker Origin Multiplier. Valid range: Please refer to Regulatory Circular")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.mass_cancel_scope = ProtoField.new("Mass Cancel Scope", "miax.pearloptions.expressorders.meo.v2.2.b.masscancelscope", ftypes.STRING)
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.meo_version = ProtoField.new("Meo Version", "miax.pearloptions.expressorders.meo.v2.2.b.meoversion", ftypes.STRING, nil, nil, nil, "Eg: MEOX.X (where X.X is MEO version)")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.mpid = ProtoField.new("Mpid", "miax.pearloptions.expressorders.meo.v2.2.b.mpid", ftypes.STRING, nil, nil, nil, "Pearl assigned ID of the Member")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.mvp = ProtoField.new("Mvp", "miax.pearloptions.expressorders.meo.v2.2.b.mvp", ftypes.INT8, nil, nil, nil, "Number or price levels up to which the order will trade from the initial market price at time of arrival. Negative value indicates MEO to use Exchange default value")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.non_priority_customer_origin_multiplier = ProtoField.new("Non Priority Customer Origin Multiplier", "miax.pearloptions.expressorders.meo.v2.2.b.nonprioritycustomeroriginmultiplier", ftypes.UINT16, nil, nil, nil, "Contra side Non-Priority Customer Origin Multiplier. Valid range: Please refer to Regulatory Circular")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.notification_time = ProtoField.new("Notification Time", "miax.pearloptions.expressorders.meo.v2.2.b.notificationtime", ftypes.UINT64, nil, nil, nil, "Time at which this was generated by Pearl system")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.notification_type = ProtoField.new("Notification Type", "miax.pearloptions.expressorders.meo.v2.2.b.notificationtype", ftypes.STRING)
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.open_close = ProtoField.new("Open Close", "miax.pearloptions.expressorders.meo.v2.2.b.openclose", ftypes.STRING, nil, nil, nil, "Open or close")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.open_size = ProtoField.new("Open Size", "miax.pearloptions.expressorders.meo.v2.2.b.opensize", ftypes.UINT32, nil, nil, nil, "Indicates the remaining size open after processing the new order, cancel/replace or cancel. Zero for rejected orders")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.opening_time = ProtoField.new("Opening Time", "miax.pearloptions.expressorders.meo.v2.2.b.openingtime", ftypes.STRING, nil, nil, nil, "Expressed in HH:MM:SS format. Eg: 09:30:00")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.opening_underlying_market_code = ProtoField.new("Opening Underlying Market Code", "miax.pearloptions.expressorders.meo.v2.2.b.openingunderlyingmarketcode", ftypes.STRING, nil, nil, nil, "Options opening will be triggered on receipt of Opening quote/trade from this Underlying market")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.order_acceptance_increment_indicator = ProtoField.new("Order Acceptance Increment Indicator", "miax.pearloptions.expressorders.meo.v2.2.b.orderacceptanceincrementindicator", ftypes.STRING, nil, nil, nil, "This is the Minimum Price Variation for Order acceptance as per Pearl rules")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.order_ack_time = ProtoField.new("Order Ack Time", "miax.pearloptions.expressorders.meo.v2.2.b.orderacktime", ftypes.UINT64, nil, nil, nil, "Time at which Pearl engine generated this response")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.order_count = ProtoField.new("Order Count", "miax.pearloptions.expressorders.meo.v2.2.b.ordercount", ftypes.UINT8, nil, nil, nil, "Number of orders that were submitted in the Bulk liquidity block")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.order_instruction = ProtoField.new("Order Instruction", "miax.pearloptions.expressorders.meo.v2.2.b.orderinstruction", ftypes.STRING)
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.order_response = ProtoField.new("Order Response", "miax.pearloptions.expressorders.meo.v2.2.b.orderresponse", ftypes.STRING, nil, nil, nil, "1 to N single-side order responses")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.order_status = ProtoField.new("Order Status", "miax.pearloptions.expressorders.meo.v2.2.b.orderstatus", ftypes.STRING)
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.origin = ProtoField.new("Origin", "miax.pearloptions.expressorders.meo.v2.2.b.origin", ftypes.STRING, nil, nil, nil, "Specifies the order origin type")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.pearl_bbo_posting_increment_indicator = ProtoField.new("Pearl Bbo Posting Increment Indicator", "miax.pearloptions.expressorders.meo.v2.2.b.pearlbbopostingincrementindicator", ftypes.STRING, nil, nil, nil, "This is the Minimum Price Variation as agreed to by the Options industry (penny pilot program) and as published by Pearl")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.price = ProtoField.new("Price", "miax.pearloptions.expressorders.meo.v2.2.b.price", ftypes.DOUBLE, nil, nil, nil, "Price that was sent in the Order. 0 for market orders")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.priority_customer_origin_multiplier = ProtoField.new("Priority Customer Origin Multiplier", "miax.pearloptions.expressorders.meo.v2.2.b.prioritycustomeroriginmultiplier", ftypes.UINT16, nil, nil, nil, "Contra side Priority Customer Origin Multiplier. Valid range: Please refer to Regulatory Circular")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.product_add_update_time = ProtoField.new("Product Add Update Time", "miax.pearloptions.expressorders.meo.v2.2.b.productaddupdatetime", ftypes.UINT64, nil, nil, nil, "Time at which this product is added/updated on Pearl system today")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.product_id = ProtoField.new("Product Id", "miax.pearloptions.expressorders.meo.v2.2.b.productid", ftypes.UINT32, nil, nil, nil, "Pearl Product ID mapped to a given option. It is assigned per trading session and is valid for that session")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.relief_multiplier = ProtoField.new("Relief Multiplier", "miax.pearloptions.expressorders.meo.v2.2.b.reliefmultiplier", ftypes.DOUBLE, nil, nil, nil, "Relief is the multiplier times the regular acceptable Exchange Opening width (Opening BBO width)")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "miax.pearloptions.expressorders.meo.v2.2.b.requestedsequencenumber", ftypes.UINT64, nil, nil, nil, "Specifies client requested sequence number: next sequence number the client wants to receive upon connection, or 0 to start receiving only new messages without any replay of old messages")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.requested_session = ProtoField.new("Requested Session", "miax.pearloptions.expressorders.meo.v2.2.b.requestedsession", ftypes.UINT8, nil, nil, nil, "Specifies the session the client would like to log into, or zero to log into the currently active session")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.requested_slap_codes = ProtoField.new("Requested Slap Codes", "miax.pearloptions.expressorders.meo.v2.2.b.requestedslapcodes", ftypes.STRING, nil, nil, nil, "SLAP codes requested to be purged, one bit per code; bit 0 is the least significant bit")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.reserved_1 = ProtoField.new("Reserved 1", "miax.pearloptions.expressorders.meo.v2.2.b.reserved1", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.reserved_10 = ProtoField.new("Reserved 10", "miax.pearloptions.expressorders.meo.v2.2.b.reserved10", ftypes.BYTES, nil, nil, nil, "For future use")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.reserved_12 = ProtoField.new("Reserved 12", "miax.pearloptions.expressorders.meo.v2.2.b.reserved12", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.reserved_15 = ProtoField.new("Reserved 15", "miax.pearloptions.expressorders.meo.v2.2.b.reserved15", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.reserved_16 = ProtoField.new("Reserved 16", "miax.pearloptions.expressorders.meo.v2.2.b.reserved16", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.reserved_4 = ProtoField.new("Reserved 4", "miax.pearloptions.expressorders.meo.v2.2.b.reserved4", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.reserved_40 = ProtoField.new("Reserved 40", "miax.pearloptions.expressorders.meo.v2.2.b.reserved40", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.reserved_6 = ProtoField.new("Reserved 6", "miax.pearloptions.expressorders.meo.v2.2.b.reserved6", ftypes.BYTES, nil, nil, nil, "For future use")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.restricted_option = ProtoField.new("Restricted Option", "miax.pearloptions.expressorders.meo.v2.2.b.restrictedoption", ftypes.STRING)
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.scope = ProtoField.new("Scope", "miax.pearloptions.expressorders.meo.v2.2.b.scope", ftypes.STRING)
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.security_symbol = ProtoField.new("Security Symbol", "miax.pearloptions.expressorders.meo.v2.2.b.securitysymbol", ftypes.STRING, nil, nil, nil, "Option Security Symbol")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.self_trade_protection_status = ProtoField.new("Self Trade Protection Status", "miax.pearloptions.expressorders.meo.v2.2.b.selftradeprotectionstatus", ftypes.STRING, nil, nil, nil, "Self-trade protection status")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.sequence_number = ProtoField.new("Sequence Number", "miax.pearloptions.expressorders.meo.v2.2.b.sequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of this sequenced data packet")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "miax.pearloptions.expressorders.meo.v2.2.b.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Server application can choose to use Sequenced data packets to send all messages that must be recoverable by the client in case of a connection loss")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.sequenced_message_type = ProtoField.new("Sequenced Message Type", "miax.pearloptions.expressorders.meo.v2.2.b.sequencedmessagetype", ftypes.STRING, nil, nil, nil, "Message type of the application message the sequenced data packet carries")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.sesm_packet_length = ProtoField.new("Sesm Packet Length", "miax.pearloptions.expressorders.meo.v2.2.b.sesmpacketlength", ftypes.UINT16, nil, nil, nil, "The length of rest of the packet")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.sesm_packet_type = ProtoField.new("Sesm Packet Type", "miax.pearloptions.expressorders.meo.v2.2.b.sesmpackettype", ftypes.STRING, nil, nil, nil, "SesM protocol packet type")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.sesm_version = ProtoField.new("Sesm Version", "miax.pearloptions.expressorders.meo.v2.2.b.sesmversion", ftypes.STRING, nil, nil, nil, "1.1 (right padded with spaces)")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.session_id = ProtoField.new("Session Id", "miax.pearloptions.expressorders.meo.v2.2.b.sessionid", ftypes.UINT8, nil, nil, nil, "Pearl assigned ID for the current trading session")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.side = ProtoField.new("Side", "miax.pearloptions.expressorders.meo.v2.2.b.side", ftypes.STRING, nil, nil, nil, "The side of Product ID to reset")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.size = ProtoField.new("Size", "miax.pearloptions.expressorders.meo.v2.2.b.size", ftypes.UINT32, nil, nil, nil, "Number of contracts")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.slap_code_1 = ProtoField.new("Slap Code 1", "miax.pearloptions.expressorders.meo.v2.2.b.slapcode1", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Bit 0: SLAP Code 1")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.slap_code_2 = ProtoField.new("Slap Code 2", "miax.pearloptions.expressorders.meo.v2.2.b.slapcode2", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Bit 1: SLAP Code 2")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.slap_code_3 = ProtoField.new("Slap Code 3", "miax.pearloptions.expressorders.meo.v2.2.b.slapcode3", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "Bit 2: SLAP Code 3")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.slap_code_4 = ProtoField.new("Slap Code 4", "miax.pearloptions.expressorders.meo.v2.2.b.slapcode4", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "Bit 3: SLAP Code 4")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.slap_code_5 = ProtoField.new("Slap Code 5", "miax.pearloptions.expressorders.meo.v2.2.b.slapcode5", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10, "Bit 4: SLAP Code 5")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.slap_code_6 = ProtoField.new("Slap Code 6", "miax.pearloptions.expressorders.meo.v2.2.b.slapcode6", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20, "Bit 5: SLAP Code 6")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.slap_code_7 = ProtoField.new("Slap Code 7", "miax.pearloptions.expressorders.meo.v2.2.b.slapcode7", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40, "Bit 6: SLAP Code 7")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.slap_code_8 = ProtoField.new("Slap Code 8", "miax.pearloptions.expressorders.meo.v2.2.b.slapcode8", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "Bit 7: SLAP Code 8")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.slap_codes = ProtoField.new("Slap Codes", "miax.pearloptions.expressorders.meo.v2.2.b.slapcodes", ftypes.STRING, nil, nil, nil, "SLAP codes, one bit per code; bit 0 is the least significant bit")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.source = ProtoField.new("Source", "miax.pearloptions.expressorders.meo.v2.2.b.source", ftypes.STRING)
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.standard_order_cancel = ProtoField.new("Standard Order Cancel", "miax.pearloptions.expressorders.meo.v2.2.b.standardordercancel", ftypes.STRING, nil, nil, nil, "Firms can use this format to send a single Standard Order Cancel in the Liquidity Unit field of the Bulk Liquidity message")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.standard_order_cancel_replace = ProtoField.new("Standard Order Cancel Replace", "miax.pearloptions.expressorders.meo.v2.2.b.standardordercancelreplace", ftypes.STRING, nil, nil, nil, "Firms can use this format to send a single Standard Order Cancel/Replace in the Liquidity Unit field of the Bulk Liquidity message")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.standard_order_new = ProtoField.new("Standard Order New", "miax.pearloptions.expressorders.meo.v2.2.b.standardordernew", ftypes.STRING, nil, nil, nil, "Firms can use this format to send a single Standard Order in the Liquidity Unit field of the Bulk Liquidity message")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.start_sequence_number = ProtoField.new("Start Sequence Number", "miax.pearloptions.expressorders.meo.v2.2.b.startsequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the first packet to be retransmitted")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.status = ProtoField.new("Status", "miax.pearloptions.expressorders.meo.v2.2.b.status", ftypes.STRING)
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.strike_price = ProtoField.new("Strike Price", "miax.pearloptions.expressorders.meo.v2.2.b.strikeprice", ftypes.DOUBLE, nil, nil, nil, "Explicit strike price of the option")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.system_status = ProtoField.new("System Status", "miax.pearloptions.expressorders.meo.v2.2.b.systemstatus", ftypes.STRING, nil, nil, nil, "Current system status")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.target_client_order_id = ProtoField.new("Target Client Order Id", "miax.pearloptions.expressorders.meo.v2.2.b.targetclientorderid", ftypes.UINT32, nil, nil, nil, "Target Client Order of the order that was replaced")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.test_text = ProtoField.new("Test Text", "miax.pearloptions.expressorders.meo.v2.2.b.testtext", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.time_in_force_tif = ProtoField.new("Time In Force Tif", "miax.pearloptions.expressorders.meo.v2.2.b.timeinforcetif", ftypes.STRING, nil, nil, nil, "Time in force")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.trade_id = ProtoField.new("Trade Id", "miax.pearloptions.expressorders.meo.v2.2.b.tradeid", ftypes.UINT32, nil, nil, nil, "Pearl Trade ID")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.trade_status = ProtoField.new("Trade Status", "miax.pearloptions.expressorders.meo.v2.2.b.tradestatus", ftypes.STRING)
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.trading_status = ProtoField.new("Trading Status", "miax.pearloptions.expressorders.meo.v2.2.b.tradingstatus", ftypes.STRING)
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.trigger_reason = ProtoField.new("Trigger Reason", "miax.pearloptions.expressorders.meo.v2.2.b.triggerreason", ftypes.STRING)
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.triggered_slap_codes = ProtoField.new("Triggered Slap Codes", "miax.pearloptions.expressorders.meo.v2.2.b.triggeredslapcodes", ftypes.STRING, nil, nil, nil, "SLAP codes currently purged and not reset, one bit per code; bit 0 is the least significant bit")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.triggering_bulk_order_index = ProtoField.new("Triggering Bulk Order Index", "miax.pearloptions.expressorders.meo.v2.2.b.triggeringbulkorderindex", ftypes.UINT8, nil, nil, nil, "Bulk Order Index assigned by Pearl to each Order in Bulk Liquidity (order position in the Bulk liquidity) that triggered Single Side Liquidity Protection")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.triggering_client_message_id = ProtoField.new("Triggering Client Message Id", "miax.pearloptions.expressorders.meo.v2.2.b.triggeringclientmessageid", ftypes.UINT32, nil, nil, nil, "Client Message ID supplied by the firm in the Bulk order message that triggered the Single Side Liquidity Protection")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.underlying_symbol = ProtoField.new("Underlying Symbol", "miax.pearloptions.expressorders.meo.v2.2.b.underlyingsymbol", ftypes.STRING, nil, nil, nil, "Stock Symbol for the option")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "miax.pearloptions.expressorders.meo.v2.2.b.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "Each unsequenced data packet carries one unsequenced message from the higher-level protocol")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.unsequenced_message_type = ProtoField.new("Unsequenced Message Type", "miax.pearloptions.expressorders.meo.v2.2.b.unsequencedmessagetype", ftypes.STRING, nil, nil, nil, "Message type of the application message the unsequenced data packet carries")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.username = ProtoField.new("Username", "miax.pearloptions.expressorders.meo.v2.2.b.username", ftypes.STRING, nil, nil, nil, "Username issued by MIAX during initial setup")

-- Miax PearlOptions ExpressOrders Meo 2.2.b Framing
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.packet = ProtoField.new("Packet", "miax.pearloptions.expressorders.meo.v2.2.b.packet", ftypes.STRING, nil, nil, nil, "SesM Packet")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.sesm_packet_header = ProtoField.new("Sesm Packet Header", "miax.pearloptions.expressorders.meo.v2.2.b.sesmpacketheader", ftypes.STRING)
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.sesm_tcp_packet = ProtoField.new("Sesm Tcp Packet", "miax.pearloptions.expressorders.meo.v2.2.b.sesmtcppacket", ftypes.STRING)

-- Miax PearlOptions ExpressOrders 2.2.b Application Messages
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.arm_2_firm_level_protection_notification = ProtoField.new("Arm 2 Firm Level Protection Notification", "miax.pearloptions.expressorders.meo.v2.2.b.arm2firmlevelprotectionnotification", ftypes.STRING, nil, nil, nil, "This message format will be used to notify firms about ARM2 Firm Level protection events")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.arm_2_underlying_level_protection_notification = ProtoField.new("Arm 2 Underlying Level Protection Notification", "miax.pearloptions.expressorders.meo.v2.2.b.arm2underlyinglevelprotectionnotification", ftypes.STRING, nil, nil, nil, "This message format will be used to notify firms about ARM2 Underlying Level protection events")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.arm_2_underlying_level_protection_settings_notification = ProtoField.new("Arm 2 Underlying Level Protection Settings Notification", "miax.pearloptions.expressorders.meo.v2.2.b.arm2underlyinglevelprotectionsettingsnotification", ftypes.STRING, nil, nil, nil, "This message format will be used to notify firms of their ARM2 Underlying Level protection settings")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.arm_2_underlying_level_protection_settings_update_request = ProtoField.new("Arm 2 Underlying Level Protection Settings Update Request", "miax.pearloptions.expressorders.meo.v2.2.b.arm2underlyinglevelprotectionsettingsupdaterequest", ftypes.STRING, nil, nil, nil, "Firms can use this message format to set up their ARM2 Underlying Level protection settings for each session. Changes to these settings can be made throughout the day")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.arm_2_underlying_level_protection_settings_update_response = ProtoField.new("Arm 2 Underlying Level Protection Settings Update Response", "miax.pearloptions.expressorders.meo.v2.2.b.arm2underlyinglevelprotectionsettingsupdateresponse", ftypes.STRING, nil, nil, nil, "Pearl uses this format to respond to the firm with a status of their ARM2 Underlying level protection Settings Update Request")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.arm_protection_settings_notification = ProtoField.new("Arm Protection Settings Notification", "miax.pearloptions.expressorders.meo.v2.2.b.armprotectionsettingsnotification", ftypes.STRING, nil, nil, nil, "This message format will be used to notify firms of their ARM settings")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.arm_settings_update_request = ProtoField.new("Arm Settings Update Request", "miax.pearloptions.expressorders.meo.v2.2.b.armsettingsupdaterequest", ftypes.STRING, nil, nil, nil, "Firms can use this message format to set up their ARM protection settings for each session. Changes to these settings can be made throughout the day")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.arm_settings_update_response = ProtoField.new("Arm Settings Update Response", "miax.pearloptions.expressorders.meo.v2.2.b.armsettingsupdateresponse", ftypes.STRING, nil, nil, nil, "Pearl uses this format to respond to the firm with a status of their ARM protection settings request")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.bulk_liquidity_message = ProtoField.new("Bulk Liquidity Message", "miax.pearloptions.expressorders.meo.v2.2.b.bulkliquiditymessage", ftypes.STRING, nil, nil, nil, "Firms can use this message format to send up to 25 orders, cancels or cancel replaces. The orders are processed in the sequence according to their position in the message")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.bulk_liquidity_message_response = ProtoField.new("Bulk Liquidity Message Response", "miax.pearloptions.expressorders.meo.v2.2.b.bulkliquiditymessageresponse", ftypes.STRING, nil, nil, nil, "This message format will be used to inform the firm of the status of Orders sent in the Bulk Liquidity Message request")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.cancel_notification = ProtoField.new("Cancel Notification", "miax.pearloptions.expressorders.meo.v2.2.b.cancelnotification", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to notify firms about order cancels. By default this is not a sequenced message; firms can request it to be configured as a sequenced message")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.done_for_the_day_notification = ProtoField.new("Done For The Day Notification", "miax.pearloptions.expressorders.meo.v2.2.b.doneforthedaynotification", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to notify firms about the final status of the binary orders at the end of day after end of LOW")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.execution_notification = ProtoField.new("Execution Notification", "miax.pearloptions.expressorders.meo.v2.2.b.executionnotification", ftypes.STRING, nil, nil, nil, "This message format will be used to notify the firms of executions of their orders")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.liquidity_mass_cancel_request = ProtoField.new("Liquidity Mass Cancel Request", "miax.pearloptions.expressorders.meo.v2.2.b.liquiditymasscancelrequest", ftypes.STRING, nil, nil, nil, "Firms can use this message format to request the cancelation of all orders for an MPID for all series for an underlying")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.liquidity_mass_cancel_response = ProtoField.new("Liquidity Mass Cancel Response", "miax.pearloptions.expressorders.meo.v2.2.b.liquiditymasscancelresponse", ftypes.STRING, nil, nil, nil, "This message format will be used to inform the firm about the status of their previous Mass Cancel request")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.liquidity_protection_reset_request = ProtoField.new("Liquidity Protection Reset Request", "miax.pearloptions.expressorders.meo.v2.2.b.liquidityprotectionresetrequest", ftypes.STRING, nil, nil, nil, "Firms use this message format to reset their Order Protection for an underlying")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.liquidity_protection_reset_response = ProtoField.new("Liquidity Protection Reset Response", "miax.pearloptions.expressorders.meo.v2.2.b.liquidityprotectionresetresponse", ftypes.STRING, nil, nil, nil, "This message format is used to inform the firms of the status of their Order Protection Reset Request")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.liquidity_protection_trigger_notification = ProtoField.new("Liquidity Protection Trigger Notification", "miax.pearloptions.expressorders.meo.v2.2.b.liquidityprotectiontriggernotification", ftypes.STRING, nil, nil, nil, "This message format will be used to notify firms when order protection is triggered for an MPID")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.opening_width_relief_notification = ProtoField.new("Opening Width Relief Notification", "miax.pearloptions.expressorders.meo.v2.2.b.openingwidthreliefnotification", ftypes.STRING, nil, nil, nil, "This message format will be used to notify the firms if and when Pearl grants relief from valid opening width parameters for Opening as specified by regulatory circulars of Pearl")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.order_notification = ProtoField.new("Order Notification", "miax.pearloptions.expressorders.meo.v2.2.b.ordernotification", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to notify firms about orders sent by firms. Note that this is sent for new orders only (including replaces) and it is meant to provide a copy of the order")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.self_trade_protection_designation_request = ProtoField.new("Self Trade Protection Designation Request", "miax.pearloptions.expressorders.meo.v2.2.b.selftradeprotectiondesignationrequest", ftypes.STRING, nil, nil, nil, "Firms can use this message format to communicate to Pearl which of their EEM MPIDs are designated for self-trade protection")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.self_trade_protection_designation_response = ProtoField.new("Self Trade Protection Designation Response", "miax.pearloptions.expressorders.meo.v2.2.b.selftradeprotectiondesignationresponse", ftypes.STRING, nil, nil, nil, "Pearl uses this format to respond to the firm assignment request")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.series_assignment_request = ProtoField.new("Series Assignment Request", "miax.pearloptions.expressorders.meo.v2.2.b.seriesassignmentrequest", ftypes.STRING, nil, nil, nil, "Market Making firms can use this message format to communicate to Pearl which of their MM MPIDs is assigned or unassigned in a product")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.series_assignment_response = ProtoField.new("Series Assignment Response", "miax.pearloptions.expressorders.meo.v2.2.b.seriesassignmentresponse", ftypes.STRING, nil, nil, nil, "Pearl uses this format to respond to the firm assignment request")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.series_update = ProtoField.new("Series Update", "miax.pearloptions.expressorders.meo.v2.2.b.seriesupdate", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate all Option series traded on Pearl for the current session on the cloud associated for this connection")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.single_side_liquidity_protection_reset_request = ProtoField.new("Single Side Liquidity Protection Reset Request", "miax.pearloptions.expressorders.meo.v2.2.b.singlesideliquidityprotectionresetrequest", ftypes.STRING, nil, nil, nil, "Request to reset Single Side Liquidity Protection for the specific Option and Side for a given MPID")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.single_side_liquidity_protection_reset_response = ProtoField.new("Single Side Liquidity Protection Reset Response", "miax.pearloptions.expressorders.meo.v2.2.b.singlesideliquidityprotectionresetresponse", ftypes.STRING, nil, nil, nil, "Response to Single Side Liquidity Protection Reset Request")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.single_side_liquidity_protection_trigger_notification = ProtoField.new("Single Side Liquidity Protection Trigger Notification", "miax.pearloptions.expressorders.meo.v2.2.b.singlesideliquidityprotectiontriggernotification", ftypes.STRING, nil, nil, nil, "This message format will be used to notify firms when a Single Side Liquidity Protection is triggered for an Option")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.slap_protection_trigger_notification = ProtoField.new("Slap Protection Trigger Notification", "miax.pearloptions.expressorders.meo.v2.2.b.slapprotectiontriggernotification", ftypes.STRING, nil, nil, nil, "This message format will be used to notify firms when SLAP protection is triggered for an MPID and Underlying")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.system_state_notification = ProtoField.new("System State Notification", "miax.pearloptions.expressorders.meo.v2.2.b.systemstatenotification", ftypes.STRING, nil, nil, nil, "This message format is used to notify the firms of the state changes of the system. This is an exchange-wide notification and not a symbol or member-based notification")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.underlying_trading_status_notification = ProtoField.new("Underlying Trading Status Notification", "miax.pearloptions.expressorders.meo.v2.2.b.underlyingtradingstatusnotification", ftypes.STRING, nil, nil, nil, "This message format will be used to notify the firms of changes to the trading status of all the options of an underlying")

-- Miax PearlOptions ExpressOrders 2.2.b Session Messages
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.client_heartbeat = ProtoField.new("Client Heartbeat", "miax.pearloptions.expressorders.meo.v2.2.b.clientheartbeat", ftypes.BYTES, nil, nil, nil, "The client should send a Client Heartbeat packet anytime more than 1 second passes where no data has been sent to the server")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.end_of_session = ProtoField.new("End Of Session", "miax.pearloptions.expressorders.meo.v2.2.b.endofsession", ftypes.BYTES, nil, nil, nil, "The server will send an End of Session packet to denote that the current session is finished")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.goodbye_packet = ProtoField.new("Goodbye Packet", "miax.pearloptions.expressorders.meo.v2.2.b.goodbyepacket", ftypes.STRING, nil, nil, nil, "The server may send a GoodBye packet to inform the client a reason for termination of the connection just before it terminates the connection")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.login_request = ProtoField.new("Login Request", "miax.pearloptions.expressorders.meo.v2.2.b.loginrequest", ftypes.STRING, nil, nil, nil, "The SesM client uses this packet to allow the server to authenticate the client and to convey to the server the last sequenced packet that the client received")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.login_response = ProtoField.new("Login Response", "miax.pearloptions.expressorders.meo.v2.2.b.loginresponse", ftypes.STRING, nil, nil, nil, "The SesM server sends a Login response packet in response to a Login request packet from the client")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.logout_request = ProtoField.new("Logout Request", "miax.pearloptions.expressorders.meo.v2.2.b.logoutrequest", ftypes.STRING, nil, nil, nil, "The client may send a Logout request packet to request the connection be terminated")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.retransmission_request = ProtoField.new("Retransmission Request", "miax.pearloptions.expressorders.meo.v2.2.b.retransmissionrequest", ftypes.STRING, nil, nil, nil, "The SesM client uses this packet to request the server to retransmit a range of packets")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.server_heartbeat = ProtoField.new("Server Heartbeat", "miax.pearloptions.expressorders.meo.v2.2.b.serverheartbeat", ftypes.BYTES, nil, nil, nil, "The server should send a Server Heartbeat packet anytime more than 1 second passes where no data has been sent to the client")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.synchronization_complete = ProtoField.new("Synchronization Complete", "miax.pearloptions.expressorders.meo.v2.2.b.synchronizationcomplete", ftypes.BYTES, nil, nil, nil, "The server sends a Synchronization complete packet when it is done replaying all the old packets and is ready to start sending new packets")
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.test_packet = ProtoField.new("Test Packet", "miax.pearloptions.expressorders.meo.v2.2.b.testpacket", ftypes.STRING, nil, nil, nil, "A Test packet can be sent by either side of a SesM connection at anytime; Test packets are intended to provide human readable text that may aid in debugging problems")

-- Miax PearlOptions ExpressOrders Meo 2.2.b Generated Fields
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.liquidity_units_index = ProtoField.new("Liquidity Units Index", "miax.pearloptions.expressorders.meo.v2.2.b.liquidityunitsindex", ftypes.UINT16)
omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.order_response_index = ProtoField.new("Order Response Index", "miax.pearloptions.expressorders.meo.v2.2.b.orderresponseindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_miax_pearloptions_expressorders_meo_v2_2_b.experts.undecoded = ProtoExpert.new("miax.pearloptions.expressorders.meo.v2.2.b.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_miax_pearloptions_expressorders_meo_v2_2_b.experts.trailing_bytes = ProtoExpert.new("miax.pearloptions.expressorders.meo.v2.2.b.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_miax_pearloptions_expressorders_meo_v2_2_b.experts.sesm_packet_length_too_small = ProtoExpert.new("miax.pearloptions.expressorders.meo.v2.2.b.sesmpacketlengthtoosmall", "Sesm Packet Length too small to reach the end of its Sesm Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Miax PearlOptions ExpressOrders Meo 2.2.b Formatting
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
miax_pearloptions_expressorders_meo_v2_2_b.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Miax PearlOptions ExpressOrders Meo 2.2.b Element Dissection Options
show.application_messages = true
show.structs = true
show.session_messages = true
show.repeating_groups = true
show.headers = true
show.padding = false
show.indexes = true

-- Register Miax PearlOptions ExpressOrders Meo 2.2.b Show Options
omi_miax_pearloptions_expressorders_meo_v2_2_b.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_miax_pearloptions_expressorders_meo_v2_2_b.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_miax_pearloptions_expressorders_meo_v2_2_b.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_miax_pearloptions_expressorders_meo_v2_2_b.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_miax_pearloptions_expressorders_meo_v2_2_b.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_miax_pearloptions_expressorders_meo_v2_2_b.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_miax_pearloptions_expressorders_meo_v2_2_b.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_miax_pearloptions_expressorders_meo_v2_2_b.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_miax_pearloptions_expressorders_meo_v2_2_b.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_miax_pearloptions_expressorders_meo_v2_2_b.prefs.show_application_messages then
    show.application_messages = omi_miax_pearloptions_expressorders_meo_v2_2_b.prefs.show_application_messages
  end
  if show.headers ~= omi_miax_pearloptions_expressorders_meo_v2_2_b.prefs.show_headers then
    show.headers = omi_miax_pearloptions_expressorders_meo_v2_2_b.prefs.show_headers
  end
  if show.padding ~= omi_miax_pearloptions_expressorders_meo_v2_2_b.prefs.show_padding then
    show.padding = omi_miax_pearloptions_expressorders_meo_v2_2_b.prefs.show_padding
  end
  if show.repeating_groups ~= omi_miax_pearloptions_expressorders_meo_v2_2_b.prefs.show_repeating_groups then
    show.repeating_groups = omi_miax_pearloptions_expressorders_meo_v2_2_b.prefs.show_repeating_groups
  end
  if show.session_messages ~= omi_miax_pearloptions_expressorders_meo_v2_2_b.prefs.show_session_messages then
    show.session_messages = omi_miax_pearloptions_expressorders_meo_v2_2_b.prefs.show_session_messages
  end
  if show.structs ~= omi_miax_pearloptions_expressorders_meo_v2_2_b.prefs.show_structs then
    show.structs = omi_miax_pearloptions_expressorders_meo_v2_2_b.prefs.show_structs
  end
  if show.indexes ~= omi_miax_pearloptions_expressorders_meo_v2_2_b.prefs.show_indexes then
    show.indexes = omi_miax_pearloptions_expressorders_meo_v2_2_b.prefs.show_indexes
  end
  if miax_pearloptions_expressorders_meo_v2_2_b.timestamp_format ~= omi_miax_pearloptions_expressorders_meo_v2_2_b.prefs.timestamp_format then
    miax_pearloptions_expressorders_meo_v2_2_b.timestamp_format = omi_miax_pearloptions_expressorders_meo_v2_2_b.prefs.timestamp_format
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
-- Miax PearlOptions ExpressOrders Meo 2.2.b Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Account: Customer ID defined by the firms

miax_pearloptions_expressorders_meo_v2_2_b.account = {}

-- Size: Account
miax_pearloptions_expressorders_meo_v2_2_b.account.size = 10

-- Display: Account
miax_pearloptions_expressorders_meo_v2_2_b.account.display = function(value)
  return "Account: "..value
end

-- Dissect: Account
miax_pearloptions_expressorders_meo_v2_2_b.account.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.account.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_pearloptions_expressorders_meo_v2_2_b.account.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.account, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Action

miax_pearloptions_expressorders_meo_v2_2_b.action = {}

-- Size: Action
miax_pearloptions_expressorders_meo_v2_2_b.action.size = 1

-- Parse: Action
miax_pearloptions_expressorders_meo_v2_2_b.action.parse = TvbRange.string

-- Display: Action
miax_pearloptions_expressorders_meo_v2_2_b.action.labels = {
  ["S"] = "Action: Set (S)",
  ["D"] = "Action: Delete (D)",
  ["A"] = "Action: Assign (A)",
  ["U"] = "Action: Unassign (U)",
}

miax_pearloptions_expressorders_meo_v2_2_b.action.display = function(value)
  return miax_pearloptions_expressorders_meo_v2_2_b.action.labels[value] or "Action: Unknown("..value..")"
end

-- Dissect: Action
miax_pearloptions_expressorders_meo_v2_2_b.action.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.action.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.action.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.action, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Active On Pearl: Indicates if this symbol is tradable on Pearl in the current session

miax_pearloptions_expressorders_meo_v2_2_b.active_on_pearl = {}

-- Size: Active On Pearl
miax_pearloptions_expressorders_meo_v2_2_b.active_on_pearl.size = 1

-- Parse: Active On Pearl
miax_pearloptions_expressorders_meo_v2_2_b.active_on_pearl.parse = TvbRange.string

-- Display: Active On Pearl
miax_pearloptions_expressorders_meo_v2_2_b.active_on_pearl.labels = {
  ["A"] = "Active On Pearl: Active Tradable On Pearl (A)",
  ["I"] = "Active On Pearl: Inactive Not Tradable On Pearl (I)",
}

miax_pearloptions_expressorders_meo_v2_2_b.active_on_pearl.display = function(value)
  return miax_pearloptions_expressorders_meo_v2_2_b.active_on_pearl.labels[value] or "Active On Pearl: Unknown("..value..")"
end

-- Dissect: Active On Pearl
miax_pearloptions_expressorders_meo_v2_2_b.active_on_pearl.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.active_on_pearl.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.active_on_pearl.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.active_on_pearl.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.active_on_pearl, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Additional Text: Additional text that can hold billing, clearing or pertinent information that
-- firms need. This will be passed through for clearing. Replaceable: N

miax_pearloptions_expressorders_meo_v2_2_b.additional_text = {}

-- Size: Additional Text
miax_pearloptions_expressorders_meo_v2_2_b.additional_text.size = 8

-- Display: Additional Text
miax_pearloptions_expressorders_meo_v2_2_b.additional_text.display = function(value)
  return "Additional Text: "..value
end

-- Dissect: Additional Text
miax_pearloptions_expressorders_meo_v2_2_b.additional_text.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.additional_text.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_pearloptions_expressorders_meo_v2_2_b.additional_text.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.additional_text, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Allowable Engagement Percentage: Percentage of order size at which the Member wants Pearl to
-- trigger ARM protection for this underlying. Minimum value is 1 (1%). Maximum is 65,535 (65,535%)

miax_pearloptions_expressorders_meo_v2_2_b.allowable_engagement_percentage = {}

-- Size: Allowable Engagement Percentage
miax_pearloptions_expressorders_meo_v2_2_b.allowable_engagement_percentage.size = 4

-- Parse: Allowable Engagement Percentage
miax_pearloptions_expressorders_meo_v2_2_b.allowable_engagement_percentage.parse = TvbRange.le_uint

-- Display: Allowable Engagement Percentage
miax_pearloptions_expressorders_meo_v2_2_b.allowable_engagement_percentage.display = function(value)
  return "Allowable Engagement Percentage: "..value
end

-- Dissect: Allowable Engagement Percentage
miax_pearloptions_expressorders_meo_v2_2_b.allowable_engagement_percentage.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.allowable_engagement_percentage.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.allowable_engagement_percentage.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.allowable_engagement_percentage.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.allowable_engagement_percentage, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Application Protocol: Eg: MEI1.0 (right padded with spaces)

miax_pearloptions_expressorders_meo_v2_2_b.application_protocol = {}

-- Size: Application Protocol
miax_pearloptions_expressorders_meo_v2_2_b.application_protocol.size = 8

-- Display: Application Protocol
miax_pearloptions_expressorders_meo_v2_2_b.application_protocol.display = function(value)
  return "Application Protocol: "..value
end

-- Dissect: Application Protocol
miax_pearloptions_expressorders_meo_v2_2_b.application_protocol.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.application_protocol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_pearloptions_expressorders_meo_v2_2_b.application_protocol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.application_protocol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Arm 2 Counting Period: Counting Period in milliseconds in which the number of unique ARM triggers
-- cannot exceed the configured ARM Threshold Count specified for ARM2 protection

miax_pearloptions_expressorders_meo_v2_2_b.arm_2_counting_period = {}

-- Size: Arm 2 Counting Period
miax_pearloptions_expressorders_meo_v2_2_b.arm_2_counting_period.size = 4

-- Parse: Arm 2 Counting Period
miax_pearloptions_expressorders_meo_v2_2_b.arm_2_counting_period.parse = TvbRange.le_uint

-- Display: Arm 2 Counting Period
miax_pearloptions_expressorders_meo_v2_2_b.arm_2_counting_period.display = function(value)
  return "Arm 2 Counting Period: "..value
end

-- Dissect: Arm 2 Counting Period
miax_pearloptions_expressorders_meo_v2_2_b.arm_2_counting_period.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.arm_2_counting_period.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.arm_2_counting_period.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.arm_2_counting_period.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.arm_2_counting_period, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Arm 2 Settings Update Status

miax_pearloptions_expressorders_meo_v2_2_b.arm_2_settings_update_status = {}

-- Size: Arm 2 Settings Update Status
miax_pearloptions_expressorders_meo_v2_2_b.arm_2_settings_update_status.size = 1

-- Parse: Arm 2 Settings Update Status
miax_pearloptions_expressorders_meo_v2_2_b.arm_2_settings_update_status.parse = TvbRange.string

-- Display: Arm 2 Settings Update Status
miax_pearloptions_expressorders_meo_v2_2_b.arm_2_settings_update_status.display = function(value)
  if value == " " then
    return "Arm 2 Settings Update Status: Settings Applied Successfully (<whitespace>)"
  end
  if value == "A" then
    return "Arm 2 Settings Update Status: Invalid Action (A)"
  end
  if value == "P" then
    return "Arm 2 Settings Update Status: Invalid Arm Threshold (P)"
  end
  if value == "D" then
    return "Arm 2 Settings Update Status: Invalid Counting Period (D)"
  end
  if value == "I" then
    return "Arm 2 Settings Update Status: Invalid For Eem Mpid (I)"
  end
  if value == "M" then
    return "Arm 2 Settings Update Status: Unknown Mpid (M)"
  end
  if value == "U" then
    return "Arm 2 Settings Update Status: Invalid Underlying (U)"
  end
  if value == "N" then
    return "Arm 2 Settings Update Status: No Such Arm 2 Setting (N)"
  end
  if value == "Z" then
    return "Arm 2 Settings Update Status: Undefined Error (Z)"
  end
  if value == "*" then
    return "Arm 2 Settings Update Status: Downgraded From Older Version (*)"
  end

  return "Arm 2 Settings Update Status: Unknown("..value..")"
end

-- Dissect: Arm 2 Settings Update Status
miax_pearloptions_expressorders_meo_v2_2_b.arm_2_settings_update_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.arm_2_settings_update_status.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.arm_2_settings_update_status.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.arm_2_settings_update_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.arm_2_settings_update_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Arm Settings Update Status

miax_pearloptions_expressorders_meo_v2_2_b.arm_settings_update_status = {}

-- Size: Arm Settings Update Status
miax_pearloptions_expressorders_meo_v2_2_b.arm_settings_update_status.size = 1

-- Parse: Arm Settings Update Status
miax_pearloptions_expressorders_meo_v2_2_b.arm_settings_update_status.parse = TvbRange.string

-- Display: Arm Settings Update Status
miax_pearloptions_expressorders_meo_v2_2_b.arm_settings_update_status.display = function(value)
  if value == " " then
    return "Arm Settings Update Status: Settings Applied Successfully (<whitespace>)"
  end
  if value == "A" then
    return "Arm Settings Update Status: Invalid Action (A)"
  end
  if value == "B" then
    return "Arm Settings Update Status: Invalid Origin Multiplier Value (B)"
  end
  if value == "C" then
    return "Arm Settings Update Status: Enhanced Arm Feature Is Disabled (C)"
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
  if value == "N" then
    return "Arm Settings Update Status: No Such Arm Settings (N)"
  end
  if value == "Z" then
    return "Arm Settings Update Status: Undefined Error (Z)"
  end
  if value == "*" then
    return "Arm Settings Update Status: Downgraded From Older Version (*)"
  end

  return "Arm Settings Update Status: Unknown("..value..")"
end

-- Dissect: Arm Settings Update Status
miax_pearloptions_expressorders_meo_v2_2_b.arm_settings_update_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.arm_settings_update_status.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.arm_settings_update_status.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.arm_settings_update_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.arm_settings_update_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Arm Threshold Count: Number of unique ARM triggers for the Counting Period that will trigger ARM2
-- Firm Level protection

miax_pearloptions_expressorders_meo_v2_2_b.arm_threshold_count = {}

-- Size: Arm Threshold Count
miax_pearloptions_expressorders_meo_v2_2_b.arm_threshold_count.size = 4

-- Parse: Arm Threshold Count
miax_pearloptions_expressorders_meo_v2_2_b.arm_threshold_count.parse = TvbRange.le_uint

-- Display: Arm Threshold Count
miax_pearloptions_expressorders_meo_v2_2_b.arm_threshold_count.display = function(value)
  return "Arm Threshold Count: "..value
end

-- Dissect: Arm Threshold Count
miax_pearloptions_expressorders_meo_v2_2_b.arm_threshold_count.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.arm_threshold_count.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.arm_threshold_count.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.arm_threshold_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.arm_threshold_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Assignment Settings Status

miax_pearloptions_expressorders_meo_v2_2_b.assignment_settings_status = {}

-- Size: Assignment Settings Status
miax_pearloptions_expressorders_meo_v2_2_b.assignment_settings_status.size = 1

-- Parse: Assignment Settings Status
miax_pearloptions_expressorders_meo_v2_2_b.assignment_settings_status.parse = TvbRange.string

-- Display: Assignment Settings Status
miax_pearloptions_expressorders_meo_v2_2_b.assignment_settings_status.display = function(value)
  if value == " " then
    return "Assignment Settings Status: Settings Applied Successfully (<whitespace>)"
  end
  if value == "A" then
    return "Assignment Settings Status: Invalid Action (A)"
  end
  if value == "M" then
    return "Assignment Settings Status: Unknown Mpid (M)"
  end
  if value == "E" then
    return "Assignment Settings Status: Invalid Request For Eem Mpid (E)"
  end
  if value == "T" then
    return "Assignment Settings Status: Settings Not Permitted (T)"
  end
  if value == "I" then
    return "Assignment Settings Status: Invalid Product Code (I)"
  end
  if value == "P" then
    return "Assignment Settings Status: Assignment Cannot Be For Put Options (P)"
  end
  if value == "Z" then
    return "Assignment Settings Status: Undefined Error (Z)"
  end
  if value == "*" then
    return "Assignment Settings Status: Downgraded From Older Version (*)"
  end

  return "Assignment Settings Status: Unknown("..value..")"
end

-- Dissect: Assignment Settings Status
miax_pearloptions_expressorders_meo_v2_2_b.assignment_settings_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.assignment_settings_status.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.assignment_settings_status.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.assignment_settings_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.assignment_settings_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Away Market Maker Origin Multiplier: Contra side Away Market Maker Origin Multiplier. Valid
-- range: Please refer to Regulatory Circular

miax_pearloptions_expressorders_meo_v2_2_b.away_market_maker_origin_multiplier = {}

-- Size: Away Market Maker Origin Multiplier
miax_pearloptions_expressorders_meo_v2_2_b.away_market_maker_origin_multiplier.size = 2

-- Parse: Away Market Maker Origin Multiplier
miax_pearloptions_expressorders_meo_v2_2_b.away_market_maker_origin_multiplier.parse = TvbRange.le_uint

-- Display: Away Market Maker Origin Multiplier
miax_pearloptions_expressorders_meo_v2_2_b.away_market_maker_origin_multiplier.display = function(value)
  return "Away Market Maker Origin Multiplier: "..value
end

-- Dissect: Away Market Maker Origin Multiplier
miax_pearloptions_expressorders_meo_v2_2_b.away_market_maker_origin_multiplier.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.away_market_maker_origin_multiplier.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.away_market_maker_origin_multiplier.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.away_market_maker_origin_multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.away_market_maker_origin_multiplier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Broker Dealer Origin Multiplier: Contra side Broker Dealer Origin Multiplier. Valid range: Please
-- refer to Regulatory Circular

miax_pearloptions_expressorders_meo_v2_2_b.broker_dealer_origin_multiplier = {}

-- Size: Broker Dealer Origin Multiplier
miax_pearloptions_expressorders_meo_v2_2_b.broker_dealer_origin_multiplier.size = 2

-- Parse: Broker Dealer Origin Multiplier
miax_pearloptions_expressorders_meo_v2_2_b.broker_dealer_origin_multiplier.parse = TvbRange.le_uint

-- Display: Broker Dealer Origin Multiplier
miax_pearloptions_expressorders_meo_v2_2_b.broker_dealer_origin_multiplier.display = function(value)
  return "Broker Dealer Origin Multiplier: "..value
end

-- Dissect: Broker Dealer Origin Multiplier
miax_pearloptions_expressorders_meo_v2_2_b.broker_dealer_origin_multiplier.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.broker_dealer_origin_multiplier.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.broker_dealer_origin_multiplier.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.broker_dealer_origin_multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.broker_dealer_origin_multiplier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bulk Order Index: Bulk Liquidity Index assigned by Pearl to each Order in bulk Liquidity (order
-- position in the bulk liquidity)

miax_pearloptions_expressorders_meo_v2_2_b.bulk_order_index = {}

-- Size: Bulk Order Index
miax_pearloptions_expressorders_meo_v2_2_b.bulk_order_index.size = 1

-- Parse: Bulk Order Index
miax_pearloptions_expressorders_meo_v2_2_b.bulk_order_index.parse = TvbRange.uint

-- Display: Bulk Order Index
miax_pearloptions_expressorders_meo_v2_2_b.bulk_order_index.display = function(value)
  return "Bulk Order Index: "..value
end

-- Dissect: Bulk Order Index
miax_pearloptions_expressorders_meo_v2_2_b.bulk_order_index.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.bulk_order_index.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.bulk_order_index.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.bulk_order_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.bulk_order_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bulk Order Status

miax_pearloptions_expressorders_meo_v2_2_b.bulk_order_status = {}

-- Size: Bulk Order Status
miax_pearloptions_expressorders_meo_v2_2_b.bulk_order_status.size = 1

-- Parse: Bulk Order Status
miax_pearloptions_expressorders_meo_v2_2_b.bulk_order_status.parse = TvbRange.string

-- Display: Bulk Order Status
miax_pearloptions_expressorders_meo_v2_2_b.bulk_order_status.display = function(value)
  if value == " " then
    return "Bulk Order Status: Bulk Liquidity Block Is Valid (<whitespace>)"
  end
  if value == "R" then
    return "Bulk Order Status: Invalid Bulk Liquidity Block (R)"
  end
  if value == "Z" then
    return "Bulk Order Status: Undefined Error (Z)"
  end

  return "Bulk Order Status: Unknown("..value..")"
end

-- Dissect: Bulk Order Status
miax_pearloptions_expressorders_meo_v2_2_b.bulk_order_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.bulk_order_status.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.bulk_order_status.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.bulk_order_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.bulk_order_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Call Or Put: Option Type

miax_pearloptions_expressorders_meo_v2_2_b.call_or_put = {}

-- Size: Call Or Put
miax_pearloptions_expressorders_meo_v2_2_b.call_or_put.size = 1

-- Parse: Call Or Put
miax_pearloptions_expressorders_meo_v2_2_b.call_or_put.parse = TvbRange.string

-- Display: Call Or Put
miax_pearloptions_expressorders_meo_v2_2_b.call_or_put.labels = {
  ["C"] = "Call Or Put: Call (C)",
  ["P"] = "Call Or Put: Put (P)",
}

miax_pearloptions_expressorders_meo_v2_2_b.call_or_put.display = function(value)
  return miax_pearloptions_expressorders_meo_v2_2_b.call_or_put.labels[value] or "Call Or Put: Unknown("..value..")"
end

-- Dissect: Call Or Put
miax_pearloptions_expressorders_meo_v2_2_b.call_or_put.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.call_or_put.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.call_or_put.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.call_or_put.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.call_or_put, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cancel Reason

miax_pearloptions_expressorders_meo_v2_2_b.cancel_reason = {}

-- Size: Cancel Reason
miax_pearloptions_expressorders_meo_v2_2_b.cancel_reason.size = 1

-- Parse: Cancel Reason
miax_pearloptions_expressorders_meo_v2_2_b.cancel_reason.parse = TvbRange.string

-- Display: Cancel Reason
miax_pearloptions_expressorders_meo_v2_2_b.cancel_reason.labels = {
  ["L"] = "Cancel Reason: Line Disconnect Triggered Protection Standard Hybrid Mass Cancel (L)",
  ["B"] = "Cancel Reason: Pearl Help Desk Initiated Cancel (B)",
  ["U"] = "Cancel Reason: Firm Initiated Standard Hybrid Mass Cancel (U)",
  ["R"] = "Cancel Reason: Pearl Initiated Hybrid Mass Cancel Due To Arm Protection (R)",
  ["O"] = "Cancel Reason: Rpm Binary Order Rate Protection Trigger Standard Mass Cancel (O)",
  ["T"] = "Cancel Reason: Rpm Binary Order Executed Contracts Rate Protection Trigger Standard Mass Cancel (T)",
  ["F"] = "Cancel Reason: Arm 2 Firm Level Protection Initiated Hybrid Mass Cancel (F)",
  ["A"] = "Cancel Reason: Price Protection Canceled (A)",
  ["C"] = "Cancel Reason: Cancel Of Resting Order Crossed By Opposite Side Order Of Same Mpid Or Firm (C)",
  ["D"] = "Cancel Reason: Luld Canceled (D)",
  ["J"] = "Cancel Reason: Canceled By User With Cancel Or Replace Request (J)",
  ["M"] = "Cancel Reason: Canceled Due To Replace Request While Blocked By Rpm Protection (M)",
  ["P"] = "Cancel Reason: Post Only Canceled Due To Locking Or Crossing Managed Interest On The Opposite Side (P)",
  ["S"] = "Cancel Reason: Cancel For Unexecuted Part Of Order (S)",
  ["Q"] = "Cancel Reason: Canceled Due To Single Side Liquidity Protection Trigger (Q)",
  ["G"] = "Cancel Reason: A R Order Cancelled Due To Rejection Of An A R Replace Request (G)",
  ["H"] = "Cancel Reason: Firm Initiated Slap Protection (H)",
  ["I"] = "Cancel Reason: Standard Order Canceled Due To Replace Request While Blocked By Slap Protection (I)",
  ["Z"] = "Cancel Reason: Undefined Reason (Z)",
  ["*"] = "Cancel Reason: Downgraded From Older Version (*)",
}

miax_pearloptions_expressorders_meo_v2_2_b.cancel_reason.display = function(value)
  return miax_pearloptions_expressorders_meo_v2_2_b.cancel_reason.labels[value] or "Cancel Reason: Unknown("..value..")"
end

-- Dissect: Cancel Reason
miax_pearloptions_expressorders_meo_v2_2_b.cancel_reason.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.cancel_reason.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.cancel_reason.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.cancel_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.cancel_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Clearing Account: OCC Sub account (Multi-account) for non-MM orders or MM MPID for EEMs sending
-- MM orders (in which case MPID field above becomes Executing MPID)

miax_pearloptions_expressorders_meo_v2_2_b.clearing_account = {}

-- Size: Clearing Account
miax_pearloptions_expressorders_meo_v2_2_b.clearing_account.size = 5

-- Display: Clearing Account
miax_pearloptions_expressorders_meo_v2_2_b.clearing_account.display = function(value)
  return "Clearing Account: "..value
end

-- Dissect: Clearing Account
miax_pearloptions_expressorders_meo_v2_2_b.clearing_account.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.clearing_account.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_pearloptions_expressorders_meo_v2_2_b.clearing_account.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.clearing_account, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Client Message Id: Unique message ID assigned by the firm

miax_pearloptions_expressorders_meo_v2_2_b.client_message_id = {}

-- Size: Client Message Id
miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.size = 4

-- Parse: Client Message Id
miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.parse = TvbRange.le_uint

-- Display: Client Message Id
miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.display = function(value)
  return "Client Message Id: "..value
end

-- Dissect: Client Message Id
miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.client_message_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Client Order Id

miax_pearloptions_expressorders_meo_v2_2_b.client_order_id = {}

-- Size: Client Order Id
miax_pearloptions_expressorders_meo_v2_2_b.client_order_id.size = 4

-- Parse: Client Order Id
miax_pearloptions_expressorders_meo_v2_2_b.client_order_id.parse = TvbRange.le_uint

-- Display: Client Order Id
miax_pearloptions_expressorders_meo_v2_2_b.client_order_id.display = function(value)
  return "Client Order Id: "..value
end

-- Dissect: Client Order Id
miax_pearloptions_expressorders_meo_v2_2_b.client_order_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.client_order_id.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.client_order_id.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.client_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.client_order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Client Send Time: Firm's send time for the Liquidities. Nanoseconds since Epoch

miax_pearloptions_expressorders_meo_v2_2_b.client_send_time = {}

-- Size: Client Send Time
miax_pearloptions_expressorders_meo_v2_2_b.client_send_time.size = 8

-- Parse: Client Send Time
miax_pearloptions_expressorders_meo_v2_2_b.client_send_time.parse = TvbRange.le_uint64

-- Dissect: Client Send Time
miax_pearloptions_expressorders_meo_v2_2_b.client_send_time.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.client_send_time.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.client_send_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.client_send_time
  if miax_pearloptions_expressorders_meo_v2_2_b.timestamp_format == 3 then field = omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.client_send_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Closing Time: Expressed in HH:MM:SS format. Eg: 16:15:00

miax_pearloptions_expressorders_meo_v2_2_b.closing_time = {}

-- Size: Closing Time
miax_pearloptions_expressorders_meo_v2_2_b.closing_time.size = 8

-- Parse: Closing Time
miax_pearloptions_expressorders_meo_v2_2_b.closing_time.parse = TvbRange.string

-- Display: Closing Time
miax_pearloptions_expressorders_meo_v2_2_b.closing_time.display = function(value)
  return "Closing Time: "..value
end

-- Dissect: Closing Time
miax_pearloptions_expressorders_meo_v2_2_b.closing_time.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.closing_time.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.closing_time.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.closing_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.closing_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cmta: CMTA sent in the order

miax_pearloptions_expressorders_meo_v2_2_b.cmta = {}

-- Size: Cmta
miax_pearloptions_expressorders_meo_v2_2_b.cmta.size = 4

-- Parse: Cmta
miax_pearloptions_expressorders_meo_v2_2_b.cmta.parse = TvbRange.le_uint

-- Display: Cmta
miax_pearloptions_expressorders_meo_v2_2_b.cmta.display = function(value)
  return "Cmta: "..value
end

-- Dissect: Cmta
miax_pearloptions_expressorders_meo_v2_2_b.cmta.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.cmta.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.cmta.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.cmta.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.cmta, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Computer Id: ID issued by MIAX during initial setup

miax_pearloptions_expressorders_meo_v2_2_b.computer_id = {}

-- Size: Computer Id
miax_pearloptions_expressorders_meo_v2_2_b.computer_id.size = 8

-- Display: Computer Id
miax_pearloptions_expressorders_meo_v2_2_b.computer_id.display = function(value)
  return "Computer Id: "..value
end

-- Dissect: Computer Id
miax_pearloptions_expressorders_meo_v2_2_b.computer_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.computer_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_pearloptions_expressorders_meo_v2_2_b.computer_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.computer_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Counting Period: Duration (in number of milliseconds) in which Engagement percentage is
-- calculated in order to determine if the MPID should be put on ARM protection for this underlying.
-- Allowable Range: 100 to 15,000 milliseconds

miax_pearloptions_expressorders_meo_v2_2_b.counting_period = {}

-- Size: Counting Period
miax_pearloptions_expressorders_meo_v2_2_b.counting_period.size = 2

-- Parse: Counting Period
miax_pearloptions_expressorders_meo_v2_2_b.counting_period.parse = TvbRange.le_uint

-- Display: Counting Period
miax_pearloptions_expressorders_meo_v2_2_b.counting_period.display = function(value)
  return "Counting Period: "..value
end

-- Dissect: Counting Period
miax_pearloptions_expressorders_meo_v2_2_b.counting_period.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.counting_period.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.counting_period.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.counting_period.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.counting_period, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Covered Uncovered: Covered or uncovered

miax_pearloptions_expressorders_meo_v2_2_b.covered_uncovered = {}

-- Size: Covered Uncovered
miax_pearloptions_expressorders_meo_v2_2_b.covered_uncovered.size = 1

-- Parse: Covered Uncovered
miax_pearloptions_expressorders_meo_v2_2_b.covered_uncovered.parse = TvbRange.string

-- Display: Covered Uncovered
miax_pearloptions_expressorders_meo_v2_2_b.covered_uncovered.labels = {
  ["C"] = "Covered Uncovered: Covered (C)",
  ["U"] = "Covered Uncovered: Uncovered (U)",
  ["N"] = "Covered Uncovered: Na (N)",
}

miax_pearloptions_expressorders_meo_v2_2_b.covered_uncovered.display = function(value)
  return miax_pearloptions_expressorders_meo_v2_2_b.covered_uncovered.labels[value] or "Covered Uncovered: Unknown("..value..")"
end

-- Dissect: Covered Uncovered
miax_pearloptions_expressorders_meo_v2_2_b.covered_uncovered.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.covered_uncovered.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.covered_uncovered.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.covered_uncovered.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.covered_uncovered, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- End Sequence Number: Sequence number of the last packet to be retransmitted

miax_pearloptions_expressorders_meo_v2_2_b.end_sequence_number = {}

-- Size: End Sequence Number
miax_pearloptions_expressorders_meo_v2_2_b.end_sequence_number.size = 8

-- Parse: End Sequence Number
miax_pearloptions_expressorders_meo_v2_2_b.end_sequence_number.parse = TvbRange.le_uint64

-- Display: End Sequence Number
miax_pearloptions_expressorders_meo_v2_2_b.end_sequence_number.display = function(value)
  return "End Sequence Number: "..value
end

-- Dissect: End Sequence Number
miax_pearloptions_expressorders_meo_v2_2_b.end_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.end_sequence_number.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.end_sequence_number.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.end_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.end_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Engine Sequence Number: Pearl Engine sequence number of this cancel

miax_pearloptions_expressorders_meo_v2_2_b.engine_sequence_number = {}

-- Size: Engine Sequence Number
miax_pearloptions_expressorders_meo_v2_2_b.engine_sequence_number.size = 8

-- Parse: Engine Sequence Number
miax_pearloptions_expressorders_meo_v2_2_b.engine_sequence_number.parse = TvbRange.le_uint64

-- Display: Engine Sequence Number
miax_pearloptions_expressorders_meo_v2_2_b.engine_sequence_number.display = function(value)
  return "Engine Sequence Number: "..value
end

-- Dissect: Engine Sequence Number
miax_pearloptions_expressorders_meo_v2_2_b.engine_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.engine_sequence_number.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.engine_sequence_number.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.engine_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.engine_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Event Reason

miax_pearloptions_expressorders_meo_v2_2_b.event_reason = {}

-- Size: Event Reason
miax_pearloptions_expressorders_meo_v2_2_b.event_reason.size = 1

-- Parse: Event Reason
miax_pearloptions_expressorders_meo_v2_2_b.event_reason.parse = TvbRange.string

-- Display: Event Reason
miax_pearloptions_expressorders_meo_v2_2_b.event_reason.labels = {
  ["A"] = "Event Reason: This Event Resulted From Automaticmarket Driven Event (A)",
  ["M"] = "Event Reason: Pearl Manually Initiated This Event (M)",
}

miax_pearloptions_expressorders_meo_v2_2_b.event_reason.display = function(value)
  return miax_pearloptions_expressorders_meo_v2_2_b.event_reason.labels[value] or "Event Reason: Unknown("..value..")"
end

-- Dissect: Event Reason
miax_pearloptions_expressorders_meo_v2_2_b.event_reason.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.event_reason.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.event_reason.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.event_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.event_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Execution Id: Pearl execution ID

miax_pearloptions_expressorders_meo_v2_2_b.execution_id = {}

-- Size: Execution Id
miax_pearloptions_expressorders_meo_v2_2_b.execution_id.size = 8

-- Parse: Execution Id
miax_pearloptions_expressorders_meo_v2_2_b.execution_id.parse = TvbRange.le_uint64

-- Display: Execution Id
miax_pearloptions_expressorders_meo_v2_2_b.execution_id.display = function(value)
  return "Execution Id: "..value
end

-- Dissect: Execution Id
miax_pearloptions_expressorders_meo_v2_2_b.execution_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.execution_id.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.execution_id.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.execution_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.execution_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expected Event Time: Expected time of start of the event. When underlying trading status is H,
-- this will be 0 (zero). When underlying trading status is R or O, this will be the time at which
-- the opening/reopening process will start for this Underlying Symbol

miax_pearloptions_expressorders_meo_v2_2_b.expected_event_time = {}

-- Size: Expected Event Time
miax_pearloptions_expressorders_meo_v2_2_b.expected_event_time.size = 8

-- Parse: Expected Event Time
miax_pearloptions_expressorders_meo_v2_2_b.expected_event_time.parse = TvbRange.le_uint64

-- Display: Expected Event Time
miax_pearloptions_expressorders_meo_v2_2_b.expected_event_time.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if miax_pearloptions_expressorders_meo_v2_2_b.timestamp_format == 0 then
    return "Expected Event Time: "..value
  end

  -- Parse nanoseconds since midnight
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  -- Full datetime mode (the day the frame that carried it settled on)
  if miax_pearloptions_expressorders_meo_v2_2_b.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if miax_pearloptions_expressorders_meo_v2_2_b.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Expected Event Time: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%09d", nanoseconds).." America/New York"
      end

      local format = miax_pearloptions_expressorders_meo_v2_2_b.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Expected Event Time: "..os.date(format, settled + seconds)..string.format("%09d", nanoseconds)
    end
  end

  -- Time of day mode
  return "Expected Event Time: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", nanoseconds)
end

-- Dissect: Expected Event Time
miax_pearloptions_expressorders_meo_v2_2_b.expected_event_time.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.expected_event_time.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.expected_event_time.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.expected_event_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.expected_event_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expiration Date: Expiration date of the option in YYYYMMDD format

miax_pearloptions_expressorders_meo_v2_2_b.expiration_date = {}

-- Size: Expiration Date
miax_pearloptions_expressorders_meo_v2_2_b.expiration_date.size = 8

-- Display: Expiration Date
miax_pearloptions_expressorders_meo_v2_2_b.expiration_date.display = function(value)
  if #value < 8 then
    return "Expiration Date: "..value
  end

  return "Expiration Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Expiration Date
miax_pearloptions_expressorders_meo_v2_2_b.expiration_date.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.expiration_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_pearloptions_expressorders_meo_v2_2_b.expiration_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.expiration_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Firm Origin Multiplier: Contra side Firm Origin Multiplier. Valid range: Please refer to
-- Regulatory Circular

miax_pearloptions_expressorders_meo_v2_2_b.firm_origin_multiplier = {}

-- Size: Firm Origin Multiplier
miax_pearloptions_expressorders_meo_v2_2_b.firm_origin_multiplier.size = 2

-- Parse: Firm Origin Multiplier
miax_pearloptions_expressorders_meo_v2_2_b.firm_origin_multiplier.parse = TvbRange.le_uint

-- Display: Firm Origin Multiplier
miax_pearloptions_expressorders_meo_v2_2_b.firm_origin_multiplier.display = function(value)
  return "Firm Origin Multiplier: "..value
end

-- Dissect: Firm Origin Multiplier
miax_pearloptions_expressorders_meo_v2_2_b.firm_origin_multiplier.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.firm_origin_multiplier.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.firm_origin_multiplier.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.firm_origin_multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.firm_origin_multiplier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Goodbye Reason: Reason

miax_pearloptions_expressorders_meo_v2_2_b.goodbye_reason = {}

-- Size: Goodbye Reason
miax_pearloptions_expressorders_meo_v2_2_b.goodbye_reason.size = 1

-- Parse: Goodbye Reason
miax_pearloptions_expressorders_meo_v2_2_b.goodbye_reason.parse = TvbRange.string

-- Display: Goodbye Reason
miax_pearloptions_expressorders_meo_v2_2_b.goodbye_reason.labels = {
  ["B"] = "Goodbye Reason: Bad Sesm Packet (B)",
  ["L"] = "Goodbye Reason: Timed Out Waiting For Login Packet (L)",
  ["A"] = "Goodbye Reason: Application Terminating Connection (A)",
}

miax_pearloptions_expressorders_meo_v2_2_b.goodbye_reason.display = function(value)
  return miax_pearloptions_expressorders_meo_v2_2_b.goodbye_reason.labels[value] or "Goodbye Reason: Unknown("..value..")"
end

-- Dissect: Goodbye Reason
miax_pearloptions_expressorders_meo_v2_2_b.goodbye_reason.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.goodbye_reason.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.goodbye_reason.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.goodbye_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.goodbye_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Highest Sequence Number: The highest sequence number that the server currently has for the client

miax_pearloptions_expressorders_meo_v2_2_b.highest_sequence_number = {}

-- Size: Highest Sequence Number
miax_pearloptions_expressorders_meo_v2_2_b.highest_sequence_number.size = 8

-- Parse: Highest Sequence Number
miax_pearloptions_expressorders_meo_v2_2_b.highest_sequence_number.parse = TvbRange.le_uint64

-- Display: Highest Sequence Number
miax_pearloptions_expressorders_meo_v2_2_b.highest_sequence_number.display = function(value)
  return "Highest Sequence Number: "..value
end

-- Dissect: Highest Sequence Number
miax_pearloptions_expressorders_meo_v2_2_b.highest_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.highest_sequence_number.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.highest_sequence_number.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.highest_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.highest_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Invalid Order Count: Number of orders that were rejected (orders with status other than space)

miax_pearloptions_expressorders_meo_v2_2_b.invalid_order_count = {}

-- Size: Invalid Order Count
miax_pearloptions_expressorders_meo_v2_2_b.invalid_order_count.size = 1

-- Parse: Invalid Order Count
miax_pearloptions_expressorders_meo_v2_2_b.invalid_order_count.parse = TvbRange.uint

-- Display: Invalid Order Count
miax_pearloptions_expressorders_meo_v2_2_b.invalid_order_count.display = function(value)
  return "Invalid Order Count: "..value
end

-- Dissect: Invalid Order Count
miax_pearloptions_expressorders_meo_v2_2_b.invalid_order_count.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.invalid_order_count.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.invalid_order_count.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.invalid_order_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.invalid_order_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Price: Price of this execution

miax_pearloptions_expressorders_meo_v2_2_b.last_price = {}

-- Size: Last Price
miax_pearloptions_expressorders_meo_v2_2_b.last_price.size = 4

-- Parse: Last Price
miax_pearloptions_expressorders_meo_v2_2_b.last_price.parse = TvbRange.le_uint

-- Display: Last Price
miax_pearloptions_expressorders_meo_v2_2_b.last_price.display = function(value)
  return "Last Price: "..value
end

-- Translate: Last Price
miax_pearloptions_expressorders_meo_v2_2_b.last_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Last Price
miax_pearloptions_expressorders_meo_v2_2_b.last_price.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.last_price.size
  local range = buffer(offset, length)
  local raw = miax_pearloptions_expressorders_meo_v2_2_b.last_price.parse(range)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.last_price.translate(raw)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.last_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.last_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Size: Number of contracts executed (not cumulative)

miax_pearloptions_expressorders_meo_v2_2_b.last_size = {}

-- Size: Last Size
miax_pearloptions_expressorders_meo_v2_2_b.last_size.size = 4

-- Parse: Last Size
miax_pearloptions_expressorders_meo_v2_2_b.last_size.parse = TvbRange.le_uint

-- Display: Last Size
miax_pearloptions_expressorders_meo_v2_2_b.last_size.display = function(value)
  return "Last Size: "..value
end

-- Dissect: Last Size
miax_pearloptions_expressorders_meo_v2_2_b.last_size.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.last_size.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.last_size.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.last_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.last_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Liquidity Indicator: Order Traded as specified in this billing field

miax_pearloptions_expressorders_meo_v2_2_b.liquidity_indicator = {}

-- Size: Liquidity Indicator
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_indicator.size = 1

-- Parse: Liquidity Indicator
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_indicator.parse = TvbRange.string

-- Display: Liquidity Indicator
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_indicator.display = function(value)
  if value == "M" then
    return "Liquidity Indicator: Maker (M)"
  end
  if value == "T" then
    return "Liquidity Indicator: Taker (T)"
  end
  if value == " " then
    return "Liquidity Indicator: Na (<whitespace>)"
  end
  if value == "*" then
    return "Liquidity Indicator: Downgraded For Older Version (*)"
  end

  return "Liquidity Indicator: Unknown("..value..")"
end

-- Dissect: Liquidity Indicator
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_indicator.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_indicator.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_indicator.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.liquidity_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Liquidity Type

miax_pearloptions_expressorders_meo_v2_2_b.liquidity_type = {}

-- Size: Liquidity Type
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_type.size = 1

-- Parse: Liquidity Type
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_type.parse = TvbRange.string

-- Display: Liquidity Type
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_type.labels = {
  ["O"] = "Liquidity Type: Binary Order (O)",
  ["X"] = "Liquidity Type: Reserved For Future Use (X)",
}

miax_pearloptions_expressorders_meo_v2_2_b.liquidity_type.display = function(value)
  return miax_pearloptions_expressorders_meo_v2_2_b.liquidity_type.labels[value] or "Liquidity Type: Unknown("..value..")"
end

-- Dissect: Liquidity Type
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_type.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_type.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.liquidity_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Liquidity Unit Bytes: Liquidity unit bytes after a type the document does not define

miax_pearloptions_expressorders_meo_v2_2_b.liquidity_unit_bytes = {}

-- Size: Liquidity Unit Bytes
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_unit_bytes.size = 56

-- Parse: Liquidity Unit Bytes
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_unit_bytes.parse = TvbRange.bytes

-- Display: Liquidity Unit Bytes
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_unit_bytes.display = function(value)
  return "Liquidity Unit Bytes: "..value
end

-- Dissect: Liquidity Unit Bytes
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_unit_bytes.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_unit_bytes.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_unit_bytes.parse(range):tohex(false, " ")
  local display = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_unit_bytes.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.liquidity_unit_bytes, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Liquidity Unit Count: Number of Orders, Cancels, Replaces in this bulk message

miax_pearloptions_expressorders_meo_v2_2_b.liquidity_unit_count = {}

-- Size: Liquidity Unit Count
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_unit_count.size = 1

-- Parse: Liquidity Unit Count
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_unit_count.parse = TvbRange.uint

-- Display: Liquidity Unit Count
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_unit_count.display = function(value)
  return "Liquidity Unit Count: "..value
end

-- Dissect: Liquidity Unit Count
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_unit_count.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_unit_count.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_unit_count.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_unit_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.liquidity_unit_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Liquidity Unit Type: Liquidity unit type: AutoReplace Order (A), Standard Order - New (O),
-- Standard Order - Cancel/Replace (R) or Standard Order - Cancel (C)

miax_pearloptions_expressorders_meo_v2_2_b.liquidity_unit_type = {}

-- Size: Liquidity Unit Type
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_unit_type.size = 1

-- Parse: Liquidity Unit Type
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_unit_type.parse = TvbRange.string

-- Display: Liquidity Unit Type
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_unit_type.labels = {
  ["A"] = "Liquidity Unit Type: Auto Replace Order (A)",
  ["O"] = "Liquidity Unit Type: Standard Order New (O)",
  ["R"] = "Liquidity Unit Type: Standard Order Cancel Replace (R)",
  ["C"] = "Liquidity Unit Type: Standard Order Cancel (C)",
}

miax_pearloptions_expressorders_meo_v2_2_b.liquidity_unit_type.display = function(value)
  return miax_pearloptions_expressorders_meo_v2_2_b.liquidity_unit_type.labels[value] or "Liquidity Unit Type: Unknown("..value..")"
end

-- Dissect: Liquidity Unit Type
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_unit_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_unit_type.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_unit_type.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_unit_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.liquidity_unit_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Login Status

miax_pearloptions_expressorders_meo_v2_2_b.login_status = {}

-- Size: Login Status
miax_pearloptions_expressorders_meo_v2_2_b.login_status.size = 1

-- Parse: Login Status
miax_pearloptions_expressorders_meo_v2_2_b.login_status.parse = TvbRange.string

-- Display: Login Status
miax_pearloptions_expressorders_meo_v2_2_b.login_status.display = function(value)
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
miax_pearloptions_expressorders_meo_v2_2_b.login_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.login_status.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.login_status.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.login_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.login_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Logout Reason: Reason

miax_pearloptions_expressorders_meo_v2_2_b.logout_reason = {}

-- Size: Logout Reason
miax_pearloptions_expressorders_meo_v2_2_b.logout_reason.size = 1

-- Parse: Logout Reason
miax_pearloptions_expressorders_meo_v2_2_b.logout_reason.parse = TvbRange.string

-- Display: Logout Reason
miax_pearloptions_expressorders_meo_v2_2_b.logout_reason.display = function(value)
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
miax_pearloptions_expressorders_meo_v2_2_b.logout_reason.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.logout_reason.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.logout_reason.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.logout_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.logout_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Logout Text: Free form human readable text to provide more details beyond the reasons mentioned
-- above

miax_pearloptions_expressorders_meo_v2_2_b.logout_text = {}

-- Display: Logout Text
miax_pearloptions_expressorders_meo_v2_2_b.logout_text.display = function(value)
  return "Logout Text: "..value
end

-- Dissect runtime sized field: Logout Text
miax_pearloptions_expressorders_meo_v2_2_b.logout_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = miax_pearloptions_expressorders_meo_v2_2_b.logout_text.display(value, packet, parent, size)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.logout_text, range, value, display)

  return offset + size, value
end

-----------------------------------------------------------------------
-- Long Term Option

miax_pearloptions_expressorders_meo_v2_2_b.long_term_option = {}

-- Size: Long Term Option
miax_pearloptions_expressorders_meo_v2_2_b.long_term_option.size = 1

-- Parse: Long Term Option
miax_pearloptions_expressorders_meo_v2_2_b.long_term_option.parse = TvbRange.string

-- Display: Long Term Option
miax_pearloptions_expressorders_meo_v2_2_b.long_term_option.labels = {
  ["Y"] = "Long Term Option: Far Month Expiration As Defined By Pearl Rules (Y)",
  ["N"] = "Long Term Option: Near Month Expiration As Defined By Pearl Rules (N)",
}

miax_pearloptions_expressorders_meo_v2_2_b.long_term_option.display = function(value)
  return miax_pearloptions_expressorders_meo_v2_2_b.long_term_option.labels[value] or "Long Term Option: Unknown("..value..")"
end

-- Dissect: Long Term Option
miax_pearloptions_expressorders_meo_v2_2_b.long_term_option.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.long_term_option.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.long_term_option.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.long_term_option.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.long_term_option, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Maker Origin Multiplier: Contra side Market Maker Origin Multiplier. Valid range: Please
-- refer to Regulatory Circular

miax_pearloptions_expressorders_meo_v2_2_b.market_maker_origin_multiplier = {}

-- Size: Market Maker Origin Multiplier
miax_pearloptions_expressorders_meo_v2_2_b.market_maker_origin_multiplier.size = 2

-- Parse: Market Maker Origin Multiplier
miax_pearloptions_expressorders_meo_v2_2_b.market_maker_origin_multiplier.parse = TvbRange.le_uint

-- Display: Market Maker Origin Multiplier
miax_pearloptions_expressorders_meo_v2_2_b.market_maker_origin_multiplier.display = function(value)
  return "Market Maker Origin Multiplier: "..value
end

-- Dissect: Market Maker Origin Multiplier
miax_pearloptions_expressorders_meo_v2_2_b.market_maker_origin_multiplier.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.market_maker_origin_multiplier.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.market_maker_origin_multiplier.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.market_maker_origin_multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.market_maker_origin_multiplier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mass Cancel Scope

miax_pearloptions_expressorders_meo_v2_2_b.mass_cancel_scope = {}

-- Size: Mass Cancel Scope
miax_pearloptions_expressorders_meo_v2_2_b.mass_cancel_scope.size = 1

-- Parse: Mass Cancel Scope
miax_pearloptions_expressorders_meo_v2_2_b.mass_cancel_scope.parse = TvbRange.string

-- Display: Mass Cancel Scope
miax_pearloptions_expressorders_meo_v2_2_b.mass_cancel_scope.labels = {
  ["A"] = "Mass Cancel Scope: Standard Mass Cancel (A)",
  ["D"] = "Mass Cancel Scope: Hybrid Mass Cancel (D)",
  ["S"] = "Mass Cancel Scope: Selective Liquidity Auto Purge Slap (S)",
}

miax_pearloptions_expressorders_meo_v2_2_b.mass_cancel_scope.display = function(value)
  return miax_pearloptions_expressorders_meo_v2_2_b.mass_cancel_scope.labels[value] or "Mass Cancel Scope: Unknown("..value..")"
end

-- Dissect: Mass Cancel Scope
miax_pearloptions_expressorders_meo_v2_2_b.mass_cancel_scope.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.mass_cancel_scope.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.mass_cancel_scope.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.mass_cancel_scope.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.mass_cancel_scope, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Meo Version: Eg: MEOX.X (where X.X is MEO version)

miax_pearloptions_expressorders_meo_v2_2_b.meo_version = {}

-- Size: Meo Version
miax_pearloptions_expressorders_meo_v2_2_b.meo_version.size = 8

-- Display: Meo Version
miax_pearloptions_expressorders_meo_v2_2_b.meo_version.display = function(value)
  return "Meo Version: "..value
end

-- Dissect: Meo Version
miax_pearloptions_expressorders_meo_v2_2_b.meo_version.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.meo_version.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_pearloptions_expressorders_meo_v2_2_b.meo_version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.meo_version, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mpid: Pearl assigned ID of the Member

miax_pearloptions_expressorders_meo_v2_2_b.mpid = {}

-- Size: Mpid
miax_pearloptions_expressorders_meo_v2_2_b.mpid.size = 4

-- Display: Mpid
miax_pearloptions_expressorders_meo_v2_2_b.mpid.display = function(value)
  return "Mpid: "..value
end

-- Dissect: Mpid
miax_pearloptions_expressorders_meo_v2_2_b.mpid.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.mpid.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_pearloptions_expressorders_meo_v2_2_b.mpid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.mpid, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mvp: Number or price levels up to which the order will trade from the initial market price at
-- time of arrival. Negative value indicates MEO to use Exchange default value

miax_pearloptions_expressorders_meo_v2_2_b.mvp = {}

-- Size: Mvp
miax_pearloptions_expressorders_meo_v2_2_b.mvp.size = 1

-- Parse: Mvp
miax_pearloptions_expressorders_meo_v2_2_b.mvp.parse = TvbRange.int

-- Display: Mvp
miax_pearloptions_expressorders_meo_v2_2_b.mvp.display = function(value)
  return "Mvp: "..value
end

-- Dissect: Mvp
miax_pearloptions_expressorders_meo_v2_2_b.mvp.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.mvp.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.mvp.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.mvp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.mvp, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Non Priority Customer Origin Multiplier: Contra side Non-Priority Customer Origin Multiplier.
-- Valid range: Please refer to Regulatory Circular

miax_pearloptions_expressorders_meo_v2_2_b.non_priority_customer_origin_multiplier = {}

-- Size: Non Priority Customer Origin Multiplier
miax_pearloptions_expressorders_meo_v2_2_b.non_priority_customer_origin_multiplier.size = 2

-- Parse: Non Priority Customer Origin Multiplier
miax_pearloptions_expressorders_meo_v2_2_b.non_priority_customer_origin_multiplier.parse = TvbRange.le_uint

-- Display: Non Priority Customer Origin Multiplier
miax_pearloptions_expressorders_meo_v2_2_b.non_priority_customer_origin_multiplier.display = function(value)
  return "Non Priority Customer Origin Multiplier: "..value
end

-- Dissect: Non Priority Customer Origin Multiplier
miax_pearloptions_expressorders_meo_v2_2_b.non_priority_customer_origin_multiplier.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.non_priority_customer_origin_multiplier.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.non_priority_customer_origin_multiplier.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.non_priority_customer_origin_multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.non_priority_customer_origin_multiplier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Notification Time: Time at which this was generated by Pearl system

miax_pearloptions_expressorders_meo_v2_2_b.notification_time = {}

-- Size: Notification Time
miax_pearloptions_expressorders_meo_v2_2_b.notification_time.size = 8

-- Parse: Notification Time
miax_pearloptions_expressorders_meo_v2_2_b.notification_time.parse = TvbRange.le_uint64

-- Display: Notification Time
miax_pearloptions_expressorders_meo_v2_2_b.notification_time.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if miax_pearloptions_expressorders_meo_v2_2_b.timestamp_format == 0 then
    return "Notification Time: "..value
  end

  -- Parse nanoseconds since midnight
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  -- Full datetime mode (the day the frame that carried it settled on)
  if miax_pearloptions_expressorders_meo_v2_2_b.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if miax_pearloptions_expressorders_meo_v2_2_b.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Notification Time: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%09d", nanoseconds).." America/New York"
      end

      local format = miax_pearloptions_expressorders_meo_v2_2_b.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Notification Time: "..os.date(format, settled + seconds)..string.format("%09d", nanoseconds)
    end
  end

  -- Time of day mode
  return "Notification Time: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", nanoseconds)
end

-- Dissect: Notification Time
miax_pearloptions_expressorders_meo_v2_2_b.notification_time.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.notification_time.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.notification_time.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.notification_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.notification_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Notification Type

miax_pearloptions_expressorders_meo_v2_2_b.notification_type = {}

-- Size: Notification Type
miax_pearloptions_expressorders_meo_v2_2_b.notification_type.size = 1

-- Parse: Notification Type
miax_pearloptions_expressorders_meo_v2_2_b.notification_type.parse = TvbRange.string

-- Display: Notification Type
miax_pearloptions_expressorders_meo_v2_2_b.notification_type.labels = {
  ["T"] = "Notification Type: Triggered (T)",
  ["R"] = "Notification Type: Reset (R)",
  ["*"] = "Notification Type: Downgraded From Older Version (*)",
}

miax_pearloptions_expressorders_meo_v2_2_b.notification_type.display = function(value)
  return miax_pearloptions_expressorders_meo_v2_2_b.notification_type.labels[value] or "Notification Type: Unknown("..value..")"
end

-- Dissect: Notification Type
miax_pearloptions_expressorders_meo_v2_2_b.notification_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.notification_type.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.notification_type.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.notification_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.notification_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Open Close: Open or close

miax_pearloptions_expressorders_meo_v2_2_b.open_close = {}

-- Size: Open Close
miax_pearloptions_expressorders_meo_v2_2_b.open_close.size = 1

-- Parse: Open Close
miax_pearloptions_expressorders_meo_v2_2_b.open_close.parse = TvbRange.string

-- Display: Open Close
miax_pearloptions_expressorders_meo_v2_2_b.open_close.labels = {
  ["O"] = "Open Close: Open (O)",
  ["C"] = "Open Close: Close (C)",
  ["N"] = "Open Close: Na (N)",
}

miax_pearloptions_expressorders_meo_v2_2_b.open_close.display = function(value)
  return miax_pearloptions_expressorders_meo_v2_2_b.open_close.labels[value] or "Open Close: Unknown("..value..")"
end

-- Dissect: Open Close
miax_pearloptions_expressorders_meo_v2_2_b.open_close.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.open_close.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.open_close.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.open_close.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.open_close, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Open Size: Indicates the remaining size open after processing the new order, cancel/replace or
-- cancel. Zero for rejected orders

miax_pearloptions_expressorders_meo_v2_2_b.open_size = {}

-- Size: Open Size
miax_pearloptions_expressorders_meo_v2_2_b.open_size.size = 4

-- Parse: Open Size
miax_pearloptions_expressorders_meo_v2_2_b.open_size.parse = TvbRange.le_uint

-- Display: Open Size
miax_pearloptions_expressorders_meo_v2_2_b.open_size.display = function(value)
  return "Open Size: "..value
end

-- Dissect: Open Size
miax_pearloptions_expressorders_meo_v2_2_b.open_size.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.open_size.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.open_size.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.open_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.open_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Opening Time: Expressed in HH:MM:SS format. Eg: 09:30:00

miax_pearloptions_expressorders_meo_v2_2_b.opening_time = {}

-- Size: Opening Time
miax_pearloptions_expressorders_meo_v2_2_b.opening_time.size = 8

-- Parse: Opening Time
miax_pearloptions_expressorders_meo_v2_2_b.opening_time.parse = TvbRange.string

-- Display: Opening Time
miax_pearloptions_expressorders_meo_v2_2_b.opening_time.display = function(value)
  return "Opening Time: "..value
end

-- Dissect: Opening Time
miax_pearloptions_expressorders_meo_v2_2_b.opening_time.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.opening_time.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.opening_time.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.opening_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.opening_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Opening Underlying Market Code: Options opening will be triggered on receipt of Opening
-- quote/trade from this Underlying market

miax_pearloptions_expressorders_meo_v2_2_b.opening_underlying_market_code = {}

-- Size: Opening Underlying Market Code
miax_pearloptions_expressorders_meo_v2_2_b.opening_underlying_market_code.size = 1

-- Parse: Opening Underlying Market Code
miax_pearloptions_expressorders_meo_v2_2_b.opening_underlying_market_code.parse = TvbRange.string

-- Display: Opening Underlying Market Code
miax_pearloptions_expressorders_meo_v2_2_b.opening_underlying_market_code.labels = {
  ["A"] = "Opening Underlying Market Code: Nyse Amex (A)",
  ["B"] = "Opening Underlying Market Code: Nasdaq Omx Bx (B)",
  ["C"] = "Opening Underlying Market Code: National Stock Exchange (C)",
  ["D"] = "Opening Underlying Market Code: Finra Adf (D)",
  ["E"] = "Opening Underlying Market Code: Market Independent (E)",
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

miax_pearloptions_expressorders_meo_v2_2_b.opening_underlying_market_code.display = function(value)
  return miax_pearloptions_expressorders_meo_v2_2_b.opening_underlying_market_code.labels[value] or "Opening Underlying Market Code: Unknown("..value..")"
end

-- Dissect: Opening Underlying Market Code
miax_pearloptions_expressorders_meo_v2_2_b.opening_underlying_market_code.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.opening_underlying_market_code.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.opening_underlying_market_code.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.opening_underlying_market_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.opening_underlying_market_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Acceptance Increment Indicator: This is the Minimum Price Variation for Order acceptance as
-- per Pearl rules

miax_pearloptions_expressorders_meo_v2_2_b.order_acceptance_increment_indicator = {}

-- Size: Order Acceptance Increment Indicator
miax_pearloptions_expressorders_meo_v2_2_b.order_acceptance_increment_indicator.size = 1

-- Parse: Order Acceptance Increment Indicator
miax_pearloptions_expressorders_meo_v2_2_b.order_acceptance_increment_indicator.parse = TvbRange.string

-- Display: Order Acceptance Increment Indicator
miax_pearloptions_expressorders_meo_v2_2_b.order_acceptance_increment_indicator.labels = {
  ["P"] = "Order Acceptance Increment Indicator: Penny Penny (P)",
  ["N"] = "Order Acceptance Increment Indicator: Penny Nickel (N)",
  ["D"] = "Order Acceptance Increment Indicator: Nickel Dime (D)",
}

miax_pearloptions_expressorders_meo_v2_2_b.order_acceptance_increment_indicator.display = function(value)
  return miax_pearloptions_expressorders_meo_v2_2_b.order_acceptance_increment_indicator.labels[value] or "Order Acceptance Increment Indicator: Unknown("..value..")"
end

-- Dissect: Order Acceptance Increment Indicator
miax_pearloptions_expressorders_meo_v2_2_b.order_acceptance_increment_indicator.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.order_acceptance_increment_indicator.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.order_acceptance_increment_indicator.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.order_acceptance_increment_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.order_acceptance_increment_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Ack Time: Time at which Pearl engine generated this response

miax_pearloptions_expressorders_meo_v2_2_b.order_ack_time = {}

-- Size: Order Ack Time
miax_pearloptions_expressorders_meo_v2_2_b.order_ack_time.size = 8

-- Parse: Order Ack Time
miax_pearloptions_expressorders_meo_v2_2_b.order_ack_time.parse = TvbRange.le_uint64

-- Display: Order Ack Time
miax_pearloptions_expressorders_meo_v2_2_b.order_ack_time.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if miax_pearloptions_expressorders_meo_v2_2_b.timestamp_format == 0 then
    return "Order Ack Time: "..value
  end

  -- Parse nanoseconds since midnight
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  -- Full datetime mode (the day the frame that carried it settled on)
  if miax_pearloptions_expressorders_meo_v2_2_b.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if miax_pearloptions_expressorders_meo_v2_2_b.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Order Ack Time: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%09d", nanoseconds).." America/New York"
      end

      local format = miax_pearloptions_expressorders_meo_v2_2_b.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Order Ack Time: "..os.date(format, settled + seconds)..string.format("%09d", nanoseconds)
    end
  end

  -- Time of day mode
  return "Order Ack Time: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", nanoseconds)
end

-- Dissect: Order Ack Time
miax_pearloptions_expressorders_meo_v2_2_b.order_ack_time.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.order_ack_time.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.order_ack_time.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.order_ack_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.order_ack_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Count: Number of orders that were submitted in the Bulk liquidity block

miax_pearloptions_expressorders_meo_v2_2_b.order_count = {}

-- Size: Order Count
miax_pearloptions_expressorders_meo_v2_2_b.order_count.size = 1

-- Parse: Order Count
miax_pearloptions_expressorders_meo_v2_2_b.order_count.parse = TvbRange.uint

-- Display: Order Count
miax_pearloptions_expressorders_meo_v2_2_b.order_count.display = function(value)
  return "Order Count: "..value
end

-- Dissect: Order Count
miax_pearloptions_expressorders_meo_v2_2_b.order_count.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.order_count.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.order_count.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.order_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.order_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Instruction

miax_pearloptions_expressorders_meo_v2_2_b.order_instruction = {}

-- Size: Order Instruction
miax_pearloptions_expressorders_meo_v2_2_b.order_instruction.size = 1

-- Parse: Order Instruction
miax_pearloptions_expressorders_meo_v2_2_b.order_instruction.parse = TvbRange.string

-- Display: Order Instruction
miax_pearloptions_expressorders_meo_v2_2_b.order_instruction.labels = {
  ["R"] = "Order Instruction: Regular (R)",
  ["S"] = "Order Instruction: Iso (S)",
  ["P"] = "Order Instruction: Post Only (P)",
}

miax_pearloptions_expressorders_meo_v2_2_b.order_instruction.display = function(value)
  return miax_pearloptions_expressorders_meo_v2_2_b.order_instruction.labels[value] or "Order Instruction: Unknown("..value..")"
end

-- Dissect: Order Instruction
miax_pearloptions_expressorders_meo_v2_2_b.order_instruction.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.order_instruction.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.order_instruction.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.order_instruction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.order_instruction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Status

miax_pearloptions_expressorders_meo_v2_2_b.order_status = {}

-- Size: Order Status
miax_pearloptions_expressorders_meo_v2_2_b.order_status.size = 1

-- Parse: Order Status
miax_pearloptions_expressorders_meo_v2_2_b.order_status.parse = TvbRange.string

-- Display: Order Status
miax_pearloptions_expressorders_meo_v2_2_b.order_status.display = function(value)
  if value == " " then
    return "Order Status: Successfully Accepted (<whitespace>)"
  end
  if value == "A" then
    return "Order Status: Market Order Not Accepted During Luld (A)"
  end
  if value == "B" then
    return "Order Status: Too Wide For Sell Market Zero Bid (B)"
  end
  if value == "C" then
    return "Order Status: Pearl Closed For Trading Of This Product (C)"
  end
  if value == "E" then
    return "Order Status: Market Too Wide To Accept Market Order (E)"
  end
  if value == "F" then
    return "Order Status: Buy Sell Limit Too Aggressive (F)"
  end
  if value == "G" then
    return "Order Status: Max Open Orders Exceeded (G)"
  end
  if value == "H" then
    return "Order Status: Max Open Contracts Exceeded (H)"
  end
  if value == "I" then
    return "Order Status: Invalid Tif When Option Not Trading (I)"
  end
  if value == "J" then
    return "Order Status: Invalid Order Instruction When Option Not Trading (J)"
  end
  if value == "K" then
    return "Order Status: No A R Order To Cancel (K)"
  end
  if value == "L" then
    return "Order Status: Order Received While Not In Low (L)"
  end
  if value == "N" then
    return "Order Status: Invalid Client Order Id (N)"
  end
  if value == "O" then
    return "Order Status: Invalid Product Id (O)"
  end
  if value == "P" then
    return "Order Status: Invalid Or Protected Price (P)"
  end
  if value == "Q" then
    return "Order Status: Invalid Size (Q)"
  end
  if value == "R" then
    return "Order Status: Rejected Due To Order Protection (R)"
  end
  if value == "S" then
    return "Order Status: Invalid Side (S)"
  end
  if value == "T" then
    return "Order Status: Invalid Target Client Order Id (T)"
  end
  if value == "U" then
    return "Order Status: Unknown Mpid (U)"
  end
  if value == "V" then
    return "Order Status: Invalid To Change (V)"
  end
  if value == "W" then
    return "Order Status: Invalid Cancel Request (W)"
  end
  if value == "X" then
    return "Order Status: Not Permitted (X)"
  end
  if value == "Y" then
    return "Order Status: Invalid For Mpid (Y)"
  end
  if value == "1" then
    return "Order Status: Invalid Origin (1)"
  end
  if value == "2" then
    return "Order Status: Invalid Tif (2)"
  end
  if value == "3" then
    return "Order Status: Restricted Option (3)"
  end
  if value == "4" then
    return "Order Status: Non Tradable Option (4)"
  end
  if value == "5" then
    return "Order Status: Incompatible Order Type (5)"
  end
  if value == "6" then
    return "Order Status: Incompatible Tif (6)"
  end
  if value == "7" then
    return "Order Status: Invalid Order Instruction (7)"
  end
  if value == "8" then
    return "Order Status: Invalid Open Close (8)"
  end
  if value == "9" then
    return "Order Status: Invalid Covered Un Covered (9)"
  end
  if value == "0" then
    return "Order Status: Invalid Mvp Ticks (0)"
  end
  if value == "a" then
    return "Order Status: Invalid Clearing Account (a)"
  end
  if value == "b" then
    return "Order Status: Blocked By Occ Kill Switch (b)"
  end
  if value == "c" then
    return "Order Status: Blocked By Rpm (c)"
  end
  if value == "e" then
    return "Order Status: Duplicate Client Order Id (e)"
  end
  if value == "f" then
    return "Order Status: Invalid Account (f)"
  end
  if value == "g" then
    return "Order Status: Invalid Liquidity Unit Type (g)"
  end
  if value == "h" then
    return "Order Status: Invalid Cmta Specified (h)"
  end
  if value == "s" then
    return "Order Status: Rejected Due To Single Side Liquidity Protection In Effect (s)"
  end
  if value == "t" then
    return "Order Status: Invalid Additional Text (t)"
  end
  if value == "u" then
    return "Order Status: Rejected Due To Slap Protection In Effect (u)"
  end
  if value == "v" then
    return "Order Status: Slap Code Specified For An Immediate Order (v)"
  end
  if value == "Z" then
    return "Order Status: Undefined Error (Z)"
  end
  if value == "*" then
    return "Order Status: Downgraded From Older Version (*)"
  end

  return "Order Status: Unknown("..value..")"
end

-- Dissect: Order Status
miax_pearloptions_expressorders_meo_v2_2_b.order_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.order_status.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.order_status.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.order_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.order_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Origin: Specifies the order origin type

miax_pearloptions_expressorders_meo_v2_2_b.origin = {}

-- Size: Origin
miax_pearloptions_expressorders_meo_v2_2_b.origin.size = 1

-- Parse: Origin
miax_pearloptions_expressorders_meo_v2_2_b.origin.parse = TvbRange.string

-- Display: Origin
miax_pearloptions_expressorders_meo_v2_2_b.origin.labels = {
  ["0"] = "Origin: Priority Customer (0)",
  ["1"] = "Origin: Firm (1)",
  ["2"] = "Origin: Broker Dealer (2)",
  ["4"] = "Origin: Market Maker (4)",
  ["5"] = "Origin: Non Member Market Maker (5)",
  ["8"] = "Origin: Non Priority Customer (8)",
}

miax_pearloptions_expressorders_meo_v2_2_b.origin.display = function(value)
  return miax_pearloptions_expressorders_meo_v2_2_b.origin.labels[value] or "Origin: Unknown("..value..")"
end

-- Dissect: Origin
miax_pearloptions_expressorders_meo_v2_2_b.origin.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.origin.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.origin.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.origin.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.origin, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pearl Bbo Posting Increment Indicator: This is the Minimum Price Variation as agreed to by the
-- Options industry (penny pilot program) and as published by Pearl

miax_pearloptions_expressorders_meo_v2_2_b.pearl_bbo_posting_increment_indicator = {}

-- Size: Pearl Bbo Posting Increment Indicator
miax_pearloptions_expressorders_meo_v2_2_b.pearl_bbo_posting_increment_indicator.size = 1

-- Parse: Pearl Bbo Posting Increment Indicator
miax_pearloptions_expressorders_meo_v2_2_b.pearl_bbo_posting_increment_indicator.parse = TvbRange.string

-- Display: Pearl Bbo Posting Increment Indicator
miax_pearloptions_expressorders_meo_v2_2_b.pearl_bbo_posting_increment_indicator.labels = {
  ["P"] = "Pearl Bbo Posting Increment Indicator: Penny Penny (P)",
  ["N"] = "Pearl Bbo Posting Increment Indicator: Penny Nickel (N)",
  ["D"] = "Pearl Bbo Posting Increment Indicator: Nickel Dime (D)",
}

miax_pearloptions_expressorders_meo_v2_2_b.pearl_bbo_posting_increment_indicator.display = function(value)
  return miax_pearloptions_expressorders_meo_v2_2_b.pearl_bbo_posting_increment_indicator.labels[value] or "Pearl Bbo Posting Increment Indicator: Unknown("..value..")"
end

-- Dissect: Pearl Bbo Posting Increment Indicator
miax_pearloptions_expressorders_meo_v2_2_b.pearl_bbo_posting_increment_indicator.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.pearl_bbo_posting_increment_indicator.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.pearl_bbo_posting_increment_indicator.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.pearl_bbo_posting_increment_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.pearl_bbo_posting_increment_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: Price that was sent in the Order. 0 for market orders

miax_pearloptions_expressorders_meo_v2_2_b.price = {}

-- Size: Price
miax_pearloptions_expressorders_meo_v2_2_b.price.size = 4

-- Parse: Price
miax_pearloptions_expressorders_meo_v2_2_b.price.parse = TvbRange.le_uint

-- Display: Price
miax_pearloptions_expressorders_meo_v2_2_b.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
miax_pearloptions_expressorders_meo_v2_2_b.price.translate = function(raw)
  return raw/10000
end

-- Dissect: Price
miax_pearloptions_expressorders_meo_v2_2_b.price.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.price.size
  local range = buffer(offset, length)
  local raw = miax_pearloptions_expressorders_meo_v2_2_b.price.parse(range)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.price.translate(raw)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Priority Customer Origin Multiplier: Contra side Priority Customer Origin Multiplier. Valid
-- range: Please refer to Regulatory Circular

miax_pearloptions_expressorders_meo_v2_2_b.priority_customer_origin_multiplier = {}

-- Size: Priority Customer Origin Multiplier
miax_pearloptions_expressorders_meo_v2_2_b.priority_customer_origin_multiplier.size = 2

-- Parse: Priority Customer Origin Multiplier
miax_pearloptions_expressorders_meo_v2_2_b.priority_customer_origin_multiplier.parse = TvbRange.le_uint

-- Display: Priority Customer Origin Multiplier
miax_pearloptions_expressorders_meo_v2_2_b.priority_customer_origin_multiplier.display = function(value)
  return "Priority Customer Origin Multiplier: "..value
end

-- Dissect: Priority Customer Origin Multiplier
miax_pearloptions_expressorders_meo_v2_2_b.priority_customer_origin_multiplier.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.priority_customer_origin_multiplier.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.priority_customer_origin_multiplier.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.priority_customer_origin_multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.priority_customer_origin_multiplier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Product Add Update Time: Time at which this product is added/updated on Pearl system today

miax_pearloptions_expressorders_meo_v2_2_b.product_add_update_time = {}

-- Size: Product Add Update Time
miax_pearloptions_expressorders_meo_v2_2_b.product_add_update_time.size = 8

-- Parse: Product Add Update Time
miax_pearloptions_expressorders_meo_v2_2_b.product_add_update_time.parse = TvbRange.le_uint64

-- Display: Product Add Update Time
miax_pearloptions_expressorders_meo_v2_2_b.product_add_update_time.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if miax_pearloptions_expressorders_meo_v2_2_b.timestamp_format == 0 then
    return "Product Add Update Time: "..value
  end

  -- Parse nanoseconds since midnight
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  -- Full datetime mode (the day the frame that carried it settled on)
  if miax_pearloptions_expressorders_meo_v2_2_b.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if miax_pearloptions_expressorders_meo_v2_2_b.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Product Add Update Time: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%09d", nanoseconds).." America/New York"
      end

      local format = miax_pearloptions_expressorders_meo_v2_2_b.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Product Add Update Time: "..os.date(format, settled + seconds)..string.format("%09d", nanoseconds)
    end
  end

  -- Time of day mode
  return "Product Add Update Time: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", nanoseconds)
end

-- Dissect: Product Add Update Time
miax_pearloptions_expressorders_meo_v2_2_b.product_add_update_time.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.product_add_update_time.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.product_add_update_time.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.product_add_update_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.product_add_update_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Product Id: Pearl Product ID mapped to a given option. It is assigned per trading session and is
-- valid for that session

miax_pearloptions_expressorders_meo_v2_2_b.product_id = {}

-- Size: Product Id
miax_pearloptions_expressorders_meo_v2_2_b.product_id.size = 4

-- Parse: Product Id
miax_pearloptions_expressorders_meo_v2_2_b.product_id.parse = TvbRange.le_uint

-- Display: Product Id
miax_pearloptions_expressorders_meo_v2_2_b.product_id.display = function(value)
  return "Product Id: "..value
end

-- Dissect: Product Id
miax_pearloptions_expressorders_meo_v2_2_b.product_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.product_id.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.product_id.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.product_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.product_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Relief Multiplier: Relief is the multiplier times the regular acceptable Exchange Opening width
-- (Opening BBO width)

miax_pearloptions_expressorders_meo_v2_2_b.relief_multiplier = {}

-- Size: Relief Multiplier
miax_pearloptions_expressorders_meo_v2_2_b.relief_multiplier.size = 4

-- Parse: Relief Multiplier
miax_pearloptions_expressorders_meo_v2_2_b.relief_multiplier.parse = TvbRange.le_uint

-- Display: Relief Multiplier
miax_pearloptions_expressorders_meo_v2_2_b.relief_multiplier.display = function(value)
  return "Relief Multiplier: "..value
end

-- Translate: Relief Multiplier
miax_pearloptions_expressorders_meo_v2_2_b.relief_multiplier.translate = function(raw)
  return raw/10000
end

-- Dissect: Relief Multiplier
miax_pearloptions_expressorders_meo_v2_2_b.relief_multiplier.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.relief_multiplier.size
  local range = buffer(offset, length)
  local raw = miax_pearloptions_expressorders_meo_v2_2_b.relief_multiplier.parse(range)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.relief_multiplier.translate(raw)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.relief_multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.relief_multiplier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Requested Sequence Number: Specifies client requested sequence number: next sequence number the
-- client wants to receive upon connection, or 0 to start receiving only new messages without any
-- replay of old messages

miax_pearloptions_expressorders_meo_v2_2_b.requested_sequence_number = {}

-- Size: Requested Sequence Number
miax_pearloptions_expressorders_meo_v2_2_b.requested_sequence_number.size = 8

-- Parse: Requested Sequence Number
miax_pearloptions_expressorders_meo_v2_2_b.requested_sequence_number.parse = TvbRange.le_uint64

-- Display: Requested Sequence Number
miax_pearloptions_expressorders_meo_v2_2_b.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
miax_pearloptions_expressorders_meo_v2_2_b.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.requested_sequence_number.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Requested Session: Specifies the session the client would like to log into, or zero to log into
-- the currently active session

miax_pearloptions_expressorders_meo_v2_2_b.requested_session = {}

-- Size: Requested Session
miax_pearloptions_expressorders_meo_v2_2_b.requested_session.size = 1

-- Parse: Requested Session
miax_pearloptions_expressorders_meo_v2_2_b.requested_session.parse = TvbRange.uint

-- Display: Requested Session
miax_pearloptions_expressorders_meo_v2_2_b.requested_session.display = function(value)
  return "Requested Session: "..value
end

-- Dissect: Requested Session
miax_pearloptions_expressorders_meo_v2_2_b.requested_session.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.requested_session.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.requested_session.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.requested_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.requested_session, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 1: Reserved for future use

miax_pearloptions_expressorders_meo_v2_2_b.reserved_1 = {}

-- Size: Reserved 1
miax_pearloptions_expressorders_meo_v2_2_b.reserved_1.size = 1

-- Parse: Reserved 1
miax_pearloptions_expressorders_meo_v2_2_b.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
miax_pearloptions_expressorders_meo_v2_2_b.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
miax_pearloptions_expressorders_meo_v2_2_b.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.reserved_1.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.reserved_1.parse(range):tohex(false, " ")
  local display = miax_pearloptions_expressorders_meo_v2_2_b.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 10: For future use

miax_pearloptions_expressorders_meo_v2_2_b.reserved_10 = {}

-- Size: Reserved 10
miax_pearloptions_expressorders_meo_v2_2_b.reserved_10.size = 10

-- Parse: Reserved 10
miax_pearloptions_expressorders_meo_v2_2_b.reserved_10.parse = TvbRange.bytes

-- Display: Reserved 10
miax_pearloptions_expressorders_meo_v2_2_b.reserved_10.display = function(value)
  return "Reserved 10: "..value
end

-- Dissect: Reserved 10
miax_pearloptions_expressorders_meo_v2_2_b.reserved_10.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.reserved_10.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.reserved_10.parse(range):tohex(false, " ")
  local display = miax_pearloptions_expressorders_meo_v2_2_b.reserved_10.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.reserved_10, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 12: Reserved for future use

miax_pearloptions_expressorders_meo_v2_2_b.reserved_12 = {}

-- Size: Reserved 12
miax_pearloptions_expressorders_meo_v2_2_b.reserved_12.size = 12

-- Parse: Reserved 12
miax_pearloptions_expressorders_meo_v2_2_b.reserved_12.parse = TvbRange.bytes

-- Display: Reserved 12
miax_pearloptions_expressorders_meo_v2_2_b.reserved_12.display = function(value)
  return "Reserved 12: "..value
end

-- Dissect: Reserved 12
miax_pearloptions_expressorders_meo_v2_2_b.reserved_12.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.reserved_12.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.reserved_12.parse(range):tohex(false, " ")
  local display = miax_pearloptions_expressorders_meo_v2_2_b.reserved_12.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.reserved_12, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 15: Reserved for future use

miax_pearloptions_expressorders_meo_v2_2_b.reserved_15 = {}

-- Size: Reserved 15
miax_pearloptions_expressorders_meo_v2_2_b.reserved_15.size = 15

-- Parse: Reserved 15
miax_pearloptions_expressorders_meo_v2_2_b.reserved_15.parse = TvbRange.bytes

-- Display: Reserved 15
miax_pearloptions_expressorders_meo_v2_2_b.reserved_15.display = function(value)
  return "Reserved 15: "..value
end

-- Dissect: Reserved 15
miax_pearloptions_expressorders_meo_v2_2_b.reserved_15.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.reserved_15.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.reserved_15.parse(range):tohex(false, " ")
  local display = miax_pearloptions_expressorders_meo_v2_2_b.reserved_15.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.reserved_15, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 16: Reserved for future use

miax_pearloptions_expressorders_meo_v2_2_b.reserved_16 = {}

-- Size: Reserved 16
miax_pearloptions_expressorders_meo_v2_2_b.reserved_16.size = 16

-- Parse: Reserved 16
miax_pearloptions_expressorders_meo_v2_2_b.reserved_16.parse = TvbRange.bytes

-- Display: Reserved 16
miax_pearloptions_expressorders_meo_v2_2_b.reserved_16.display = function(value)
  return "Reserved 16: "..value
end

-- Dissect: Reserved 16
miax_pearloptions_expressorders_meo_v2_2_b.reserved_16.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.reserved_16.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.reserved_16.parse(range):tohex(false, " ")
  local display = miax_pearloptions_expressorders_meo_v2_2_b.reserved_16.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.reserved_16, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 4: Reserved for future use

miax_pearloptions_expressorders_meo_v2_2_b.reserved_4 = {}

-- Size: Reserved 4
miax_pearloptions_expressorders_meo_v2_2_b.reserved_4.size = 4

-- Parse: Reserved 4
miax_pearloptions_expressorders_meo_v2_2_b.reserved_4.parse = TvbRange.bytes

-- Display: Reserved 4
miax_pearloptions_expressorders_meo_v2_2_b.reserved_4.display = function(value)
  return "Reserved 4: "..value
end

-- Dissect: Reserved 4
miax_pearloptions_expressorders_meo_v2_2_b.reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.reserved_4.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.reserved_4.parse(range):tohex(false, " ")
  local display = miax_pearloptions_expressorders_meo_v2_2_b.reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.reserved_4, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 40: Reserved for future use

miax_pearloptions_expressorders_meo_v2_2_b.reserved_40 = {}

-- Size: Reserved 40
miax_pearloptions_expressorders_meo_v2_2_b.reserved_40.size = 40

-- Parse: Reserved 40
miax_pearloptions_expressorders_meo_v2_2_b.reserved_40.parse = TvbRange.bytes

-- Display: Reserved 40
miax_pearloptions_expressorders_meo_v2_2_b.reserved_40.display = function(value)
  return "Reserved 40: "..value
end

-- Dissect: Reserved 40
miax_pearloptions_expressorders_meo_v2_2_b.reserved_40.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.reserved_40.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.reserved_40.parse(range):tohex(false, " ")
  local display = miax_pearloptions_expressorders_meo_v2_2_b.reserved_40.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.reserved_40, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 6: For future use

miax_pearloptions_expressorders_meo_v2_2_b.reserved_6 = {}

-- Size: Reserved 6
miax_pearloptions_expressorders_meo_v2_2_b.reserved_6.size = 6

-- Parse: Reserved 6
miax_pearloptions_expressorders_meo_v2_2_b.reserved_6.parse = TvbRange.bytes

-- Display: Reserved 6
miax_pearloptions_expressorders_meo_v2_2_b.reserved_6.display = function(value)
  return "Reserved 6: "..value
end

-- Dissect: Reserved 6
miax_pearloptions_expressorders_meo_v2_2_b.reserved_6.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.reserved_6.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.reserved_6.parse(range):tohex(false, " ")
  local display = miax_pearloptions_expressorders_meo_v2_2_b.reserved_6.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.reserved_6, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Restricted Option

miax_pearloptions_expressorders_meo_v2_2_b.restricted_option = {}

-- Size: Restricted Option
miax_pearloptions_expressorders_meo_v2_2_b.restricted_option.size = 1

-- Parse: Restricted Option
miax_pearloptions_expressorders_meo_v2_2_b.restricted_option.parse = TvbRange.string

-- Display: Restricted Option
miax_pearloptions_expressorders_meo_v2_2_b.restricted_option.labels = {
  ["Y"] = "Restricted Option: Pearl Will Accept Position Closing Orders Only (Y)",
  ["N"] = "Restricted Option: Pearl Will Accept Open And Close Positions (N)",
}

miax_pearloptions_expressorders_meo_v2_2_b.restricted_option.display = function(value)
  return miax_pearloptions_expressorders_meo_v2_2_b.restricted_option.labels[value] or "Restricted Option: Unknown("..value..")"
end

-- Dissect: Restricted Option
miax_pearloptions_expressorders_meo_v2_2_b.restricted_option.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.restricted_option.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.restricted_option.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.restricted_option.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.restricted_option, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Scope

miax_pearloptions_expressorders_meo_v2_2_b.scope = {}

-- Size: Scope
miax_pearloptions_expressorders_meo_v2_2_b.scope.size = 1

-- Parse: Scope
miax_pearloptions_expressorders_meo_v2_2_b.scope.parse = TvbRange.string

-- Display: Scope
miax_pearloptions_expressorders_meo_v2_2_b.scope.labels = {
  ["A"] = "Scope: Reset Standard Hybrid Mass Cancel (A)",
  ["S"] = "Scope: Reset Slap (S)",
}

miax_pearloptions_expressorders_meo_v2_2_b.scope.display = function(value)
  return miax_pearloptions_expressorders_meo_v2_2_b.scope.labels[value] or "Scope: Unknown("..value..")"
end

-- Dissect: Scope
miax_pearloptions_expressorders_meo_v2_2_b.scope.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.scope.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.scope.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.scope.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.scope, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Symbol: Option Security Symbol

miax_pearloptions_expressorders_meo_v2_2_b.security_symbol = {}

-- Size: Security Symbol
miax_pearloptions_expressorders_meo_v2_2_b.security_symbol.size = 6

-- Display: Security Symbol
miax_pearloptions_expressorders_meo_v2_2_b.security_symbol.display = function(value)
  return "Security Symbol: "..value
end

-- Dissect: Security Symbol
miax_pearloptions_expressorders_meo_v2_2_b.security_symbol.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.security_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_pearloptions_expressorders_meo_v2_2_b.security_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.security_symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Self Trade Protection Status: Self-trade protection status

miax_pearloptions_expressorders_meo_v2_2_b.self_trade_protection_status = {}

-- Size: Self Trade Protection Status
miax_pearloptions_expressorders_meo_v2_2_b.self_trade_protection_status.size = 1

-- Parse: Self Trade Protection Status
miax_pearloptions_expressorders_meo_v2_2_b.self_trade_protection_status.parse = TvbRange.string

-- Display: Self Trade Protection Status
miax_pearloptions_expressorders_meo_v2_2_b.self_trade_protection_status.display = function(value)
  if value == " " then
    return "Self Trade Protection Status: Settings Applied Successfully (<whitespace>)"
  end
  if value == "M" then
    return "Self Trade Protection Status: Unknown Mpid (M)"
  end
  if value == "E" then
    return "Self Trade Protection Status: Invalid For Mm Mpid (E)"
  end
  if value == "A" then
    return "Self Trade Protection Status: Invalid Action (A)"
  end
  if value == "Z" then
    return "Self Trade Protection Status: Undefined Error (Z)"
  end
  if value == "*" then
    return "Self Trade Protection Status: Downgraded From Older Version (*)"
  end

  return "Self Trade Protection Status: Unknown("..value..")"
end

-- Dissect: Self Trade Protection Status
miax_pearloptions_expressorders_meo_v2_2_b.self_trade_protection_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.self_trade_protection_status.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.self_trade_protection_status.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.self_trade_protection_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.self_trade_protection_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequence Number: Sequence number of this sequenced data packet

miax_pearloptions_expressorders_meo_v2_2_b.sequence_number = {}

-- Size: Sequence Number
miax_pearloptions_expressorders_meo_v2_2_b.sequence_number.size = 8

-- Parse: Sequence Number
miax_pearloptions_expressorders_meo_v2_2_b.sequence_number.parse = TvbRange.le_uint64

-- Display: Sequence Number
miax_pearloptions_expressorders_meo_v2_2_b.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
miax_pearloptions_expressorders_meo_v2_2_b.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.sequence_number.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.sequence_number.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequenced Message Type: Message type of the application message the sequenced data packet carries

miax_pearloptions_expressorders_meo_v2_2_b.sequenced_message_type = {}

-- Size: Sequenced Message Type
miax_pearloptions_expressorders_meo_v2_2_b.sequenced_message_type.size = 2

-- Parse: Sequenced Message Type
miax_pearloptions_expressorders_meo_v2_2_b.sequenced_message_type.parse = TvbRange.string

-- Display: Sequenced Message Type
miax_pearloptions_expressorders_meo_v2_2_b.sequenced_message_type.labels = {
  ["SU"] = "Sequenced Message Type: Series Update (SU)",
  ["SN"] = "Sequenced Message Type: System State Notification (SN)",
  ["UN"] = "Sequenced Message Type: Underlying Trading Status Notification (UN)",
  ["QN"] = "Sequenced Message Type: Opening Width Relief Notification (QN)",
  ["RN"] = "Sequenced Message Type: Arm Protection Settings Notification (RN)",
  ["A2"] = "Sequenced Message Type: Arm 2 Underlying Level Protection Settings Notification (A2)",
  ["QX"] = "Sequenced Message Type: Single Side Liquidity Protection Trigger Notification (QX)",
  ["UP"] = "Sequenced Message Type: Arm 2 Underlying Level Protection Notification (UP)",
  ["FP"] = "Sequenced Message Type: Arm 2 Firm Level Protection Notification (FP)",
  ["XN"] = "Sequenced Message Type: Cancel Notification (XN)",
  ["EN"] = "Sequenced Message Type: Execution Notification (EN)",
}

miax_pearloptions_expressorders_meo_v2_2_b.sequenced_message_type.display = function(value)
  return miax_pearloptions_expressorders_meo_v2_2_b.sequenced_message_type.labels[value] or "Sequenced Message Type: Unknown("..value..")"
end

-- Dissect: Sequenced Message Type
miax_pearloptions_expressorders_meo_v2_2_b.sequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.sequenced_message_type.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.sequenced_message_type.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.sequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.sequenced_message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sesm Packet Length: The length of rest of the packet

miax_pearloptions_expressorders_meo_v2_2_b.sesm_packet_length = {}

-- Size: Sesm Packet Length
miax_pearloptions_expressorders_meo_v2_2_b.sesm_packet_length.size = 2

-- Parse: Sesm Packet Length
miax_pearloptions_expressorders_meo_v2_2_b.sesm_packet_length.parse = TvbRange.le_uint

-- Display: Sesm Packet Length
miax_pearloptions_expressorders_meo_v2_2_b.sesm_packet_length.display = function(value)
  return "Sesm Packet Length: "..value
end

-- Dissect: Sesm Packet Length
miax_pearloptions_expressorders_meo_v2_2_b.sesm_packet_length.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.sesm_packet_length.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.sesm_packet_length.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.sesm_packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.sesm_packet_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sesm Packet Type: SesM protocol packet type

miax_pearloptions_expressorders_meo_v2_2_b.sesm_packet_type = {}

-- Size: Sesm Packet Type
miax_pearloptions_expressorders_meo_v2_2_b.sesm_packet_type.size = 1

-- Parse: Sesm Packet Type
miax_pearloptions_expressorders_meo_v2_2_b.sesm_packet_type.parse = TvbRange.string

-- Display: Sesm Packet Type
miax_pearloptions_expressorders_meo_v2_2_b.sesm_packet_type.labels = {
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

miax_pearloptions_expressorders_meo_v2_2_b.sesm_packet_type.display = function(value)
  return miax_pearloptions_expressorders_meo_v2_2_b.sesm_packet_type.labels[value] or "Sesm Packet Type: Unknown("..value..")"
end

-- Dissect: Sesm Packet Type
miax_pearloptions_expressorders_meo_v2_2_b.sesm_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.sesm_packet_type.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.sesm_packet_type.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.sesm_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.sesm_packet_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sesm Version: 1.1 (right padded with spaces)

miax_pearloptions_expressorders_meo_v2_2_b.sesm_version = {}

-- Size: Sesm Version
miax_pearloptions_expressorders_meo_v2_2_b.sesm_version.size = 5

-- Display: Sesm Version
miax_pearloptions_expressorders_meo_v2_2_b.sesm_version.display = function(value)
  return "Sesm Version: "..value
end

-- Dissect: Sesm Version
miax_pearloptions_expressorders_meo_v2_2_b.sesm_version.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.sesm_version.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_pearloptions_expressorders_meo_v2_2_b.sesm_version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.sesm_version, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Id: Pearl assigned ID for the current trading session

miax_pearloptions_expressorders_meo_v2_2_b.session_id = {}

-- Size: Session Id
miax_pearloptions_expressorders_meo_v2_2_b.session_id.size = 1

-- Parse: Session Id
miax_pearloptions_expressorders_meo_v2_2_b.session_id.parse = TvbRange.uint

-- Display: Session Id
miax_pearloptions_expressorders_meo_v2_2_b.session_id.display = function(value)
  return "Session Id: "..value
end

-- Dissect: Session Id
miax_pearloptions_expressorders_meo_v2_2_b.session_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.session_id.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.session_id.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.session_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side: The side of Product ID to reset

miax_pearloptions_expressorders_meo_v2_2_b.side = {}

-- Size: Side
miax_pearloptions_expressorders_meo_v2_2_b.side.size = 1

-- Parse: Side
miax_pearloptions_expressorders_meo_v2_2_b.side.parse = TvbRange.string

-- Display: Side
miax_pearloptions_expressorders_meo_v2_2_b.side.labels = {
  ["B"] = "Side: Buy (B)",
  ["S"] = "Side: Sell (S)",
  ["N"] = "Side: Not Applicable (N)",
}

miax_pearloptions_expressorders_meo_v2_2_b.side.display = function(value)
  return miax_pearloptions_expressorders_meo_v2_2_b.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
miax_pearloptions_expressorders_meo_v2_2_b.side.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.side.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.side.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Size: Number of contracts

miax_pearloptions_expressorders_meo_v2_2_b.size = {}

-- Size: Size
miax_pearloptions_expressorders_meo_v2_2_b.size.size = 4

-- Parse: Size
miax_pearloptions_expressorders_meo_v2_2_b.size.parse = TvbRange.le_uint

-- Display: Size
miax_pearloptions_expressorders_meo_v2_2_b.size.display = function(value)
  return "Size: "..value
end

-- Dissect: Size
miax_pearloptions_expressorders_meo_v2_2_b.size.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.size.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.size.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source

miax_pearloptions_expressorders_meo_v2_2_b.source = {}

-- Size: Source
miax_pearloptions_expressorders_meo_v2_2_b.source.size = 1

-- Parse: Source
miax_pearloptions_expressorders_meo_v2_2_b.source.parse = TvbRange.string

-- Display: Source
miax_pearloptions_expressorders_meo_v2_2_b.source.labels = {
  ["T"] = "Source: Changes Carried Out By The Firm Via Meo (T)",
  ["E"] = "Source: Changes Carried Out By The Exchange (E)",
}

miax_pearloptions_expressorders_meo_v2_2_b.source.display = function(value)
  return miax_pearloptions_expressorders_meo_v2_2_b.source.labels[value] or "Source: Unknown("..value..")"
end

-- Dissect: Source
miax_pearloptions_expressorders_meo_v2_2_b.source.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.source.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.source.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.source, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Start Sequence Number: Sequence number of the first packet to be retransmitted

miax_pearloptions_expressorders_meo_v2_2_b.start_sequence_number = {}

-- Size: Start Sequence Number
miax_pearloptions_expressorders_meo_v2_2_b.start_sequence_number.size = 8

-- Parse: Start Sequence Number
miax_pearloptions_expressorders_meo_v2_2_b.start_sequence_number.parse = TvbRange.le_uint64

-- Display: Start Sequence Number
miax_pearloptions_expressorders_meo_v2_2_b.start_sequence_number.display = function(value)
  return "Start Sequence Number: "..value
end

-- Dissect: Start Sequence Number
miax_pearloptions_expressorders_meo_v2_2_b.start_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.start_sequence_number.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.start_sequence_number.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.start_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.start_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Status

miax_pearloptions_expressorders_meo_v2_2_b.status = {}

-- Size: Status
miax_pearloptions_expressorders_meo_v2_2_b.status.size = 1

-- Parse: Status
miax_pearloptions_expressorders_meo_v2_2_b.status.parse = TvbRange.string

-- Display: Status
miax_pearloptions_expressorders_meo_v2_2_b.status.display = function(value)
  if value == " " then
    return "Status: Successful (<whitespace>)"
  end
  if value == "A" then
    return "Status: All Specified Slap Codes Are Already Purged (A)"
  end
  if value == "B" then
    return "Status: Slap Codes Are Not Provided In The Request (B)"
  end
  if value == "C" then
    return "Status: Cannot Cancel While Not In Low (C)"
  end
  if value == "D" then
    return "Status: Slap Purge While Standard Hybrid Mass Cancel Is Active (D)"
  end
  if value == "E" then
    return "Status: Feature Not Enabled (E)"
  end
  if value == "F" then
    return "Status: Arm 2 Firm Level Protection Is In Effect (F)"
  end
  if value == "J" then
    return "Status: Mass Cancel Scope Contains Invalid Value (J)"
  end
  if value == "M" then
    return "Status: Unknown Mpid (M)"
  end
  if value == "N" then
    return "Status: All Orders Have Already Been Canceled (N)"
  end
  if value == "S" then
    return "Status: Invalid Scope (S)"
  end
  if value == "U" then
    return "Status: Invalid Underlying (U)"
  end
  if value == "X" then
    return "Status: Slap Feature Disabled (X)"
  end
  if value == "Z" then
    return "Status: Undefined Error (Z)"
  end
  if value == "*" then
    return "Status: Downgraded From Older Version (*)"
  end

  return "Status: Unknown("..value..")"
end

-- Dissect: Status
miax_pearloptions_expressorders_meo_v2_2_b.status.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.status.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.status.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Strike Price: Explicit strike price of the option

miax_pearloptions_expressorders_meo_v2_2_b.strike_price = {}

-- Size: Strike Price
miax_pearloptions_expressorders_meo_v2_2_b.strike_price.size = 4

-- Parse: Strike Price
miax_pearloptions_expressorders_meo_v2_2_b.strike_price.parse = TvbRange.le_uint

-- Display: Strike Price
miax_pearloptions_expressorders_meo_v2_2_b.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Translate: Strike Price
miax_pearloptions_expressorders_meo_v2_2_b.strike_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Strike Price
miax_pearloptions_expressorders_meo_v2_2_b.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.strike_price.size
  local range = buffer(offset, length)
  local raw = miax_pearloptions_expressorders_meo_v2_2_b.strike_price.parse(range)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.strike_price.translate(raw)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.strike_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- System Status: Current system status

miax_pearloptions_expressorders_meo_v2_2_b.system_status = {}

-- Size: System Status
miax_pearloptions_expressorders_meo_v2_2_b.system_status.size = 1

-- Parse: System Status
miax_pearloptions_expressorders_meo_v2_2_b.system_status.parse = TvbRange.string

-- Display: System Status
miax_pearloptions_expressorders_meo_v2_2_b.system_status.labels = {
  ["S"] = "System Status: Start Of System Hours (S)",
  ["C"] = "System Status: End Of System Hours (C)",
  ["P"] = "System Status: Low (P)",
  ["L"] = "System Status: Not In Low (L)",
  ["M"] = "System Status: Mpid Product Assignment Window Open (M)",
  ["E"] = "System Status: Mpid Product Assignment Window Closed (E)",
  ["1"] = "System Status: Start Of Test Session (1)",
  ["2"] = "System Status: End Of Test Session (2)",
}

miax_pearloptions_expressorders_meo_v2_2_b.system_status.display = function(value)
  return miax_pearloptions_expressorders_meo_v2_2_b.system_status.labels[value] or "System Status: Unknown("..value..")"
end

-- Dissect: System Status
miax_pearloptions_expressorders_meo_v2_2_b.system_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.system_status.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.system_status.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.system_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.system_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Target Client Order Id: Target Client Order of the order that was replaced

miax_pearloptions_expressorders_meo_v2_2_b.target_client_order_id = {}

-- Size: Target Client Order Id
miax_pearloptions_expressorders_meo_v2_2_b.target_client_order_id.size = 4

-- Parse: Target Client Order Id
miax_pearloptions_expressorders_meo_v2_2_b.target_client_order_id.parse = TvbRange.le_uint

-- Display: Target Client Order Id
miax_pearloptions_expressorders_meo_v2_2_b.target_client_order_id.display = function(value)
  return "Target Client Order Id: "..value
end

-- Dissect: Target Client Order Id
miax_pearloptions_expressorders_meo_v2_2_b.target_client_order_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.target_client_order_id.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.target_client_order_id.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.target_client_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.target_client_order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Test Text: Free form human readable text

miax_pearloptions_expressorders_meo_v2_2_b.test_text = {}

-- Display: Test Text
miax_pearloptions_expressorders_meo_v2_2_b.test_text.display = function(value)
  return "Test Text: "..value
end

-- Dissect runtime sized field: Test Text
miax_pearloptions_expressorders_meo_v2_2_b.test_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = miax_pearloptions_expressorders_meo_v2_2_b.test_text.display(value, packet, parent, size)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.test_text, range, value, display)

  return offset + size, value
end

-----------------------------------------------------------------------
-- Time In Force Tif: Time in force

miax_pearloptions_expressorders_meo_v2_2_b.time_in_force_tif = {}

-- Size: Time In Force Tif
miax_pearloptions_expressorders_meo_v2_2_b.time_in_force_tif.size = 1

-- Parse: Time In Force Tif
miax_pearloptions_expressorders_meo_v2_2_b.time_in_force_tif.parse = TvbRange.string

-- Display: Time In Force Tif
miax_pearloptions_expressorders_meo_v2_2_b.time_in_force_tif.labels = {
  ["D"] = "Time In Force Tif: Day (D)",
  ["I"] = "Time In Force Tif: Ioc (I)",
}

miax_pearloptions_expressorders_meo_v2_2_b.time_in_force_tif.display = function(value)
  return miax_pearloptions_expressorders_meo_v2_2_b.time_in_force_tif.labels[value] or "Time In Force Tif: Unknown("..value..")"
end

-- Dissect: Time In Force Tif
miax_pearloptions_expressorders_meo_v2_2_b.time_in_force_tif.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.time_in_force_tif.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.time_in_force_tif.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.time_in_force_tif.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.time_in_force_tif, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Id: Pearl Trade ID

miax_pearloptions_expressorders_meo_v2_2_b.trade_id = {}

-- Size: Trade Id
miax_pearloptions_expressorders_meo_v2_2_b.trade_id.size = 4

-- Parse: Trade Id
miax_pearloptions_expressorders_meo_v2_2_b.trade_id.parse = TvbRange.le_uint

-- Display: Trade Id
miax_pearloptions_expressorders_meo_v2_2_b.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
miax_pearloptions_expressorders_meo_v2_2_b.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.trade_id.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.trade_id.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.trade_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Status

miax_pearloptions_expressorders_meo_v2_2_b.trade_status = {}

-- Size: Trade Status
miax_pearloptions_expressorders_meo_v2_2_b.trade_status.size = 1

-- Parse: Trade Status
miax_pearloptions_expressorders_meo_v2_2_b.trade_status.parse = TvbRange.string

-- Display: Trade Status
miax_pearloptions_expressorders_meo_v2_2_b.trade_status.labels = {
  ["E"] = "Trade Status: New Execution (E)",
}

miax_pearloptions_expressorders_meo_v2_2_b.trade_status.display = function(value)
  return miax_pearloptions_expressorders_meo_v2_2_b.trade_status.labels[value] or "Trade Status: Unknown("..value..")"
end

-- Dissect: Trade Status
miax_pearloptions_expressorders_meo_v2_2_b.trade_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.trade_status.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.trade_status.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.trade_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.trade_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Status

miax_pearloptions_expressorders_meo_v2_2_b.trading_status = {}

-- Size: Trading Status
miax_pearloptions_expressorders_meo_v2_2_b.trading_status.size = 1

-- Parse: Trading Status
miax_pearloptions_expressorders_meo_v2_2_b.trading_status.parse = TvbRange.string

-- Display: Trading Status
miax_pearloptions_expressorders_meo_v2_2_b.trading_status.labels = {
  ["H"] = "Trading Status: Pearl Has Halted Trading For This Underlying Symbol (H)",
  ["R"] = "Trading Status: Pearl Will Resume Trading Reopen For This Underlying Symbol (R)",
  ["O"] = "Trading Status: Pearl Will Open Trading For This Underlying Symbol (O)",
}

miax_pearloptions_expressorders_meo_v2_2_b.trading_status.display = function(value)
  return miax_pearloptions_expressorders_meo_v2_2_b.trading_status.labels[value] or "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
miax_pearloptions_expressorders_meo_v2_2_b.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.trading_status.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.trading_status.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.trading_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trigger Reason

miax_pearloptions_expressorders_meo_v2_2_b.trigger_reason = {}

-- Size: Trigger Reason
miax_pearloptions_expressorders_meo_v2_2_b.trigger_reason.size = 1

-- Parse: Trigger Reason
miax_pearloptions_expressorders_meo_v2_2_b.trigger_reason.parse = TvbRange.string

-- Display: Trigger Reason
miax_pearloptions_expressorders_meo_v2_2_b.trigger_reason.labels = {
  ["L"] = "Trigger Reason: Line Disconnect Triggered Protection (L)",
  ["B"] = "Trigger Reason: Pearl Help Desk Triggered Protection (B)",
  ["U"] = "Trigger Reason: Firm Initiated Standard Hybrid Mass Cancel (U)",
  ["R"] = "Trigger Reason: Arm Triggered Protection (R)",
  ["O"] = "Trigger Reason: Rpm Binary Order Rate Protection Trigger (O)",
  ["T"] = "Trigger Reason: Rpm Binary Order Executed Contracts Rate Protection Trigger (T)",
  ["F"] = "Trigger Reason: Arm 2 Firm Level Protection Initiated Hybrid Mass Cancel (F)",
  ["J"] = "Trigger Reason: Reserved For Future Use (J)",
  ["*"] = "Trigger Reason: Downgraded From Older Version (*)",
}

miax_pearloptions_expressorders_meo_v2_2_b.trigger_reason.display = function(value)
  return miax_pearloptions_expressorders_meo_v2_2_b.trigger_reason.labels[value] or "Trigger Reason: Unknown("..value..")"
end

-- Dissect: Trigger Reason
miax_pearloptions_expressorders_meo_v2_2_b.trigger_reason.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.trigger_reason.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.trigger_reason.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.trigger_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.trigger_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Triggering Bulk Order Index: Bulk Order Index assigned by Pearl to each Order in Bulk Liquidity
-- (order position in the Bulk liquidity) that triggered Single Side Liquidity Protection

miax_pearloptions_expressorders_meo_v2_2_b.triggering_bulk_order_index = {}

-- Size: Triggering Bulk Order Index
miax_pearloptions_expressorders_meo_v2_2_b.triggering_bulk_order_index.size = 1

-- Parse: Triggering Bulk Order Index
miax_pearloptions_expressorders_meo_v2_2_b.triggering_bulk_order_index.parse = TvbRange.uint

-- Display: Triggering Bulk Order Index
miax_pearloptions_expressorders_meo_v2_2_b.triggering_bulk_order_index.display = function(value)
  return "Triggering Bulk Order Index: "..value
end

-- Dissect: Triggering Bulk Order Index
miax_pearloptions_expressorders_meo_v2_2_b.triggering_bulk_order_index.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.triggering_bulk_order_index.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.triggering_bulk_order_index.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.triggering_bulk_order_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.triggering_bulk_order_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Triggering Client Message Id: Client Message ID supplied by the firm in the Bulk order message
-- that triggered the Single Side Liquidity Protection

miax_pearloptions_expressorders_meo_v2_2_b.triggering_client_message_id = {}

-- Size: Triggering Client Message Id
miax_pearloptions_expressorders_meo_v2_2_b.triggering_client_message_id.size = 4

-- Parse: Triggering Client Message Id
miax_pearloptions_expressorders_meo_v2_2_b.triggering_client_message_id.parse = TvbRange.le_uint

-- Display: Triggering Client Message Id
miax_pearloptions_expressorders_meo_v2_2_b.triggering_client_message_id.display = function(value)
  return "Triggering Client Message Id: "..value
end

-- Dissect: Triggering Client Message Id
miax_pearloptions_expressorders_meo_v2_2_b.triggering_client_message_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.triggering_client_message_id.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.triggering_client_message_id.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.triggering_client_message_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.triggering_client_message_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Symbol: Stock Symbol for the option

miax_pearloptions_expressorders_meo_v2_2_b.underlying_symbol = {}

-- Size: Underlying Symbol
miax_pearloptions_expressorders_meo_v2_2_b.underlying_symbol.size = 11

-- Display: Underlying Symbol
miax_pearloptions_expressorders_meo_v2_2_b.underlying_symbol.display = function(value)
  return "Underlying Symbol: "..value
end

-- Dissect: Underlying Symbol
miax_pearloptions_expressorders_meo_v2_2_b.underlying_symbol.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.underlying_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_pearloptions_expressorders_meo_v2_2_b.underlying_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.underlying_symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Unsequenced Message Type: Message type of the application message the unsequenced data packet
-- carries

miax_pearloptions_expressorders_meo_v2_2_b.unsequenced_message_type = {}

-- Size: Unsequenced Message Type
miax_pearloptions_expressorders_meo_v2_2_b.unsequenced_message_type.size = 2

-- Parse: Unsequenced Message Type
miax_pearloptions_expressorders_meo_v2_2_b.unsequenced_message_type.parse = TvbRange.string

-- Display: Unsequenced Message Type
miax_pearloptions_expressorders_meo_v2_2_b.unsequenced_message_type.labels = {
  ["RS"] = "Unsequenced Message Type: Arm Settings Update Request (RS)",
  ["AA"] = "Unsequenced Message Type: Arm Settings Update Response (AA)",
  ["2S"] = "Unsequenced Message Type: Arm 2 Underlying Level Protection Settings Update Request (2S)",
  ["2R"] = "Unsequenced Message Type: Arm 2 Underlying Level Protection Settings Update Response (2R)",
  ["SA"] = "Unsequenced Message Type: Series Assignment Request (SA)",
  ["AR"] = "Unsequenced Message Type: Series Assignment Response (AR)",
  ["SP"] = "Unsequenced Message Type: Self Trade Protection Designation Request (SP)",
  ["SR"] = "Unsequenced Message Type: Self Trade Protection Designation Response (SR)",
  ["lm"] = "Unsequenced Message Type: Bulk Liquidity Message (lm)",
  ["LR"] = "Unsequenced Message Type: Bulk Liquidity Message Response (LR)",
  ["xq"] = "Unsequenced Message Type: Liquidity Mass Cancel Request (xq)",
  ["XR"] = "Unsequenced Message Type: Liquidity Mass Cancel Response (XR)",
  ["P1"] = "Unsequenced Message Type: Liquidity Protection Reset Request (P1)",
  ["PR"] = "Unsequenced Message Type: Liquidity Protection Reset Response (PR)",
  ["SS"] = "Unsequenced Message Type: Single Side Liquidity Protection Reset Request (SS)",
  ["ST"] = "Unsequenced Message Type: Single Side Liquidity Protection Reset Response (ST)",
  ["QP"] = "Unsequenced Message Type: Liquidity Protection Trigger Notification (QP)",
  ["SL"] = "Unsequenced Message Type: Slap Protection Trigger Notification (SL)",
  ["ON"] = "Unsequenced Message Type: Order Notification (ON)",
  ["DD"] = "Unsequenced Message Type: Done For The Day Notification (DD)",
  ["XN"] = "Unsequenced Message Type: Cancel Notification (XN)",
}

miax_pearloptions_expressorders_meo_v2_2_b.unsequenced_message_type.display = function(value)
  return miax_pearloptions_expressorders_meo_v2_2_b.unsequenced_message_type.labels[value] or "Unsequenced Message Type: Unknown("..value..")"
end

-- Dissect: Unsequenced Message Type
miax_pearloptions_expressorders_meo_v2_2_b.unsequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.unsequenced_message_type.size
  local range = buffer(offset, length)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.unsequenced_message_type.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.unsequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.unsequenced_message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Username: Username issued by MIAX during initial setup

miax_pearloptions_expressorders_meo_v2_2_b.username = {}

-- Size: Username
miax_pearloptions_expressorders_meo_v2_2_b.username.size = 5

-- Display: Username
miax_pearloptions_expressorders_meo_v2_2_b.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
miax_pearloptions_expressorders_meo_v2_2_b.username.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearloptions_expressorders_meo_v2_2_b.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_pearloptions_expressorders_meo_v2_2_b.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.username, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Miax PearlOptions ExpressOrders Meo 2.2.b
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Test Packet: A Test packet can be sent by either side of a SesM connection at anytime; Test
-- packets are intended to provide human readable text that may aid in debugging problems

miax_pearloptions_expressorders_meo_v2_2_b.test_packet = {}

-- Calculate size of: Test Packet
miax_pearloptions_expressorders_meo_v2_2_b.test_packet.size = function(buffer, offset)
  local index = 0

  -- Parse runtime size of: Test Text
  local sesm_packet_length = buffer(offset + index - 3, 2):le_uint()
  index = index + sesm_packet_length - 1

  return index
end

-- Display: Test Packet
miax_pearloptions_expressorders_meo_v2_2_b.test_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Test Packet
miax_pearloptions_expressorders_meo_v2_2_b.test_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 3, 2):le_uint()

  -- Runtime Size Of: Test Text
  local size_of_test_text = sesm_packet_length - 1

  -- Test Text: 0 Byte Ascii String
  index, test_text = miax_pearloptions_expressorders_meo_v2_2_b.test_text.dissect(buffer, index, packet, parent, size_of_test_text)

  return index
end

-- Dissect: Test Packet
miax_pearloptions_expressorders_meo_v2_2_b.test_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.test_packet, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.test_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.test_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.test_packet.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Client Heartbeat: The client should send a Client Heartbeat packet anytime more than 1 second
-- passes where no data has been sent to the server

miax_pearloptions_expressorders_meo_v2_2_b.client_heartbeat = {}

-- Display: Client Heartbeat
miax_pearloptions_expressorders_meo_v2_2_b.client_heartbeat.display = function(packet, parent, length)
  return "Client Heartbeat"
end


-- Dissect: Client Heartbeat
miax_pearloptions_expressorders_meo_v2_2_b.client_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.client_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Server Heartbeat: The server should send a Server Heartbeat packet anytime more than 1 second
-- passes where no data has been sent to the client

miax_pearloptions_expressorders_meo_v2_2_b.server_heartbeat = {}

-- Display: Server Heartbeat
miax_pearloptions_expressorders_meo_v2_2_b.server_heartbeat.display = function(packet, parent, length)
  return "Server Heartbeat"
end


-- Dissect: Server Heartbeat
miax_pearloptions_expressorders_meo_v2_2_b.server_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.server_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- End Of Session: The server will send an End of Session packet to denote that the current session
-- is finished

miax_pearloptions_expressorders_meo_v2_2_b.end_of_session = {}

-- Display: End Of Session
miax_pearloptions_expressorders_meo_v2_2_b.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
miax_pearloptions_expressorders_meo_v2_2_b.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Goodbye Packet: The server may send a GoodBye packet to inform the client a reason for
-- termination of the connection just before it terminates the connection

miax_pearloptions_expressorders_meo_v2_2_b.goodbye_packet = {}

-- Calculate size of: Goodbye Packet
miax_pearloptions_expressorders_meo_v2_2_b.goodbye_packet.size = function(buffer, offset)
  local index = 0

  index = index + miax_pearloptions_expressorders_meo_v2_2_b.goodbye_reason.size

  -- Parse runtime size of: Logout Text
  local sesm_packet_length = buffer(offset + index - 4, 2):le_uint()
  index = index + sesm_packet_length - 2

  return index
end

-- Display: Goodbye Packet
miax_pearloptions_expressorders_meo_v2_2_b.goodbye_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Goodbye Packet
miax_pearloptions_expressorders_meo_v2_2_b.goodbye_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Goodbye Reason: 1 Byte Ascii String Enum with 3 values
  index, goodbye_reason = miax_pearloptions_expressorders_meo_v2_2_b.goodbye_reason.dissect(buffer, index, packet, parent)

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 3, 2):le_uint()

  -- Runtime Size Of: Logout Text
  local size_of_logout_text = sesm_packet_length - 2

  -- Logout Text: 0 Byte Ascii String
  index, logout_text = miax_pearloptions_expressorders_meo_v2_2_b.logout_text.dissect(buffer, index, packet, parent, size_of_logout_text)

  return index
end

-- Dissect: Goodbye Packet
miax_pearloptions_expressorders_meo_v2_2_b.goodbye_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.goodbye_packet, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.goodbye_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.goodbye_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.goodbye_packet.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Logout Request: The client may send a Logout request packet to request the connection be
-- terminated

miax_pearloptions_expressorders_meo_v2_2_b.logout_request = {}

-- Calculate size of: Logout Request
miax_pearloptions_expressorders_meo_v2_2_b.logout_request.size = function(buffer, offset)
  local index = 0

  index = index + miax_pearloptions_expressorders_meo_v2_2_b.logout_reason.size

  -- Parse runtime size of: Logout Text
  local sesm_packet_length = buffer(offset + index - 4, 2):le_uint()
  index = index + sesm_packet_length - 2

  return index
end

-- Display: Logout Request
miax_pearloptions_expressorders_meo_v2_2_b.logout_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logout Request
miax_pearloptions_expressorders_meo_v2_2_b.logout_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Logout Reason: 1 Byte Ascii String Enum with 4 values
  index, logout_reason = miax_pearloptions_expressorders_meo_v2_2_b.logout_reason.dissect(buffer, index, packet, parent)

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 3, 2):le_uint()

  -- Runtime Size Of: Logout Text
  local size_of_logout_text = sesm_packet_length - 2

  -- Logout Text: 0 Byte Ascii String
  index, logout_text = miax_pearloptions_expressorders_meo_v2_2_b.logout_text.dissect(buffer, index, packet, parent, size_of_logout_text)

  return index
end

-- Dissect: Logout Request
miax_pearloptions_expressorders_meo_v2_2_b.logout_request.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.logout_request, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.logout_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.logout_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.logout_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Retransmission Request: The SesM client uses this packet to request the server to retransmit a
-- range of packets

miax_pearloptions_expressorders_meo_v2_2_b.retransmission_request = {}

-- Size: Retransmission Request
miax_pearloptions_expressorders_meo_v2_2_b.retransmission_request.size =
  miax_pearloptions_expressorders_meo_v2_2_b.start_sequence_number.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.end_sequence_number.size

-- Display: Retransmission Request
miax_pearloptions_expressorders_meo_v2_2_b.retransmission_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retransmission Request
miax_pearloptions_expressorders_meo_v2_2_b.retransmission_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Start Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, start_sequence_number = miax_pearloptions_expressorders_meo_v2_2_b.start_sequence_number.dissect(buffer, index, packet, parent)

  -- End Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, end_sequence_number = miax_pearloptions_expressorders_meo_v2_2_b.end_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retransmission Request
miax_pearloptions_expressorders_meo_v2_2_b.retransmission_request.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.retransmission_request, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.retransmission_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.retransmission_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.retransmission_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Synchronization Complete: The server sends a Synchronization complete packet when it is done
-- replaying all the old packets and is ready to start sending new packets

miax_pearloptions_expressorders_meo_v2_2_b.synchronization_complete = {}

-- Display: Synchronization Complete
miax_pearloptions_expressorders_meo_v2_2_b.synchronization_complete.display = function(packet, parent, length)
  return "Synchronization Complete"
end


-- Dissect: Synchronization Complete
miax_pearloptions_expressorders_meo_v2_2_b.synchronization_complete.dissect = function(buffer, offset, packet, parent)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.synchronization_complete.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Login Response: The SesM server sends a Login response packet in response to a Login request
-- packet from the client

miax_pearloptions_expressorders_meo_v2_2_b.login_response = {}

-- Size: Login Response
miax_pearloptions_expressorders_meo_v2_2_b.login_response.size =
  miax_pearloptions_expressorders_meo_v2_2_b.login_status.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.session_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.highest_sequence_number.size

-- Display: Login Response
miax_pearloptions_expressorders_meo_v2_2_b.login_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Response
miax_pearloptions_expressorders_meo_v2_2_b.login_response.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Login Status: 1 Byte Ascii String Enum with 7 values
  index, login_status = miax_pearloptions_expressorders_meo_v2_2_b.login_status.dissect(buffer, index, packet, parent)

  -- Session Id: BinaryU
  index, session_id = miax_pearloptions_expressorders_meo_v2_2_b.session_id.dissect(buffer, index, packet, parent)

  -- Highest Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, highest_sequence_number = miax_pearloptions_expressorders_meo_v2_2_b.highest_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Response
miax_pearloptions_expressorders_meo_v2_2_b.login_response.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.login_response, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.login_response.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.login_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.login_response.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Login Request: The SesM client uses this packet to allow the server to authenticate the client
-- and to convey to the server the last sequenced packet that the client received

miax_pearloptions_expressorders_meo_v2_2_b.login_request = {}

-- Size: Login Request
miax_pearloptions_expressorders_meo_v2_2_b.login_request.size =
  miax_pearloptions_expressorders_meo_v2_2_b.sesm_version.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.username.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.computer_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.application_protocol.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.requested_session.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.requested_sequence_number.size

-- Display: Login Request
miax_pearloptions_expressorders_meo_v2_2_b.login_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request
miax_pearloptions_expressorders_meo_v2_2_b.login_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sesm Version: 5 Byte Ascii String
  index, sesm_version = miax_pearloptions_expressorders_meo_v2_2_b.sesm_version.dissect(buffer, index, packet, parent)

  -- Username: 5 Byte Ascii String
  index, username = miax_pearloptions_expressorders_meo_v2_2_b.username.dissect(buffer, index, packet, parent)

  -- Computer Id: 8 Byte Ascii String
  index, computer_id = miax_pearloptions_expressorders_meo_v2_2_b.computer_id.dissect(buffer, index, packet, parent)

  -- Application Protocol: 8 Byte Ascii String
  index, application_protocol = miax_pearloptions_expressorders_meo_v2_2_b.application_protocol.dissect(buffer, index, packet, parent)

  -- Requested Session: 1 Byte Unsigned Fixed Width Integer
  index, requested_session = miax_pearloptions_expressorders_meo_v2_2_b.requested_session.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, requested_sequence_number = miax_pearloptions_expressorders_meo_v2_2_b.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request
miax_pearloptions_expressorders_meo_v2_2_b.login_request.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.login_request, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.login_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.login_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.login_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Cancel Notification: This is the message format that will be used to notify firms about order
-- cancels. By default this is not a sequenced message; firms can request it to be configured as a
-- sequenced message

miax_pearloptions_expressorders_meo_v2_2_b.cancel_notification = {}

-- Size: Cancel Notification
miax_pearloptions_expressorders_meo_v2_2_b.cancel_notification.size =
  miax_pearloptions_expressorders_meo_v2_2_b.notification_time.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.mpid.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.product_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.liquidity_type.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.client_order_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.bulk_order_index.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.side.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.size.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.engine_sequence_number.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.cancel_reason.size

-- Display: Cancel Notification
miax_pearloptions_expressorders_meo_v2_2_b.cancel_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel Notification
miax_pearloptions_expressorders_meo_v2_2_b.cancel_notification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Notification Time: NanoTime
  index, notification_time = miax_pearloptions_expressorders_meo_v2_2_b.notification_time.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_pearloptions_expressorders_meo_v2_2_b.mpid.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_pearloptions_expressorders_meo_v2_2_b.product_id.dissect(buffer, index, packet, parent)

  -- Liquidity Type: Alphanumeric
  index, liquidity_type = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_type.dissect(buffer, index, packet, parent)

  -- Client Message Id: BinaryU
  index, client_message_id = miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.dissect(buffer, index, packet, parent)

  -- Client Order Id: BinaryU
  index, client_order_id = miax_pearloptions_expressorders_meo_v2_2_b.client_order_id.dissect(buffer, index, packet, parent)

  -- Bulk Order Index: BinaryU
  index, bulk_order_index = miax_pearloptions_expressorders_meo_v2_2_b.bulk_order_index.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = miax_pearloptions_expressorders_meo_v2_2_b.side.dissect(buffer, index, packet, parent)

  -- Size: BinaryU
  index, size = miax_pearloptions_expressorders_meo_v2_2_b.size.dissect(buffer, index, packet, parent)

  -- Engine Sequence Number: BinaryU
  index, engine_sequence_number = miax_pearloptions_expressorders_meo_v2_2_b.engine_sequence_number.dissect(buffer, index, packet, parent)

  -- Cancel Reason: Alphanumeric
  index, cancel_reason = miax_pearloptions_expressorders_meo_v2_2_b.cancel_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cancel Notification
miax_pearloptions_expressorders_meo_v2_2_b.cancel_notification.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.cancel_notification, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.cancel_notification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.cancel_notification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.cancel_notification.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Done For The Day Notification: This is the message format that will be used to notify firms about
-- the final status of the binary orders at the end of day after end of LOW

miax_pearloptions_expressorders_meo_v2_2_b.done_for_the_day_notification = {}

-- Size: Done For The Day Notification
miax_pearloptions_expressorders_meo_v2_2_b.done_for_the_day_notification.size =
  miax_pearloptions_expressorders_meo_v2_2_b.notification_time.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.client_order_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.bulk_order_index.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.target_client_order_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.mpid.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.product_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.time_in_force_tif.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.order_instruction.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.origin.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.mvp.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.price.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.size.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.side.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.open_close.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.covered_uncovered.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.clearing_account.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.cmta.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.account.size

-- Display: Done For The Day Notification
miax_pearloptions_expressorders_meo_v2_2_b.done_for_the_day_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Done For The Day Notification
miax_pearloptions_expressorders_meo_v2_2_b.done_for_the_day_notification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Notification Time: NanoTime
  index, notification_time = miax_pearloptions_expressorders_meo_v2_2_b.notification_time.dissect(buffer, index, packet, parent)

  -- Client Order Id: BinaryU
  index, client_order_id = miax_pearloptions_expressorders_meo_v2_2_b.client_order_id.dissect(buffer, index, packet, parent)

  -- Client Message Id: BinaryU
  index, client_message_id = miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.dissect(buffer, index, packet, parent)

  -- Bulk Order Index: BinaryU
  index, bulk_order_index = miax_pearloptions_expressorders_meo_v2_2_b.bulk_order_index.dissect(buffer, index, packet, parent)

  -- Target Client Order Id: BinaryU
  index, target_client_order_id = miax_pearloptions_expressorders_meo_v2_2_b.target_client_order_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_pearloptions_expressorders_meo_v2_2_b.mpid.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_pearloptions_expressorders_meo_v2_2_b.product_id.dissect(buffer, index, packet, parent)

  -- Time In Force Tif: Alphanumeric
  index, time_in_force_tif = miax_pearloptions_expressorders_meo_v2_2_b.time_in_force_tif.dissect(buffer, index, packet, parent)

  -- Order Instruction: Alphanumeric
  index, order_instruction = miax_pearloptions_expressorders_meo_v2_2_b.order_instruction.dissect(buffer, index, packet, parent)

  -- Origin: Alphanumeric
  index, origin = miax_pearloptions_expressorders_meo_v2_2_b.origin.dissect(buffer, index, packet, parent)

  -- Mvp: BinaryS
  index, mvp = miax_pearloptions_expressorders_meo_v2_2_b.mvp.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrc4U
  index, price = miax_pearloptions_expressorders_meo_v2_2_b.price.dissect(buffer, index, packet, parent)

  -- Size: BinaryU
  index, size = miax_pearloptions_expressorders_meo_v2_2_b.size.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = miax_pearloptions_expressorders_meo_v2_2_b.side.dissect(buffer, index, packet, parent)

  -- Open Close: Alphanumeric
  index, open_close = miax_pearloptions_expressorders_meo_v2_2_b.open_close.dissect(buffer, index, packet, parent)

  -- Covered Uncovered: Alphanumeric
  index, covered_uncovered = miax_pearloptions_expressorders_meo_v2_2_b.covered_uncovered.dissect(buffer, index, packet, parent)

  -- Clearing Account: Alphanumeric
  index, clearing_account = miax_pearloptions_expressorders_meo_v2_2_b.clearing_account.dissect(buffer, index, packet, parent)

  -- Cmta: BinaryU
  index, cmta = miax_pearloptions_expressorders_meo_v2_2_b.cmta.dissect(buffer, index, packet, parent)

  -- Account: Alphanumeric
  index, account = miax_pearloptions_expressorders_meo_v2_2_b.account.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Done For The Day Notification
miax_pearloptions_expressorders_meo_v2_2_b.done_for_the_day_notification.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.done_for_the_day_notification, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.done_for_the_day_notification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.done_for_the_day_notification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.done_for_the_day_notification.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Notification: This is the message format that will be used to notify firms about orders
-- sent by firms. Note that this is sent for new orders only (including replaces) and it is meant to
-- provide a copy of the order

miax_pearloptions_expressorders_meo_v2_2_b.order_notification = {}

-- Size: Order Notification
miax_pearloptions_expressorders_meo_v2_2_b.order_notification.size =
  miax_pearloptions_expressorders_meo_v2_2_b.notification_time.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.client_order_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.bulk_order_index.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.target_client_order_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.mpid.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.product_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.time_in_force_tif.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.order_instruction.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.origin.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.mvp.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.price.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.size.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.side.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.open_close.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.covered_uncovered.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.clearing_account.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.cmta.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.account.size

-- Display: Order Notification
miax_pearloptions_expressorders_meo_v2_2_b.order_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Notification
miax_pearloptions_expressorders_meo_v2_2_b.order_notification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Notification Time: NanoTime
  index, notification_time = miax_pearloptions_expressorders_meo_v2_2_b.notification_time.dissect(buffer, index, packet, parent)

  -- Client Order Id: BinaryU
  index, client_order_id = miax_pearloptions_expressorders_meo_v2_2_b.client_order_id.dissect(buffer, index, packet, parent)

  -- Client Message Id: BinaryU
  index, client_message_id = miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.dissect(buffer, index, packet, parent)

  -- Bulk Order Index: BinaryU
  index, bulk_order_index = miax_pearloptions_expressorders_meo_v2_2_b.bulk_order_index.dissect(buffer, index, packet, parent)

  -- Target Client Order Id: BinaryU
  index, target_client_order_id = miax_pearloptions_expressorders_meo_v2_2_b.target_client_order_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_pearloptions_expressorders_meo_v2_2_b.mpid.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_pearloptions_expressorders_meo_v2_2_b.product_id.dissect(buffer, index, packet, parent)

  -- Time In Force Tif: Alphanumeric
  index, time_in_force_tif = miax_pearloptions_expressorders_meo_v2_2_b.time_in_force_tif.dissect(buffer, index, packet, parent)

  -- Order Instruction: Alphanumeric
  index, order_instruction = miax_pearloptions_expressorders_meo_v2_2_b.order_instruction.dissect(buffer, index, packet, parent)

  -- Origin: Alphanumeric
  index, origin = miax_pearloptions_expressorders_meo_v2_2_b.origin.dissect(buffer, index, packet, parent)

  -- Mvp: BinaryS
  index, mvp = miax_pearloptions_expressorders_meo_v2_2_b.mvp.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrc4U
  index, price = miax_pearloptions_expressorders_meo_v2_2_b.price.dissect(buffer, index, packet, parent)

  -- Size: BinaryU
  index, size = miax_pearloptions_expressorders_meo_v2_2_b.size.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = miax_pearloptions_expressorders_meo_v2_2_b.side.dissect(buffer, index, packet, parent)

  -- Open Close: Alphanumeric
  index, open_close = miax_pearloptions_expressorders_meo_v2_2_b.open_close.dissect(buffer, index, packet, parent)

  -- Covered Uncovered: Alphanumeric
  index, covered_uncovered = miax_pearloptions_expressorders_meo_v2_2_b.covered_uncovered.dissect(buffer, index, packet, parent)

  -- Clearing Account: Alphanumeric
  index, clearing_account = miax_pearloptions_expressorders_meo_v2_2_b.clearing_account.dissect(buffer, index, packet, parent)

  -- Cmta: BinaryU
  index, cmta = miax_pearloptions_expressorders_meo_v2_2_b.cmta.dissect(buffer, index, packet, parent)

  -- Account: Alphanumeric
  index, account = miax_pearloptions_expressorders_meo_v2_2_b.account.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Notification
miax_pearloptions_expressorders_meo_v2_2_b.order_notification.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.order_notification, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.order_notification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.order_notification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.order_notification.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Triggered Slap Codes: SLAP codes currently purged and not reset, one bit per code; bit 0 is the
-- least significant bit

miax_pearloptions_expressorders_meo_v2_2_b.triggered_slap_codes = {}

-- Size: Triggered Slap Codes
miax_pearloptions_expressorders_meo_v2_2_b.triggered_slap_codes.size = 1

-- Parse: Triggered Slap Codes
miax_pearloptions_expressorders_meo_v2_2_b.triggered_slap_codes.parse = TvbRange.le_uint

-- Display: Triggered Slap Codes
miax_pearloptions_expressorders_meo_v2_2_b.triggered_slap_codes.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Slap Code 1 flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Slap Code 1"
  end
  -- Is Slap Code 2 flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Slap Code 2"
  end
  -- Is Slap Code 3 flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Slap Code 3"
  end
  -- Is Slap Code 4 flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Slap Code 4"
  end
  -- Is Slap Code 5 flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Slap Code 5"
  end
  -- Is Slap Code 6 flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Slap Code 6"
  end
  -- Is Slap Code 7 flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Slap Code 7"
  end
  -- Is Slap Code 8 flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Slap Code 8"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Triggered Slap Codes
miax_pearloptions_expressorders_meo_v2_2_b.triggered_slap_codes.bits = function(range, value, packet, parent)

  -- Slap Code 1: 1 Bit
  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.slap_code_1, range, value)

  -- Slap Code 2: 1 Bit
  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.slap_code_2, range, value)

  -- Slap Code 3: 1 Bit
  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.slap_code_3, range, value)

  -- Slap Code 4: 1 Bit
  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.slap_code_4, range, value)

  -- Slap Code 5: 1 Bit
  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.slap_code_5, range, value)

  -- Slap Code 6: 1 Bit
  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.slap_code_6, range, value)

  -- Slap Code 7: 1 Bit
  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.slap_code_7, range, value)

  -- Slap Code 8: 1 Bit
  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.slap_code_8, range, value)
end

-- Dissect: Triggered Slap Codes
miax_pearloptions_expressorders_meo_v2_2_b.triggered_slap_codes.dissect = function(buffer, offset, packet, parent)
  local size = miax_pearloptions_expressorders_meo_v2_2_b.triggered_slap_codes.size
  local range = buffer(offset, size)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.triggered_slap_codes.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.triggered_slap_codes.display(range, value, packet, parent)
  local element = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.triggered_slap_codes, range, display)

  if show.structs then
    miax_pearloptions_expressorders_meo_v2_2_b.triggered_slap_codes.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Requested Slap Codes: SLAP codes requested to be purged, one bit per code; bit 0 is the least
-- significant bit

miax_pearloptions_expressorders_meo_v2_2_b.requested_slap_codes = {}

-- Size: Requested Slap Codes
miax_pearloptions_expressorders_meo_v2_2_b.requested_slap_codes.size = 1

-- Parse: Requested Slap Codes
miax_pearloptions_expressorders_meo_v2_2_b.requested_slap_codes.parse = TvbRange.le_uint

-- Display: Requested Slap Codes
miax_pearloptions_expressorders_meo_v2_2_b.requested_slap_codes.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Slap Code 1 flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Slap Code 1"
  end
  -- Is Slap Code 2 flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Slap Code 2"
  end
  -- Is Slap Code 3 flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Slap Code 3"
  end
  -- Is Slap Code 4 flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Slap Code 4"
  end
  -- Is Slap Code 5 flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Slap Code 5"
  end
  -- Is Slap Code 6 flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Slap Code 6"
  end
  -- Is Slap Code 7 flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Slap Code 7"
  end
  -- Is Slap Code 8 flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Slap Code 8"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Requested Slap Codes
miax_pearloptions_expressorders_meo_v2_2_b.requested_slap_codes.bits = function(range, value, packet, parent)

  -- Slap Code 1: 1 Bit
  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.slap_code_1, range, value)

  -- Slap Code 2: 1 Bit
  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.slap_code_2, range, value)

  -- Slap Code 3: 1 Bit
  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.slap_code_3, range, value)

  -- Slap Code 4: 1 Bit
  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.slap_code_4, range, value)

  -- Slap Code 5: 1 Bit
  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.slap_code_5, range, value)

  -- Slap Code 6: 1 Bit
  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.slap_code_6, range, value)

  -- Slap Code 7: 1 Bit
  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.slap_code_7, range, value)

  -- Slap Code 8: 1 Bit
  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.slap_code_8, range, value)
end

-- Dissect: Requested Slap Codes
miax_pearloptions_expressorders_meo_v2_2_b.requested_slap_codes.dissect = function(buffer, offset, packet, parent)
  local size = miax_pearloptions_expressorders_meo_v2_2_b.requested_slap_codes.size
  local range = buffer(offset, size)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.requested_slap_codes.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.requested_slap_codes.display(range, value, packet, parent)
  local element = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.requested_slap_codes, range, display)

  if show.structs then
    miax_pearloptions_expressorders_meo_v2_2_b.requested_slap_codes.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Slap Protection Trigger Notification: This message format will be used to notify firms when SLAP
-- protection is triggered for an MPID and Underlying

miax_pearloptions_expressorders_meo_v2_2_b.slap_protection_trigger_notification = {}

-- Size: Slap Protection Trigger Notification
miax_pearloptions_expressorders_meo_v2_2_b.slap_protection_trigger_notification.size =
  miax_pearloptions_expressorders_meo_v2_2_b.notification_time.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.mpid.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.underlying_symbol.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.requested_slap_codes.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.triggered_slap_codes.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.reserved_10.size

-- Display: Slap Protection Trigger Notification
miax_pearloptions_expressorders_meo_v2_2_b.slap_protection_trigger_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Slap Protection Trigger Notification
miax_pearloptions_expressorders_meo_v2_2_b.slap_protection_trigger_notification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Notification Time: NanoTime
  index, notification_time = miax_pearloptions_expressorders_meo_v2_2_b.notification_time.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_pearloptions_expressorders_meo_v2_2_b.mpid.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_pearloptions_expressorders_meo_v2_2_b.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Requested Slap Codes: Struct of 8 fields
  index, requested_slap_codes = miax_pearloptions_expressorders_meo_v2_2_b.requested_slap_codes.dissect(buffer, index, packet, parent)

  -- Triggered Slap Codes: Struct of 8 fields
  index, triggered_slap_codes = miax_pearloptions_expressorders_meo_v2_2_b.triggered_slap_codes.dissect(buffer, index, packet, parent)

  -- Reserved 10: BinaryU
  if show.padding then
    index, reserved_10 = miax_pearloptions_expressorders_meo_v2_2_b.reserved_10.dissect(buffer, index, packet, parent)
  else
    index = index + miax_pearloptions_expressorders_meo_v2_2_b.reserved_10.size
  end

  return index
end

-- Dissect: Slap Protection Trigger Notification
miax_pearloptions_expressorders_meo_v2_2_b.slap_protection_trigger_notification.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.slap_protection_trigger_notification, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.slap_protection_trigger_notification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.slap_protection_trigger_notification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.slap_protection_trigger_notification.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Liquidity Protection Trigger Notification: This message format will be used to notify firms when
-- order protection is triggered for an MPID

miax_pearloptions_expressorders_meo_v2_2_b.liquidity_protection_trigger_notification = {}

-- Size: Liquidity Protection Trigger Notification
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_protection_trigger_notification.size =
  miax_pearloptions_expressorders_meo_v2_2_b.notification_time.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.mpid.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.underlying_symbol.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.trigger_reason.size

-- Display: Liquidity Protection Trigger Notification
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_protection_trigger_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Liquidity Protection Trigger Notification
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_protection_trigger_notification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Notification Time: NanoTime
  index, notification_time = miax_pearloptions_expressorders_meo_v2_2_b.notification_time.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_pearloptions_expressorders_meo_v2_2_b.mpid.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_pearloptions_expressorders_meo_v2_2_b.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Trigger Reason: Alphanumeric
  index, trigger_reason = miax_pearloptions_expressorders_meo_v2_2_b.trigger_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Liquidity Protection Trigger Notification
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_protection_trigger_notification.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.liquidity_protection_trigger_notification, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_protection_trigger_notification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_protection_trigger_notification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.liquidity_protection_trigger_notification.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Single Side Liquidity Protection Reset Response: Response to Single Side Liquidity Protection
-- Reset Request

miax_pearloptions_expressorders_meo_v2_2_b.single_side_liquidity_protection_reset_response = {}

-- Size: Single Side Liquidity Protection Reset Response
miax_pearloptions_expressorders_meo_v2_2_b.single_side_liquidity_protection_reset_response.size =
  miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.mpid.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.reserved_4.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.status.size

-- Display: Single Side Liquidity Protection Reset Response
miax_pearloptions_expressorders_meo_v2_2_b.single_side_liquidity_protection_reset_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Single Side Liquidity Protection Reset Response
miax_pearloptions_expressorders_meo_v2_2_b.single_side_liquidity_protection_reset_response.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_pearloptions_expressorders_meo_v2_2_b.mpid.dissect(buffer, index, packet, parent)

  -- Reserved 4: BinaryU
  if show.padding then
    index, reserved_4 = miax_pearloptions_expressorders_meo_v2_2_b.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + miax_pearloptions_expressorders_meo_v2_2_b.reserved_4.size
  end

  -- Status: Alphanumeric
  index, status = miax_pearloptions_expressorders_meo_v2_2_b.status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Single Side Liquidity Protection Reset Response
miax_pearloptions_expressorders_meo_v2_2_b.single_side_liquidity_protection_reset_response.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.single_side_liquidity_protection_reset_response, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.single_side_liquidity_protection_reset_response.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.single_side_liquidity_protection_reset_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.single_side_liquidity_protection_reset_response.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Single Side Liquidity Protection Reset Request: Request to reset Single Side Liquidity Protection
-- for the specific Option and Side for a given MPID

miax_pearloptions_expressorders_meo_v2_2_b.single_side_liquidity_protection_reset_request = {}

-- Size: Single Side Liquidity Protection Reset Request
miax_pearloptions_expressorders_meo_v2_2_b.single_side_liquidity_protection_reset_request.size =
  miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.mpid.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.product_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.side.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.reserved_4.size

-- Display: Single Side Liquidity Protection Reset Request
miax_pearloptions_expressorders_meo_v2_2_b.single_side_liquidity_protection_reset_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Single Side Liquidity Protection Reset Request
miax_pearloptions_expressorders_meo_v2_2_b.single_side_liquidity_protection_reset_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_pearloptions_expressorders_meo_v2_2_b.mpid.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_pearloptions_expressorders_meo_v2_2_b.product_id.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = miax_pearloptions_expressorders_meo_v2_2_b.side.dissect(buffer, index, packet, parent)

  -- Reserved 4: BinaryU
  if show.padding then
    index, reserved_4 = miax_pearloptions_expressorders_meo_v2_2_b.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + miax_pearloptions_expressorders_meo_v2_2_b.reserved_4.size
  end

  return index
end

-- Dissect: Single Side Liquidity Protection Reset Request
miax_pearloptions_expressorders_meo_v2_2_b.single_side_liquidity_protection_reset_request.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.single_side_liquidity_protection_reset_request, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.single_side_liquidity_protection_reset_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.single_side_liquidity_protection_reset_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.single_side_liquidity_protection_reset_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Liquidity Protection Reset Response: This message format is used to inform the firms of the
-- status of their Order Protection Reset Request

miax_pearloptions_expressorders_meo_v2_2_b.liquidity_protection_reset_response = {}

-- Size: Liquidity Protection Reset Response
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_protection_reset_response.size =
  miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.mpid.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.status.size

-- Display: Liquidity Protection Reset Response
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_protection_reset_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Liquidity Protection Reset Response
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_protection_reset_response.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_pearloptions_expressorders_meo_v2_2_b.mpid.dissect(buffer, index, packet, parent)

  -- Status: Alphanumeric
  index, status = miax_pearloptions_expressorders_meo_v2_2_b.status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Liquidity Protection Reset Response
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_protection_reset_response.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.liquidity_protection_reset_response, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_protection_reset_response.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_protection_reset_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.liquidity_protection_reset_response.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Slap Codes: SLAP codes, one bit per code; bit 0 is the least significant bit

miax_pearloptions_expressorders_meo_v2_2_b.slap_codes = {}

-- Size: Slap Codes
miax_pearloptions_expressorders_meo_v2_2_b.slap_codes.size = 1

-- Parse: Slap Codes
miax_pearloptions_expressorders_meo_v2_2_b.slap_codes.parse = TvbRange.le_uint

-- Display: Slap Codes
miax_pearloptions_expressorders_meo_v2_2_b.slap_codes.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Slap Code 1 flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Slap Code 1"
  end
  -- Is Slap Code 2 flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Slap Code 2"
  end
  -- Is Slap Code 3 flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Slap Code 3"
  end
  -- Is Slap Code 4 flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Slap Code 4"
  end
  -- Is Slap Code 5 flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Slap Code 5"
  end
  -- Is Slap Code 6 flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Slap Code 6"
  end
  -- Is Slap Code 7 flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Slap Code 7"
  end
  -- Is Slap Code 8 flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Slap Code 8"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Slap Codes
miax_pearloptions_expressorders_meo_v2_2_b.slap_codes.bits = function(range, value, packet, parent)

  -- Slap Code 1: 1 Bit
  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.slap_code_1, range, value)

  -- Slap Code 2: 1 Bit
  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.slap_code_2, range, value)

  -- Slap Code 3: 1 Bit
  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.slap_code_3, range, value)

  -- Slap Code 4: 1 Bit
  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.slap_code_4, range, value)

  -- Slap Code 5: 1 Bit
  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.slap_code_5, range, value)

  -- Slap Code 6: 1 Bit
  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.slap_code_6, range, value)

  -- Slap Code 7: 1 Bit
  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.slap_code_7, range, value)

  -- Slap Code 8: 1 Bit
  tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.slap_code_8, range, value)
end

-- Dissect: Slap Codes
miax_pearloptions_expressorders_meo_v2_2_b.slap_codes.dissect = function(buffer, offset, packet, parent)
  local size = miax_pearloptions_expressorders_meo_v2_2_b.slap_codes.size
  local range = buffer(offset, size)
  local value = miax_pearloptions_expressorders_meo_v2_2_b.slap_codes.parse(range)
  local display = miax_pearloptions_expressorders_meo_v2_2_b.slap_codes.display(range, value, packet, parent)
  local element = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.slap_codes, range, display)

  if show.structs then
    miax_pearloptions_expressorders_meo_v2_2_b.slap_codes.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Liquidity Protection Reset Request: Firms use this message format to reset their Order Protection
-- for an underlying

miax_pearloptions_expressorders_meo_v2_2_b.liquidity_protection_reset_request = {}

-- Size: Liquidity Protection Reset Request
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_protection_reset_request.size =
  miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.mpid.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.underlying_symbol.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.scope.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.slap_codes.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.reserved_10.size

-- Display: Liquidity Protection Reset Request
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_protection_reset_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Liquidity Protection Reset Request
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_protection_reset_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_pearloptions_expressorders_meo_v2_2_b.mpid.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_pearloptions_expressorders_meo_v2_2_b.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Scope: Alphanumeric
  index, scope = miax_pearloptions_expressorders_meo_v2_2_b.scope.dissect(buffer, index, packet, parent)

  -- Slap Codes: Struct of 8 fields
  index, slap_codes = miax_pearloptions_expressorders_meo_v2_2_b.slap_codes.dissect(buffer, index, packet, parent)

  -- Reserved 10: BinaryU
  if show.padding then
    index, reserved_10 = miax_pearloptions_expressorders_meo_v2_2_b.reserved_10.dissect(buffer, index, packet, parent)
  else
    index = index + miax_pearloptions_expressorders_meo_v2_2_b.reserved_10.size
  end

  return index
end

-- Dissect: Liquidity Protection Reset Request
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_protection_reset_request.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.liquidity_protection_reset_request, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_protection_reset_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_protection_reset_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.liquidity_protection_reset_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Liquidity Mass Cancel Response: This message format will be used to inform the firm about the
-- status of their previous Mass Cancel request

miax_pearloptions_expressorders_meo_v2_2_b.liquidity_mass_cancel_response = {}

-- Size: Liquidity Mass Cancel Response
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_mass_cancel_response.size =
  miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.mpid.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.status.size

-- Display: Liquidity Mass Cancel Response
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_mass_cancel_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Liquidity Mass Cancel Response
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_mass_cancel_response.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_pearloptions_expressorders_meo_v2_2_b.mpid.dissect(buffer, index, packet, parent)

  -- Status: Alphanumeric
  index, status = miax_pearloptions_expressorders_meo_v2_2_b.status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Liquidity Mass Cancel Response
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_mass_cancel_response.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.liquidity_mass_cancel_response, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_mass_cancel_response.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_mass_cancel_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.liquidity_mass_cancel_response.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Liquidity Mass Cancel Request: Firms can use this message format to request the cancelation of
-- all orders for an MPID for all series for an underlying

miax_pearloptions_expressorders_meo_v2_2_b.liquidity_mass_cancel_request = {}

-- Size: Liquidity Mass Cancel Request
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_mass_cancel_request.size =
  miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.mpid.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.client_send_time.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.underlying_symbol.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.mass_cancel_scope.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.slap_codes.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.reserved_6.size

-- Display: Liquidity Mass Cancel Request
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_mass_cancel_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Liquidity Mass Cancel Request
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_mass_cancel_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_pearloptions_expressorders_meo_v2_2_b.mpid.dissect(buffer, index, packet, parent)

  -- Client Send Time: TimeStamp
  index, client_send_time = miax_pearloptions_expressorders_meo_v2_2_b.client_send_time.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_pearloptions_expressorders_meo_v2_2_b.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Mass Cancel Scope: Alphanumeric
  index, mass_cancel_scope = miax_pearloptions_expressorders_meo_v2_2_b.mass_cancel_scope.dissect(buffer, index, packet, parent)

  -- Slap Codes: Struct of 8 fields
  index, slap_codes = miax_pearloptions_expressorders_meo_v2_2_b.slap_codes.dissect(buffer, index, packet, parent)

  -- Reserved 6: BinaryU
  if show.padding then
    index, reserved_6 = miax_pearloptions_expressorders_meo_v2_2_b.reserved_6.dissect(buffer, index, packet, parent)
  else
    index = index + miax_pearloptions_expressorders_meo_v2_2_b.reserved_6.size
  end

  return index
end

-- Dissect: Liquidity Mass Cancel Request
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_mass_cancel_request.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.liquidity_mass_cancel_request, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_mass_cancel_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_mass_cancel_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.liquidity_mass_cancel_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Response: 1 to N single-side order responses

miax_pearloptions_expressorders_meo_v2_2_b.order_response = {}

-- Size: Order Response
miax_pearloptions_expressorders_meo_v2_2_b.order_response.size =
  miax_pearloptions_expressorders_meo_v2_2_b.order_status.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.engine_sequence_number.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.open_size.size

-- Display: Order Response
miax_pearloptions_expressorders_meo_v2_2_b.order_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Response
miax_pearloptions_expressorders_meo_v2_2_b.order_response.fields = function(buffer, offset, packet, parent, order_response_index)
  local index = offset

  -- Implicit Order Response Index
  if order_response_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.order_response_index, order_response_index)
    tree.set_generated(iteration)
  end

  -- Order Status: Alphanumeric
  index, order_status = miax_pearloptions_expressorders_meo_v2_2_b.order_status.dissect(buffer, index, packet, parent)

  -- Engine Sequence Number: BinaryU
  index, engine_sequence_number = miax_pearloptions_expressorders_meo_v2_2_b.engine_sequence_number.dissect(buffer, index, packet, parent)

  -- Open Size: BinaryU
  index, open_size = miax_pearloptions_expressorders_meo_v2_2_b.open_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Response
miax_pearloptions_expressorders_meo_v2_2_b.order_response.dissect = function(buffer, offset, packet, parent, order_response_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.order_response, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.order_response.fields(buffer, offset, packet, parent, order_response_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.order_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.order_response.fields(buffer, offset, packet, parent, order_response_index)
  end
end

-----------------------------------------------------------------------
-- Bulk Liquidity Message Response: This message format will be used to inform the firm of the
-- status of Orders sent in the Bulk Liquidity Message request

miax_pearloptions_expressorders_meo_v2_2_b.bulk_liquidity_message_response = {}

-- Calculate size of: Bulk Liquidity Message Response
miax_pearloptions_expressorders_meo_v2_2_b.bulk_liquidity_message_response.size = function(buffer, offset)
  local index = 0

  index = index + miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.size

  index = index + miax_pearloptions_expressorders_meo_v2_2_b.bulk_order_status.size

  index = index + miax_pearloptions_expressorders_meo_v2_2_b.order_count.size

  index = index + miax_pearloptions_expressorders_meo_v2_2_b.invalid_order_count.size

  index = index + miax_pearloptions_expressorders_meo_v2_2_b.order_ack_time.size

  -- Calculate field size from count
  local order_response_count = buffer(offset + index - 10, 1):uint()
  index = index + order_response_count * 13

  return index
end

-- Display: Bulk Liquidity Message Response
miax_pearloptions_expressorders_meo_v2_2_b.bulk_liquidity_message_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bulk Liquidity Message Response
miax_pearloptions_expressorders_meo_v2_2_b.bulk_liquidity_message_response.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.dissect(buffer, index, packet, parent)

  -- Bulk Order Status: Alphanumeric
  index, bulk_order_status = miax_pearloptions_expressorders_meo_v2_2_b.bulk_order_status.dissect(buffer, index, packet, parent)

  -- Order Count: BinaryU
  index, order_count = miax_pearloptions_expressorders_meo_v2_2_b.order_count.dissect(buffer, index, packet, parent)

  -- Invalid Order Count: BinaryU
  index, invalid_order_count = miax_pearloptions_expressorders_meo_v2_2_b.invalid_order_count.dissect(buffer, index, packet, parent)

  -- Order Ack Time: NanoTime
  index, order_ack_time = miax_pearloptions_expressorders_meo_v2_2_b.order_ack_time.dissect(buffer, index, packet, parent)

  -- Repeating: Order Response
  for order_response_index = 1, order_count do
    index, order_response = miax_pearloptions_expressorders_meo_v2_2_b.order_response.dissect(buffer, index, packet, parent, order_response_index)
  end

  return index
end

-- Dissect: Bulk Liquidity Message Response
miax_pearloptions_expressorders_meo_v2_2_b.bulk_liquidity_message_response.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.bulk_liquidity_message_response, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.bulk_liquidity_message_response.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.bulk_liquidity_message_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.bulk_liquidity_message_response.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Standard Order Cancel: Firms can use this format to send a single Standard Order Cancel in the
-- Liquidity Unit field of the Bulk Liquidity message

miax_pearloptions_expressorders_meo_v2_2_b.standard_order_cancel = {}

-- Size: Standard Order Cancel
miax_pearloptions_expressorders_meo_v2_2_b.standard_order_cancel.size =
  miax_pearloptions_expressorders_meo_v2_2_b.client_order_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.mpid.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.product_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.target_client_order_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.reserved_40.size

-- Display: Standard Order Cancel
miax_pearloptions_expressorders_meo_v2_2_b.standard_order_cancel.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Standard Order Cancel
miax_pearloptions_expressorders_meo_v2_2_b.standard_order_cancel.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Order Id: BinaryU
  index, client_order_id = miax_pearloptions_expressorders_meo_v2_2_b.client_order_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_pearloptions_expressorders_meo_v2_2_b.mpid.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_pearloptions_expressorders_meo_v2_2_b.product_id.dissect(buffer, index, packet, parent)

  -- Target Client Order Id: BinaryU
  index, target_client_order_id = miax_pearloptions_expressorders_meo_v2_2_b.target_client_order_id.dissect(buffer, index, packet, parent)

  -- Reserved 40: 40 Byte
  if show.padding then
    index, reserved_40 = miax_pearloptions_expressorders_meo_v2_2_b.reserved_40.dissect(buffer, index, packet, parent)
  else
    index = index + miax_pearloptions_expressorders_meo_v2_2_b.reserved_40.size
  end

  return index
end

-- Dissect: Standard Order Cancel
miax_pearloptions_expressorders_meo_v2_2_b.standard_order_cancel.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.standard_order_cancel, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.standard_order_cancel.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.standard_order_cancel.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.standard_order_cancel.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Standard Order Cancel Replace: Firms can use this format to send a single Standard Order
-- Cancel/Replace in the Liquidity Unit field of the Bulk Liquidity message

miax_pearloptions_expressorders_meo_v2_2_b.standard_order_cancel_replace = {}

-- Size: Standard Order Cancel Replace
miax_pearloptions_expressorders_meo_v2_2_b.standard_order_cancel_replace.size =
  miax_pearloptions_expressorders_meo_v2_2_b.client_order_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.mpid.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.product_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.target_client_order_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.time_in_force_tif.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.order_instruction.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.origin.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.mvp.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.price.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.size.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.side.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.open_close.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.covered_uncovered.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.clearing_account.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.cmta.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.slap_codes.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.reserved_15.size

-- Display: Standard Order Cancel Replace
miax_pearloptions_expressorders_meo_v2_2_b.standard_order_cancel_replace.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Standard Order Cancel Replace
miax_pearloptions_expressorders_meo_v2_2_b.standard_order_cancel_replace.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Order Id: BinaryU
  index, client_order_id = miax_pearloptions_expressorders_meo_v2_2_b.client_order_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_pearloptions_expressorders_meo_v2_2_b.mpid.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_pearloptions_expressorders_meo_v2_2_b.product_id.dissect(buffer, index, packet, parent)

  -- Target Client Order Id: BinaryU
  index, target_client_order_id = miax_pearloptions_expressorders_meo_v2_2_b.target_client_order_id.dissect(buffer, index, packet, parent)

  -- Time In Force Tif: Alphanumeric
  index, time_in_force_tif = miax_pearloptions_expressorders_meo_v2_2_b.time_in_force_tif.dissect(buffer, index, packet, parent)

  -- Order Instruction: Alphanumeric
  index, order_instruction = miax_pearloptions_expressorders_meo_v2_2_b.order_instruction.dissect(buffer, index, packet, parent)

  -- Origin: Alphanumeric
  index, origin = miax_pearloptions_expressorders_meo_v2_2_b.origin.dissect(buffer, index, packet, parent)

  -- Mvp: BinaryS
  index, mvp = miax_pearloptions_expressorders_meo_v2_2_b.mvp.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrc4U
  index, price = miax_pearloptions_expressorders_meo_v2_2_b.price.dissect(buffer, index, packet, parent)

  -- Size: BinaryU
  index, size = miax_pearloptions_expressorders_meo_v2_2_b.size.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = miax_pearloptions_expressorders_meo_v2_2_b.side.dissect(buffer, index, packet, parent)

  -- Open Close: Alphanumeric
  index, open_close = miax_pearloptions_expressorders_meo_v2_2_b.open_close.dissect(buffer, index, packet, parent)

  -- Covered Uncovered: Alphanumeric
  index, covered_uncovered = miax_pearloptions_expressorders_meo_v2_2_b.covered_uncovered.dissect(buffer, index, packet, parent)

  -- Clearing Account: Alphanumeric
  index, clearing_account = miax_pearloptions_expressorders_meo_v2_2_b.clearing_account.dissect(buffer, index, packet, parent)

  -- Cmta: BinaryU
  index, cmta = miax_pearloptions_expressorders_meo_v2_2_b.cmta.dissect(buffer, index, packet, parent)

  -- Slap Codes: Struct of 8 fields
  index, slap_codes = miax_pearloptions_expressorders_meo_v2_2_b.slap_codes.dissect(buffer, index, packet, parent)

  -- Reserved 15: BinaryU
  if show.padding then
    index, reserved_15 = miax_pearloptions_expressorders_meo_v2_2_b.reserved_15.dissect(buffer, index, packet, parent)
  else
    index = index + miax_pearloptions_expressorders_meo_v2_2_b.reserved_15.size
  end

  return index
end

-- Dissect: Standard Order Cancel Replace
miax_pearloptions_expressorders_meo_v2_2_b.standard_order_cancel_replace.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.standard_order_cancel_replace, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.standard_order_cancel_replace.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.standard_order_cancel_replace.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.standard_order_cancel_replace.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Standard Order New: Firms can use this format to send a single Standard Order in the Liquidity
-- Unit field of the Bulk Liquidity message

miax_pearloptions_expressorders_meo_v2_2_b.standard_order_new = {}

-- Size: Standard Order New
miax_pearloptions_expressorders_meo_v2_2_b.standard_order_new.size =
  miax_pearloptions_expressorders_meo_v2_2_b.client_order_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.mpid.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.product_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.time_in_force_tif.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.order_instruction.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.origin.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.mvp.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.price.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.size.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.side.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.open_close.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.covered_uncovered.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.clearing_account.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.cmta.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.account.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.additional_text.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.slap_codes.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.reserved_1.size

-- Display: Standard Order New
miax_pearloptions_expressorders_meo_v2_2_b.standard_order_new.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Standard Order New
miax_pearloptions_expressorders_meo_v2_2_b.standard_order_new.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Order Id: BinaryU
  index, client_order_id = miax_pearloptions_expressorders_meo_v2_2_b.client_order_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_pearloptions_expressorders_meo_v2_2_b.mpid.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_pearloptions_expressorders_meo_v2_2_b.product_id.dissect(buffer, index, packet, parent)

  -- Time In Force Tif: Alphanumeric
  index, time_in_force_tif = miax_pearloptions_expressorders_meo_v2_2_b.time_in_force_tif.dissect(buffer, index, packet, parent)

  -- Order Instruction: Alphanumeric
  index, order_instruction = miax_pearloptions_expressorders_meo_v2_2_b.order_instruction.dissect(buffer, index, packet, parent)

  -- Origin: Alphanumeric
  index, origin = miax_pearloptions_expressorders_meo_v2_2_b.origin.dissect(buffer, index, packet, parent)

  -- Mvp: BinaryS
  index, mvp = miax_pearloptions_expressorders_meo_v2_2_b.mvp.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrc4U
  index, price = miax_pearloptions_expressorders_meo_v2_2_b.price.dissect(buffer, index, packet, parent)

  -- Size: BinaryU
  index, size = miax_pearloptions_expressorders_meo_v2_2_b.size.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = miax_pearloptions_expressorders_meo_v2_2_b.side.dissect(buffer, index, packet, parent)

  -- Open Close: Alphanumeric
  index, open_close = miax_pearloptions_expressorders_meo_v2_2_b.open_close.dissect(buffer, index, packet, parent)

  -- Covered Uncovered: Alphanumeric
  index, covered_uncovered = miax_pearloptions_expressorders_meo_v2_2_b.covered_uncovered.dissect(buffer, index, packet, parent)

  -- Clearing Account: Alphanumeric
  index, clearing_account = miax_pearloptions_expressorders_meo_v2_2_b.clearing_account.dissect(buffer, index, packet, parent)

  -- Cmta: BinaryU
  index, cmta = miax_pearloptions_expressorders_meo_v2_2_b.cmta.dissect(buffer, index, packet, parent)

  -- Account: Alphanumeric
  index, account = miax_pearloptions_expressorders_meo_v2_2_b.account.dissect(buffer, index, packet, parent)

  -- Additional Text: Alphanumeric
  index, additional_text = miax_pearloptions_expressorders_meo_v2_2_b.additional_text.dissect(buffer, index, packet, parent)

  -- Slap Codes: Struct of 8 fields
  index, slap_codes = miax_pearloptions_expressorders_meo_v2_2_b.slap_codes.dissect(buffer, index, packet, parent)

  -- Reserved 1: 1 Byte
  if show.padding then
    index, reserved_1 = miax_pearloptions_expressorders_meo_v2_2_b.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + miax_pearloptions_expressorders_meo_v2_2_b.reserved_1.size
  end

  return index
end

-- Dissect: Standard Order New
miax_pearloptions_expressorders_meo_v2_2_b.standard_order_new.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.standard_order_new, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.standard_order_new.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.standard_order_new.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.standard_order_new.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Auto Replace Order: Firms can use this format to send a single AutoReplace Order in the Liquidity
-- Unit field of the Bulk Liquidity message

miax_pearloptions_expressorders_meo_v2_2_b.auto_replace_order = {}

-- Size: Auto Replace Order
miax_pearloptions_expressorders_meo_v2_2_b.auto_replace_order.size =
  miax_pearloptions_expressorders_meo_v2_2_b.client_order_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.mpid.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.product_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.time_in_force_tif.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.order_instruction.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.origin.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.mvp.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.price.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.size.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.side.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.open_close.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.covered_uncovered.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.clearing_account.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.cmta.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.account.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.additional_text.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.slap_codes.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.reserved_1.size

-- Display: Auto Replace Order
miax_pearloptions_expressorders_meo_v2_2_b.auto_replace_order.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auto Replace Order
miax_pearloptions_expressorders_meo_v2_2_b.auto_replace_order.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Order Id: BinaryU
  index, client_order_id = miax_pearloptions_expressorders_meo_v2_2_b.client_order_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_pearloptions_expressorders_meo_v2_2_b.mpid.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_pearloptions_expressorders_meo_v2_2_b.product_id.dissect(buffer, index, packet, parent)

  -- Time In Force Tif: Alphanumeric
  index, time_in_force_tif = miax_pearloptions_expressorders_meo_v2_2_b.time_in_force_tif.dissect(buffer, index, packet, parent)

  -- Order Instruction: Alphanumeric
  index, order_instruction = miax_pearloptions_expressorders_meo_v2_2_b.order_instruction.dissect(buffer, index, packet, parent)

  -- Origin: Alphanumeric
  index, origin = miax_pearloptions_expressorders_meo_v2_2_b.origin.dissect(buffer, index, packet, parent)

  -- Mvp: BinaryS
  index, mvp = miax_pearloptions_expressorders_meo_v2_2_b.mvp.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrc4U
  index, price = miax_pearloptions_expressorders_meo_v2_2_b.price.dissect(buffer, index, packet, parent)

  -- Size: BinaryU
  index, size = miax_pearloptions_expressorders_meo_v2_2_b.size.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = miax_pearloptions_expressorders_meo_v2_2_b.side.dissect(buffer, index, packet, parent)

  -- Open Close: Alphanumeric
  index, open_close = miax_pearloptions_expressorders_meo_v2_2_b.open_close.dissect(buffer, index, packet, parent)

  -- Covered Uncovered: Alphanumeric
  index, covered_uncovered = miax_pearloptions_expressorders_meo_v2_2_b.covered_uncovered.dissect(buffer, index, packet, parent)

  -- Clearing Account: Alphanumeric
  index, clearing_account = miax_pearloptions_expressorders_meo_v2_2_b.clearing_account.dissect(buffer, index, packet, parent)

  -- Cmta: BinaryU
  index, cmta = miax_pearloptions_expressorders_meo_v2_2_b.cmta.dissect(buffer, index, packet, parent)

  -- Account: Alphanumeric
  index, account = miax_pearloptions_expressorders_meo_v2_2_b.account.dissect(buffer, index, packet, parent)

  -- Additional Text: Alphanumeric
  index, additional_text = miax_pearloptions_expressorders_meo_v2_2_b.additional_text.dissect(buffer, index, packet, parent)

  -- Slap Codes: Struct of 8 fields
  index, slap_codes = miax_pearloptions_expressorders_meo_v2_2_b.slap_codes.dissect(buffer, index, packet, parent)

  -- Reserved 1: 1 Byte
  if show.padding then
    index, reserved_1 = miax_pearloptions_expressorders_meo_v2_2_b.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + miax_pearloptions_expressorders_meo_v2_2_b.reserved_1.size
  end

  return index
end

-- Dissect: Auto Replace Order
miax_pearloptions_expressorders_meo_v2_2_b.auto_replace_order.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.auto_replace_order, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.auto_replace_order.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.auto_replace_order.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.auto_replace_order.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Liquidity Unit: Branch

miax_pearloptions_expressorders_meo_v2_2_b.liquidity_unit = {}

-- Size: Liquidity Unit
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_unit.size = 56

-- Dispatch: Liquidity Unit
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_unit.dispatch = {
  ["A"] = miax_pearloptions_expressorders_meo_v2_2_b.auto_replace_order.dissect,
  ["O"] = miax_pearloptions_expressorders_meo_v2_2_b.standard_order_new.dissect,
  ["R"] = miax_pearloptions_expressorders_meo_v2_2_b.standard_order_cancel_replace.dissect,
  ["C"] = miax_pearloptions_expressorders_meo_v2_2_b.standard_order_cancel.dissect,
}

-- Dissect: Liquidity Unit
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_unit.dissect = function(buffer, offset, packet, parent, liquidity_unit_type)
  local dissect = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_unit.dispatch[liquidity_unit_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Dissect Liquidity Unit Bytes
  return miax_pearloptions_expressorders_meo_v2_2_b.liquidity_unit_bytes.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Liquidity Units: 1 to 25 single-side Order, cancel or replace

miax_pearloptions_expressorders_meo_v2_2_b.liquidity_units = {}

-- Size: Liquidity Units
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_units.size =
  miax_pearloptions_expressorders_meo_v2_2_b.liquidity_unit_type.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.liquidity_unit.size

-- Display: Liquidity Units
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_units.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Liquidity Units
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_units.fields = function(buffer, offset, packet, parent, liquidity_units_index)
  local index = offset

  -- Implicit Liquidity Units Index
  if liquidity_units_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.liquidity_units_index, liquidity_units_index)
    tree.set_generated(iteration)
  end

  -- Liquidity Unit Type: Alphanumeric
  index, liquidity_unit_type = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_unit_type.dissect(buffer, index, packet, parent)

  -- Liquidity Unit: Runtime Type with 5 branches
  index = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_unit.dissect(buffer, index, packet, parent, liquidity_unit_type)

  return index
end

-- Dissect: Liquidity Units
miax_pearloptions_expressorders_meo_v2_2_b.liquidity_units.dissect = function(buffer, offset, packet, parent, liquidity_units_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.liquidity_units, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_units.fields(buffer, offset, packet, parent, liquidity_units_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_units.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.liquidity_units.fields(buffer, offset, packet, parent, liquidity_units_index)
  end
end

-----------------------------------------------------------------------
-- Bulk Liquidity Message: Firms can use this message format to send up to 25 orders, cancels or
-- cancel replaces. The orders are processed in the sequence according to their position in the
-- message

miax_pearloptions_expressorders_meo_v2_2_b.bulk_liquidity_message = {}

-- Calculate size of: Bulk Liquidity Message
miax_pearloptions_expressorders_meo_v2_2_b.bulk_liquidity_message.size = function(buffer, offset)
  local index = 0

  index = index + miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.size

  index = index + miax_pearloptions_expressorders_meo_v2_2_b.client_send_time.size

  index = index + miax_pearloptions_expressorders_meo_v2_2_b.liquidity_unit_count.size

  index = index + miax_pearloptions_expressorders_meo_v2_2_b.reserved_4.size

  -- Calculate field size from count
  local liquidity_units_count = buffer(offset + index - 5, 1):uint()
  index = index + liquidity_units_count * 57

  return index
end

-- Display: Bulk Liquidity Message
miax_pearloptions_expressorders_meo_v2_2_b.bulk_liquidity_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bulk Liquidity Message
miax_pearloptions_expressorders_meo_v2_2_b.bulk_liquidity_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.dissect(buffer, index, packet, parent)

  -- Client Send Time: TimeStamp
  index, client_send_time = miax_pearloptions_expressorders_meo_v2_2_b.client_send_time.dissect(buffer, index, packet, parent)

  -- Liquidity Unit Count: BinaryU
  index, liquidity_unit_count = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_unit_count.dissect(buffer, index, packet, parent)

  -- Reserved 4: BinaryU
  if show.padding then
    index, reserved_4 = miax_pearloptions_expressorders_meo_v2_2_b.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + miax_pearloptions_expressorders_meo_v2_2_b.reserved_4.size
  end

  -- Repeating: Liquidity Units
  for liquidity_units_index = 1, liquidity_unit_count do
    index, liquidity_units = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_units.dissect(buffer, index, packet, parent, liquidity_units_index)
  end

  return index
end

-- Dissect: Bulk Liquidity Message
miax_pearloptions_expressorders_meo_v2_2_b.bulk_liquidity_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.bulk_liquidity_message, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.bulk_liquidity_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.bulk_liquidity_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.bulk_liquidity_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Self Trade Protection Designation Response: Pearl uses this format to respond to the firm
-- assignment request

miax_pearloptions_expressorders_meo_v2_2_b.self_trade_protection_designation_response = {}

-- Size: Self Trade Protection Designation Response
miax_pearloptions_expressorders_meo_v2_2_b.self_trade_protection_designation_response.size =
  miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.mpid.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.self_trade_protection_status.size

-- Display: Self Trade Protection Designation Response
miax_pearloptions_expressorders_meo_v2_2_b.self_trade_protection_designation_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Self Trade Protection Designation Response
miax_pearloptions_expressorders_meo_v2_2_b.self_trade_protection_designation_response.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_pearloptions_expressorders_meo_v2_2_b.mpid.dissect(buffer, index, packet, parent)

  -- Self Trade Protection Status: Alphanumeric
  index, self_trade_protection_status = miax_pearloptions_expressorders_meo_v2_2_b.self_trade_protection_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Self Trade Protection Designation Response
miax_pearloptions_expressorders_meo_v2_2_b.self_trade_protection_designation_response.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.self_trade_protection_designation_response, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.self_trade_protection_designation_response.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.self_trade_protection_designation_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.self_trade_protection_designation_response.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Self Trade Protection Designation Request: Firms can use this message format to communicate to
-- Pearl which of their EEM MPIDs are designated for self-trade protection

miax_pearloptions_expressorders_meo_v2_2_b.self_trade_protection_designation_request = {}

-- Size: Self Trade Protection Designation Request
miax_pearloptions_expressorders_meo_v2_2_b.self_trade_protection_designation_request.size =
  miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.mpid.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.action.size

-- Display: Self Trade Protection Designation Request
miax_pearloptions_expressorders_meo_v2_2_b.self_trade_protection_designation_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Self Trade Protection Designation Request
miax_pearloptions_expressorders_meo_v2_2_b.self_trade_protection_designation_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_pearloptions_expressorders_meo_v2_2_b.mpid.dissect(buffer, index, packet, parent)

  -- Action: Alphanumeric
  index, action = miax_pearloptions_expressorders_meo_v2_2_b.action.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Self Trade Protection Designation Request
miax_pearloptions_expressorders_meo_v2_2_b.self_trade_protection_designation_request.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.self_trade_protection_designation_request, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.self_trade_protection_designation_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.self_trade_protection_designation_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.self_trade_protection_designation_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Series Assignment Response: Pearl uses this format to respond to the firm assignment request

miax_pearloptions_expressorders_meo_v2_2_b.series_assignment_response = {}

-- Size: Series Assignment Response
miax_pearloptions_expressorders_meo_v2_2_b.series_assignment_response.size =
  miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.mpid.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.assignment_settings_status.size

-- Display: Series Assignment Response
miax_pearloptions_expressorders_meo_v2_2_b.series_assignment_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Series Assignment Response
miax_pearloptions_expressorders_meo_v2_2_b.series_assignment_response.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_pearloptions_expressorders_meo_v2_2_b.mpid.dissect(buffer, index, packet, parent)

  -- Assignment Settings Status: Alphanumeric
  index, assignment_settings_status = miax_pearloptions_expressorders_meo_v2_2_b.assignment_settings_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Series Assignment Response
miax_pearloptions_expressorders_meo_v2_2_b.series_assignment_response.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.series_assignment_response, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.series_assignment_response.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.series_assignment_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.series_assignment_response.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Series Assignment Request: Market Making firms can use this message format to communicate to
-- Pearl which of their MM MPIDs is assigned or unassigned in a product

miax_pearloptions_expressorders_meo_v2_2_b.series_assignment_request = {}

-- Size: Series Assignment Request
miax_pearloptions_expressorders_meo_v2_2_b.series_assignment_request.size =
  miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.mpid.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.product_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.action.size

-- Display: Series Assignment Request
miax_pearloptions_expressorders_meo_v2_2_b.series_assignment_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Series Assignment Request
miax_pearloptions_expressorders_meo_v2_2_b.series_assignment_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_pearloptions_expressorders_meo_v2_2_b.mpid.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_pearloptions_expressorders_meo_v2_2_b.product_id.dissect(buffer, index, packet, parent)

  -- Action: Alphanumeric
  index, action = miax_pearloptions_expressorders_meo_v2_2_b.action.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Series Assignment Request
miax_pearloptions_expressorders_meo_v2_2_b.series_assignment_request.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.series_assignment_request, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.series_assignment_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.series_assignment_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.series_assignment_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Arm 2 Underlying Level Protection Settings Update Response: Pearl uses this format to respond to
-- the firm with a status of their ARM2 Underlying level protection Settings Update Request

miax_pearloptions_expressorders_meo_v2_2_b.arm_2_underlying_level_protection_settings_update_response = {}

-- Size: Arm 2 Underlying Level Protection Settings Update Response
miax_pearloptions_expressorders_meo_v2_2_b.arm_2_underlying_level_protection_settings_update_response.size =
  miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.mpid.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.underlying_symbol.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.arm_2_settings_update_status.size

-- Display: Arm 2 Underlying Level Protection Settings Update Response
miax_pearloptions_expressorders_meo_v2_2_b.arm_2_underlying_level_protection_settings_update_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Arm 2 Underlying Level Protection Settings Update Response
miax_pearloptions_expressorders_meo_v2_2_b.arm_2_underlying_level_protection_settings_update_response.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_pearloptions_expressorders_meo_v2_2_b.mpid.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_pearloptions_expressorders_meo_v2_2_b.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Arm 2 Settings Update Status: Alphanumeric
  index, arm_2_settings_update_status = miax_pearloptions_expressorders_meo_v2_2_b.arm_2_settings_update_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Arm 2 Underlying Level Protection Settings Update Response
miax_pearloptions_expressorders_meo_v2_2_b.arm_2_underlying_level_protection_settings_update_response.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.arm_2_underlying_level_protection_settings_update_response, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.arm_2_underlying_level_protection_settings_update_response.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.arm_2_underlying_level_protection_settings_update_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.arm_2_underlying_level_protection_settings_update_response.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Arm 2 Underlying Level Protection Settings Update Request: Firms can use this message format to
-- set up their ARM2 Underlying Level protection settings for each session. Changes to these
-- settings can be made throughout the day

miax_pearloptions_expressorders_meo_v2_2_b.arm_2_underlying_level_protection_settings_update_request = {}

-- Size: Arm 2 Underlying Level Protection Settings Update Request
miax_pearloptions_expressorders_meo_v2_2_b.arm_2_underlying_level_protection_settings_update_request.size =
  miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.mpid.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.action.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.underlying_symbol.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.arm_threshold_count.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.arm_2_counting_period.size

-- Display: Arm 2 Underlying Level Protection Settings Update Request
miax_pearloptions_expressorders_meo_v2_2_b.arm_2_underlying_level_protection_settings_update_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Arm 2 Underlying Level Protection Settings Update Request
miax_pearloptions_expressorders_meo_v2_2_b.arm_2_underlying_level_protection_settings_update_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_pearloptions_expressorders_meo_v2_2_b.mpid.dissect(buffer, index, packet, parent)

  -- Action: Alphanumeric
  index, action = miax_pearloptions_expressorders_meo_v2_2_b.action.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_pearloptions_expressorders_meo_v2_2_b.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Arm Threshold Count: Binary4U
  index, arm_threshold_count = miax_pearloptions_expressorders_meo_v2_2_b.arm_threshold_count.dissect(buffer, index, packet, parent)

  -- Arm 2 Counting Period: Binary4U
  index, arm_2_counting_period = miax_pearloptions_expressorders_meo_v2_2_b.arm_2_counting_period.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Arm 2 Underlying Level Protection Settings Update Request
miax_pearloptions_expressorders_meo_v2_2_b.arm_2_underlying_level_protection_settings_update_request.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.arm_2_underlying_level_protection_settings_update_request, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.arm_2_underlying_level_protection_settings_update_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.arm_2_underlying_level_protection_settings_update_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.arm_2_underlying_level_protection_settings_update_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Arm Settings Update Response: Pearl uses this format to respond to the firm with a status of
-- their ARM protection settings request

miax_pearloptions_expressorders_meo_v2_2_b.arm_settings_update_response = {}

-- Size: Arm Settings Update Response
miax_pearloptions_expressorders_meo_v2_2_b.arm_settings_update_response.size =
  miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.mpid.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.underlying_symbol.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.arm_settings_update_status.size

-- Display: Arm Settings Update Response
miax_pearloptions_expressorders_meo_v2_2_b.arm_settings_update_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Arm Settings Update Response
miax_pearloptions_expressorders_meo_v2_2_b.arm_settings_update_response.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_pearloptions_expressorders_meo_v2_2_b.mpid.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_pearloptions_expressorders_meo_v2_2_b.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Arm Settings Update Status: Alphanumeric
  index, arm_settings_update_status = miax_pearloptions_expressorders_meo_v2_2_b.arm_settings_update_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Arm Settings Update Response
miax_pearloptions_expressorders_meo_v2_2_b.arm_settings_update_response.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.arm_settings_update_response, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.arm_settings_update_response.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.arm_settings_update_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.arm_settings_update_response.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Arm Settings Update Request: Firms can use this message format to set up their ARM protection
-- settings for each session. Changes to these settings can be made throughout the day

miax_pearloptions_expressorders_meo_v2_2_b.arm_settings_update_request = {}

-- Size: Arm Settings Update Request
miax_pearloptions_expressorders_meo_v2_2_b.arm_settings_update_request.size =
  miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.mpid.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.action.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.underlying_symbol.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.allowable_engagement_percentage.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.counting_period.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.market_maker_origin_multiplier.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.away_market_maker_origin_multiplier.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.broker_dealer_origin_multiplier.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.firm_origin_multiplier.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.priority_customer_origin_multiplier.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.non_priority_customer_origin_multiplier.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.reserved_16.size

-- Display: Arm Settings Update Request
miax_pearloptions_expressorders_meo_v2_2_b.arm_settings_update_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Arm Settings Update Request
miax_pearloptions_expressorders_meo_v2_2_b.arm_settings_update_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_pearloptions_expressorders_meo_v2_2_b.mpid.dissect(buffer, index, packet, parent)

  -- Action: Alphanumeric
  index, action = miax_pearloptions_expressorders_meo_v2_2_b.action.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_pearloptions_expressorders_meo_v2_2_b.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Allowable Engagement Percentage: BinaryU
  index, allowable_engagement_percentage = miax_pearloptions_expressorders_meo_v2_2_b.allowable_engagement_percentage.dissect(buffer, index, packet, parent)

  -- Counting Period: BinaryU
  index, counting_period = miax_pearloptions_expressorders_meo_v2_2_b.counting_period.dissect(buffer, index, packet, parent)

  -- Market Maker Origin Multiplier: BinaryU
  index, market_maker_origin_multiplier = miax_pearloptions_expressorders_meo_v2_2_b.market_maker_origin_multiplier.dissect(buffer, index, packet, parent)

  -- Away Market Maker Origin Multiplier: BinaryU
  index, away_market_maker_origin_multiplier = miax_pearloptions_expressorders_meo_v2_2_b.away_market_maker_origin_multiplier.dissect(buffer, index, packet, parent)

  -- Broker Dealer Origin Multiplier: BinaryU
  index, broker_dealer_origin_multiplier = miax_pearloptions_expressorders_meo_v2_2_b.broker_dealer_origin_multiplier.dissect(buffer, index, packet, parent)

  -- Firm Origin Multiplier: BinaryU
  index, firm_origin_multiplier = miax_pearloptions_expressorders_meo_v2_2_b.firm_origin_multiplier.dissect(buffer, index, packet, parent)

  -- Priority Customer Origin Multiplier: BinaryU
  index, priority_customer_origin_multiplier = miax_pearloptions_expressorders_meo_v2_2_b.priority_customer_origin_multiplier.dissect(buffer, index, packet, parent)

  -- Non Priority Customer Origin Multiplier: BinaryU
  index, non_priority_customer_origin_multiplier = miax_pearloptions_expressorders_meo_v2_2_b.non_priority_customer_origin_multiplier.dissect(buffer, index, packet, parent)

  -- Reserved 16: BinaryU
  if show.padding then
    index, reserved_16 = miax_pearloptions_expressorders_meo_v2_2_b.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + miax_pearloptions_expressorders_meo_v2_2_b.reserved_16.size
  end

  return index
end

-- Dissect: Arm Settings Update Request
miax_pearloptions_expressorders_meo_v2_2_b.arm_settings_update_request.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.arm_settings_update_request, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.arm_settings_update_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.arm_settings_update_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.arm_settings_update_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Unsequenced Message: Branch

miax_pearloptions_expressorders_meo_v2_2_b.unsequenced_message = {}

-- Dispatch: Unsequenced Message
miax_pearloptions_expressorders_meo_v2_2_b.unsequenced_message.dispatch = {
  ["RS"] = miax_pearloptions_expressorders_meo_v2_2_b.arm_settings_update_request.dissect,
  ["AA"] = miax_pearloptions_expressorders_meo_v2_2_b.arm_settings_update_response.dissect,
  ["2S"] = miax_pearloptions_expressorders_meo_v2_2_b.arm_2_underlying_level_protection_settings_update_request.dissect,
  ["2R"] = miax_pearloptions_expressorders_meo_v2_2_b.arm_2_underlying_level_protection_settings_update_response.dissect,
  ["SA"] = miax_pearloptions_expressorders_meo_v2_2_b.series_assignment_request.dissect,
  ["AR"] = miax_pearloptions_expressorders_meo_v2_2_b.series_assignment_response.dissect,
  ["SP"] = miax_pearloptions_expressorders_meo_v2_2_b.self_trade_protection_designation_request.dissect,
  ["SR"] = miax_pearloptions_expressorders_meo_v2_2_b.self_trade_protection_designation_response.dissect,
  ["lm"] = miax_pearloptions_expressorders_meo_v2_2_b.bulk_liquidity_message.dissect,
  ["LR"] = miax_pearloptions_expressorders_meo_v2_2_b.bulk_liquidity_message_response.dissect,
  ["xq"] = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_mass_cancel_request.dissect,
  ["XR"] = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_mass_cancel_response.dissect,
  ["P1"] = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_protection_reset_request.dissect,
  ["PR"] = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_protection_reset_response.dissect,
  ["SS"] = miax_pearloptions_expressorders_meo_v2_2_b.single_side_liquidity_protection_reset_request.dissect,
  ["ST"] = miax_pearloptions_expressorders_meo_v2_2_b.single_side_liquidity_protection_reset_response.dissect,
  ["QP"] = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_protection_trigger_notification.dissect,
  ["SL"] = miax_pearloptions_expressorders_meo_v2_2_b.slap_protection_trigger_notification.dissect,
  ["ON"] = miax_pearloptions_expressorders_meo_v2_2_b.order_notification.dissect,
  ["DD"] = miax_pearloptions_expressorders_meo_v2_2_b.done_for_the_day_notification.dissect,
  ["XN"] = miax_pearloptions_expressorders_meo_v2_2_b.cancel_notification.dissect,
}

-- Dissect: Unsequenced Message
miax_pearloptions_expressorders_meo_v2_2_b.unsequenced_message.dissect = function(buffer, offset, packet, parent, unsequenced_message_type)
  local dissect = miax_pearloptions_expressorders_meo_v2_2_b.unsequenced_message.dispatch[unsequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Unsequenced Data Packet: Each unsequenced data packet carries one unsequenced message from the
-- higher-level protocol

miax_pearloptions_expressorders_meo_v2_2_b.unsequenced_data_packet = {}

-- Read runtime size of: Unsequenced Data Packet
miax_pearloptions_expressorders_meo_v2_2_b.unsequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 3, 2):le_uint()

  return sesm_packet_length - 1
end

-- Display: Unsequenced Data Packet
miax_pearloptions_expressorders_meo_v2_2_b.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
miax_pearloptions_expressorders_meo_v2_2_b.unsequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local index = offset

  -- Unsequenced Message Type: 2 Byte Ascii String Enum with 21 values
  index, unsequenced_message_type = miax_pearloptions_expressorders_meo_v2_2_b.unsequenced_message_type.dissect(buffer, index, packet, parent)

  -- Unsequenced Message: Runtime Type with 21 branches
  index = miax_pearloptions_expressorders_meo_v2_2_b.unsequenced_message.dissect(buffer, index, packet, parent, unsequenced_message_type)

  return index
end

-- Dissect: Unsequenced Data Packet
miax_pearloptions_expressorders_meo_v2_2_b.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local size_of_unsequenced_data_packet = miax_pearloptions_expressorders_meo_v2_2_b.unsequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_unsequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.unsequenced_data_packet, buffer(offset, 0))
    local current = miax_pearloptions_expressorders_meo_v2_2_b.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
    tree.set_len(parent, size_of_unsequenced_data_packet)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.unsequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    miax_pearloptions_expressorders_meo_v2_2_b.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)

    return index
  end
end

-----------------------------------------------------------------------
-- Execution Notification: This message format will be used to notify the firms of executions of
-- their orders

miax_pearloptions_expressorders_meo_v2_2_b.execution_notification = {}

-- Size: Execution Notification
miax_pearloptions_expressorders_meo_v2_2_b.execution_notification.size =
  miax_pearloptions_expressorders_meo_v2_2_b.notification_time.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.mpid.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.product_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.liquidity_type.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.client_order_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.bulk_order_index.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.trade_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.execution_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.trade_status.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.last_price.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.side.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.last_size.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.liquidity_indicator.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.reserved_15.size

-- Display: Execution Notification
miax_pearloptions_expressorders_meo_v2_2_b.execution_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Notification
miax_pearloptions_expressorders_meo_v2_2_b.execution_notification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Notification Time: NanoTime
  index, notification_time = miax_pearloptions_expressorders_meo_v2_2_b.notification_time.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_pearloptions_expressorders_meo_v2_2_b.mpid.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_pearloptions_expressorders_meo_v2_2_b.product_id.dissect(buffer, index, packet, parent)

  -- Liquidity Type: Alphanumeric
  index, liquidity_type = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_type.dissect(buffer, index, packet, parent)

  -- Client Message Id: BinaryU
  index, client_message_id = miax_pearloptions_expressorders_meo_v2_2_b.client_message_id.dissect(buffer, index, packet, parent)

  -- Client Order Id: BinaryU
  index, client_order_id = miax_pearloptions_expressorders_meo_v2_2_b.client_order_id.dissect(buffer, index, packet, parent)

  -- Bulk Order Index: BinaryU
  index, bulk_order_index = miax_pearloptions_expressorders_meo_v2_2_b.bulk_order_index.dissect(buffer, index, packet, parent)

  -- Trade Id: BinaryU
  index, trade_id = miax_pearloptions_expressorders_meo_v2_2_b.trade_id.dissect(buffer, index, packet, parent)

  -- Execution Id: BinaryU
  index, execution_id = miax_pearloptions_expressorders_meo_v2_2_b.execution_id.dissect(buffer, index, packet, parent)

  -- Trade Status: Alphanumeric
  index, trade_status = miax_pearloptions_expressorders_meo_v2_2_b.trade_status.dissect(buffer, index, packet, parent)

  -- Last Price: BinaryPrc4U
  index, last_price = miax_pearloptions_expressorders_meo_v2_2_b.last_price.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = miax_pearloptions_expressorders_meo_v2_2_b.side.dissect(buffer, index, packet, parent)

  -- Last Size: BinaryU
  index, last_size = miax_pearloptions_expressorders_meo_v2_2_b.last_size.dissect(buffer, index, packet, parent)

  -- Liquidity Indicator: Alphanumeric
  index, liquidity_indicator = miax_pearloptions_expressorders_meo_v2_2_b.liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Reserved 15: BinaryU
  if show.padding then
    index, reserved_15 = miax_pearloptions_expressorders_meo_v2_2_b.reserved_15.dissect(buffer, index, packet, parent)
  else
    index = index + miax_pearloptions_expressorders_meo_v2_2_b.reserved_15.size
  end

  return index
end

-- Dissect: Execution Notification
miax_pearloptions_expressorders_meo_v2_2_b.execution_notification.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.execution_notification, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.execution_notification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.execution_notification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.execution_notification.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Arm 2 Firm Level Protection Notification: This message format will be used to notify firms about
-- ARM2 Firm Level protection events

miax_pearloptions_expressorders_meo_v2_2_b.arm_2_firm_level_protection_notification = {}

-- Size: Arm 2 Firm Level Protection Notification
miax_pearloptions_expressorders_meo_v2_2_b.arm_2_firm_level_protection_notification.size =
  miax_pearloptions_expressorders_meo_v2_2_b.notification_time.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.arm_threshold_count.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.arm_2_counting_period.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.notification_type.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.reserved_16.size

-- Display: Arm 2 Firm Level Protection Notification
miax_pearloptions_expressorders_meo_v2_2_b.arm_2_firm_level_protection_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Arm 2 Firm Level Protection Notification
miax_pearloptions_expressorders_meo_v2_2_b.arm_2_firm_level_protection_notification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Notification Time: NanoTime
  index, notification_time = miax_pearloptions_expressorders_meo_v2_2_b.notification_time.dissect(buffer, index, packet, parent)

  -- Arm Threshold Count: Binary4U
  index, arm_threshold_count = miax_pearloptions_expressorders_meo_v2_2_b.arm_threshold_count.dissect(buffer, index, packet, parent)

  -- Arm 2 Counting Period: Binary4U
  index, arm_2_counting_period = miax_pearloptions_expressorders_meo_v2_2_b.arm_2_counting_period.dissect(buffer, index, packet, parent)

  -- Notification Type: Alphanumeric
  index, notification_type = miax_pearloptions_expressorders_meo_v2_2_b.notification_type.dissect(buffer, index, packet, parent)

  -- Reserved 16: BinaryU
  if show.padding then
    index, reserved_16 = miax_pearloptions_expressorders_meo_v2_2_b.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + miax_pearloptions_expressorders_meo_v2_2_b.reserved_16.size
  end

  return index
end

-- Dissect: Arm 2 Firm Level Protection Notification
miax_pearloptions_expressorders_meo_v2_2_b.arm_2_firm_level_protection_notification.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.arm_2_firm_level_protection_notification, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.arm_2_firm_level_protection_notification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.arm_2_firm_level_protection_notification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.arm_2_firm_level_protection_notification.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Arm 2 Underlying Level Protection Notification: This message format will be used to notify firms
-- about ARM2 Underlying Level protection events

miax_pearloptions_expressorders_meo_v2_2_b.arm_2_underlying_level_protection_notification = {}

-- Size: Arm 2 Underlying Level Protection Notification
miax_pearloptions_expressorders_meo_v2_2_b.arm_2_underlying_level_protection_notification.size =
  miax_pearloptions_expressorders_meo_v2_2_b.notification_time.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.mpid.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.underlying_symbol.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.notification_type.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.arm_threshold_count.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.arm_2_counting_period.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.reserved_16.size

-- Display: Arm 2 Underlying Level Protection Notification
miax_pearloptions_expressorders_meo_v2_2_b.arm_2_underlying_level_protection_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Arm 2 Underlying Level Protection Notification
miax_pearloptions_expressorders_meo_v2_2_b.arm_2_underlying_level_protection_notification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Notification Time: NanoTime
  index, notification_time = miax_pearloptions_expressorders_meo_v2_2_b.notification_time.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_pearloptions_expressorders_meo_v2_2_b.mpid.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_pearloptions_expressorders_meo_v2_2_b.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Notification Type: Alphanumeric
  index, notification_type = miax_pearloptions_expressorders_meo_v2_2_b.notification_type.dissect(buffer, index, packet, parent)

  -- Arm Threshold Count: Binary4U
  index, arm_threshold_count = miax_pearloptions_expressorders_meo_v2_2_b.arm_threshold_count.dissect(buffer, index, packet, parent)

  -- Arm 2 Counting Period: Binary4U
  index, arm_2_counting_period = miax_pearloptions_expressorders_meo_v2_2_b.arm_2_counting_period.dissect(buffer, index, packet, parent)

  -- Reserved 16: BinaryU
  if show.padding then
    index, reserved_16 = miax_pearloptions_expressorders_meo_v2_2_b.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + miax_pearloptions_expressorders_meo_v2_2_b.reserved_16.size
  end

  return index
end

-- Dissect: Arm 2 Underlying Level Protection Notification
miax_pearloptions_expressorders_meo_v2_2_b.arm_2_underlying_level_protection_notification.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.arm_2_underlying_level_protection_notification, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.arm_2_underlying_level_protection_notification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.arm_2_underlying_level_protection_notification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.arm_2_underlying_level_protection_notification.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Single Side Liquidity Protection Trigger Notification: This message format will be used to notify
-- firms when a Single Side Liquidity Protection is triggered for an Option

miax_pearloptions_expressorders_meo_v2_2_b.single_side_liquidity_protection_trigger_notification = {}

-- Size: Single Side Liquidity Protection Trigger Notification
miax_pearloptions_expressorders_meo_v2_2_b.single_side_liquidity_protection_trigger_notification.size =
  miax_pearloptions_expressorders_meo_v2_2_b.notification_time.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.mpid.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.product_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.side.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.triggering_client_message_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.triggering_bulk_order_index.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.reserved_4.size

-- Display: Single Side Liquidity Protection Trigger Notification
miax_pearloptions_expressorders_meo_v2_2_b.single_side_liquidity_protection_trigger_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Single Side Liquidity Protection Trigger Notification
miax_pearloptions_expressorders_meo_v2_2_b.single_side_liquidity_protection_trigger_notification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Notification Time: NanoTime
  index, notification_time = miax_pearloptions_expressorders_meo_v2_2_b.notification_time.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_pearloptions_expressorders_meo_v2_2_b.mpid.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_pearloptions_expressorders_meo_v2_2_b.product_id.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = miax_pearloptions_expressorders_meo_v2_2_b.side.dissect(buffer, index, packet, parent)

  -- Triggering Client Message Id: BinaryU
  index, triggering_client_message_id = miax_pearloptions_expressorders_meo_v2_2_b.triggering_client_message_id.dissect(buffer, index, packet, parent)

  -- Triggering Bulk Order Index: BinaryU
  index, triggering_bulk_order_index = miax_pearloptions_expressorders_meo_v2_2_b.triggering_bulk_order_index.dissect(buffer, index, packet, parent)

  -- Reserved 4: BinaryU
  if show.padding then
    index, reserved_4 = miax_pearloptions_expressorders_meo_v2_2_b.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + miax_pearloptions_expressorders_meo_v2_2_b.reserved_4.size
  end

  return index
end

-- Dissect: Single Side Liquidity Protection Trigger Notification
miax_pearloptions_expressorders_meo_v2_2_b.single_side_liquidity_protection_trigger_notification.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.single_side_liquidity_protection_trigger_notification, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.single_side_liquidity_protection_trigger_notification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.single_side_liquidity_protection_trigger_notification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.single_side_liquidity_protection_trigger_notification.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Arm 2 Underlying Level Protection Settings Notification: This message format will be used to
-- notify firms of their ARM2 Underlying Level protection settings

miax_pearloptions_expressorders_meo_v2_2_b.arm_2_underlying_level_protection_settings_notification = {}

-- Size: Arm 2 Underlying Level Protection Settings Notification
miax_pearloptions_expressorders_meo_v2_2_b.arm_2_underlying_level_protection_settings_notification.size =
  miax_pearloptions_expressorders_meo_v2_2_b.notification_time.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.mpid.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.action.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.underlying_symbol.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.arm_threshold_count.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.arm_2_counting_period.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.reserved_16.size

-- Display: Arm 2 Underlying Level Protection Settings Notification
miax_pearloptions_expressorders_meo_v2_2_b.arm_2_underlying_level_protection_settings_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Arm 2 Underlying Level Protection Settings Notification
miax_pearloptions_expressorders_meo_v2_2_b.arm_2_underlying_level_protection_settings_notification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Notification Time: NanoTime
  index, notification_time = miax_pearloptions_expressorders_meo_v2_2_b.notification_time.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_pearloptions_expressorders_meo_v2_2_b.mpid.dissect(buffer, index, packet, parent)

  -- Action: Alphanumeric
  index, action = miax_pearloptions_expressorders_meo_v2_2_b.action.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_pearloptions_expressorders_meo_v2_2_b.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Arm Threshold Count: Binary4U
  index, arm_threshold_count = miax_pearloptions_expressorders_meo_v2_2_b.arm_threshold_count.dissect(buffer, index, packet, parent)

  -- Arm 2 Counting Period: Binary4U
  index, arm_2_counting_period = miax_pearloptions_expressorders_meo_v2_2_b.arm_2_counting_period.dissect(buffer, index, packet, parent)

  -- Reserved 16: BinaryU
  if show.padding then
    index, reserved_16 = miax_pearloptions_expressorders_meo_v2_2_b.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + miax_pearloptions_expressorders_meo_v2_2_b.reserved_16.size
  end

  return index
end

-- Dissect: Arm 2 Underlying Level Protection Settings Notification
miax_pearloptions_expressorders_meo_v2_2_b.arm_2_underlying_level_protection_settings_notification.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.arm_2_underlying_level_protection_settings_notification, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.arm_2_underlying_level_protection_settings_notification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.arm_2_underlying_level_protection_settings_notification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.arm_2_underlying_level_protection_settings_notification.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Arm Protection Settings Notification: This message format will be used to notify firms of their
-- ARM settings

miax_pearloptions_expressorders_meo_v2_2_b.arm_protection_settings_notification = {}

-- Size: Arm Protection Settings Notification
miax_pearloptions_expressorders_meo_v2_2_b.arm_protection_settings_notification.size =
  miax_pearloptions_expressorders_meo_v2_2_b.notification_time.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.mpid.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.underlying_symbol.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.allowable_engagement_percentage.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.counting_period.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.action.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.source.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.market_maker_origin_multiplier.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.away_market_maker_origin_multiplier.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.broker_dealer_origin_multiplier.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.firm_origin_multiplier.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.priority_customer_origin_multiplier.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.non_priority_customer_origin_multiplier.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.reserved_16.size

-- Display: Arm Protection Settings Notification
miax_pearloptions_expressorders_meo_v2_2_b.arm_protection_settings_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Arm Protection Settings Notification
miax_pearloptions_expressorders_meo_v2_2_b.arm_protection_settings_notification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Notification Time: NanoTime
  index, notification_time = miax_pearloptions_expressorders_meo_v2_2_b.notification_time.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_pearloptions_expressorders_meo_v2_2_b.mpid.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_pearloptions_expressorders_meo_v2_2_b.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Allowable Engagement Percentage: BinaryU
  index, allowable_engagement_percentage = miax_pearloptions_expressorders_meo_v2_2_b.allowable_engagement_percentage.dissect(buffer, index, packet, parent)

  -- Counting Period: BinaryU
  index, counting_period = miax_pearloptions_expressorders_meo_v2_2_b.counting_period.dissect(buffer, index, packet, parent)

  -- Action: Alphanumeric
  index, action = miax_pearloptions_expressorders_meo_v2_2_b.action.dissect(buffer, index, packet, parent)

  -- Source: Alphanumeric
  index, source = miax_pearloptions_expressorders_meo_v2_2_b.source.dissect(buffer, index, packet, parent)

  -- Market Maker Origin Multiplier: BinaryU
  index, market_maker_origin_multiplier = miax_pearloptions_expressorders_meo_v2_2_b.market_maker_origin_multiplier.dissect(buffer, index, packet, parent)

  -- Away Market Maker Origin Multiplier: BinaryU
  index, away_market_maker_origin_multiplier = miax_pearloptions_expressorders_meo_v2_2_b.away_market_maker_origin_multiplier.dissect(buffer, index, packet, parent)

  -- Broker Dealer Origin Multiplier: BinaryU
  index, broker_dealer_origin_multiplier = miax_pearloptions_expressorders_meo_v2_2_b.broker_dealer_origin_multiplier.dissect(buffer, index, packet, parent)

  -- Firm Origin Multiplier: BinaryU
  index, firm_origin_multiplier = miax_pearloptions_expressorders_meo_v2_2_b.firm_origin_multiplier.dissect(buffer, index, packet, parent)

  -- Priority Customer Origin Multiplier: BinaryU
  index, priority_customer_origin_multiplier = miax_pearloptions_expressorders_meo_v2_2_b.priority_customer_origin_multiplier.dissect(buffer, index, packet, parent)

  -- Non Priority Customer Origin Multiplier: BinaryU
  index, non_priority_customer_origin_multiplier = miax_pearloptions_expressorders_meo_v2_2_b.non_priority_customer_origin_multiplier.dissect(buffer, index, packet, parent)

  -- Reserved 16: BinaryU
  if show.padding then
    index, reserved_16 = miax_pearloptions_expressorders_meo_v2_2_b.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + miax_pearloptions_expressorders_meo_v2_2_b.reserved_16.size
  end

  return index
end

-- Dissect: Arm Protection Settings Notification
miax_pearloptions_expressorders_meo_v2_2_b.arm_protection_settings_notification.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.arm_protection_settings_notification, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.arm_protection_settings_notification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.arm_protection_settings_notification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.arm_protection_settings_notification.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Opening Width Relief Notification: This message format will be used to notify the firms if and
-- when Pearl grants relief from valid opening width parameters for Opening as specified by
-- regulatory circulars of Pearl

miax_pearloptions_expressorders_meo_v2_2_b.opening_width_relief_notification = {}

-- Size: Opening Width Relief Notification
miax_pearloptions_expressorders_meo_v2_2_b.opening_width_relief_notification.size =
  miax_pearloptions_expressorders_meo_v2_2_b.notification_time.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.underlying_symbol.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.relief_multiplier.size

-- Display: Opening Width Relief Notification
miax_pearloptions_expressorders_meo_v2_2_b.opening_width_relief_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Opening Width Relief Notification
miax_pearloptions_expressorders_meo_v2_2_b.opening_width_relief_notification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Notification Time: NanoTime
  index, notification_time = miax_pearloptions_expressorders_meo_v2_2_b.notification_time.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_pearloptions_expressorders_meo_v2_2_b.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Relief Multiplier: BinaryPrc4U
  index, relief_multiplier = miax_pearloptions_expressorders_meo_v2_2_b.relief_multiplier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Opening Width Relief Notification
miax_pearloptions_expressorders_meo_v2_2_b.opening_width_relief_notification.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.opening_width_relief_notification, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.opening_width_relief_notification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.opening_width_relief_notification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.opening_width_relief_notification.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Underlying Trading Status Notification: This message format will be used to notify the firms of
-- changes to the trading status of all the options of an underlying

miax_pearloptions_expressorders_meo_v2_2_b.underlying_trading_status_notification = {}

-- Size: Underlying Trading Status Notification
miax_pearloptions_expressorders_meo_v2_2_b.underlying_trading_status_notification.size =
  miax_pearloptions_expressorders_meo_v2_2_b.notification_time.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.underlying_symbol.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.trading_status.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.event_reason.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.expected_event_time.size

-- Display: Underlying Trading Status Notification
miax_pearloptions_expressorders_meo_v2_2_b.underlying_trading_status_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Underlying Trading Status Notification
miax_pearloptions_expressorders_meo_v2_2_b.underlying_trading_status_notification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Notification Time: NanoTime
  index, notification_time = miax_pearloptions_expressorders_meo_v2_2_b.notification_time.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_pearloptions_expressorders_meo_v2_2_b.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Trading Status: Alphanumeric
  index, trading_status = miax_pearloptions_expressorders_meo_v2_2_b.trading_status.dissect(buffer, index, packet, parent)

  -- Event Reason: Alphanumeric
  index, event_reason = miax_pearloptions_expressorders_meo_v2_2_b.event_reason.dissect(buffer, index, packet, parent)

  -- Expected Event Time: NanoTime
  index, expected_event_time = miax_pearloptions_expressorders_meo_v2_2_b.expected_event_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Underlying Trading Status Notification
miax_pearloptions_expressorders_meo_v2_2_b.underlying_trading_status_notification.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.underlying_trading_status_notification, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.underlying_trading_status_notification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.underlying_trading_status_notification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.underlying_trading_status_notification.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- System State Notification: This message format is used to notify the firms of the state changes
-- of the system. This is an exchange-wide notification and not a symbol or member-based
-- notification

miax_pearloptions_expressorders_meo_v2_2_b.system_state_notification = {}

-- Size: System State Notification
miax_pearloptions_expressorders_meo_v2_2_b.system_state_notification.size =
  miax_pearloptions_expressorders_meo_v2_2_b.notification_time.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.meo_version.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.session_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.system_status.size

-- Display: System State Notification
miax_pearloptions_expressorders_meo_v2_2_b.system_state_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System State Notification
miax_pearloptions_expressorders_meo_v2_2_b.system_state_notification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Notification Time: NanoTime
  index, notification_time = miax_pearloptions_expressorders_meo_v2_2_b.notification_time.dissect(buffer, index, packet, parent)

  -- Meo Version: Alphanumeric
  index, meo_version = miax_pearloptions_expressorders_meo_v2_2_b.meo_version.dissect(buffer, index, packet, parent)

  -- Session Id: BinaryU
  index, session_id = miax_pearloptions_expressorders_meo_v2_2_b.session_id.dissect(buffer, index, packet, parent)

  -- System Status: Alphanumeric
  index, system_status = miax_pearloptions_expressorders_meo_v2_2_b.system_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System State Notification
miax_pearloptions_expressorders_meo_v2_2_b.system_state_notification.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.system_state_notification, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.system_state_notification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.system_state_notification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.system_state_notification.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Series Update: This is the message format that will be used to disseminate all Option series
-- traded on Pearl for the current session on the cloud associated for this connection

miax_pearloptions_expressorders_meo_v2_2_b.series_update = {}

-- Size: Series Update
miax_pearloptions_expressorders_meo_v2_2_b.series_update.size =
  miax_pearloptions_expressorders_meo_v2_2_b.product_add_update_time.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.product_id.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.underlying_symbol.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.security_symbol.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.expiration_date.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.strike_price.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.call_or_put.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.opening_time.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.closing_time.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.restricted_option.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.long_term_option.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.active_on_pearl.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.pearl_bbo_posting_increment_indicator.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.order_acceptance_increment_indicator.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.opening_underlying_market_code.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.reserved_12.size

-- Display: Series Update
miax_pearloptions_expressorders_meo_v2_2_b.series_update.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Series Update
miax_pearloptions_expressorders_meo_v2_2_b.series_update.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Product Add Update Time: NanoTime
  index, product_add_update_time = miax_pearloptions_expressorders_meo_v2_2_b.product_add_update_time.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_pearloptions_expressorders_meo_v2_2_b.product_id.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_pearloptions_expressorders_meo_v2_2_b.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = miax_pearloptions_expressorders_meo_v2_2_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Expiration Date: Alphanumeric
  index, expiration_date = miax_pearloptions_expressorders_meo_v2_2_b.expiration_date.dissect(buffer, index, packet, parent)

  -- Strike Price: BinaryPrc4U
  index, strike_price = miax_pearloptions_expressorders_meo_v2_2_b.strike_price.dissect(buffer, index, packet, parent)

  -- Call Or Put: Alphanumeric
  index, call_or_put = miax_pearloptions_expressorders_meo_v2_2_b.call_or_put.dissect(buffer, index, packet, parent)

  -- Opening Time: Alphanumeric
  index, opening_time = miax_pearloptions_expressorders_meo_v2_2_b.opening_time.dissect(buffer, index, packet, parent)

  -- Closing Time: Alphanumeric
  index, closing_time = miax_pearloptions_expressorders_meo_v2_2_b.closing_time.dissect(buffer, index, packet, parent)

  -- Restricted Option: Alphanumeric
  index, restricted_option = miax_pearloptions_expressorders_meo_v2_2_b.restricted_option.dissect(buffer, index, packet, parent)

  -- Long Term Option: Alphanumeric
  index, long_term_option = miax_pearloptions_expressorders_meo_v2_2_b.long_term_option.dissect(buffer, index, packet, parent)

  -- Active On Pearl: Alphanumeric
  index, active_on_pearl = miax_pearloptions_expressorders_meo_v2_2_b.active_on_pearl.dissect(buffer, index, packet, parent)

  -- Pearl Bbo Posting Increment Indicator: Alphanumeric
  index, pearl_bbo_posting_increment_indicator = miax_pearloptions_expressorders_meo_v2_2_b.pearl_bbo_posting_increment_indicator.dissect(buffer, index, packet, parent)

  -- Order Acceptance Increment Indicator: Alphanumeric
  index, order_acceptance_increment_indicator = miax_pearloptions_expressorders_meo_v2_2_b.order_acceptance_increment_indicator.dissect(buffer, index, packet, parent)

  -- Opening Underlying Market Code: Alphanumeric
  index, opening_underlying_market_code = miax_pearloptions_expressorders_meo_v2_2_b.opening_underlying_market_code.dissect(buffer, index, packet, parent)

  -- Reserved 12: BinaryU
  if show.padding then
    index, reserved_12 = miax_pearloptions_expressorders_meo_v2_2_b.reserved_12.dissect(buffer, index, packet, parent)
  else
    index = index + miax_pearloptions_expressorders_meo_v2_2_b.reserved_12.size
  end

  return index
end

-- Dissect: Series Update
miax_pearloptions_expressorders_meo_v2_2_b.series_update.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.series_update, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.series_update.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.series_update.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.series_update.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Sequenced Message: Branch

miax_pearloptions_expressorders_meo_v2_2_b.sequenced_message = {}

-- Dispatch: Sequenced Message
miax_pearloptions_expressorders_meo_v2_2_b.sequenced_message.dispatch = {
  ["SU"] = miax_pearloptions_expressorders_meo_v2_2_b.series_update.dissect,
  ["SN"] = miax_pearloptions_expressorders_meo_v2_2_b.system_state_notification.dissect,
  ["UN"] = miax_pearloptions_expressorders_meo_v2_2_b.underlying_trading_status_notification.dissect,
  ["QN"] = miax_pearloptions_expressorders_meo_v2_2_b.opening_width_relief_notification.dissect,
  ["RN"] = miax_pearloptions_expressorders_meo_v2_2_b.arm_protection_settings_notification.dissect,
  ["A2"] = miax_pearloptions_expressorders_meo_v2_2_b.arm_2_underlying_level_protection_settings_notification.dissect,
  ["QX"] = miax_pearloptions_expressorders_meo_v2_2_b.single_side_liquidity_protection_trigger_notification.dissect,
  ["UP"] = miax_pearloptions_expressorders_meo_v2_2_b.arm_2_underlying_level_protection_notification.dissect,
  ["FP"] = miax_pearloptions_expressorders_meo_v2_2_b.arm_2_firm_level_protection_notification.dissect,
  ["XN"] = miax_pearloptions_expressorders_meo_v2_2_b.cancel_notification.dissect,
  ["EN"] = miax_pearloptions_expressorders_meo_v2_2_b.execution_notification.dissect,
}

-- Dissect: Sequenced Message
miax_pearloptions_expressorders_meo_v2_2_b.sequenced_message.dissect = function(buffer, offset, packet, parent, sequenced_message_type)
  local dissect = miax_pearloptions_expressorders_meo_v2_2_b.sequenced_message.dispatch[sequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Sequenced Data Packet: The Server application can choose to use Sequenced data packets to send
-- all messages that must be recoverable by the client in case of a connection loss

miax_pearloptions_expressorders_meo_v2_2_b.sequenced_data_packet = {}

-- Read runtime size of: Sequenced Data Packet
miax_pearloptions_expressorders_meo_v2_2_b.sequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 3, 2):le_uint()

  return sesm_packet_length - 1
end

-- Display: Sequenced Data Packet
miax_pearloptions_expressorders_meo_v2_2_b.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
miax_pearloptions_expressorders_meo_v2_2_b.sequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local index = offset

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = miax_pearloptions_expressorders_meo_v2_2_b.sequence_number.dissect(buffer, index, packet, parent)

  -- Sequenced Message Type: 2 Byte Ascii String Enum with 11 values
  index, sequenced_message_type = miax_pearloptions_expressorders_meo_v2_2_b.sequenced_message_type.dissect(buffer, index, packet, parent)

  -- Sequenced Message: Runtime Type with 11 branches
  index = miax_pearloptions_expressorders_meo_v2_2_b.sequenced_message.dissect(buffer, index, packet, parent, sequenced_message_type)

  return index
end

-- Dissect: Sequenced Data Packet
miax_pearloptions_expressorders_meo_v2_2_b.sequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local size_of_sequenced_data_packet = miax_pearloptions_expressorders_meo_v2_2_b.sequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_sequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.sequenced_data_packet, buffer(offset, 0))
    local current = miax_pearloptions_expressorders_meo_v2_2_b.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)
    tree.set_len(parent, size_of_sequenced_data_packet)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.sequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    miax_pearloptions_expressorders_meo_v2_2_b.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)

    return index
  end
end

-----------------------------------------------------------------------
-- Sesm Payload: Branch

miax_pearloptions_expressorders_meo_v2_2_b.sesm_payload = {}

-- Dispatch: Sesm Payload
miax_pearloptions_expressorders_meo_v2_2_b.sesm_payload.dispatch = {
  ["S"] = miax_pearloptions_expressorders_meo_v2_2_b.sequenced_data_packet.dissect,
  ["U"] = miax_pearloptions_expressorders_meo_v2_2_b.unsequenced_data_packet.dissect,
  ["L"] = miax_pearloptions_expressorders_meo_v2_2_b.login_request.dissect,
  ["R"] = miax_pearloptions_expressorders_meo_v2_2_b.login_response.dissect,
  ["C"] = miax_pearloptions_expressorders_meo_v2_2_b.synchronization_complete.dissect,
  ["A"] = miax_pearloptions_expressorders_meo_v2_2_b.retransmission_request.dissect,
  ["X"] = miax_pearloptions_expressorders_meo_v2_2_b.logout_request.dissect,
  ["G"] = miax_pearloptions_expressorders_meo_v2_2_b.goodbye_packet.dissect,
  ["E"] = miax_pearloptions_expressorders_meo_v2_2_b.end_of_session.dissect,
  ["0"] = miax_pearloptions_expressorders_meo_v2_2_b.server_heartbeat.dissect,
  ["1"] = miax_pearloptions_expressorders_meo_v2_2_b.client_heartbeat.dissect,
  ["T"] = miax_pearloptions_expressorders_meo_v2_2_b.test_packet.dissect,
}

-- Dissect: Sesm Payload
miax_pearloptions_expressorders_meo_v2_2_b.sesm_payload.dissect = function(buffer, offset, packet, parent, sesm_packet_type)
  local dissect = miax_pearloptions_expressorders_meo_v2_2_b.sesm_payload.dispatch[sesm_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Sesm Packet Header

miax_pearloptions_expressorders_meo_v2_2_b.sesm_packet_header = {}

-- Size: Sesm Packet Header
miax_pearloptions_expressorders_meo_v2_2_b.sesm_packet_header.size =
  miax_pearloptions_expressorders_meo_v2_2_b.sesm_packet_length.size + 
  miax_pearloptions_expressorders_meo_v2_2_b.sesm_packet_type.size

-- Display: Sesm Packet Header
miax_pearloptions_expressorders_meo_v2_2_b.sesm_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sesm Packet Header
miax_pearloptions_expressorders_meo_v2_2_b.sesm_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sesm Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, sesm_packet_length = miax_pearloptions_expressorders_meo_v2_2_b.sesm_packet_length.dissect(buffer, index, packet, parent)

  -- Sesm Packet Type: 1 Byte Ascii String Enum with 12 values
  index, sesm_packet_type = miax_pearloptions_expressorders_meo_v2_2_b.sesm_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sesm Packet Header
miax_pearloptions_expressorders_meo_v2_2_b.sesm_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.sesm_packet_header, buffer(offset, 0))
    local index = miax_pearloptions_expressorders_meo_v2_2_b.sesm_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.sesm_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearloptions_expressorders_meo_v2_2_b.sesm_packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Sesm Tcp Packet

miax_pearloptions_expressorders_meo_v2_2_b.sesm_tcp_packet = {}

-- Display: Sesm Tcp Packet
miax_pearloptions_expressorders_meo_v2_2_b.sesm_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sesm Tcp Packet
miax_pearloptions_expressorders_meo_v2_2_b.sesm_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_sesm_tcp_packet)
  local index = offset

  -- Sesm Packet Header: Struct of 2 fields
  index, sesm_packet_header = miax_pearloptions_expressorders_meo_v2_2_b.sesm_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Sesm Packet Type
  local sesm_packet_type = buffer(index - 1, 1):string()

  -- Sesm Payload: Runtime Type with 12 branches
  index = miax_pearloptions_expressorders_meo_v2_2_b.sesm_payload.dissect(buffer, index, packet, parent, sesm_packet_type)

  return index
end

-- Dissect: Sesm Tcp Packet
miax_pearloptions_expressorders_meo_v2_2_b.sesm_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_sesm_tcp_packet)
  local index = offset + size_of_sesm_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.fields.sesm_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(miax_pearloptions_expressorders_meo_v2_2_b.sesm_tcp_packet.fields, bounded, offset, packet, parent, size_of_sesm_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.experts.undecoded, "Sesm Tcp Packet does not decode within its "..size_of_sesm_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_pearloptions_expressorders_meo_v2_2_b.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Sesm Tcp Packet reads "..(failure - offset).." of its "..size_of_sesm_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_sesm_tcp_packet)
    local display = miax_pearloptions_expressorders_meo_v2_2_b.sesm_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(miax_pearloptions_expressorders_meo_v2_2_b.sesm_tcp_packet.fields, bounded, offset, packet, parent, size_of_sesm_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_miax_pearloptions_expressorders_meo_v2_2_b.experts.undecoded, "Sesm Tcp Packet does not decode within its "..size_of_sesm_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_pearloptions_expressorders_meo_v2_2_b.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Sesm Tcp Packet reads "..(failure - offset).." of its "..size_of_sesm_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Sesm Tcp Packet
local sesm_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < miax_pearloptions_expressorders_meo_v2_2_b.sesm_packet_header.size then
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
-- Packet: SesM Packet

miax_pearloptions_expressorders_meo_v2_2_b.packet = {}

-- Verify required size of Tcp packet
miax_pearloptions_expressorders_meo_v2_2_b.packet.requiredsize = function(buffer)
  return buffer:len() >= miax_pearloptions_expressorders_meo_v2_2_b.sesm_packet_header.size
end

-- Dissect Packet
miax_pearloptions_expressorders_meo_v2_2_b.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Sesm Tcp Packet
  local end_of_payload = buffer:len()

  -- Sesm Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_sesm_tcp_packet = sesm_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_sesm_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_miax_pearloptions_expressorders_meo_v2_2_b.experts.sesm_packet_length_too_small, "Sesm Tcp Packet of "..size_of_sesm_tcp_packet.." bytes ends inside its Sesm Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_sesm_tcp_packet):tvb()
      index = miax_pearloptions_expressorders_meo_v2_2_b.sesm_tcp_packet.dissect(frame, index, packet, parent, size_of_sesm_tcp_packet)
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
function omi_miax_pearloptions_expressorders_meo_v2_2_b.init()
end

-- Dissector for Miax PearlOptions ExpressOrders Meo 2.2.b
function omi_miax_pearloptions_expressorders_meo_v2_2_b.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_miax_pearloptions_expressorders_meo_v2_2_b.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_miax_pearloptions_expressorders_meo_v2_2_b, buffer(), omi_miax_pearloptions_expressorders_meo_v2_2_b.description, "("..buffer:len().." Bytes)")
  return miax_pearloptions_expressorders_meo_v2_2_b.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Miax PearlOptions ExpressOrders Meo 2.2.b (Tcp)
local function omi_miax_pearloptions_expressorders_meo_v2_2_b_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not miax_pearloptions_expressorders_meo_v2_2_b.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_miax_pearloptions_expressorders_meo_v2_2_b
  omi_miax_pearloptions_expressorders_meo_v2_2_b.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Miax PearlOptions ExpressOrders Meo 2.2.b
omi_miax_pearloptions_expressorders_meo_v2_2_b:register_heuristic("tcp", omi_miax_pearloptions_expressorders_meo_v2_2_b_tcp_heuristic)

-- Register Miax PearlOptions ExpressOrders Meo 2.2.b for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_miax_pearloptions_expressorders_meo_v2_2_b)
