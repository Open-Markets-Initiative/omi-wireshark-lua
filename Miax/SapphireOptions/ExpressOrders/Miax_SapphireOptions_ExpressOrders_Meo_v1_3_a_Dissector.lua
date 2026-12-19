-----------------------------------------------------------------------
-- Miax SapphireOptions ExpressOrders Meo v1.3.a Lua Wireshark Dissector
--
-- Protocol:
--   Organization: Miami International Holdings
--   Version: 1.3.a
--   Publication: Thursday, October 15, 2026
--   Model: Miax.SapphireOptions.ExpressOrders.Meo.v1.3.a
--   Specification: Sapphire_MIAX_Express_Orders_MEO_v1.3a.pdf
--   Specification: Sapphire TcpSessionMgmt SesM v1.1e.pdf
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

-- Miax SapphireOptions ExpressOrders Meo 1.3.a Protocol
local omi_miax_sapphireoptions_expressorders_meo_v1_3_a = Proto("Omi.Miax.SapphireOptions.ExpressOrders.Meo.v1.3.a", "Miax SapphireOptions ExpressOrders Meo 1.3.a")

-- Protocol table
local miax_sapphireoptions_expressorders_meo_v1_3_a = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Miax SapphireOptions ExpressOrders Meo 1.3.a Fields
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.action = ProtoField.new("Action", "miax.sapphireoptions.expressorders.meo.v1.3.a.action", ftypes.STRING)
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.active_on_sapphire = ProtoField.new("Active On Sapphire", "miax.sapphireoptions.expressorders.meo.v1.3.a.activeonsapphire", ftypes.STRING, nil, nil, nil, "Indicates if this symbol is tradable on Sapphire in the current session")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.allowable_engagement_percentage = ProtoField.new("Allowable Engagement Percentage", "miax.sapphireoptions.expressorders.meo.v1.3.a.allowableengagementpercentage", ftypes.UINT32, nil, nil, nil, "Percentage of order size at which the Member wants Sapphire to trigger ARM protection for this underlying. Minimum value is 1 (1%). Maximum is 65,535 (65,535%)")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.application_protocol = ProtoField.new("Application Protocol", "miax.sapphireoptions.expressorders.meo.v1.3.a.applicationprotocol", ftypes.STRING, nil, nil, nil, "Eg: MEI1.0 (right padded with spaces)")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.arm_2_counting_period = ProtoField.new("Arm 2 Counting Period", "miax.sapphireoptions.expressorders.meo.v1.3.a.arm2countingperiod", ftypes.UINT32, nil, nil, nil, "Counting Period in milliseconds in which the number of unique ARM triggers cannot exceed the configured ARM Threshold Count specified for ARM2 protection")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.arm_2_settings_update_status = ProtoField.new("Arm 2 Settings Update Status", "miax.sapphireoptions.expressorders.meo.v1.3.a.arm2settingsupdatestatus", ftypes.STRING, nil, nil, nil, "ARM2 settings update status")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.arm_settings_update_status = ProtoField.new("Arm Settings Update Status", "miax.sapphireoptions.expressorders.meo.v1.3.a.armsettingsupdatestatus", ftypes.STRING)
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.arm_threshold_count = ProtoField.new("Arm Threshold Count", "miax.sapphireoptions.expressorders.meo.v1.3.a.armthresholdcount", ftypes.UINT32, nil, nil, nil, "Number of unique ARM triggers for the Counting Period that will trigger ARM2 Firm Level protection")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.assignment_settings_status = ProtoField.new("Assignment Settings Status", "miax.sapphireoptions.expressorders.meo.v1.3.a.assignmentsettingsstatus", ftypes.STRING)
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.auto_replace_order = ProtoField.new("Auto Replace Order", "miax.sapphireoptions.expressorders.meo.v1.3.a.autoreplaceorder", ftypes.STRING, nil, nil, nil, "Firms can use this format to send a single AutoReplace Order in the Liquidity Unit field of the Bulk Liquidity message")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.away_market_maker_origin_multiplier = ProtoField.new("Away Market Maker Origin Multiplier", "miax.sapphireoptions.expressorders.meo.v1.3.a.awaymarketmakeroriginmultiplier", ftypes.UINT16, nil, nil, nil, "Contra side Away Market Maker Origin Multiplier. Valid value range: Please refer to Regulatory Circular")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.broker_dealer_origin_multiplier = ProtoField.new("Broker Dealer Origin Multiplier", "miax.sapphireoptions.expressorders.meo.v1.3.a.brokerdealeroriginmultiplier", ftypes.UINT16, nil, nil, nil, "Contra side Broker Dealer Origin Multiplier. Valid value range: Please refer to Regulatory Circular")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.bulk_order_index = ProtoField.new("Bulk Order Index", "miax.sapphireoptions.expressorders.meo.v1.3.a.bulkorderindex", ftypes.UINT8, nil, nil, nil, "Bulk Liquidity Index assigned by Sapphire to each Order in bulk Liquidity (order position in the bulk liquidity). Set to zero for Complex binary order")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.bulk_order_status = ProtoField.new("Bulk Order Status", "miax.sapphireoptions.expressorders.meo.v1.3.a.bulkorderstatus", ftypes.STRING)
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.call_or_put = ProtoField.new("Call Or Put", "miax.sapphireoptions.expressorders.meo.v1.3.a.callorput", ftypes.STRING, nil, nil, nil, "Option Type")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.cancel_reason = ProtoField.new("Cancel Reason", "miax.sapphireoptions.expressorders.meo.v1.3.a.cancelreason", ftypes.STRING)
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.client_message_id = ProtoField.new("Client Message Id", "miax.sapphireoptions.expressorders.meo.v1.3.a.clientmessageid", ftypes.UINT32, nil, nil, nil, "Unique message ID assigned by the firm")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.client_order_id = ProtoField.new("Client Order Id", "miax.sapphireoptions.expressorders.meo.v1.3.a.clientorderid", ftypes.UINT32, nil, nil, nil, "Client order ID in Simple Binary Order. Set to zero for Complex Binary order")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.client_send_time_utc = ProtoField.new("Client Send Time", "miax.sapphireoptions.expressorders.meo.v1.3.a.clientsendtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Firm's send time for the Liquidities. Nanoseconds since Epoch")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.client_send_time = ProtoField.new("Client Send Time", "miax.sapphireoptions.expressorders.meo.v1.3.a.clientsendtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Firm's send time for the Liquidities. Nanoseconds since Epoch")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.closing_time = ProtoField.new("Closing Time", "miax.sapphireoptions.expressorders.meo.v1.3.a.closingtime", ftypes.STRING, nil, nil, nil, "Expressed in HH:MM:SS format. e.g.: 16:15:00")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.computer_id = ProtoField.new("Computer Id", "miax.sapphireoptions.expressorders.meo.v1.3.a.computerid", ftypes.STRING, nil, nil, nil, "ID issued by MIAX during initial setup")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.counting_period = ProtoField.new("Counting Period", "miax.sapphireoptions.expressorders.meo.v1.3.a.countingperiod", ftypes.UINT16, nil, nil, nil, "Duration (in number of milliseconds) in which Engagement percentage is calculated in order to determine if the MPID should be put on ARM protection for this underlying. Allowable Range: 100 to 15,000 milliseconds")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.end_sequence_number = ProtoField.new("End Sequence Number", "miax.sapphireoptions.expressorders.meo.v1.3.a.endsequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the last packet to be retransmitted")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.engine_sequence_number = ProtoField.new("Engine Sequence Number", "miax.sapphireoptions.expressorders.meo.v1.3.a.enginesequencenumber", ftypes.UINT64, nil, nil, nil, "Sapphire Engine sequence number of this cancel")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.engine_transaction_time = ProtoField.new("Engine Transaction Time", "miax.sapphireoptions.expressorders.meo.v1.3.a.enginetransactiontime", ftypes.UINT64, nil, nil, nil, "Unique timestamp, assigned by the Sapphire Matching Engine, for orders processed successfully and zero if rejected")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.event_reason = ProtoField.new("Event Reason", "miax.sapphireoptions.expressorders.meo.v1.3.a.eventreason", ftypes.STRING)
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.execution_id = ProtoField.new("Execution Id", "miax.sapphireoptions.expressorders.meo.v1.3.a.executionid", ftypes.UINT64, nil, nil, nil, "Sapphire execution ID")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.expected_event_time = ProtoField.new("Expected Event Time", "miax.sapphireoptions.expressorders.meo.v1.3.a.expectedeventtime", ftypes.UINT64, nil, nil, nil, "Expected time of start of the event. When underlying trading status is H or C, this will be 0 (zero). When underlying trading status is R or O, this will be the time at which the opening/reopening process will start for this Underlying Symbol")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.expiration_date = ProtoField.new("Expiration Date", "miax.sapphireoptions.expressorders.meo.v1.3.a.expirationdate", ftypes.STRING, nil, nil, nil, "Expiration date of the option in YYYYMMDD format")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.firm_origin_multiplier = ProtoField.new("Firm Origin Multiplier", "miax.sapphireoptions.expressorders.meo.v1.3.a.firmoriginmultiplier", ftypes.UINT16, nil, nil, nil, "Contra side Firm Origin Multiplier. Valid value range: Please refer to Regulatory Circular")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.goodbye_reason = ProtoField.new("Goodbye Reason", "miax.sapphireoptions.expressorders.meo.v1.3.a.goodbyereason", ftypes.STRING, nil, nil, nil, "Reason")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.highest_sequence_number = ProtoField.new("Highest Sequence Number", "miax.sapphireoptions.expressorders.meo.v1.3.a.highestsequencenumber", ftypes.UINT64, nil, nil, nil, "The highest sequence number that the server currently has for the client")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.invalid_order_count = ProtoField.new("Invalid Order Count", "miax.sapphireoptions.expressorders.meo.v1.3.a.invalidordercount", ftypes.UINT8, nil, nil, nil, "Number of orders that were rejected (orders with status other than space)")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.last_price = ProtoField.new("Last Price", "miax.sapphireoptions.expressorders.meo.v1.3.a.lastprice", ftypes.DOUBLE, nil, nil, nil, "Price of this execution")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.last_size = ProtoField.new("Last Size", "miax.sapphireoptions.expressorders.meo.v1.3.a.lastsize", ftypes.UINT32, nil, nil, nil, "Number of contracts executed (not cumulative)")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.leg_ratio_qty = ProtoField.new("Leg Ratio Qty", "miax.sapphireoptions.expressorders.meo.v1.3.a.legratioqty", ftypes.UINT32, nil, nil, nil, "The ratio of this individual leg. Number of option contracts or Number of stock shares for this leg is: LegRatioQty * Size")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.leg_side = ProtoField.new("Leg Side", "miax.sapphireoptions.expressorders.meo.v1.3.a.legside", ftypes.STRING, nil, nil, nil, "The side of this individual leg")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.legs = ProtoField.new("Legs", "miax.sapphireoptions.expressorders.meo.v1.3.a.legs", ftypes.STRING, nil, nil, nil, "2 to 13 legs")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.liquidity_indicator = ProtoField.new("Liquidity Indicator", "miax.sapphireoptions.expressorders.meo.v1.3.a.liquidityindicator", ftypes.STRING, nil, nil, nil, "Order Traded as specified in this billing field")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.liquidity_type = ProtoField.new("Liquidity Type", "miax.sapphireoptions.expressorders.meo.v1.3.a.liquiditytype", ftypes.STRING)
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.liquidity_unit_bytes = ProtoField.new("Liquidity Unit Bytes", "miax.sapphireoptions.expressorders.meo.v1.3.a.liquidityunitbytes", ftypes.BYTES, nil, nil, nil, "Liquidity unit bytes after a type the document does not define")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.liquidity_unit_count = ProtoField.new("Liquidity Unit Count", "miax.sapphireoptions.expressorders.meo.v1.3.a.liquidityunitcount", ftypes.UINT8, nil, nil, nil, "Number of Orders, Cancels, Replaces in this bulk message")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.liquidity_unit_type = ProtoField.new("Liquidity Unit Type", "miax.sapphireoptions.expressorders.meo.v1.3.a.liquidityunittype", ftypes.STRING, nil, nil, nil, "Liquidity unit type: AutoReplace Order (A), Standard Binary Order - New (O), Standard Binary Order - Cancel/Replace (R) or Standard Binary Order - Cancel (C)")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.liquidity_units = ProtoField.new("Liquidity Units", "miax.sapphireoptions.expressorders.meo.v1.3.a.liquidityunits", ftypes.STRING, nil, nil, nil, "1 to 25 single-side Order, cancel or replace")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.login_status = ProtoField.new("Login Status", "miax.sapphireoptions.expressorders.meo.v1.3.a.loginstatus", ftypes.STRING)
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.logout_reason = ProtoField.new("Logout Reason", "miax.sapphireoptions.expressorders.meo.v1.3.a.logoutreason", ftypes.STRING, nil, nil, nil, "Reason")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.logout_text = ProtoField.new("Logout Text", "miax.sapphireoptions.expressorders.meo.v1.3.a.logouttext", ftypes.STRING, nil, nil, nil, "Free form human readable text to provide more details beyond the reasons mentioned above")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.long_term_option = ProtoField.new("Long Term Option", "miax.sapphireoptions.expressorders.meo.v1.3.a.longtermoption", ftypes.STRING)
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.market_maker_origin_multiplier = ProtoField.new("Market Maker Origin Multiplier", "miax.sapphireoptions.expressorders.meo.v1.3.a.marketmakeroriginmultiplier", ftypes.UINT16, nil, nil, nil, "Contra side Market Maker Origin Multiplier. Valid value range: Please refer to Regulatory Circular")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.mass_cancel_scope = ProtoField.new("Mass Cancel Scope", "miax.sapphireoptions.expressorders.meo.v1.3.a.masscancelscope", ftypes.STRING)
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.meo_version = ProtoField.new("Meo Version", "miax.sapphireoptions.expressorders.meo.v1.3.a.meoversion", ftypes.STRING, nil, nil, nil, "Eg: MEOX.X (where X.X is MEO version)")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.mpid = ProtoField.new("Mpid", "miax.sapphireoptions.expressorders.meo.v1.3.a.mpid", ftypes.STRING, nil, nil, nil, "Sapphire assigned ID of the Member")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.mvp = ProtoField.new("Mvp", "miax.sapphireoptions.expressorders.meo.v1.3.a.mvp", ftypes.INT8, nil, nil, nil, "Number or price levels up to which the order will trade from the initial market price at time of arrival. Negative value indicates MEO to use Exchange default value. Replaceable: N")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.net_price = ProtoField.new("Net Price", "miax.sapphireoptions.expressorders.meo.v1.3.a.netprice", ftypes.DOUBLE, nil, nil, nil, "The net limit price for the strategy. If Side is B, a positive number represents net debit and a negative number net credit; if Side is A, a positive number represents net credit and a negative number a net debit. Price of zero is net neutral transaction for either side")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.non_priority_customer_origin_multiplier = ProtoField.new("Non Priority Customer Origin Multiplier", "miax.sapphireoptions.expressorders.meo.v1.3.a.nonprioritycustomeroriginmultiplier", ftypes.UINT16, nil, nil, nil, "Contra side Non-Priority Customer Origin Multiplier. Valid value range: Please refer to Regulatory Circular")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.notification_time = ProtoField.new("Notification Time", "miax.sapphireoptions.expressorders.meo.v1.3.a.notificationtime", ftypes.UINT64, nil, nil, nil, "Time at which this was generated by Sapphire system")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.notification_type = ProtoField.new("Notification Type", "miax.sapphireoptions.expressorders.meo.v1.3.a.notificationtype", ftypes.STRING)
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.number_of_legs = ProtoField.new("Number Of Legs", "miax.sapphireoptions.expressorders.meo.v1.3.a.numberoflegs", ftypes.UINT8, nil, nil, nil, "Number of Legs. Valid values: 2 to 12 (for Options only), 2 to 13 (for Stock-tied)")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.open_size = ProtoField.new("Open Size", "miax.sapphireoptions.expressorders.meo.v1.3.a.opensize", ftypes.UINT32, nil, nil, nil, "Indicates the remaining size open after processing the new order, cancel/replace or cancel. Zero for rejected orders")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.opening_time = ProtoField.new("Opening Time", "miax.sapphireoptions.expressorders.meo.v1.3.a.openingtime", ftypes.STRING, nil, nil, nil, "Expressed in HH:MM:SS format. e.g.: 09:30:00")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.opening_underlying_market_code = ProtoField.new("Opening Underlying Market Code", "miax.sapphireoptions.expressorders.meo.v1.3.a.openingunderlyingmarketcode", ftypes.STRING, nil, nil, nil, "Options opening will be triggered on receipt of Opening quote/trade from this Underlying market")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.order_acceptance_increment_indicator = ProtoField.new("Order Acceptance Increment Indicator", "miax.sapphireoptions.expressorders.meo.v1.3.a.orderacceptanceincrementindicator", ftypes.STRING, nil, nil, nil, "This is the Minimum Price Variation for Order acceptance as per Sapphire rules")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.order_ack_time = ProtoField.new("Order Ack Time", "miax.sapphireoptions.expressorders.meo.v1.3.a.orderacktime", ftypes.UINT64, nil, nil, nil, "Time at which Sapphire engine generated this response")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.order_count = ProtoField.new("Order Count", "miax.sapphireoptions.expressorders.meo.v1.3.a.ordercount", ftypes.UINT8, nil, nil, nil, "Number of orders that were submitted in the Bulk liquidity block")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.order_id = ProtoField.new("Order Id", "miax.sapphireoptions.expressorders.meo.v1.3.a.orderid", ftypes.UINT64, nil, nil, nil, "Sapphire assigned ID for complex binary order if accepted; Zero if complex binary order was rejected")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.order_instruction = ProtoField.new("Order Instruction", "miax.sapphireoptions.expressorders.meo.v1.3.a.orderinstruction", ftypes.STRING, nil, nil, nil, "Order instruction. Replaceable: N")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.order_response = ProtoField.new("Order Response", "miax.sapphireoptions.expressorders.meo.v1.3.a.orderresponse", ftypes.STRING, nil, nil, nil, "1 to N single-side order responses")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.order_status = ProtoField.new("Order Status", "miax.sapphireoptions.expressorders.meo.v1.3.a.orderstatus", ftypes.STRING)
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.price = ProtoField.new("Price", "miax.sapphireoptions.expressorders.meo.v1.3.a.price", ftypes.DOUBLE, nil, nil, nil, "Limit order price. Max Price is defined in Regulatory Circulars. Replaceable: Y")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.priority_customer_origin_multiplier = ProtoField.new("Priority Customer Origin Multiplier", "miax.sapphireoptions.expressorders.meo.v1.3.a.prioritycustomeroriginmultiplier", ftypes.UINT16, nil, nil, nil, "Contra side Priority Customer Origin Multiplier. Valid value range: Please refer to Regulatory Circular")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.product_add_update_time = ProtoField.new("Product Add Update Time", "miax.sapphireoptions.expressorders.meo.v1.3.a.productaddupdatetime", ftypes.UINT64, nil, nil, nil, "Time at which this product is added/updated on Sapphire system today")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.product_id = ProtoField.new("Product Id", "miax.sapphireoptions.expressorders.meo.v1.3.a.productid", ftypes.UINT32, nil, nil, nil, "Sapphire Product ID mapped to a given option. It is assigned per trading session and is valid for that session")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.relief_multiplier = ProtoField.new("Relief Multiplier", "miax.sapphireoptions.expressorders.meo.v1.3.a.reliefmultiplier", ftypes.DOUBLE, nil, nil, nil, "Relief is the multiplier times the regular acceptable Exchange Opening width (Opening BBO width)")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "miax.sapphireoptions.expressorders.meo.v1.3.a.requestedsequencenumber", ftypes.UINT64, nil, nil, nil, "Specifies client requested sequence number: next sequence number the client wants to receive upon connection, or 0 to start receiving only new messages without any replay of old messages")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.requested_session = ProtoField.new("Requested Session", "miax.sapphireoptions.expressorders.meo.v1.3.a.requestedsession", ftypes.UINT8, nil, nil, nil, "Specifies the session the client would like to log into, or zero to log into the currently active session")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.requested_slap_codes = ProtoField.new("Requested Slap Codes", "miax.sapphireoptions.expressorders.meo.v1.3.a.requestedslapcodes", ftypes.STRING, nil, nil, nil, "SLAP codes requested to be purged, one bit per code; bit 0 is the least significant bit")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.reserved_1 = ProtoField.new("Reserved 1", "miax.sapphireoptions.expressorders.meo.v1.3.a.reserved1", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.reserved_10 = ProtoField.new("Reserved 10", "miax.sapphireoptions.expressorders.meo.v1.3.a.reserved10", ftypes.BYTES, nil, nil, nil, "For future use")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.reserved_12 = ProtoField.new("Reserved 12", "miax.sapphireoptions.expressorders.meo.v1.3.a.reserved12", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.reserved_14 = ProtoField.new("Reserved 14", "miax.sapphireoptions.expressorders.meo.v1.3.a.reserved14", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.reserved_15 = ProtoField.new("Reserved 15", "miax.sapphireoptions.expressorders.meo.v1.3.a.reserved15", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.reserved_16 = ProtoField.new("Reserved 16", "miax.sapphireoptions.expressorders.meo.v1.3.a.reserved16", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.reserved_23 = ProtoField.new("Reserved 23", "miax.sapphireoptions.expressorders.meo.v1.3.a.reserved23", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.reserved_4 = ProtoField.new("Reserved 4", "miax.sapphireoptions.expressorders.meo.v1.3.a.reserved4", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.reserved_6 = ProtoField.new("Reserved 6", "miax.sapphireoptions.expressorders.meo.v1.3.a.reserved6", ftypes.BYTES, nil, nil, nil, "For future use")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.reserved_8 = ProtoField.new("Reserved 8", "miax.sapphireoptions.expressorders.meo.v1.3.a.reserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.restricted_option = ProtoField.new("Restricted Option", "miax.sapphireoptions.expressorders.meo.v1.3.a.restrictedoption", ftypes.STRING)
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.sapphire_bbo_posting_increment_indicator = ProtoField.new("Sapphire Bbo Posting Increment Indicator", "miax.sapphireoptions.expressorders.meo.v1.3.a.sapphirebbopostingincrementindicator", ftypes.STRING, nil, nil, nil, "This is the Minimum Price Variation as agreed to by the Options industry (penny pilot program) and as published by Sapphire")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.scope = ProtoField.new("Scope", "miax.sapphireoptions.expressorders.meo.v1.3.a.scope", ftypes.STRING)
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.security_id = ProtoField.new("Security Id", "miax.sapphireoptions.expressorders.meo.v1.3.a.securityid", ftypes.UINT32, nil, nil, nil, "Sapphire Option Product ID if Security ID Scope is P. Sapphire Complex Strategy ID if Security ID Scope is S. If set to zero, will apply reset for both sides of every option or every strategy for the MPID")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.security_id_scope = ProtoField.new("Security Id Scope", "miax.sapphireoptions.expressorders.meo.v1.3.a.securityidscope", ftypes.STRING, nil, nil, nil, "Defines type of security specified in Security ID field")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.security_symbol = ProtoField.new("Security Symbol", "miax.sapphireoptions.expressorders.meo.v1.3.a.securitysymbol", ftypes.STRING, nil, nil, nil, "Option Security Symbol")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.sequence_number = ProtoField.new("Sequence Number", "miax.sapphireoptions.expressorders.meo.v1.3.a.sequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of this sequenced data packet")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "miax.sapphireoptions.expressorders.meo.v1.3.a.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Server application can choose to use Sequenced data packets to send all messages that must be recoverable by the client in case of a connection loss")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.sequenced_message_type = ProtoField.new("Sequenced Message Type", "miax.sapphireoptions.expressorders.meo.v1.3.a.sequencedmessagetype", ftypes.STRING, nil, nil, nil, "Message type of the application message the sequenced data packet carries")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.sesm_packet_length = ProtoField.new("Sesm Packet Length", "miax.sapphireoptions.expressorders.meo.v1.3.a.sesmpacketlength", ftypes.UINT16, nil, nil, nil, "The length of rest of the packet")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.sesm_packet_type = ProtoField.new("Sesm Packet Type", "miax.sapphireoptions.expressorders.meo.v1.3.a.sesmpackettype", ftypes.STRING, nil, nil, nil, "SesM protocol packet type")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.sesm_version = ProtoField.new("Sesm Version", "miax.sapphireoptions.expressorders.meo.v1.3.a.sesmversion", ftypes.STRING, nil, nil, nil, "1.1 (right padded with spaces)")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.session_id = ProtoField.new("Session Id", "miax.sapphireoptions.expressorders.meo.v1.3.a.sessionid", ftypes.UINT8, nil, nil, nil, "Sapphire assigned ID for the current trading session")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.side = ProtoField.new("Side", "miax.sapphireoptions.expressorders.meo.v1.3.a.side", ftypes.STRING, nil, nil, nil, "Side of complex binary order")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.size = ProtoField.new("Size", "miax.sapphireoptions.expressorders.meo.v1.3.a.size", ftypes.UINT32, nil, nil, nil, "Number of times to execute the specified strategy")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.slap_code_1 = ProtoField.new("Slap Code 1", "miax.sapphireoptions.expressorders.meo.v1.3.a.slapcode1", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Bit 0: SLAP Code 1")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.slap_code_2 = ProtoField.new("Slap Code 2", "miax.sapphireoptions.expressorders.meo.v1.3.a.slapcode2", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Bit 1: SLAP Code 2")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.slap_code_3 = ProtoField.new("Slap Code 3", "miax.sapphireoptions.expressorders.meo.v1.3.a.slapcode3", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "Bit 2: SLAP Code 3")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.slap_code_4 = ProtoField.new("Slap Code 4", "miax.sapphireoptions.expressorders.meo.v1.3.a.slapcode4", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "Bit 3: SLAP Code 4")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.slap_code_5 = ProtoField.new("Slap Code 5", "miax.sapphireoptions.expressorders.meo.v1.3.a.slapcode5", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10, "Bit 4: SLAP Code 5")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.slap_code_6 = ProtoField.new("Slap Code 6", "miax.sapphireoptions.expressorders.meo.v1.3.a.slapcode6", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20, "Bit 5: SLAP Code 6")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.slap_code_7 = ProtoField.new("Slap Code 7", "miax.sapphireoptions.expressorders.meo.v1.3.a.slapcode7", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40, "Bit 6: SLAP Code 7")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.slap_code_8 = ProtoField.new("Slap Code 8", "miax.sapphireoptions.expressorders.meo.v1.3.a.slapcode8", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "Bit 7: SLAP Code 8")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.slap_codes = ProtoField.new("Slap Codes", "miax.sapphireoptions.expressorders.meo.v1.3.a.slapcodes", ftypes.STRING, nil, nil, nil, "SLAP codes, one bit per code; bit 0 is the least significant bit")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.source = ProtoField.new("Source", "miax.sapphireoptions.expressorders.meo.v1.3.a.source", ftypes.STRING)
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.standard_binary_order_cancel = ProtoField.new("Standard Binary Order Cancel", "miax.sapphireoptions.expressorders.meo.v1.3.a.standardbinaryordercancel", ftypes.STRING, nil, nil, nil, "Firms can use this format to send a single Cancel of a Standard Order in the Liquidity Unit field of the Bulk Liquidity message")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.standard_binary_order_cancel_replace = ProtoField.new("Standard Binary Order Cancel Replace", "miax.sapphireoptions.expressorders.meo.v1.3.a.standardbinaryordercancelreplace", ftypes.STRING, nil, nil, nil, "Firms can use this format to send a single Cancel/Replace of a Standard Order in the Liquidity Unit field of the Bulk Liquidity message")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.standard_binary_order_new = ProtoField.new("Standard Binary Order New", "miax.sapphireoptions.expressorders.meo.v1.3.a.standardbinaryordernew", ftypes.STRING, nil, nil, nil, "Firms can use this format to send a single Standard Order in the Liquidity Unit field of the Bulk Liquidity message")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.start_sequence_number = ProtoField.new("Start Sequence Number", "miax.sapphireoptions.expressorders.meo.v1.3.a.startsequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the first packet to be retransmitted")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.status = ProtoField.new("Status", "miax.sapphireoptions.expressorders.meo.v1.3.a.status", ftypes.STRING)
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.stock_sell_short_indicator = ProtoField.new("Stock Sell Short Indicator", "miax.sapphireoptions.expressorders.meo.v1.3.a.stocksellshortindicator", ftypes.STRING, nil, nil, nil, "Sell Short indicator if this complex binary order sells the stock leg of the strategy")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.strategy_id = ProtoField.new("Strategy Id", "miax.sapphireoptions.expressorders.meo.v1.3.a.strategyid", ftypes.UINT32, nil, nil, nil, "Sapphire Strategy ID is assigned per trading day and is valid only for that day. ID is not unique between Series Product ID")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.strike_price = ProtoField.new("Strike Price", "miax.sapphireoptions.expressorders.meo.v1.3.a.strikeprice", ftypes.DOUBLE, nil, nil, nil, "Explicit strike price of the option")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.system_status = ProtoField.new("System Status", "miax.sapphireoptions.expressorders.meo.v1.3.a.systemstatus", ftypes.STRING, nil, nil, nil, "Current system status")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.target_client_order_id = ProtoField.new("Target Client Order Id", "miax.sapphireoptions.expressorders.meo.v1.3.a.targetclientorderid", ftypes.UINT32, nil, nil, nil, "If an Order with this Target Client Order ID is found for the same MPID, this replace is processed and the Target Client Order is replaced with this order. If not, this replace is rejected. Replaceable: N")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.test_text = ProtoField.new("Test Text", "miax.sapphireoptions.expressorders.meo.v1.3.a.testtext", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.time_in_force = ProtoField.new("Time In Force", "miax.sapphireoptions.expressorders.meo.v1.3.a.timeinforce", ftypes.STRING, nil, nil, nil, "Time in Force for complex binary order")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.time_in_force_tif = ProtoField.new("Time In Force Tif", "miax.sapphireoptions.expressorders.meo.v1.3.a.timeinforcetif", ftypes.STRING, nil, nil, nil, "Time in force. Replaceable: N")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.trade_id = ProtoField.new("Trade Id", "miax.sapphireoptions.expressorders.meo.v1.3.a.tradeid", ftypes.UINT32, nil, nil, nil, "Sapphire Trade ID")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.trade_status = ProtoField.new("Trade Status", "miax.sapphireoptions.expressorders.meo.v1.3.a.tradestatus", ftypes.STRING)
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.trading_status = ProtoField.new("Trading Status", "miax.sapphireoptions.expressorders.meo.v1.3.a.tradingstatus", ftypes.STRING)
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.trigger_reason = ProtoField.new("Trigger Reason", "miax.sapphireoptions.expressorders.meo.v1.3.a.triggerreason", ftypes.STRING)
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.triggered_slap_codes = ProtoField.new("Triggered Slap Codes", "miax.sapphireoptions.expressorders.meo.v1.3.a.triggeredslapcodes", ftypes.STRING, nil, nil, nil, "SLAP codes currently purged and not reset, one bit per code; bit 0 is the least significant bit")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.triggering_bulk_order_index = ProtoField.new("Triggering Bulk Order Index", "miax.sapphireoptions.expressorders.meo.v1.3.a.triggeringbulkorderindex", ftypes.UINT8, nil, nil, nil, "Bulk Order Index assigned by Sapphire to each Order in Bulk Liquidity (order position in the Bulk liquidity) that triggered Single Side Liquidity Protection")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.triggering_client_message_id = ProtoField.new("Triggering Client Message Id", "miax.sapphireoptions.expressorders.meo.v1.3.a.triggeringclientmessageid", ftypes.UINT32, nil, nil, nil, "Client Message ID supplied by the firm in the Bulk order message that triggered the Single Side Liquidity Protection")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.underlying_symbol = ProtoField.new("Underlying Symbol", "miax.sapphireoptions.expressorders.meo.v1.3.a.underlyingsymbol", ftypes.STRING, nil, nil, nil, "Stock Symbol for the option")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "miax.sapphireoptions.expressorders.meo.v1.3.a.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "Each unsequenced data packet carries one unsequenced message from the higher-level protocol")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.unsequenced_message_type = ProtoField.new("Unsequenced Message Type", "miax.sapphireoptions.expressorders.meo.v1.3.a.unsequencedmessagetype", ftypes.STRING, nil, nil, nil, "Message type of the application message the unsequenced data packet carries")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.update_reason = ProtoField.new("Update Reason", "miax.sapphireoptions.expressorders.meo.v1.3.a.updatereason", ftypes.STRING)
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.username = ProtoField.new("Username", "miax.sapphireoptions.expressorders.meo.v1.3.a.username", ftypes.STRING, nil, nil, nil, "Username issued by MIAX during initial setup")

-- Miax SapphireOptions ExpressOrders Meo 1.3.a Framing
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.packet = ProtoField.new("Packet", "miax.sapphireoptions.expressorders.meo.v1.3.a.packet", ftypes.STRING, nil, nil, nil, "SesM Packet")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.sesm_packet_header = ProtoField.new("Sesm Packet Header", "miax.sapphireoptions.expressorders.meo.v1.3.a.sesmpacketheader", ftypes.STRING)
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.sesm_tcp_packet = ProtoField.new("Sesm Tcp Packet", "miax.sapphireoptions.expressorders.meo.v1.3.a.sesmtcppacket", ftypes.STRING)

-- Miax SapphireOptions ExpressOrders 1.3.a Application Messages
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.arm_2_firm_level_protection_notification = ProtoField.new("Arm 2 Firm Level Protection Notification", "miax.sapphireoptions.expressorders.meo.v1.3.a.arm2firmlevelprotectionnotification", ftypes.STRING, nil, nil, nil, "This message format will be used to notify firms about ARM2 Firm Level protection events")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.arm_2_underlying_level_protection_notification = ProtoField.new("Arm 2 Underlying Level Protection Notification", "miax.sapphireoptions.expressorders.meo.v1.3.a.arm2underlyinglevelprotectionnotification", ftypes.STRING, nil, nil, nil, "This message format will be used to notify firms about ARM2 Underlying Level protection events")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.arm_2_underlying_level_protection_settings_notification = ProtoField.new("Arm 2 Underlying Level Protection Settings Notification", "miax.sapphireoptions.expressorders.meo.v1.3.a.arm2underlyinglevelprotectionsettingsnotification", ftypes.STRING, nil, nil, nil, "This message format will be used to notify firms of their ARM2 Underlying Level protection settings")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.arm_2_underlying_level_protection_settings_update_request = ProtoField.new("Arm 2 Underlying Level Protection Settings Update Request", "miax.sapphireoptions.expressorders.meo.v1.3.a.arm2underlyinglevelprotectionsettingsupdaterequest", ftypes.STRING, nil, nil, nil, "Firms can use this message format to set up their ARM2 Underlying Level protection settings for each session. Changes to these settings can be made throughout the day")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.arm_2_underlying_level_protection_settings_update_response = ProtoField.new("Arm 2 Underlying Level Protection Settings Update Response", "miax.sapphireoptions.expressorders.meo.v1.3.a.arm2underlyinglevelprotectionsettingsupdateresponse", ftypes.STRING, nil, nil, nil, "Sapphire uses this format to respond to the firm with a status of their ARM2 Underlying level protection Settings Update Request")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.arm_protection_settings_notification = ProtoField.new("Arm Protection Settings Notification", "miax.sapphireoptions.expressorders.meo.v1.3.a.armprotectionsettingsnotification", ftypes.STRING, nil, nil, nil, "This message format will be used to notify firms of their ARM settings")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.arm_settings_update_request = ProtoField.new("Arm Settings Update Request", "miax.sapphireoptions.expressorders.meo.v1.3.a.armsettingsupdaterequest", ftypes.STRING, nil, nil, nil, "Firms can use this message format to set up their ARM protection settings for each session. Changes to these settings can be made throughout the day")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.arm_settings_update_response = ProtoField.new("Arm Settings Update Response", "miax.sapphireoptions.expressorders.meo.v1.3.a.armsettingsupdateresponse", ftypes.STRING, nil, nil, nil, "Sapphire uses this format to respond to the firm with a status of their ARM protection settings request")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.cancel_notification = ProtoField.new("Cancel Notification", "miax.sapphireoptions.expressorders.meo.v1.3.a.cancelnotification", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to notify firms about Simple or Complex order cancels. By default this is not a sequenced message; firms can request it to be configured as a sequenced message")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.complex_binary_order_request = ProtoField.new("Complex Binary Order Request", "miax.sapphireoptions.expressorders.meo.v1.3.a.complexbinaryorderrequest", ftypes.STRING, nil, nil, nil, "This is the format for a Complex Binary Order message that can be sent to match with a resting Complex orders on the complex book")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.complex_binary_order_response = ProtoField.new("Complex Binary Order Response", "miax.sapphireoptions.expressorders.meo.v1.3.a.complexbinaryorderresponse", ftypes.STRING, nil, nil, nil, "This message indicates if the complex binary order is accepted or rejected. Note that this message does not report executions")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.complex_strategy_definition_notification = ProtoField.new("Complex Strategy Definition Notification", "miax.sapphireoptions.expressorders.meo.v1.3.a.complexstrategydefinitionnotification", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate stock option strategies traded on Sapphire for the current session")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.execution_notification = ProtoField.new("Execution Notification", "miax.sapphireoptions.expressorders.meo.v1.3.a.executionnotification", ftypes.STRING, nil, nil, nil, "This message format will be used to notify the firms of executions of their orders")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.liquidity_mass_cancel_request = ProtoField.new("Liquidity Mass Cancel Request", "miax.sapphireoptions.expressorders.meo.v1.3.a.liquiditymasscancelrequest", ftypes.STRING, nil, nil, nil, "Firms can use this message format to request the cancelation of all Simple orders for an MPID for all series for an underlying")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.liquidity_mass_cancel_response = ProtoField.new("Liquidity Mass Cancel Response", "miax.sapphireoptions.expressorders.meo.v1.3.a.liquiditymasscancelresponse", ftypes.STRING, nil, nil, nil, "This message format will be used to inform the firm about the status of their previous Mass Cancel request")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.liquidity_protection_reset_request = ProtoField.new("Liquidity Protection Reset Request", "miax.sapphireoptions.expressorders.meo.v1.3.a.liquidityprotectionresetrequest", ftypes.STRING, nil, nil, nil, "Following an order protection being engaged for a given MPID and underlying, firms must use this message format to reset their Order Protection in order to start sending orders for any option or a complex strategy of the specified underlying")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.liquidity_protection_reset_response = ProtoField.new("Liquidity Protection Reset Response", "miax.sapphireoptions.expressorders.meo.v1.3.a.liquidityprotectionresetresponse", ftypes.STRING, nil, nil, nil, "This message format is used to inform the firms of the status of their Order Protection Reset Request")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.liquidity_protection_trigger_notification = ProtoField.new("Liquidity Protection Trigger Notification", "miax.sapphireoptions.expressorders.meo.v1.3.a.liquidityprotectiontriggernotification", ftypes.STRING, nil, nil, nil, "This message format will be used to notify firms when order protection is triggered for an MPID")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.opening_width_relief_notification = ProtoField.new("Opening Width Relief Notification", "miax.sapphireoptions.expressorders.meo.v1.3.a.openingwidthreliefnotification", ftypes.STRING, nil, nil, nil, "This message format will be used to notify the firms if and when Sapphire grants relief from valid opening width parameters for Opening as specified by regulatory circulars of Sapphire")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.series_assignment_request = ProtoField.new("Series Assignment Request", "miax.sapphireoptions.expressorders.meo.v1.3.a.seriesassignmentrequest", ftypes.STRING, nil, nil, nil, "Market Making firms can use this message format to communicate to Sapphire which of their MM MPIDs is assigned or unassigned in a product")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.series_assignment_response = ProtoField.new("Series Assignment Response", "miax.sapphireoptions.expressorders.meo.v1.3.a.seriesassignmentresponse", ftypes.STRING, nil, nil, nil, "Sapphire uses this format to respond to the firm assignment request")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.series_update = ProtoField.new("Series Update", "miax.sapphireoptions.expressorders.meo.v1.3.a.seriesupdate", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate all Option series traded on Sapphire for the current session on the cloud associated for this connection")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.simple_bulk_liquidity_message = ProtoField.new("Simple Bulk Liquidity Message", "miax.sapphireoptions.expressorders.meo.v1.3.a.simplebulkliquiditymessage", ftypes.STRING, nil, nil, nil, "Firms can use this message format to send up to 25 orders, cancels or cancel replaces. The orders are processed in the sequence according to their position in the message")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.simple_bulk_liquidity_message_response = ProtoField.new("Simple Bulk Liquidity Message Response", "miax.sapphireoptions.expressorders.meo.v1.3.a.simplebulkliquiditymessageresponse", ftypes.STRING, nil, nil, nil, "This message format will be used to inform the firm of the status of Orders sent in the Bulk Liquidity Message request")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.single_side_liquidity_protection_reset_request = ProtoField.new("Single Side Liquidity Protection Reset Request", "miax.sapphireoptions.expressorders.meo.v1.3.a.singlesideliquidityprotectionresetrequest", ftypes.STRING, nil, nil, nil, "Request to reset Single Side Liquidity Protection for the specific Option or Complex Strategy")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.single_side_liquidity_protection_reset_response = ProtoField.new("Single Side Liquidity Protection Reset Response", "miax.sapphireoptions.expressorders.meo.v1.3.a.singlesideliquidityprotectionresetresponse", ftypes.STRING, nil, nil, nil, "Response to Single Side Liquidity Protection Reset Request")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.single_side_liquidity_protection_trigger_notification = ProtoField.new("Single Side Liquidity Protection Trigger Notification", "miax.sapphireoptions.expressorders.meo.v1.3.a.singlesideliquidityprotectiontriggernotification", ftypes.STRING, nil, nil, nil, "This message format will be used to notify firms when a Single Side Liquidity Protection is triggered for an Option or Strategy")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.slap_protection_trigger_notification = ProtoField.new("Slap Protection Trigger Notification", "miax.sapphireoptions.expressorders.meo.v1.3.a.slapprotectiontriggernotification", ftypes.STRING, nil, nil, nil, "This message format will be used to notify firms when SLAP protection is triggered for an MPID and Underlying")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.stock_leg_execution_notification = ProtoField.new("Stock Leg Execution Notification", "miax.sapphireoptions.expressorders.meo.v1.3.a.stocklegexecutionnotification", ftypes.STRING, nil, nil, nil, "This message format will be used to notify the firm of a stock leg execution from a stock-tied complex binary order")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.system_state_notification = ProtoField.new("System State Notification", "miax.sapphireoptions.expressorders.meo.v1.3.a.systemstatenotification", ftypes.STRING, nil, nil, nil, "This message format is used to notify the firms of the state changes of the system. This is an exchange-wide notification and not a symbol or member-based notification")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.underlying_trading_status_notification = ProtoField.new("Underlying Trading Status Notification", "miax.sapphireoptions.expressorders.meo.v1.3.a.underlyingtradingstatusnotification", ftypes.STRING, nil, nil, nil, "This message format will be used to notify the firms of changes to the trading status of all the options of an underlying")

-- Miax SapphireOptions ExpressOrders 1.3.a Session Messages
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.client_heartbeat = ProtoField.new("Client Heartbeat", "miax.sapphireoptions.expressorders.meo.v1.3.a.clientheartbeat", ftypes.BYTES, nil, nil, nil, "The client should send a Client Heartbeat packet anytime more than 1 second passes where no data has been sent to the server")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.end_of_session = ProtoField.new("End Of Session", "miax.sapphireoptions.expressorders.meo.v1.3.a.endofsession", ftypes.BYTES, nil, nil, nil, "The server will send an End of Session packet to denote that the current session is finished")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.goodbye_packet = ProtoField.new("Goodbye Packet", "miax.sapphireoptions.expressorders.meo.v1.3.a.goodbyepacket", ftypes.STRING, nil, nil, nil, "The server may send a GoodBye packet to inform the client a reason for termination of the connection just before it terminates the connection")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.login_request = ProtoField.new("Login Request", "miax.sapphireoptions.expressorders.meo.v1.3.a.loginrequest", ftypes.STRING, nil, nil, nil, "The SesM client uses this packet to allow the server to authenticate the client and to convey to the server the last sequenced packet that the client received")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.login_response = ProtoField.new("Login Response", "miax.sapphireoptions.expressorders.meo.v1.3.a.loginresponse", ftypes.STRING, nil, nil, nil, "The SesM server sends a Login response packet in response to a Login request packet from the client")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.logout_request = ProtoField.new("Logout Request", "miax.sapphireoptions.expressorders.meo.v1.3.a.logoutrequest", ftypes.STRING, nil, nil, nil, "The client may send a Logout request packet to request the connection be terminated")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.retransmission_request = ProtoField.new("Retransmission Request", "miax.sapphireoptions.expressorders.meo.v1.3.a.retransmissionrequest", ftypes.STRING, nil, nil, nil, "The SesM client uses this packet to request the server to retransmit a range of packets")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.server_heartbeat = ProtoField.new("Server Heartbeat", "miax.sapphireoptions.expressorders.meo.v1.3.a.serverheartbeat", ftypes.BYTES, nil, nil, nil, "The server should send a Server Heartbeat packet anytime more than 1 second passes where no data has been sent to the client")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.synchronization_complete = ProtoField.new("Synchronization Complete", "miax.sapphireoptions.expressorders.meo.v1.3.a.synchronizationcomplete", ftypes.BYTES, nil, nil, nil, "The server sends a Synchronization complete packet when it is done replaying all the old packets and is ready to start sending new packets")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.test_packet = ProtoField.new("Test Packet", "miax.sapphireoptions.expressorders.meo.v1.3.a.testpacket", ftypes.STRING, nil, nil, nil, "A Test packet can be sent by either side of a SesM connection at anytime; Test packets are intended to provide human readable text that may aid in debugging problems")

-- Miax SapphireOptions ExpressOrders Meo 1.3.a Generated Fields
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.legs_index = ProtoField.new("Legs Index", "miax.sapphireoptions.expressorders.meo.v1.3.a.legsindex", ftypes.UINT16)
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.liquidity_units_index = ProtoField.new("Liquidity Units Index", "miax.sapphireoptions.expressorders.meo.v1.3.a.liquidityunitsindex", ftypes.UINT16)
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.order_response_index = ProtoField.new("Order Response Index", "miax.sapphireoptions.expressorders.meo.v1.3.a.orderresponseindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_miax_sapphireoptions_expressorders_meo_v1_3_a.experts.undecoded = ProtoExpert.new("miax.sapphireoptions.expressorders.meo.v1.3.a.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.experts.trailing_bytes = ProtoExpert.new("miax.sapphireoptions.expressorders.meo.v1.3.a.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.experts.sesm_packet_length_too_small = ProtoExpert.new("miax.sapphireoptions.expressorders.meo.v1.3.a.sesmpacketlengthtoosmall", "Sesm Packet Length too small to reach the end of its Sesm Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Miax SapphireOptions ExpressOrders Meo 1.3.a Formatting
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
miax_sapphireoptions_expressorders_meo_v1_3_a.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Miax SapphireOptions ExpressOrders Meo 1.3.a Element Dissection Options
show.application_messages = true
show.structs = true
show.session_messages = true
show.repeating_groups = true
show.headers = true
show.padding = false
show.indexes = true

-- Register Miax SapphireOptions ExpressOrders Meo 1.3.a Show Options
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_miax_sapphireoptions_expressorders_meo_v1_3_a.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_miax_sapphireoptions_expressorders_meo_v1_3_a.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_miax_sapphireoptions_expressorders_meo_v1_3_a.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_miax_sapphireoptions_expressorders_meo_v1_3_a.prefs.show_application_messages then
    show.application_messages = omi_miax_sapphireoptions_expressorders_meo_v1_3_a.prefs.show_application_messages
  end
  if show.headers ~= omi_miax_sapphireoptions_expressorders_meo_v1_3_a.prefs.show_headers then
    show.headers = omi_miax_sapphireoptions_expressorders_meo_v1_3_a.prefs.show_headers
  end
  if show.padding ~= omi_miax_sapphireoptions_expressorders_meo_v1_3_a.prefs.show_padding then
    show.padding = omi_miax_sapphireoptions_expressorders_meo_v1_3_a.prefs.show_padding
  end
  if show.repeating_groups ~= omi_miax_sapphireoptions_expressorders_meo_v1_3_a.prefs.show_repeating_groups then
    show.repeating_groups = omi_miax_sapphireoptions_expressorders_meo_v1_3_a.prefs.show_repeating_groups
  end
  if show.session_messages ~= omi_miax_sapphireoptions_expressorders_meo_v1_3_a.prefs.show_session_messages then
    show.session_messages = omi_miax_sapphireoptions_expressorders_meo_v1_3_a.prefs.show_session_messages
  end
  if show.structs ~= omi_miax_sapphireoptions_expressorders_meo_v1_3_a.prefs.show_structs then
    show.structs = omi_miax_sapphireoptions_expressorders_meo_v1_3_a.prefs.show_structs
  end
  if show.indexes ~= omi_miax_sapphireoptions_expressorders_meo_v1_3_a.prefs.show_indexes then
    show.indexes = omi_miax_sapphireoptions_expressorders_meo_v1_3_a.prefs.show_indexes
  end
  if miax_sapphireoptions_expressorders_meo_v1_3_a.timestamp_format ~= omi_miax_sapphireoptions_expressorders_meo_v1_3_a.prefs.timestamp_format then
    miax_sapphireoptions_expressorders_meo_v1_3_a.timestamp_format = omi_miax_sapphireoptions_expressorders_meo_v1_3_a.prefs.timestamp_format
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
-- Miax SapphireOptions ExpressOrders Meo 1.3.a Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Action

miax_sapphireoptions_expressorders_meo_v1_3_a.action = {}

-- Size: Action
miax_sapphireoptions_expressorders_meo_v1_3_a.action.size = 1

-- Parse: Action
miax_sapphireoptions_expressorders_meo_v1_3_a.action.parse = TvbRange.string

-- Display: Action
miax_sapphireoptions_expressorders_meo_v1_3_a.action.labels = {
  ["S"] = "Action: Set (S)",
  ["D"] = "Action: Delete (D)",
  ["A"] = "Action: Assign (A)",
  ["U"] = "Action: Unassign (U)",
}

miax_sapphireoptions_expressorders_meo_v1_3_a.action.display = function(value)
  return miax_sapphireoptions_expressorders_meo_v1_3_a.action.labels[value] or "Action: Unknown("..value..")"
end

-- Dissect: Action
miax_sapphireoptions_expressorders_meo_v1_3_a.action.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.action.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.action.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.action, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Active On Sapphire: Indicates if this symbol is tradable on Sapphire in the current session

miax_sapphireoptions_expressorders_meo_v1_3_a.active_on_sapphire = {}

-- Size: Active On Sapphire
miax_sapphireoptions_expressorders_meo_v1_3_a.active_on_sapphire.size = 1

-- Parse: Active On Sapphire
miax_sapphireoptions_expressorders_meo_v1_3_a.active_on_sapphire.parse = TvbRange.string

-- Display: Active On Sapphire
miax_sapphireoptions_expressorders_meo_v1_3_a.active_on_sapphire.labels = {
  ["A"] = "Active On Sapphire: Active Tradable On Sapphire (A)",
  ["I"] = "Active On Sapphire: Inactive Not Tradable On Sapphire (I)",
}

miax_sapphireoptions_expressorders_meo_v1_3_a.active_on_sapphire.display = function(value)
  return miax_sapphireoptions_expressorders_meo_v1_3_a.active_on_sapphire.labels[value] or "Active On Sapphire: Unknown("..value..")"
end

-- Dissect: Active On Sapphire
miax_sapphireoptions_expressorders_meo_v1_3_a.active_on_sapphire.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.active_on_sapphire.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.active_on_sapphire.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.active_on_sapphire.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.active_on_sapphire, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Allowable Engagement Percentage: Percentage of order size at which the Member wants Sapphire to
-- trigger ARM protection for this underlying. Minimum value is 1 (1%). Maximum is 65,535 (65,535%)

miax_sapphireoptions_expressorders_meo_v1_3_a.allowable_engagement_percentage = {}

-- Size: Allowable Engagement Percentage
miax_sapphireoptions_expressorders_meo_v1_3_a.allowable_engagement_percentage.size = 4

-- Parse: Allowable Engagement Percentage
miax_sapphireoptions_expressorders_meo_v1_3_a.allowable_engagement_percentage.parse = TvbRange.le_uint

-- Display: Allowable Engagement Percentage
miax_sapphireoptions_expressorders_meo_v1_3_a.allowable_engagement_percentage.display = function(value)
  return "Allowable Engagement Percentage: "..value
end

-- Dissect: Allowable Engagement Percentage
miax_sapphireoptions_expressorders_meo_v1_3_a.allowable_engagement_percentage.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.allowable_engagement_percentage.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.allowable_engagement_percentage.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.allowable_engagement_percentage.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.allowable_engagement_percentage, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Application Protocol: Eg: MEI1.0 (right padded with spaces)

miax_sapphireoptions_expressorders_meo_v1_3_a.application_protocol = {}

-- Size: Application Protocol
miax_sapphireoptions_expressorders_meo_v1_3_a.application_protocol.size = 8

-- Display: Application Protocol
miax_sapphireoptions_expressorders_meo_v1_3_a.application_protocol.display = function(value)
  return "Application Protocol: "..value
end

-- Dissect: Application Protocol
miax_sapphireoptions_expressorders_meo_v1_3_a.application_protocol.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.application_protocol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.application_protocol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.application_protocol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Arm 2 Counting Period: Counting Period in milliseconds in which the number of unique ARM triggers
-- cannot exceed the configured ARM Threshold Count specified for ARM2 protection

miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_counting_period = {}

-- Size: Arm 2 Counting Period
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_counting_period.size = 4

-- Parse: Arm 2 Counting Period
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_counting_period.parse = TvbRange.le_uint

-- Display: Arm 2 Counting Period
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_counting_period.display = function(value)
  return "Arm 2 Counting Period: "..value
end

-- Dissect: Arm 2 Counting Period
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_counting_period.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_counting_period.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_counting_period.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_counting_period.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.arm_2_counting_period, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Arm 2 Settings Update Status

miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_settings_update_status = {}

-- Size: Arm 2 Settings Update Status
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_settings_update_status.size = 1

-- Parse: Arm 2 Settings Update Status
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_settings_update_status.parse = TvbRange.string

-- Display: Arm 2 Settings Update Status
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_settings_update_status.display = function(value)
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
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_settings_update_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_settings_update_status.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_settings_update_status.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_settings_update_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.arm_2_settings_update_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Arm Settings Update Status

miax_sapphireoptions_expressorders_meo_v1_3_a.arm_settings_update_status = {}

-- Size: Arm Settings Update Status
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_settings_update_status.size = 1

-- Parse: Arm Settings Update Status
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_settings_update_status.parse = TvbRange.string

-- Display: Arm Settings Update Status
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_settings_update_status.display = function(value)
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
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_settings_update_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_settings_update_status.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_settings_update_status.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_settings_update_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.arm_settings_update_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Arm Threshold Count: Number of unique ARM triggers for the Counting Period that will trigger ARM2
-- Firm Level protection

miax_sapphireoptions_expressorders_meo_v1_3_a.arm_threshold_count = {}

-- Size: Arm Threshold Count
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_threshold_count.size = 4

-- Parse: Arm Threshold Count
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_threshold_count.parse = TvbRange.le_uint

-- Display: Arm Threshold Count
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_threshold_count.display = function(value)
  return "Arm Threshold Count: "..value
end

-- Dissect: Arm Threshold Count
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_threshold_count.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_threshold_count.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_threshold_count.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_threshold_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.arm_threshold_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Assignment Settings Status

miax_sapphireoptions_expressorders_meo_v1_3_a.assignment_settings_status = {}

-- Size: Assignment Settings Status
miax_sapphireoptions_expressorders_meo_v1_3_a.assignment_settings_status.size = 1

-- Parse: Assignment Settings Status
miax_sapphireoptions_expressorders_meo_v1_3_a.assignment_settings_status.parse = TvbRange.string

-- Display: Assignment Settings Status
miax_sapphireoptions_expressorders_meo_v1_3_a.assignment_settings_status.display = function(value)
  if value == " " then
    return "Assignment Settings Status: Settings Applied Successfully (<whitespace>)"
  end
  if value == "A" then
    return "Assignment Settings Status: Invalid Action (A)"
  end
  if value == "M" then
    return "Assignment Settings Status: Unknown Mpid (M)"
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
miax_sapphireoptions_expressorders_meo_v1_3_a.assignment_settings_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.assignment_settings_status.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.assignment_settings_status.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.assignment_settings_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.assignment_settings_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Away Market Maker Origin Multiplier: Contra side Away Market Maker Origin Multiplier. Valid value
-- range: Please refer to Regulatory Circular

miax_sapphireoptions_expressorders_meo_v1_3_a.away_market_maker_origin_multiplier = {}

-- Size: Away Market Maker Origin Multiplier
miax_sapphireoptions_expressorders_meo_v1_3_a.away_market_maker_origin_multiplier.size = 2

-- Parse: Away Market Maker Origin Multiplier
miax_sapphireoptions_expressorders_meo_v1_3_a.away_market_maker_origin_multiplier.parse = TvbRange.le_uint

-- Display: Away Market Maker Origin Multiplier
miax_sapphireoptions_expressorders_meo_v1_3_a.away_market_maker_origin_multiplier.display = function(value)
  return "Away Market Maker Origin Multiplier: "..value
end

-- Dissect: Away Market Maker Origin Multiplier
miax_sapphireoptions_expressorders_meo_v1_3_a.away_market_maker_origin_multiplier.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.away_market_maker_origin_multiplier.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.away_market_maker_origin_multiplier.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.away_market_maker_origin_multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.away_market_maker_origin_multiplier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Broker Dealer Origin Multiplier: Contra side Broker Dealer Origin Multiplier. Valid value range:
-- Please refer to Regulatory Circular

miax_sapphireoptions_expressorders_meo_v1_3_a.broker_dealer_origin_multiplier = {}

-- Size: Broker Dealer Origin Multiplier
miax_sapphireoptions_expressorders_meo_v1_3_a.broker_dealer_origin_multiplier.size = 2

-- Parse: Broker Dealer Origin Multiplier
miax_sapphireoptions_expressorders_meo_v1_3_a.broker_dealer_origin_multiplier.parse = TvbRange.le_uint

-- Display: Broker Dealer Origin Multiplier
miax_sapphireoptions_expressorders_meo_v1_3_a.broker_dealer_origin_multiplier.display = function(value)
  return "Broker Dealer Origin Multiplier: "..value
end

-- Dissect: Broker Dealer Origin Multiplier
miax_sapphireoptions_expressorders_meo_v1_3_a.broker_dealer_origin_multiplier.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.broker_dealer_origin_multiplier.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.broker_dealer_origin_multiplier.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.broker_dealer_origin_multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.broker_dealer_origin_multiplier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bulk Order Index: Bulk Liquidity Index assigned by Sapphire to each Order in bulk Liquidity
-- (order position in the bulk liquidity). Set to zero for Complex binary order

miax_sapphireoptions_expressorders_meo_v1_3_a.bulk_order_index = {}

-- Size: Bulk Order Index
miax_sapphireoptions_expressorders_meo_v1_3_a.bulk_order_index.size = 1

-- Parse: Bulk Order Index
miax_sapphireoptions_expressorders_meo_v1_3_a.bulk_order_index.parse = TvbRange.uint

-- Display: Bulk Order Index
miax_sapphireoptions_expressorders_meo_v1_3_a.bulk_order_index.display = function(value)
  return "Bulk Order Index: "..value
end

-- Dissect: Bulk Order Index
miax_sapphireoptions_expressorders_meo_v1_3_a.bulk_order_index.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.bulk_order_index.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.bulk_order_index.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.bulk_order_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.bulk_order_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bulk Order Status

miax_sapphireoptions_expressorders_meo_v1_3_a.bulk_order_status = {}

-- Size: Bulk Order Status
miax_sapphireoptions_expressorders_meo_v1_3_a.bulk_order_status.size = 1

-- Parse: Bulk Order Status
miax_sapphireoptions_expressorders_meo_v1_3_a.bulk_order_status.parse = TvbRange.string

-- Display: Bulk Order Status
miax_sapphireoptions_expressorders_meo_v1_3_a.bulk_order_status.display = function(value)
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
miax_sapphireoptions_expressorders_meo_v1_3_a.bulk_order_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.bulk_order_status.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.bulk_order_status.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.bulk_order_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.bulk_order_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Call Or Put: Option Type

miax_sapphireoptions_expressorders_meo_v1_3_a.call_or_put = {}

-- Size: Call Or Put
miax_sapphireoptions_expressorders_meo_v1_3_a.call_or_put.size = 1

-- Parse: Call Or Put
miax_sapphireoptions_expressorders_meo_v1_3_a.call_or_put.parse = TvbRange.string

-- Display: Call Or Put
miax_sapphireoptions_expressorders_meo_v1_3_a.call_or_put.labels = {
  ["C"] = "Call Or Put: Call (C)",
  ["P"] = "Call Or Put: Put (P)",
}

miax_sapphireoptions_expressorders_meo_v1_3_a.call_or_put.display = function(value)
  return miax_sapphireoptions_expressorders_meo_v1_3_a.call_or_put.labels[value] or "Call Or Put: Unknown("..value..")"
end

-- Dissect: Call Or Put
miax_sapphireoptions_expressorders_meo_v1_3_a.call_or_put.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.call_or_put.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.call_or_put.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.call_or_put.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.call_or_put, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cancel Reason

miax_sapphireoptions_expressorders_meo_v1_3_a.cancel_reason = {}

-- Size: Cancel Reason
miax_sapphireoptions_expressorders_meo_v1_3_a.cancel_reason.size = 1

-- Parse: Cancel Reason
miax_sapphireoptions_expressorders_meo_v1_3_a.cancel_reason.parse = TvbRange.string

-- Display: Cancel Reason
miax_sapphireoptions_expressorders_meo_v1_3_a.cancel_reason.labels = {
  ["B"] = "Cancel Reason: Sapphire Help Desk Initiated Cancel (B)",
  ["G"] = "Cancel Reason: Auto Replace Order Canceled Due To Reject Of The Replacement Request (G)",
  ["K"] = "Cancel Reason: Complex Strategy Leg Has Wide Mbbo (K)",
  ["A"] = "Cancel Reason: Price Protection Canceled (A)",
  ["C"] = "Cancel Reason: Cancel Of Resting Order Crossed By Opposite Side Order Of Same Mpid Or Firm (C)",
  ["D"] = "Cancel Reason: Luld Canceled (D)",
  ["E"] = "Cancel Reason: Strategy Is Not Open For Trading (E)",
  ["J"] = "Cancel Reason: Standard Order Is Canceled As A Result Of Cancel Replace Request (J)",
  ["S"] = "Cancel Reason: Cancel For Unexecuted Part Of Order (S)",
  ["Q"] = "Cancel Reason: Canceled Due To Single Side Liquidity Protection Trigger (Q)",
  ["I"] = "Cancel Reason: Standard Order Canceled Due To Replace Request While Blocked By Slap Protection (I)",
  ["Z"] = "Cancel Reason: Undefined Reason (Z)",
  ["*"] = "Cancel Reason: Downgraded From Older Version (*)",
}

miax_sapphireoptions_expressorders_meo_v1_3_a.cancel_reason.display = function(value)
  return miax_sapphireoptions_expressorders_meo_v1_3_a.cancel_reason.labels[value] or "Cancel Reason: Unknown("..value..")"
end

-- Dissect: Cancel Reason
miax_sapphireoptions_expressorders_meo_v1_3_a.cancel_reason.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.cancel_reason.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.cancel_reason.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.cancel_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.cancel_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Client Message Id: Unique message ID assigned by the firm

miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id = {}

-- Size: Client Message Id
miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.size = 4

-- Parse: Client Message Id
miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.parse = TvbRange.le_uint

-- Display: Client Message Id
miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.display = function(value)
  return "Client Message Id: "..value
end

-- Dissect: Client Message Id
miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.client_message_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Client Order Id: Client order ID in Simple Binary Order. Set to zero for Complex Binary order

miax_sapphireoptions_expressorders_meo_v1_3_a.client_order_id = {}

-- Size: Client Order Id
miax_sapphireoptions_expressorders_meo_v1_3_a.client_order_id.size = 4

-- Parse: Client Order Id
miax_sapphireoptions_expressorders_meo_v1_3_a.client_order_id.parse = TvbRange.le_uint

-- Display: Client Order Id
miax_sapphireoptions_expressorders_meo_v1_3_a.client_order_id.display = function(value)
  return "Client Order Id: "..value
end

-- Dissect: Client Order Id
miax_sapphireoptions_expressorders_meo_v1_3_a.client_order_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.client_order_id.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.client_order_id.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.client_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.client_order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Client Send Time: Firm's send time for the Liquidities. Nanoseconds since Epoch

miax_sapphireoptions_expressorders_meo_v1_3_a.client_send_time = {}

-- Size: Client Send Time
miax_sapphireoptions_expressorders_meo_v1_3_a.client_send_time.size = 8

-- Parse: Client Send Time
miax_sapphireoptions_expressorders_meo_v1_3_a.client_send_time.parse = TvbRange.le_uint64

-- Dissect: Client Send Time
miax_sapphireoptions_expressorders_meo_v1_3_a.client_send_time.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.client_send_time.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.client_send_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.client_send_time
  if miax_sapphireoptions_expressorders_meo_v1_3_a.timestamp_format == 3 then field = omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.client_send_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Closing Time: Expressed in HH:MM:SS format. e.g.: 16:15:00

miax_sapphireoptions_expressorders_meo_v1_3_a.closing_time = {}

-- Size: Closing Time
miax_sapphireoptions_expressorders_meo_v1_3_a.closing_time.size = 8

-- Parse: Closing Time
miax_sapphireoptions_expressorders_meo_v1_3_a.closing_time.parse = TvbRange.string

-- Display: Closing Time
miax_sapphireoptions_expressorders_meo_v1_3_a.closing_time.display = function(value)
  return "Closing Time: "..value
end

-- Dissect: Closing Time
miax_sapphireoptions_expressorders_meo_v1_3_a.closing_time.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.closing_time.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.closing_time.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.closing_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.closing_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Computer Id: ID issued by MIAX during initial setup

miax_sapphireoptions_expressorders_meo_v1_3_a.computer_id = {}

-- Size: Computer Id
miax_sapphireoptions_expressorders_meo_v1_3_a.computer_id.size = 8

-- Display: Computer Id
miax_sapphireoptions_expressorders_meo_v1_3_a.computer_id.display = function(value)
  return "Computer Id: "..value
end

-- Dissect: Computer Id
miax_sapphireoptions_expressorders_meo_v1_3_a.computer_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.computer_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.computer_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.computer_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Counting Period: Duration (in number of milliseconds) in which Engagement percentage is
-- calculated in order to determine if the MPID should be put on ARM protection for this underlying.
-- Allowable Range: 100 to 15,000 milliseconds

miax_sapphireoptions_expressorders_meo_v1_3_a.counting_period = {}

-- Size: Counting Period
miax_sapphireoptions_expressorders_meo_v1_3_a.counting_period.size = 2

-- Parse: Counting Period
miax_sapphireoptions_expressorders_meo_v1_3_a.counting_period.parse = TvbRange.le_uint

-- Display: Counting Period
miax_sapphireoptions_expressorders_meo_v1_3_a.counting_period.display = function(value)
  return "Counting Period: "..value
end

-- Dissect: Counting Period
miax_sapphireoptions_expressorders_meo_v1_3_a.counting_period.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.counting_period.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.counting_period.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.counting_period.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.counting_period, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- End Sequence Number: Sequence number of the last packet to be retransmitted

miax_sapphireoptions_expressorders_meo_v1_3_a.end_sequence_number = {}

-- Size: End Sequence Number
miax_sapphireoptions_expressorders_meo_v1_3_a.end_sequence_number.size = 8

-- Parse: End Sequence Number
miax_sapphireoptions_expressorders_meo_v1_3_a.end_sequence_number.parse = TvbRange.le_uint64

-- Display: End Sequence Number
miax_sapphireoptions_expressorders_meo_v1_3_a.end_sequence_number.display = function(value)
  return "End Sequence Number: "..value
end

-- Dissect: End Sequence Number
miax_sapphireoptions_expressorders_meo_v1_3_a.end_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.end_sequence_number.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.end_sequence_number.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.end_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.end_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Engine Sequence Number: Sapphire Engine sequence number of this cancel

miax_sapphireoptions_expressorders_meo_v1_3_a.engine_sequence_number = {}

-- Size: Engine Sequence Number
miax_sapphireoptions_expressorders_meo_v1_3_a.engine_sequence_number.size = 8

-- Parse: Engine Sequence Number
miax_sapphireoptions_expressorders_meo_v1_3_a.engine_sequence_number.parse = TvbRange.le_uint64

-- Display: Engine Sequence Number
miax_sapphireoptions_expressorders_meo_v1_3_a.engine_sequence_number.display = function(value)
  return "Engine Sequence Number: "..value
end

-- Dissect: Engine Sequence Number
miax_sapphireoptions_expressorders_meo_v1_3_a.engine_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.engine_sequence_number.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.engine_sequence_number.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.engine_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.engine_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Engine Transaction Time: Unique timestamp, assigned by the Sapphire Matching Engine, for orders
-- processed successfully and zero if rejected

miax_sapphireoptions_expressorders_meo_v1_3_a.engine_transaction_time = {}

-- Size: Engine Transaction Time
miax_sapphireoptions_expressorders_meo_v1_3_a.engine_transaction_time.size = 8

-- Parse: Engine Transaction Time
miax_sapphireoptions_expressorders_meo_v1_3_a.engine_transaction_time.parse = TvbRange.le_uint64

-- Display: Engine Transaction Time
miax_sapphireoptions_expressorders_meo_v1_3_a.engine_transaction_time.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if miax_sapphireoptions_expressorders_meo_v1_3_a.timestamp_format == 0 then
    return "Engine Transaction Time: "..value
  end

  -- Parse nanoseconds since midnight
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  -- Full datetime mode (the day the frame that carried it settled on)
  if miax_sapphireoptions_expressorders_meo_v1_3_a.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if miax_sapphireoptions_expressorders_meo_v1_3_a.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Engine Transaction Time: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%09d", nanoseconds).." America/New York"
      end

      local format = miax_sapphireoptions_expressorders_meo_v1_3_a.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Engine Transaction Time: "..os.date(format, settled + seconds)..string.format("%09d", nanoseconds)
    end
  end

  -- Time of day mode
  return "Engine Transaction Time: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", nanoseconds)
end

-- Dissect: Engine Transaction Time
miax_sapphireoptions_expressorders_meo_v1_3_a.engine_transaction_time.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.engine_transaction_time.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.engine_transaction_time.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.engine_transaction_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.engine_transaction_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Event Reason

miax_sapphireoptions_expressorders_meo_v1_3_a.event_reason = {}

-- Size: Event Reason
miax_sapphireoptions_expressorders_meo_v1_3_a.event_reason.size = 1

-- Parse: Event Reason
miax_sapphireoptions_expressorders_meo_v1_3_a.event_reason.parse = TvbRange.string

-- Display: Event Reason
miax_sapphireoptions_expressorders_meo_v1_3_a.event_reason.labels = {
  ["A"] = "Event Reason: This Event Resulted From Automaticmarket Driven Event (A)",
  ["M"] = "Event Reason: Sapphire Manually Initiated This Event (M)",
}

miax_sapphireoptions_expressorders_meo_v1_3_a.event_reason.display = function(value)
  return miax_sapphireoptions_expressorders_meo_v1_3_a.event_reason.labels[value] or "Event Reason: Unknown("..value..")"
end

-- Dissect: Event Reason
miax_sapphireoptions_expressorders_meo_v1_3_a.event_reason.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.event_reason.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.event_reason.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.event_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.event_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Execution Id: Sapphire execution ID

miax_sapphireoptions_expressorders_meo_v1_3_a.execution_id = {}

-- Size: Execution Id
miax_sapphireoptions_expressorders_meo_v1_3_a.execution_id.size = 8

-- Parse: Execution Id
miax_sapphireoptions_expressorders_meo_v1_3_a.execution_id.parse = TvbRange.le_uint64

-- Display: Execution Id
miax_sapphireoptions_expressorders_meo_v1_3_a.execution_id.display = function(value)
  return "Execution Id: "..value
end

-- Dissect: Execution Id
miax_sapphireoptions_expressorders_meo_v1_3_a.execution_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.execution_id.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.execution_id.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.execution_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.execution_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expected Event Time: Expected time of start of the event. When underlying trading status is H or
-- C, this will be 0 (zero). When underlying trading status is R or O, this will be the time at
-- which the opening/reopening process will start for this Underlying Symbol

miax_sapphireoptions_expressorders_meo_v1_3_a.expected_event_time = {}

-- Size: Expected Event Time
miax_sapphireoptions_expressorders_meo_v1_3_a.expected_event_time.size = 8

-- Parse: Expected Event Time
miax_sapphireoptions_expressorders_meo_v1_3_a.expected_event_time.parse = TvbRange.le_uint64

-- Display: Expected Event Time
miax_sapphireoptions_expressorders_meo_v1_3_a.expected_event_time.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if miax_sapphireoptions_expressorders_meo_v1_3_a.timestamp_format == 0 then
    return "Expected Event Time: "..value
  end

  -- Parse nanoseconds since midnight
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  -- Full datetime mode (the day the frame that carried it settled on)
  if miax_sapphireoptions_expressorders_meo_v1_3_a.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if miax_sapphireoptions_expressorders_meo_v1_3_a.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Expected Event Time: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%09d", nanoseconds).." America/New York"
      end

      local format = miax_sapphireoptions_expressorders_meo_v1_3_a.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Expected Event Time: "..os.date(format, settled + seconds)..string.format("%09d", nanoseconds)
    end
  end

  -- Time of day mode
  return "Expected Event Time: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", nanoseconds)
end

-- Dissect: Expected Event Time
miax_sapphireoptions_expressorders_meo_v1_3_a.expected_event_time.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.expected_event_time.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.expected_event_time.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.expected_event_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.expected_event_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expiration Date: Expiration date of the option in YYYYMMDD format

miax_sapphireoptions_expressorders_meo_v1_3_a.expiration_date = {}

-- Size: Expiration Date
miax_sapphireoptions_expressorders_meo_v1_3_a.expiration_date.size = 8

-- Display: Expiration Date
miax_sapphireoptions_expressorders_meo_v1_3_a.expiration_date.display = function(value)
  if #value < 8 then
    return "Expiration Date: "..value
  end

  return "Expiration Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Expiration Date
miax_sapphireoptions_expressorders_meo_v1_3_a.expiration_date.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.expiration_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.expiration_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.expiration_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Firm Origin Multiplier: Contra side Firm Origin Multiplier. Valid value range: Please refer to
-- Regulatory Circular

miax_sapphireoptions_expressorders_meo_v1_3_a.firm_origin_multiplier = {}

-- Size: Firm Origin Multiplier
miax_sapphireoptions_expressorders_meo_v1_3_a.firm_origin_multiplier.size = 2

-- Parse: Firm Origin Multiplier
miax_sapphireoptions_expressorders_meo_v1_3_a.firm_origin_multiplier.parse = TvbRange.le_uint

-- Display: Firm Origin Multiplier
miax_sapphireoptions_expressorders_meo_v1_3_a.firm_origin_multiplier.display = function(value)
  return "Firm Origin Multiplier: "..value
end

-- Dissect: Firm Origin Multiplier
miax_sapphireoptions_expressorders_meo_v1_3_a.firm_origin_multiplier.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.firm_origin_multiplier.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.firm_origin_multiplier.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.firm_origin_multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.firm_origin_multiplier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Goodbye Reason: Reason

miax_sapphireoptions_expressorders_meo_v1_3_a.goodbye_reason = {}

-- Size: Goodbye Reason
miax_sapphireoptions_expressorders_meo_v1_3_a.goodbye_reason.size = 1

-- Parse: Goodbye Reason
miax_sapphireoptions_expressorders_meo_v1_3_a.goodbye_reason.parse = TvbRange.string

-- Display: Goodbye Reason
miax_sapphireoptions_expressorders_meo_v1_3_a.goodbye_reason.labels = {
  ["B"] = "Goodbye Reason: Bad Sesm Packet (B)",
  ["L"] = "Goodbye Reason: Timed Out Waiting For Login Packet (L)",
  ["A"] = "Goodbye Reason: Application Terminating Connection (A)",
}

miax_sapphireoptions_expressorders_meo_v1_3_a.goodbye_reason.display = function(value)
  return miax_sapphireoptions_expressorders_meo_v1_3_a.goodbye_reason.labels[value] or "Goodbye Reason: Unknown("..value..")"
end

-- Dissect: Goodbye Reason
miax_sapphireoptions_expressorders_meo_v1_3_a.goodbye_reason.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.goodbye_reason.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.goodbye_reason.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.goodbye_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.goodbye_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Highest Sequence Number: The highest sequence number that the server currently has for the client

miax_sapphireoptions_expressorders_meo_v1_3_a.highest_sequence_number = {}

-- Size: Highest Sequence Number
miax_sapphireoptions_expressorders_meo_v1_3_a.highest_sequence_number.size = 8

-- Parse: Highest Sequence Number
miax_sapphireoptions_expressorders_meo_v1_3_a.highest_sequence_number.parse = TvbRange.le_uint64

-- Display: Highest Sequence Number
miax_sapphireoptions_expressorders_meo_v1_3_a.highest_sequence_number.display = function(value)
  return "Highest Sequence Number: "..value
end

-- Dissect: Highest Sequence Number
miax_sapphireoptions_expressorders_meo_v1_3_a.highest_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.highest_sequence_number.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.highest_sequence_number.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.highest_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.highest_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Invalid Order Count: Number of orders that were rejected (orders with status other than space)

miax_sapphireoptions_expressorders_meo_v1_3_a.invalid_order_count = {}

-- Size: Invalid Order Count
miax_sapphireoptions_expressorders_meo_v1_3_a.invalid_order_count.size = 1

-- Parse: Invalid Order Count
miax_sapphireoptions_expressorders_meo_v1_3_a.invalid_order_count.parse = TvbRange.uint

-- Display: Invalid Order Count
miax_sapphireoptions_expressorders_meo_v1_3_a.invalid_order_count.display = function(value)
  return "Invalid Order Count: "..value
end

-- Dissect: Invalid Order Count
miax_sapphireoptions_expressorders_meo_v1_3_a.invalid_order_count.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.invalid_order_count.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.invalid_order_count.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.invalid_order_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.invalid_order_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Price: Price of this execution

miax_sapphireoptions_expressorders_meo_v1_3_a.last_price = {}

-- Size: Last Price
miax_sapphireoptions_expressorders_meo_v1_3_a.last_price.size = 4

-- Parse: Last Price
miax_sapphireoptions_expressorders_meo_v1_3_a.last_price.parse = TvbRange.le_uint

-- Display: Last Price
miax_sapphireoptions_expressorders_meo_v1_3_a.last_price.display = function(value)
  return "Last Price: "..value
end

-- Translate: Last Price
miax_sapphireoptions_expressorders_meo_v1_3_a.last_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Last Price
miax_sapphireoptions_expressorders_meo_v1_3_a.last_price.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.last_price.size
  local range = buffer(offset, length)
  local raw = miax_sapphireoptions_expressorders_meo_v1_3_a.last_price.parse(range)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.last_price.translate(raw)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.last_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.last_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Size: Number of contracts executed (not cumulative)

miax_sapphireoptions_expressorders_meo_v1_3_a.last_size = {}

-- Size: Last Size
miax_sapphireoptions_expressorders_meo_v1_3_a.last_size.size = 4

-- Parse: Last Size
miax_sapphireoptions_expressorders_meo_v1_3_a.last_size.parse = TvbRange.le_uint

-- Display: Last Size
miax_sapphireoptions_expressorders_meo_v1_3_a.last_size.display = function(value)
  return "Last Size: "..value
end

-- Dissect: Last Size
miax_sapphireoptions_expressorders_meo_v1_3_a.last_size.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.last_size.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.last_size.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.last_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.last_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Ratio Qty: The ratio of this individual leg. Number of option contracts or Number of stock
-- shares for this leg is: LegRatioQty * Size

miax_sapphireoptions_expressorders_meo_v1_3_a.leg_ratio_qty = {}

-- Size: Leg Ratio Qty
miax_sapphireoptions_expressorders_meo_v1_3_a.leg_ratio_qty.size = 4

-- Parse: Leg Ratio Qty
miax_sapphireoptions_expressorders_meo_v1_3_a.leg_ratio_qty.parse = TvbRange.le_uint

-- Display: Leg Ratio Qty
miax_sapphireoptions_expressorders_meo_v1_3_a.leg_ratio_qty.display = function(value)
  return "Leg Ratio Qty: "..value
end

-- Dissect: Leg Ratio Qty
miax_sapphireoptions_expressorders_meo_v1_3_a.leg_ratio_qty.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.leg_ratio_qty.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.leg_ratio_qty.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.leg_ratio_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.leg_ratio_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Side: The side of this individual leg

miax_sapphireoptions_expressorders_meo_v1_3_a.leg_side = {}

-- Size: Leg Side
miax_sapphireoptions_expressorders_meo_v1_3_a.leg_side.size = 1

-- Parse: Leg Side
miax_sapphireoptions_expressorders_meo_v1_3_a.leg_side.parse = TvbRange.string

-- Display: Leg Side
miax_sapphireoptions_expressorders_meo_v1_3_a.leg_side.labels = {
  ["B"] = "Leg Side: Bid (B)",
  ["A"] = "Leg Side: Ask (A)",
}

miax_sapphireoptions_expressorders_meo_v1_3_a.leg_side.display = function(value)
  return miax_sapphireoptions_expressorders_meo_v1_3_a.leg_side.labels[value] or "Leg Side: Unknown("..value..")"
end

-- Dissect: Leg Side
miax_sapphireoptions_expressorders_meo_v1_3_a.leg_side.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.leg_side.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.leg_side.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.leg_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.leg_side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Liquidity Indicator: Order Traded as specified in this billing field

miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_indicator = {}

-- Size: Liquidity Indicator
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_indicator.size = 1

-- Parse: Liquidity Indicator
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_indicator.parse = TvbRange.string

-- Display: Liquidity Indicator
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_indicator.display = function(value)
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
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_indicator.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_indicator.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_indicator.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.liquidity_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Liquidity Type

miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_type = {}

-- Size: Liquidity Type
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_type.size = 1

-- Parse: Liquidity Type
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_type.parse = TvbRange.string

-- Display: Liquidity Type
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_type.labels = {
  ["O"] = "Liquidity Type: Simple Binary Order (O)",
  ["X"] = "Liquidity Type: Complex Binary Order (X)",
}

miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_type.display = function(value)
  return miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_type.labels[value] or "Liquidity Type: Unknown("..value..")"
end

-- Dissect: Liquidity Type
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_type.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_type.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.liquidity_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Liquidity Unit Bytes: Liquidity unit bytes after a type the document does not define

miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_unit_bytes = {}

-- Size: Liquidity Unit Bytes
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_unit_bytes.size = 39

-- Parse: Liquidity Unit Bytes
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_unit_bytes.parse = TvbRange.bytes

-- Display: Liquidity Unit Bytes
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_unit_bytes.display = function(value)
  return "Liquidity Unit Bytes: "..value
end

-- Dissect: Liquidity Unit Bytes
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_unit_bytes.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_unit_bytes.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_unit_bytes.parse(range):tohex(false, " ")
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_unit_bytes.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.liquidity_unit_bytes, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Liquidity Unit Count: Number of Orders, Cancels, Replaces in this bulk message

miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_unit_count = {}

-- Size: Liquidity Unit Count
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_unit_count.size = 1

-- Parse: Liquidity Unit Count
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_unit_count.parse = TvbRange.uint

-- Display: Liquidity Unit Count
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_unit_count.display = function(value)
  return "Liquidity Unit Count: "..value
end

-- Dissect: Liquidity Unit Count
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_unit_count.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_unit_count.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_unit_count.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_unit_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.liquidity_unit_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Liquidity Unit Type: Liquidity unit type: AutoReplace Order (A), Standard Binary Order - New (O),
-- Standard Binary Order - Cancel/Replace (R) or Standard Binary Order - Cancel (C)

miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_unit_type = {}

-- Size: Liquidity Unit Type
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_unit_type.size = 1

-- Parse: Liquidity Unit Type
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_unit_type.parse = TvbRange.string

-- Display: Liquidity Unit Type
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_unit_type.labels = {
  ["A"] = "Liquidity Unit Type: Auto Replace Order (A)",
  ["O"] = "Liquidity Unit Type: Standard Binary Order New (O)",
  ["R"] = "Liquidity Unit Type: Standard Binary Order Cancel Replace (R)",
  ["C"] = "Liquidity Unit Type: Standard Binary Order Cancel (C)",
}

miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_unit_type.display = function(value)
  return miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_unit_type.labels[value] or "Liquidity Unit Type: Unknown("..value..")"
end

-- Dissect: Liquidity Unit Type
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_unit_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_unit_type.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_unit_type.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_unit_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.liquidity_unit_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Login Status

miax_sapphireoptions_expressorders_meo_v1_3_a.login_status = {}

-- Size: Login Status
miax_sapphireoptions_expressorders_meo_v1_3_a.login_status.size = 1

-- Parse: Login Status
miax_sapphireoptions_expressorders_meo_v1_3_a.login_status.parse = TvbRange.string

-- Display: Login Status
miax_sapphireoptions_expressorders_meo_v1_3_a.login_status.display = function(value)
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
miax_sapphireoptions_expressorders_meo_v1_3_a.login_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.login_status.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.login_status.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.login_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.login_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Logout Reason: Reason

miax_sapphireoptions_expressorders_meo_v1_3_a.logout_reason = {}

-- Size: Logout Reason
miax_sapphireoptions_expressorders_meo_v1_3_a.logout_reason.size = 1

-- Parse: Logout Reason
miax_sapphireoptions_expressorders_meo_v1_3_a.logout_reason.parse = TvbRange.string

-- Display: Logout Reason
miax_sapphireoptions_expressorders_meo_v1_3_a.logout_reason.display = function(value)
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
miax_sapphireoptions_expressorders_meo_v1_3_a.logout_reason.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.logout_reason.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.logout_reason.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.logout_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.logout_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Logout Text: Free form human readable text to provide more details beyond the reasons mentioned
-- above

miax_sapphireoptions_expressorders_meo_v1_3_a.logout_text = {}

-- Display: Logout Text
miax_sapphireoptions_expressorders_meo_v1_3_a.logout_text.display = function(value)
  return "Logout Text: "..value
end

-- Dissect runtime sized field: Logout Text
miax_sapphireoptions_expressorders_meo_v1_3_a.logout_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.logout_text.display(value, packet, parent, size)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.logout_text, range, value, display)

  return offset + size, value
end

-----------------------------------------------------------------------
-- Long Term Option

miax_sapphireoptions_expressorders_meo_v1_3_a.long_term_option = {}

-- Size: Long Term Option
miax_sapphireoptions_expressorders_meo_v1_3_a.long_term_option.size = 1

-- Parse: Long Term Option
miax_sapphireoptions_expressorders_meo_v1_3_a.long_term_option.parse = TvbRange.string

-- Display: Long Term Option
miax_sapphireoptions_expressorders_meo_v1_3_a.long_term_option.labels = {
  ["Y"] = "Long Term Option: Far Month Expiration As Defined By Sapphire Rules (Y)",
  ["N"] = "Long Term Option: Near Month Expiration As Defined By Sapphire Rules (N)",
}

miax_sapphireoptions_expressorders_meo_v1_3_a.long_term_option.display = function(value)
  return miax_sapphireoptions_expressorders_meo_v1_3_a.long_term_option.labels[value] or "Long Term Option: Unknown("..value..")"
end

-- Dissect: Long Term Option
miax_sapphireoptions_expressorders_meo_v1_3_a.long_term_option.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.long_term_option.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.long_term_option.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.long_term_option.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.long_term_option, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Maker Origin Multiplier: Contra side Market Maker Origin Multiplier. Valid value range:
-- Please refer to Regulatory Circular

miax_sapphireoptions_expressorders_meo_v1_3_a.market_maker_origin_multiplier = {}

-- Size: Market Maker Origin Multiplier
miax_sapphireoptions_expressorders_meo_v1_3_a.market_maker_origin_multiplier.size = 2

-- Parse: Market Maker Origin Multiplier
miax_sapphireoptions_expressorders_meo_v1_3_a.market_maker_origin_multiplier.parse = TvbRange.le_uint

-- Display: Market Maker Origin Multiplier
miax_sapphireoptions_expressorders_meo_v1_3_a.market_maker_origin_multiplier.display = function(value)
  return "Market Maker Origin Multiplier: "..value
end

-- Dissect: Market Maker Origin Multiplier
miax_sapphireoptions_expressorders_meo_v1_3_a.market_maker_origin_multiplier.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.market_maker_origin_multiplier.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.market_maker_origin_multiplier.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.market_maker_origin_multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.market_maker_origin_multiplier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mass Cancel Scope

miax_sapphireoptions_expressorders_meo_v1_3_a.mass_cancel_scope = {}

-- Size: Mass Cancel Scope
miax_sapphireoptions_expressorders_meo_v1_3_a.mass_cancel_scope.size = 1

-- Parse: Mass Cancel Scope
miax_sapphireoptions_expressorders_meo_v1_3_a.mass_cancel_scope.parse = TvbRange.string

-- Display: Mass Cancel Scope
miax_sapphireoptions_expressorders_meo_v1_3_a.mass_cancel_scope.labels = {
  ["A"] = "Mass Cancel Scope: Standard Mass Cancel (A)",
  ["D"] = "Mass Cancel Scope: Hybrid Mass Cancel (D)",
  ["S"] = "Mass Cancel Scope: Selective Liquidity Auto Purge Slap (S)",
}

miax_sapphireoptions_expressorders_meo_v1_3_a.mass_cancel_scope.display = function(value)
  return miax_sapphireoptions_expressorders_meo_v1_3_a.mass_cancel_scope.labels[value] or "Mass Cancel Scope: Unknown("..value..")"
end

-- Dissect: Mass Cancel Scope
miax_sapphireoptions_expressorders_meo_v1_3_a.mass_cancel_scope.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.mass_cancel_scope.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.mass_cancel_scope.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.mass_cancel_scope.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.mass_cancel_scope, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Meo Version: Eg: MEOX.X (where X.X is MEO version)

miax_sapphireoptions_expressorders_meo_v1_3_a.meo_version = {}

-- Size: Meo Version
miax_sapphireoptions_expressorders_meo_v1_3_a.meo_version.size = 8

-- Display: Meo Version
miax_sapphireoptions_expressorders_meo_v1_3_a.meo_version.display = function(value)
  return "Meo Version: "..value
end

-- Dissect: Meo Version
miax_sapphireoptions_expressorders_meo_v1_3_a.meo_version.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.meo_version.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.meo_version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.meo_version, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mpid: Sapphire assigned ID of the Member

miax_sapphireoptions_expressorders_meo_v1_3_a.mpid = {}

-- Size: Mpid
miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.size = 4

-- Display: Mpid
miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.display = function(value)
  return "Mpid: "..value
end

-- Dissect: Mpid
miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.mpid, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mvp: Number or price levels up to which the order will trade from the initial market price at
-- time of arrival. Negative value indicates MEO to use Exchange default value. Replaceable: N

miax_sapphireoptions_expressorders_meo_v1_3_a.mvp = {}

-- Size: Mvp
miax_sapphireoptions_expressorders_meo_v1_3_a.mvp.size = 1

-- Parse: Mvp
miax_sapphireoptions_expressorders_meo_v1_3_a.mvp.parse = TvbRange.int

-- Display: Mvp
miax_sapphireoptions_expressorders_meo_v1_3_a.mvp.display = function(value)
  return "Mvp: "..value
end

-- Dissect: Mvp
miax_sapphireoptions_expressorders_meo_v1_3_a.mvp.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.mvp.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.mvp.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.mvp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.mvp, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Net Price: The net limit price for the strategy. If Side is B, a positive number represents net
-- debit and a negative number net credit; if Side is A, a positive number represents net credit and
-- a negative number a net debit. Price of zero is net neutral transaction for either side

miax_sapphireoptions_expressorders_meo_v1_3_a.net_price = {}

-- Size: Net Price
miax_sapphireoptions_expressorders_meo_v1_3_a.net_price.size = 8

-- Parse: Net Price
miax_sapphireoptions_expressorders_meo_v1_3_a.net_price.parse = TvbRange.le_int64

-- Display: Net Price
miax_sapphireoptions_expressorders_meo_v1_3_a.net_price.display = function(value)
  return "Net Price: "..value
end

-- Translate: Net Price
miax_sapphireoptions_expressorders_meo_v1_3_a.net_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Net Price
miax_sapphireoptions_expressorders_meo_v1_3_a.net_price.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.net_price.size
  local range = buffer(offset, length)
  local raw = miax_sapphireoptions_expressorders_meo_v1_3_a.net_price.parse(range)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.net_price.translate(raw)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.net_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.net_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Non Priority Customer Origin Multiplier: Contra side Non-Priority Customer Origin Multiplier.
-- Valid value range: Please refer to Regulatory Circular

miax_sapphireoptions_expressorders_meo_v1_3_a.non_priority_customer_origin_multiplier = {}

-- Size: Non Priority Customer Origin Multiplier
miax_sapphireoptions_expressorders_meo_v1_3_a.non_priority_customer_origin_multiplier.size = 2

-- Parse: Non Priority Customer Origin Multiplier
miax_sapphireoptions_expressorders_meo_v1_3_a.non_priority_customer_origin_multiplier.parse = TvbRange.le_uint

-- Display: Non Priority Customer Origin Multiplier
miax_sapphireoptions_expressorders_meo_v1_3_a.non_priority_customer_origin_multiplier.display = function(value)
  return "Non Priority Customer Origin Multiplier: "..value
end

-- Dissect: Non Priority Customer Origin Multiplier
miax_sapphireoptions_expressorders_meo_v1_3_a.non_priority_customer_origin_multiplier.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.non_priority_customer_origin_multiplier.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.non_priority_customer_origin_multiplier.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.non_priority_customer_origin_multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.non_priority_customer_origin_multiplier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Notification Time: Time at which this was generated by Sapphire system

miax_sapphireoptions_expressorders_meo_v1_3_a.notification_time = {}

-- Size: Notification Time
miax_sapphireoptions_expressorders_meo_v1_3_a.notification_time.size = 8

-- Parse: Notification Time
miax_sapphireoptions_expressorders_meo_v1_3_a.notification_time.parse = TvbRange.le_uint64

-- Display: Notification Time
miax_sapphireoptions_expressorders_meo_v1_3_a.notification_time.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if miax_sapphireoptions_expressorders_meo_v1_3_a.timestamp_format == 0 then
    return "Notification Time: "..value
  end

  -- Parse nanoseconds since midnight
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  -- Full datetime mode (the day the frame that carried it settled on)
  if miax_sapphireoptions_expressorders_meo_v1_3_a.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if miax_sapphireoptions_expressorders_meo_v1_3_a.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Notification Time: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%09d", nanoseconds).." America/New York"
      end

      local format = miax_sapphireoptions_expressorders_meo_v1_3_a.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Notification Time: "..os.date(format, settled + seconds)..string.format("%09d", nanoseconds)
    end
  end

  -- Time of day mode
  return "Notification Time: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", nanoseconds)
end

-- Dissect: Notification Time
miax_sapphireoptions_expressorders_meo_v1_3_a.notification_time.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.notification_time.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.notification_time.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.notification_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.notification_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Notification Type

miax_sapphireoptions_expressorders_meo_v1_3_a.notification_type = {}

-- Size: Notification Type
miax_sapphireoptions_expressorders_meo_v1_3_a.notification_type.size = 1

-- Parse: Notification Type
miax_sapphireoptions_expressorders_meo_v1_3_a.notification_type.parse = TvbRange.string

-- Display: Notification Type
miax_sapphireoptions_expressorders_meo_v1_3_a.notification_type.labels = {
  ["T"] = "Notification Type: Triggered (T)",
  ["R"] = "Notification Type: Reset (R)",
  ["*"] = "Notification Type: Downgraded From Older Version (*)",
}

miax_sapphireoptions_expressorders_meo_v1_3_a.notification_type.display = function(value)
  return miax_sapphireoptions_expressorders_meo_v1_3_a.notification_type.labels[value] or "Notification Type: Unknown("..value..")"
end

-- Dissect: Notification Type
miax_sapphireoptions_expressorders_meo_v1_3_a.notification_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.notification_type.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.notification_type.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.notification_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.notification_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Legs: Number of Legs. Valid values: 2 to 12 (for Options only), 2 to 13 (for
-- Stock-tied)

miax_sapphireoptions_expressorders_meo_v1_3_a.number_of_legs = {}

-- Size: Number Of Legs
miax_sapphireoptions_expressorders_meo_v1_3_a.number_of_legs.size = 1

-- Parse: Number Of Legs
miax_sapphireoptions_expressorders_meo_v1_3_a.number_of_legs.parse = TvbRange.uint

-- Display: Number Of Legs
miax_sapphireoptions_expressorders_meo_v1_3_a.number_of_legs.display = function(value)
  return "Number Of Legs: "..value
end

-- Dissect: Number Of Legs
miax_sapphireoptions_expressorders_meo_v1_3_a.number_of_legs.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.number_of_legs.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.number_of_legs.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.number_of_legs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.number_of_legs, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Open Size: Indicates the remaining size open after processing the new order, cancel/replace or
-- cancel. Zero for rejected orders

miax_sapphireoptions_expressorders_meo_v1_3_a.open_size = {}

-- Size: Open Size
miax_sapphireoptions_expressorders_meo_v1_3_a.open_size.size = 4

-- Parse: Open Size
miax_sapphireoptions_expressorders_meo_v1_3_a.open_size.parse = TvbRange.le_uint

-- Display: Open Size
miax_sapphireoptions_expressorders_meo_v1_3_a.open_size.display = function(value)
  return "Open Size: "..value
end

-- Dissect: Open Size
miax_sapphireoptions_expressorders_meo_v1_3_a.open_size.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.open_size.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.open_size.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.open_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.open_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Opening Time: Expressed in HH:MM:SS format. e.g.: 09:30:00

miax_sapphireoptions_expressorders_meo_v1_3_a.opening_time = {}

-- Size: Opening Time
miax_sapphireoptions_expressorders_meo_v1_3_a.opening_time.size = 8

-- Parse: Opening Time
miax_sapphireoptions_expressorders_meo_v1_3_a.opening_time.parse = TvbRange.string

-- Display: Opening Time
miax_sapphireoptions_expressorders_meo_v1_3_a.opening_time.display = function(value)
  return "Opening Time: "..value
end

-- Dissect: Opening Time
miax_sapphireoptions_expressorders_meo_v1_3_a.opening_time.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.opening_time.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.opening_time.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.opening_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.opening_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Opening Underlying Market Code: Options opening will be triggered on receipt of Opening
-- quote/trade from this Underlying market

miax_sapphireoptions_expressorders_meo_v1_3_a.opening_underlying_market_code = {}

-- Size: Opening Underlying Market Code
miax_sapphireoptions_expressorders_meo_v1_3_a.opening_underlying_market_code.size = 1

-- Parse: Opening Underlying Market Code
miax_sapphireoptions_expressorders_meo_v1_3_a.opening_underlying_market_code.parse = TvbRange.string

-- Display: Opening Underlying Market Code
miax_sapphireoptions_expressorders_meo_v1_3_a.opening_underlying_market_code.labels = {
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

miax_sapphireoptions_expressorders_meo_v1_3_a.opening_underlying_market_code.display = function(value)
  return miax_sapphireoptions_expressorders_meo_v1_3_a.opening_underlying_market_code.labels[value] or "Opening Underlying Market Code: Unknown("..value..")"
end

-- Dissect: Opening Underlying Market Code
miax_sapphireoptions_expressorders_meo_v1_3_a.opening_underlying_market_code.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.opening_underlying_market_code.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.opening_underlying_market_code.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.opening_underlying_market_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.opening_underlying_market_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Acceptance Increment Indicator: This is the Minimum Price Variation for Order acceptance as
-- per Sapphire rules

miax_sapphireoptions_expressorders_meo_v1_3_a.order_acceptance_increment_indicator = {}

-- Size: Order Acceptance Increment Indicator
miax_sapphireoptions_expressorders_meo_v1_3_a.order_acceptance_increment_indicator.size = 1

-- Parse: Order Acceptance Increment Indicator
miax_sapphireoptions_expressorders_meo_v1_3_a.order_acceptance_increment_indicator.parse = TvbRange.string

-- Display: Order Acceptance Increment Indicator
miax_sapphireoptions_expressorders_meo_v1_3_a.order_acceptance_increment_indicator.labels = {
  ["P"] = "Order Acceptance Increment Indicator: Penny Penny (P)",
  ["N"] = "Order Acceptance Increment Indicator: Penny Nickel (N)",
  ["D"] = "Order Acceptance Increment Indicator: Nickel Dime (D)",
}

miax_sapphireoptions_expressorders_meo_v1_3_a.order_acceptance_increment_indicator.display = function(value)
  return miax_sapphireoptions_expressorders_meo_v1_3_a.order_acceptance_increment_indicator.labels[value] or "Order Acceptance Increment Indicator: Unknown("..value..")"
end

-- Dissect: Order Acceptance Increment Indicator
miax_sapphireoptions_expressorders_meo_v1_3_a.order_acceptance_increment_indicator.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.order_acceptance_increment_indicator.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.order_acceptance_increment_indicator.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.order_acceptance_increment_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.order_acceptance_increment_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Ack Time: Time at which Sapphire engine generated this response

miax_sapphireoptions_expressorders_meo_v1_3_a.order_ack_time = {}

-- Size: Order Ack Time
miax_sapphireoptions_expressorders_meo_v1_3_a.order_ack_time.size = 8

-- Parse: Order Ack Time
miax_sapphireoptions_expressorders_meo_v1_3_a.order_ack_time.parse = TvbRange.le_uint64

-- Display: Order Ack Time
miax_sapphireoptions_expressorders_meo_v1_3_a.order_ack_time.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if miax_sapphireoptions_expressorders_meo_v1_3_a.timestamp_format == 0 then
    return "Order Ack Time: "..value
  end

  -- Parse nanoseconds since midnight
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  -- Full datetime mode (the day the frame that carried it settled on)
  if miax_sapphireoptions_expressorders_meo_v1_3_a.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if miax_sapphireoptions_expressorders_meo_v1_3_a.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Order Ack Time: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%09d", nanoseconds).." America/New York"
      end

      local format = miax_sapphireoptions_expressorders_meo_v1_3_a.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Order Ack Time: "..os.date(format, settled + seconds)..string.format("%09d", nanoseconds)
    end
  end

  -- Time of day mode
  return "Order Ack Time: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", nanoseconds)
end

-- Dissect: Order Ack Time
miax_sapphireoptions_expressorders_meo_v1_3_a.order_ack_time.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.order_ack_time.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.order_ack_time.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.order_ack_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.order_ack_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Count: Number of orders that were submitted in the Bulk liquidity block

miax_sapphireoptions_expressorders_meo_v1_3_a.order_count = {}

-- Size: Order Count
miax_sapphireoptions_expressorders_meo_v1_3_a.order_count.size = 1

-- Parse: Order Count
miax_sapphireoptions_expressorders_meo_v1_3_a.order_count.parse = TvbRange.uint

-- Display: Order Count
miax_sapphireoptions_expressorders_meo_v1_3_a.order_count.display = function(value)
  return "Order Count: "..value
end

-- Dissect: Order Count
miax_sapphireoptions_expressorders_meo_v1_3_a.order_count.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.order_count.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.order_count.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.order_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.order_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Id: Sapphire assigned ID for complex binary order if accepted; Zero if complex binary order
-- was rejected

miax_sapphireoptions_expressorders_meo_v1_3_a.order_id = {}

-- Size: Order Id
miax_sapphireoptions_expressorders_meo_v1_3_a.order_id.size = 8

-- Parse: Order Id
miax_sapphireoptions_expressorders_meo_v1_3_a.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
miax_sapphireoptions_expressorders_meo_v1_3_a.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
miax_sapphireoptions_expressorders_meo_v1_3_a.order_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.order_id.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.order_id.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Instruction: Order instruction. Replaceable: N

miax_sapphireoptions_expressorders_meo_v1_3_a.order_instruction = {}

-- Size: Order Instruction
miax_sapphireoptions_expressorders_meo_v1_3_a.order_instruction.size = 1

-- Parse: Order Instruction
miax_sapphireoptions_expressorders_meo_v1_3_a.order_instruction.parse = TvbRange.string

-- Display: Order Instruction
miax_sapphireoptions_expressorders_meo_v1_3_a.order_instruction.labels = {
  ["R"] = "Order Instruction: Regular (R)",
  ["S"] = "Order Instruction: Iso (S)",
}

miax_sapphireoptions_expressorders_meo_v1_3_a.order_instruction.display = function(value)
  return miax_sapphireoptions_expressorders_meo_v1_3_a.order_instruction.labels[value] or "Order Instruction: Unknown("..value..")"
end

-- Dissect: Order Instruction
miax_sapphireoptions_expressorders_meo_v1_3_a.order_instruction.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.order_instruction.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.order_instruction.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.order_instruction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.order_instruction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Status

miax_sapphireoptions_expressorders_meo_v1_3_a.order_status = {}

-- Size: Order Status
miax_sapphireoptions_expressorders_meo_v1_3_a.order_status.size = 1

-- Parse: Order Status
miax_sapphireoptions_expressorders_meo_v1_3_a.order_status.parse = TvbRange.string

-- Display: Order Status
miax_sapphireoptions_expressorders_meo_v1_3_a.order_status.display = function(value)
  if value == " " then
    return "Order Status: Successfully Accepted (<whitespace>)"
  end
  if value == "C" then
    return "Order Status: Sapphire Closed For Trading Of This Product (C)"
  end
  if value == "F" then
    return "Order Status: Buy Sell Limit Too Aggressive (F)"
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
    return "Order Status: Invalid Price (P)"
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
  if value == "2" then
    return "Order Status: Invalid Tif (2)"
  end
  if value == "4" then
    return "Order Status: Non Tradable Option (4)"
  end
  if value == "5" then
    return "Order Status: Incompatible Order Type (5)"
  end
  if value == "7" then
    return "Order Status: Invalid Order Instruction (7)"
  end
  if value == "0" then
    return "Order Status: Invalid Mvp Ticks (0)"
  end
  if value == "b" then
    return "Order Status: Blocked By Occ Kill Switch (b)"
  end
  if value == "e" then
    return "Order Status: Duplicate Client Order Id (e)"
  end
  if value == "g" then
    return "Order Status: Invalid Liquidity Unit Type (g)"
  end
  if value == "s" then
    return "Order Status: Rejected Due To Single Side Liquidity Protection In Effect (s)"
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
miax_sapphireoptions_expressorders_meo_v1_3_a.order_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.order_status.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.order_status.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.order_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.order_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: Limit order price. Max Price is defined in Regulatory Circulars. Replaceable: Y

miax_sapphireoptions_expressorders_meo_v1_3_a.price = {}

-- Size: Price
miax_sapphireoptions_expressorders_meo_v1_3_a.price.size = 4

-- Parse: Price
miax_sapphireoptions_expressorders_meo_v1_3_a.price.parse = TvbRange.le_uint

-- Display: Price
miax_sapphireoptions_expressorders_meo_v1_3_a.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
miax_sapphireoptions_expressorders_meo_v1_3_a.price.translate = function(raw)
  return raw/10000
end

-- Dissect: Price
miax_sapphireoptions_expressorders_meo_v1_3_a.price.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.price.size
  local range = buffer(offset, length)
  local raw = miax_sapphireoptions_expressorders_meo_v1_3_a.price.parse(range)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.price.translate(raw)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Priority Customer Origin Multiplier: Contra side Priority Customer Origin Multiplier. Valid value
-- range: Please refer to Regulatory Circular

miax_sapphireoptions_expressorders_meo_v1_3_a.priority_customer_origin_multiplier = {}

-- Size: Priority Customer Origin Multiplier
miax_sapphireoptions_expressorders_meo_v1_3_a.priority_customer_origin_multiplier.size = 2

-- Parse: Priority Customer Origin Multiplier
miax_sapphireoptions_expressorders_meo_v1_3_a.priority_customer_origin_multiplier.parse = TvbRange.le_uint

-- Display: Priority Customer Origin Multiplier
miax_sapphireoptions_expressorders_meo_v1_3_a.priority_customer_origin_multiplier.display = function(value)
  return "Priority Customer Origin Multiplier: "..value
end

-- Dissect: Priority Customer Origin Multiplier
miax_sapphireoptions_expressorders_meo_v1_3_a.priority_customer_origin_multiplier.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.priority_customer_origin_multiplier.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.priority_customer_origin_multiplier.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.priority_customer_origin_multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.priority_customer_origin_multiplier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Product Add Update Time: Time at which this product is added/updated on Sapphire system today

miax_sapphireoptions_expressorders_meo_v1_3_a.product_add_update_time = {}

-- Size: Product Add Update Time
miax_sapphireoptions_expressorders_meo_v1_3_a.product_add_update_time.size = 8

-- Parse: Product Add Update Time
miax_sapphireoptions_expressorders_meo_v1_3_a.product_add_update_time.parse = TvbRange.le_uint64

-- Display: Product Add Update Time
miax_sapphireoptions_expressorders_meo_v1_3_a.product_add_update_time.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if miax_sapphireoptions_expressorders_meo_v1_3_a.timestamp_format == 0 then
    return "Product Add Update Time: "..value
  end

  -- Parse nanoseconds since midnight
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  -- Full datetime mode (the day the frame that carried it settled on)
  if miax_sapphireoptions_expressorders_meo_v1_3_a.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if miax_sapphireoptions_expressorders_meo_v1_3_a.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Product Add Update Time: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%09d", nanoseconds).." America/New York"
      end

      local format = miax_sapphireoptions_expressorders_meo_v1_3_a.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Product Add Update Time: "..os.date(format, settled + seconds)..string.format("%09d", nanoseconds)
    end
  end

  -- Time of day mode
  return "Product Add Update Time: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", nanoseconds)
end

-- Dissect: Product Add Update Time
miax_sapphireoptions_expressorders_meo_v1_3_a.product_add_update_time.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.product_add_update_time.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.product_add_update_time.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.product_add_update_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.product_add_update_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Product Id: Sapphire Product ID mapped to a given option. It is assigned per trading session and
-- is valid for that session

miax_sapphireoptions_expressorders_meo_v1_3_a.product_id = {}

-- Size: Product Id
miax_sapphireoptions_expressorders_meo_v1_3_a.product_id.size = 4

-- Parse: Product Id
miax_sapphireoptions_expressorders_meo_v1_3_a.product_id.parse = TvbRange.le_uint

-- Display: Product Id
miax_sapphireoptions_expressorders_meo_v1_3_a.product_id.display = function(value)
  return "Product Id: "..value
end

-- Dissect: Product Id
miax_sapphireoptions_expressorders_meo_v1_3_a.product_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.product_id.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.product_id.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.product_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.product_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Relief Multiplier: Relief is the multiplier times the regular acceptable Exchange Opening width
-- (Opening BBO width)

miax_sapphireoptions_expressorders_meo_v1_3_a.relief_multiplier = {}

-- Size: Relief Multiplier
miax_sapphireoptions_expressorders_meo_v1_3_a.relief_multiplier.size = 4

-- Parse: Relief Multiplier
miax_sapphireoptions_expressorders_meo_v1_3_a.relief_multiplier.parse = TvbRange.le_uint

-- Display: Relief Multiplier
miax_sapphireoptions_expressorders_meo_v1_3_a.relief_multiplier.display = function(value)
  return "Relief Multiplier: "..value
end

-- Translate: Relief Multiplier
miax_sapphireoptions_expressorders_meo_v1_3_a.relief_multiplier.translate = function(raw)
  return raw/10000
end

-- Dissect: Relief Multiplier
miax_sapphireoptions_expressorders_meo_v1_3_a.relief_multiplier.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.relief_multiplier.size
  local range = buffer(offset, length)
  local raw = miax_sapphireoptions_expressorders_meo_v1_3_a.relief_multiplier.parse(range)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.relief_multiplier.translate(raw)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.relief_multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.relief_multiplier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Requested Sequence Number: Specifies client requested sequence number: next sequence number the
-- client wants to receive upon connection, or 0 to start receiving only new messages without any
-- replay of old messages

miax_sapphireoptions_expressorders_meo_v1_3_a.requested_sequence_number = {}

-- Size: Requested Sequence Number
miax_sapphireoptions_expressorders_meo_v1_3_a.requested_sequence_number.size = 8

-- Parse: Requested Sequence Number
miax_sapphireoptions_expressorders_meo_v1_3_a.requested_sequence_number.parse = TvbRange.le_uint64

-- Display: Requested Sequence Number
miax_sapphireoptions_expressorders_meo_v1_3_a.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
miax_sapphireoptions_expressorders_meo_v1_3_a.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.requested_sequence_number.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Requested Session: Specifies the session the client would like to log into, or zero to log into
-- the currently active session

miax_sapphireoptions_expressorders_meo_v1_3_a.requested_session = {}

-- Size: Requested Session
miax_sapphireoptions_expressorders_meo_v1_3_a.requested_session.size = 1

-- Parse: Requested Session
miax_sapphireoptions_expressorders_meo_v1_3_a.requested_session.parse = TvbRange.uint

-- Display: Requested Session
miax_sapphireoptions_expressorders_meo_v1_3_a.requested_session.display = function(value)
  return "Requested Session: "..value
end

-- Dissect: Requested Session
miax_sapphireoptions_expressorders_meo_v1_3_a.requested_session.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.requested_session.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.requested_session.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.requested_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.requested_session, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 1: Reserved for future use

miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_1 = {}

-- Size: Reserved 1
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_1.size = 1

-- Parse: Reserved 1
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_1.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_1.parse(range):tohex(false, " ")
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 10: For future use

miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_10 = {}

-- Size: Reserved 10
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_10.size = 10

-- Parse: Reserved 10
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_10.parse = TvbRange.bytes

-- Display: Reserved 10
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_10.display = function(value)
  return "Reserved 10: "..value
end

-- Dissect: Reserved 10
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_10.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_10.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_10.parse(range):tohex(false, " ")
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_10.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.reserved_10, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 12: Reserved for future use

miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_12 = {}

-- Size: Reserved 12
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_12.size = 12

-- Parse: Reserved 12
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_12.parse = TvbRange.bytes

-- Display: Reserved 12
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_12.display = function(value)
  return "Reserved 12: "..value
end

-- Dissect: Reserved 12
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_12.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_12.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_12.parse(range):tohex(false, " ")
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_12.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.reserved_12, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 14: Reserved for future use

miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_14 = {}

-- Size: Reserved 14
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_14.size = 14

-- Parse: Reserved 14
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_14.parse = TvbRange.bytes

-- Display: Reserved 14
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_14.display = function(value)
  return "Reserved 14: "..value
end

-- Dissect: Reserved 14
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_14.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_14.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_14.parse(range):tohex(false, " ")
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_14.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.reserved_14, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 15: Reserved for future use

miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_15 = {}

-- Size: Reserved 15
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_15.size = 15

-- Parse: Reserved 15
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_15.parse = TvbRange.bytes

-- Display: Reserved 15
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_15.display = function(value)
  return "Reserved 15: "..value
end

-- Dissect: Reserved 15
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_15.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_15.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_15.parse(range):tohex(false, " ")
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_15.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.reserved_15, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 16: Reserved for future use

miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_16 = {}

-- Size: Reserved 16
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_16.size = 16

-- Parse: Reserved 16
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_16.parse = TvbRange.bytes

-- Display: Reserved 16
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_16.display = function(value)
  return "Reserved 16: "..value
end

-- Dissect: Reserved 16
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_16.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_16.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_16.parse(range):tohex(false, " ")
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_16.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.reserved_16, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 23: Reserved for future use

miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_23 = {}

-- Size: Reserved 23
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_23.size = 23

-- Parse: Reserved 23
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_23.parse = TvbRange.bytes

-- Display: Reserved 23
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_23.display = function(value)
  return "Reserved 23: "..value
end

-- Dissect: Reserved 23
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_23.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_23.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_23.parse(range):tohex(false, " ")
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_23.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.reserved_23, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 4: Reserved for future use

miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_4 = {}

-- Size: Reserved 4
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_4.size = 4

-- Parse: Reserved 4
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_4.parse = TvbRange.bytes

-- Display: Reserved 4
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_4.display = function(value)
  return "Reserved 4: "..value
end

-- Dissect: Reserved 4
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_4.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_4.parse(range):tohex(false, " ")
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.reserved_4, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 6: For future use

miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_6 = {}

-- Size: Reserved 6
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_6.size = 6

-- Parse: Reserved 6
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_6.parse = TvbRange.bytes

-- Display: Reserved 6
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_6.display = function(value)
  return "Reserved 6: "..value
end

-- Dissect: Reserved 6
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_6.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_6.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_6.parse(range):tohex(false, " ")
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_6.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.reserved_6, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 8: Reserved for future use

miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_8 = {}

-- Size: Reserved 8
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_8.size = 8

-- Parse: Reserved 8
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_8.parse = TvbRange.bytes

-- Display: Reserved 8
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_8.display = function(value)
  return "Reserved 8: "..value
end

-- Dissect: Reserved 8
miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_8.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_8.parse(range):tohex(false, " ")
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.reserved_8, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Restricted Option

miax_sapphireoptions_expressorders_meo_v1_3_a.restricted_option = {}

-- Size: Restricted Option
miax_sapphireoptions_expressorders_meo_v1_3_a.restricted_option.size = 1

-- Parse: Restricted Option
miax_sapphireoptions_expressorders_meo_v1_3_a.restricted_option.parse = TvbRange.string

-- Display: Restricted Option
miax_sapphireoptions_expressorders_meo_v1_3_a.restricted_option.labels = {
  ["Y"] = "Restricted Option: Sapphire Will Accept Position Closing Orders Only (Y)",
  ["N"] = "Restricted Option: Sapphire Will Accept Open And Close Positions (N)",
}

miax_sapphireoptions_expressorders_meo_v1_3_a.restricted_option.display = function(value)
  return miax_sapphireoptions_expressorders_meo_v1_3_a.restricted_option.labels[value] or "Restricted Option: Unknown("..value..")"
end

-- Dissect: Restricted Option
miax_sapphireoptions_expressorders_meo_v1_3_a.restricted_option.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.restricted_option.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.restricted_option.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.restricted_option.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.restricted_option, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sapphire Bbo Posting Increment Indicator: This is the Minimum Price Variation as agreed to by the
-- Options industry (penny pilot program) and as published by Sapphire

miax_sapphireoptions_expressorders_meo_v1_3_a.sapphire_bbo_posting_increment_indicator = {}

-- Size: Sapphire Bbo Posting Increment Indicator
miax_sapphireoptions_expressorders_meo_v1_3_a.sapphire_bbo_posting_increment_indicator.size = 1

-- Parse: Sapphire Bbo Posting Increment Indicator
miax_sapphireoptions_expressorders_meo_v1_3_a.sapphire_bbo_posting_increment_indicator.parse = TvbRange.string

-- Display: Sapphire Bbo Posting Increment Indicator
miax_sapphireoptions_expressorders_meo_v1_3_a.sapphire_bbo_posting_increment_indicator.labels = {
  ["P"] = "Sapphire Bbo Posting Increment Indicator: Penny Penny (P)",
  ["N"] = "Sapphire Bbo Posting Increment Indicator: Penny Nickel (N)",
  ["D"] = "Sapphire Bbo Posting Increment Indicator: Nickel Dime (D)",
}

miax_sapphireoptions_expressorders_meo_v1_3_a.sapphire_bbo_posting_increment_indicator.display = function(value)
  return miax_sapphireoptions_expressorders_meo_v1_3_a.sapphire_bbo_posting_increment_indicator.labels[value] or "Sapphire Bbo Posting Increment Indicator: Unknown("..value..")"
end

-- Dissect: Sapphire Bbo Posting Increment Indicator
miax_sapphireoptions_expressorders_meo_v1_3_a.sapphire_bbo_posting_increment_indicator.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.sapphire_bbo_posting_increment_indicator.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.sapphire_bbo_posting_increment_indicator.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.sapphire_bbo_posting_increment_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.sapphire_bbo_posting_increment_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Scope

miax_sapphireoptions_expressorders_meo_v1_3_a.scope = {}

-- Size: Scope
miax_sapphireoptions_expressorders_meo_v1_3_a.scope.size = 1

-- Parse: Scope
miax_sapphireoptions_expressorders_meo_v1_3_a.scope.parse = TvbRange.string

-- Display: Scope
miax_sapphireoptions_expressorders_meo_v1_3_a.scope.labels = {
  ["A"] = "Scope: Reset Standard Hybrid Mass Cancel (A)",
  ["S"] = "Scope: Reset Slap (S)",
}

miax_sapphireoptions_expressorders_meo_v1_3_a.scope.display = function(value)
  return miax_sapphireoptions_expressorders_meo_v1_3_a.scope.labels[value] or "Scope: Unknown("..value..")"
end

-- Dissect: Scope
miax_sapphireoptions_expressorders_meo_v1_3_a.scope.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.scope.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.scope.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.scope.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.scope, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Id: Sapphire Option Product ID if Security ID Scope is P. Sapphire Complex Strategy ID
-- if Security ID Scope is S. If set to zero, will apply reset for both sides of every option or
-- every strategy for the MPID

miax_sapphireoptions_expressorders_meo_v1_3_a.security_id = {}

-- Size: Security Id
miax_sapphireoptions_expressorders_meo_v1_3_a.security_id.size = 4

-- Parse: Security Id
miax_sapphireoptions_expressorders_meo_v1_3_a.security_id.parse = TvbRange.le_uint

-- Display: Security Id
miax_sapphireoptions_expressorders_meo_v1_3_a.security_id.display = function(value)
  return "Security Id: "..value
end

-- Dissect: Security Id
miax_sapphireoptions_expressorders_meo_v1_3_a.security_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.security_id.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.security_id.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.security_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.security_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Id Scope: Defines type of security specified in Security ID field

miax_sapphireoptions_expressorders_meo_v1_3_a.security_id_scope = {}

-- Size: Security Id Scope
miax_sapphireoptions_expressorders_meo_v1_3_a.security_id_scope.size = 1

-- Parse: Security Id Scope
miax_sapphireoptions_expressorders_meo_v1_3_a.security_id_scope.parse = TvbRange.string

-- Display: Security Id Scope
miax_sapphireoptions_expressorders_meo_v1_3_a.security_id_scope.labels = {
  ["P"] = "Security Id Scope: Security Id Specifies Sapphire Option Product Id (P)",
  ["S"] = "Security Id Scope: Security Id Specifies Sapphire Complex Strategy Id (S)",
  ["O"] = "Security Id Scope: Simple Binary Order (O)",
  ["X"] = "Security Id Scope: Complex Binary Order (X)",
}

miax_sapphireoptions_expressorders_meo_v1_3_a.security_id_scope.display = function(value)
  return miax_sapphireoptions_expressorders_meo_v1_3_a.security_id_scope.labels[value] or "Security Id Scope: Unknown("..value..")"
end

-- Dissect: Security Id Scope
miax_sapphireoptions_expressorders_meo_v1_3_a.security_id_scope.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.security_id_scope.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.security_id_scope.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.security_id_scope.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.security_id_scope, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Symbol: Option Security Symbol

miax_sapphireoptions_expressorders_meo_v1_3_a.security_symbol = {}

-- Size: Security Symbol
miax_sapphireoptions_expressorders_meo_v1_3_a.security_symbol.size = 6

-- Display: Security Symbol
miax_sapphireoptions_expressorders_meo_v1_3_a.security_symbol.display = function(value)
  return "Security Symbol: "..value
end

-- Dissect: Security Symbol
miax_sapphireoptions_expressorders_meo_v1_3_a.security_symbol.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.security_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.security_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.security_symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequence Number: Sequence number of this sequenced data packet

miax_sapphireoptions_expressorders_meo_v1_3_a.sequence_number = {}

-- Size: Sequence Number
miax_sapphireoptions_expressorders_meo_v1_3_a.sequence_number.size = 8

-- Parse: Sequence Number
miax_sapphireoptions_expressorders_meo_v1_3_a.sequence_number.parse = TvbRange.le_uint64

-- Display: Sequence Number
miax_sapphireoptions_expressorders_meo_v1_3_a.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
miax_sapphireoptions_expressorders_meo_v1_3_a.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.sequence_number.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.sequence_number.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequenced Message Type: Message type of the application message the sequenced data packet carries

miax_sapphireoptions_expressorders_meo_v1_3_a.sequenced_message_type = {}

-- Size: Sequenced Message Type
miax_sapphireoptions_expressorders_meo_v1_3_a.sequenced_message_type.size = 2

-- Parse: Sequenced Message Type
miax_sapphireoptions_expressorders_meo_v1_3_a.sequenced_message_type.parse = TvbRange.string

-- Display: Sequenced Message Type
miax_sapphireoptions_expressorders_meo_v1_3_a.sequenced_message_type.labels = {
  ["SU"] = "Sequenced Message Type: Series Update (SU)",
  ["CR"] = "Sequenced Message Type: Complex Binary Order Response (CR)",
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
  ["SC"] = "Sequenced Message Type: Complex Strategy Definition Notification (SC)",
  ["CS"] = "Sequenced Message Type: Stock Leg Execution Notification (CS)",
}

miax_sapphireoptions_expressorders_meo_v1_3_a.sequenced_message_type.display = function(value)
  return miax_sapphireoptions_expressorders_meo_v1_3_a.sequenced_message_type.labels[value] or "Sequenced Message Type: Unknown("..value..")"
end

-- Dissect: Sequenced Message Type
miax_sapphireoptions_expressorders_meo_v1_3_a.sequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.sequenced_message_type.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.sequenced_message_type.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.sequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.sequenced_message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sesm Packet Length: The length of rest of the packet

miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_packet_length = {}

-- Size: Sesm Packet Length
miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_packet_length.size = 2

-- Parse: Sesm Packet Length
miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_packet_length.parse = TvbRange.le_uint

-- Display: Sesm Packet Length
miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_packet_length.display = function(value)
  return "Sesm Packet Length: "..value
end

-- Dissect: Sesm Packet Length
miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_packet_length.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_packet_length.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_packet_length.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.sesm_packet_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sesm Packet Type: SesM protocol packet type

miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_packet_type = {}

-- Size: Sesm Packet Type
miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_packet_type.size = 1

-- Parse: Sesm Packet Type
miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_packet_type.parse = TvbRange.string

-- Display: Sesm Packet Type
miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_packet_type.labels = {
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

miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_packet_type.display = function(value)
  return miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_packet_type.labels[value] or "Sesm Packet Type: Unknown("..value..")"
end

-- Dissect: Sesm Packet Type
miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_packet_type.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_packet_type.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.sesm_packet_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sesm Version: 1.1 (right padded with spaces)

miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_version = {}

-- Size: Sesm Version
miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_version.size = 5

-- Display: Sesm Version
miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_version.display = function(value)
  return "Sesm Version: "..value
end

-- Dissect: Sesm Version
miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_version.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_version.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.sesm_version, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Id: Sapphire assigned ID for the current trading session

miax_sapphireoptions_expressorders_meo_v1_3_a.session_id = {}

-- Size: Session Id
miax_sapphireoptions_expressorders_meo_v1_3_a.session_id.size = 1

-- Parse: Session Id
miax_sapphireoptions_expressorders_meo_v1_3_a.session_id.parse = TvbRange.uint

-- Display: Session Id
miax_sapphireoptions_expressorders_meo_v1_3_a.session_id.display = function(value)
  return "Session Id: "..value
end

-- Dissect: Session Id
miax_sapphireoptions_expressorders_meo_v1_3_a.session_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.session_id.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.session_id.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.session_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side: Side of complex binary order

miax_sapphireoptions_expressorders_meo_v1_3_a.side = {}

-- Size: Side
miax_sapphireoptions_expressorders_meo_v1_3_a.side.size = 1

-- Parse: Side
miax_sapphireoptions_expressorders_meo_v1_3_a.side.parse = TvbRange.string

-- Display: Side
miax_sapphireoptions_expressorders_meo_v1_3_a.side.labels = {
  ["B"] = "Side: Buy (B)",
  ["S"] = "Side: Sell (S)",
  ["N"] = "Side: Not Applicable (N)",
}

miax_sapphireoptions_expressorders_meo_v1_3_a.side.display = function(value)
  return miax_sapphireoptions_expressorders_meo_v1_3_a.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
miax_sapphireoptions_expressorders_meo_v1_3_a.side.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.side.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.side.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Size: Number of times to execute the specified strategy

miax_sapphireoptions_expressorders_meo_v1_3_a.size = {}

-- Size: Size
miax_sapphireoptions_expressorders_meo_v1_3_a.size.size = 4

-- Parse: Size
miax_sapphireoptions_expressorders_meo_v1_3_a.size.parse = TvbRange.le_uint

-- Display: Size
miax_sapphireoptions_expressorders_meo_v1_3_a.size.display = function(value)
  return "Size: "..value
end

-- Dissect: Size
miax_sapphireoptions_expressorders_meo_v1_3_a.size.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.size.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.size.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source

miax_sapphireoptions_expressorders_meo_v1_3_a.source = {}

-- Size: Source
miax_sapphireoptions_expressorders_meo_v1_3_a.source.size = 1

-- Parse: Source
miax_sapphireoptions_expressorders_meo_v1_3_a.source.parse = TvbRange.string

-- Display: Source
miax_sapphireoptions_expressorders_meo_v1_3_a.source.labels = {
  ["T"] = "Source: Changes Carried Out By The Firm Via Meo (T)",
  ["E"] = "Source: Changes Carried Out By The Exchange (E)",
}

miax_sapphireoptions_expressorders_meo_v1_3_a.source.display = function(value)
  return miax_sapphireoptions_expressorders_meo_v1_3_a.source.labels[value] or "Source: Unknown("..value..")"
end

-- Dissect: Source
miax_sapphireoptions_expressorders_meo_v1_3_a.source.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.source.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.source.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.source, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Start Sequence Number: Sequence number of the first packet to be retransmitted

miax_sapphireoptions_expressorders_meo_v1_3_a.start_sequence_number = {}

-- Size: Start Sequence Number
miax_sapphireoptions_expressorders_meo_v1_3_a.start_sequence_number.size = 8

-- Parse: Start Sequence Number
miax_sapphireoptions_expressorders_meo_v1_3_a.start_sequence_number.parse = TvbRange.le_uint64

-- Display: Start Sequence Number
miax_sapphireoptions_expressorders_meo_v1_3_a.start_sequence_number.display = function(value)
  return "Start Sequence Number: "..value
end

-- Dissect: Start Sequence Number
miax_sapphireoptions_expressorders_meo_v1_3_a.start_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.start_sequence_number.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.start_sequence_number.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.start_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.start_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Status

miax_sapphireoptions_expressorders_meo_v1_3_a.status = {}

-- Size: Status
miax_sapphireoptions_expressorders_meo_v1_3_a.status.size = 1

-- Parse: Status
miax_sapphireoptions_expressorders_meo_v1_3_a.status.parse = TvbRange.string

-- Display: Status
miax_sapphireoptions_expressorders_meo_v1_3_a.status.display = function(value)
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
    return "Status: Single Side Protection Is Not Enabled For The Specified Mpid (E)"
  end
  if value == "F" then
    return "Status: Arm 2 Firm Level Protection Is In Effect (F)"
  end
  if value == "G" then
    return "Status: Complex Feature Disabled (G)"
  end
  if value == "I" then
    return "Status: Invalid Strategy Id (I)"
  end
  if value == "J" then
    return "Status: Mass Cancel Scope Contains Invalid Value (J)"
  end
  if value == "K" then
    return "Status: Not In Low (K)"
  end
  if value == "M" then
    return "Status: Unknown Mpid (M)"
  end
  if value == "N" then
    return "Status: All Orders Have Already Been Canceled (N)"
  end
  if value == "P" then
    return "Status: Invalid Price (P)"
  end
  if value == "R" then
    return "Status: Rejected Due To Order Protection (R)"
  end
  if value == "S" then
    return "Status: Invalid Scope (S)"
  end
  if value == "T" then
    return "Status: Invalid Time In Force (T)"
  end
  if value == "U" then
    return "Status: Invalid Underlying (U)"
  end
  if value == "V" then
    return "Status: Invalid Size (V)"
  end
  if value == "X" then
    return "Status: Slap Feature Disabled (X)"
  end
  if value == "Y" then
    return "Status: Rejected Due To Single Side Liquidity Protection In Effect (Y)"
  end
  if value == "b" then
    return "Status: Blocked By Occ Kill Switch (b)"
  end
  if value == "7" then
    return "Status: Rejected Due To Stock Clearing Account Underlying Mpid Or Dtc Account Number Not Configured (7)"
  end
  if value == "8" then
    return "Status: Invalid Sell Short Indicator (8)"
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
miax_sapphireoptions_expressorders_meo_v1_3_a.status.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.status.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.status.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stock Sell Short Indicator: Sell Short indicator if this complex binary order sells the stock leg
-- of the strategy

miax_sapphireoptions_expressorders_meo_v1_3_a.stock_sell_short_indicator = {}

-- Size: Stock Sell Short Indicator
miax_sapphireoptions_expressorders_meo_v1_3_a.stock_sell_short_indicator.size = 1

-- Parse: Stock Sell Short Indicator
miax_sapphireoptions_expressorders_meo_v1_3_a.stock_sell_short_indicator.parse = TvbRange.string

-- Display: Stock Sell Short Indicator
miax_sapphireoptions_expressorders_meo_v1_3_a.stock_sell_short_indicator.display = function(value)
  if value == "N" then
    return "Stock Sell Short Indicator: Not Short (N)"
  end
  if value == "Y" then
    return "Stock Sell Short Indicator: Short (Y)"
  end
  if value == "E" then
    return "Stock Sell Short Indicator: Short Exempt (E)"
  end
  if value == " " then
    return "Stock Sell Short Indicator: Na (<whitespace>)"
  end

  return "Stock Sell Short Indicator: Unknown("..value..")"
end

-- Dissect: Stock Sell Short Indicator
miax_sapphireoptions_expressorders_meo_v1_3_a.stock_sell_short_indicator.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.stock_sell_short_indicator.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.stock_sell_short_indicator.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.stock_sell_short_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.stock_sell_short_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Strategy Id: Sapphire Strategy ID is assigned per trading day and is valid only for that day. ID
-- is not unique between Series Product ID

miax_sapphireoptions_expressorders_meo_v1_3_a.strategy_id = {}

-- Size: Strategy Id
miax_sapphireoptions_expressorders_meo_v1_3_a.strategy_id.size = 4

-- Parse: Strategy Id
miax_sapphireoptions_expressorders_meo_v1_3_a.strategy_id.parse = TvbRange.le_uint

-- Display: Strategy Id
miax_sapphireoptions_expressorders_meo_v1_3_a.strategy_id.display = function(value)
  return "Strategy Id: "..value
end

-- Dissect: Strategy Id
miax_sapphireoptions_expressorders_meo_v1_3_a.strategy_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.strategy_id.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.strategy_id.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.strategy_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.strategy_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Strike Price: Explicit strike price of the option

miax_sapphireoptions_expressorders_meo_v1_3_a.strike_price = {}

-- Size: Strike Price
miax_sapphireoptions_expressorders_meo_v1_3_a.strike_price.size = 4

-- Parse: Strike Price
miax_sapphireoptions_expressorders_meo_v1_3_a.strike_price.parse = TvbRange.le_uint

-- Display: Strike Price
miax_sapphireoptions_expressorders_meo_v1_3_a.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Translate: Strike Price
miax_sapphireoptions_expressorders_meo_v1_3_a.strike_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Strike Price
miax_sapphireoptions_expressorders_meo_v1_3_a.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.strike_price.size
  local range = buffer(offset, length)
  local raw = miax_sapphireoptions_expressorders_meo_v1_3_a.strike_price.parse(range)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.strike_price.translate(raw)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.strike_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- System Status: Current system status

miax_sapphireoptions_expressorders_meo_v1_3_a.system_status = {}

-- Size: System Status
miax_sapphireoptions_expressorders_meo_v1_3_a.system_status.size = 1

-- Parse: System Status
miax_sapphireoptions_expressorders_meo_v1_3_a.system_status.parse = TvbRange.string

-- Display: System Status
miax_sapphireoptions_expressorders_meo_v1_3_a.system_status.labels = {
  ["S"] = "System Status: Start Of System Hours (S)",
  ["C"] = "System Status: End Of System Hours (C)",
  ["P"] = "System Status: Low (P)",
  ["L"] = "System Status: Not In Low (L)",
  ["M"] = "System Status: Mpid Product Assignment Window Open (M)",
  ["E"] = "System Status: Mpid Product Assignment Window Closed (E)",
  ["1"] = "System Status: Start Of Test Session (1)",
  ["2"] = "System Status: End Of Test Session (2)",
}

miax_sapphireoptions_expressorders_meo_v1_3_a.system_status.display = function(value)
  return miax_sapphireoptions_expressorders_meo_v1_3_a.system_status.labels[value] or "System Status: Unknown("..value..")"
end

-- Dissect: System Status
miax_sapphireoptions_expressorders_meo_v1_3_a.system_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.system_status.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.system_status.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.system_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.system_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Target Client Order Id: If an Order with this Target Client Order ID is found for the same MPID,
-- this replace is processed and the Target Client Order is replaced with this order. If not, this
-- replace is rejected. Replaceable: N

miax_sapphireoptions_expressorders_meo_v1_3_a.target_client_order_id = {}

-- Size: Target Client Order Id
miax_sapphireoptions_expressorders_meo_v1_3_a.target_client_order_id.size = 4

-- Parse: Target Client Order Id
miax_sapphireoptions_expressorders_meo_v1_3_a.target_client_order_id.parse = TvbRange.le_uint

-- Display: Target Client Order Id
miax_sapphireoptions_expressorders_meo_v1_3_a.target_client_order_id.display = function(value)
  return "Target Client Order Id: "..value
end

-- Dissect: Target Client Order Id
miax_sapphireoptions_expressorders_meo_v1_3_a.target_client_order_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.target_client_order_id.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.target_client_order_id.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.target_client_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.target_client_order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Test Text: Free form human readable text

miax_sapphireoptions_expressorders_meo_v1_3_a.test_text = {}

-- Display: Test Text
miax_sapphireoptions_expressorders_meo_v1_3_a.test_text.display = function(value)
  return "Test Text: "..value
end

-- Dissect runtime sized field: Test Text
miax_sapphireoptions_expressorders_meo_v1_3_a.test_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.test_text.display(value, packet, parent, size)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.test_text, range, value, display)

  return offset + size, value
end

-----------------------------------------------------------------------
-- Time In Force: Time in Force for complex binary order

miax_sapphireoptions_expressorders_meo_v1_3_a.time_in_force = {}

-- Size: Time In Force
miax_sapphireoptions_expressorders_meo_v1_3_a.time_in_force.size = 1

-- Parse: Time In Force
miax_sapphireoptions_expressorders_meo_v1_3_a.time_in_force.parse = TvbRange.string

-- Display: Time In Force
miax_sapphireoptions_expressorders_meo_v1_3_a.time_in_force.labels = {
  ["I"] = "Time In Force: Ioc (I)",
}

miax_sapphireoptions_expressorders_meo_v1_3_a.time_in_force.display = function(value)
  return miax_sapphireoptions_expressorders_meo_v1_3_a.time_in_force.labels[value] or "Time In Force: Unknown("..value..")"
end

-- Dissect: Time In Force
miax_sapphireoptions_expressorders_meo_v1_3_a.time_in_force.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.time_in_force.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.time_in_force.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.time_in_force.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.time_in_force, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time In Force Tif: Time in force. Replaceable: N

miax_sapphireoptions_expressorders_meo_v1_3_a.time_in_force_tif = {}

-- Size: Time In Force Tif
miax_sapphireoptions_expressorders_meo_v1_3_a.time_in_force_tif.size = 1

-- Parse: Time In Force Tif
miax_sapphireoptions_expressorders_meo_v1_3_a.time_in_force_tif.parse = TvbRange.string

-- Display: Time In Force Tif
miax_sapphireoptions_expressorders_meo_v1_3_a.time_in_force_tif.labels = {
  ["D"] = "Time In Force Tif: Day (D)",
  ["I"] = "Time In Force Tif: Ioc (I)",
}

miax_sapphireoptions_expressorders_meo_v1_3_a.time_in_force_tif.display = function(value)
  return miax_sapphireoptions_expressorders_meo_v1_3_a.time_in_force_tif.labels[value] or "Time In Force Tif: Unknown("..value..")"
end

-- Dissect: Time In Force Tif
miax_sapphireoptions_expressorders_meo_v1_3_a.time_in_force_tif.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.time_in_force_tif.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.time_in_force_tif.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.time_in_force_tif.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.time_in_force_tif, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Id: Sapphire Trade ID

miax_sapphireoptions_expressorders_meo_v1_3_a.trade_id = {}

-- Size: Trade Id
miax_sapphireoptions_expressorders_meo_v1_3_a.trade_id.size = 4

-- Parse: Trade Id
miax_sapphireoptions_expressorders_meo_v1_3_a.trade_id.parse = TvbRange.le_uint

-- Display: Trade Id
miax_sapphireoptions_expressorders_meo_v1_3_a.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
miax_sapphireoptions_expressorders_meo_v1_3_a.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.trade_id.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.trade_id.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.trade_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Status

miax_sapphireoptions_expressorders_meo_v1_3_a.trade_status = {}

-- Size: Trade Status
miax_sapphireoptions_expressorders_meo_v1_3_a.trade_status.size = 1

-- Parse: Trade Status
miax_sapphireoptions_expressorders_meo_v1_3_a.trade_status.parse = TvbRange.string

-- Display: Trade Status
miax_sapphireoptions_expressorders_meo_v1_3_a.trade_status.labels = {
  ["E"] = "Trade Status: New Execution (E)",
}

miax_sapphireoptions_expressorders_meo_v1_3_a.trade_status.display = function(value)
  return miax_sapphireoptions_expressorders_meo_v1_3_a.trade_status.labels[value] or "Trade Status: Unknown("..value..")"
end

-- Dissect: Trade Status
miax_sapphireoptions_expressorders_meo_v1_3_a.trade_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.trade_status.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.trade_status.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.trade_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.trade_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Status

miax_sapphireoptions_expressorders_meo_v1_3_a.trading_status = {}

-- Size: Trading Status
miax_sapphireoptions_expressorders_meo_v1_3_a.trading_status.size = 1

-- Parse: Trading Status
miax_sapphireoptions_expressorders_meo_v1_3_a.trading_status.parse = TvbRange.string

-- Display: Trading Status
miax_sapphireoptions_expressorders_meo_v1_3_a.trading_status.labels = {
  ["H"] = "Trading Status: Sapphire Has Halted Trading For This Underlying Symbol (H)",
  ["R"] = "Trading Status: Sapphire Will Resume Trading Reopen For This Underlying Symbol (R)",
  ["O"] = "Trading Status: Sapphire Will Open Trading For This Underlying Symbol (O)",
  ["C"] = "Trading Status: Sapphire Has Closed Trading For This Underlying Symbol (C)",
}

miax_sapphireoptions_expressorders_meo_v1_3_a.trading_status.display = function(value)
  return miax_sapphireoptions_expressorders_meo_v1_3_a.trading_status.labels[value] or "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
miax_sapphireoptions_expressorders_meo_v1_3_a.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.trading_status.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.trading_status.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.trading_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trigger Reason

miax_sapphireoptions_expressorders_meo_v1_3_a.trigger_reason = {}

-- Size: Trigger Reason
miax_sapphireoptions_expressorders_meo_v1_3_a.trigger_reason.size = 1

-- Parse: Trigger Reason
miax_sapphireoptions_expressorders_meo_v1_3_a.trigger_reason.parse = TvbRange.string

-- Display: Trigger Reason
miax_sapphireoptions_expressorders_meo_v1_3_a.trigger_reason.labels = {
  ["L"] = "Trigger Reason: Line Disconnect Triggered Protection (L)",
  ["B"] = "Trigger Reason: Sapphire Help Desk Triggered Protection (B)",
  ["U"] = "Trigger Reason: Firm Initiated Standard Hybrid Mass Cancel (U)",
  ["R"] = "Trigger Reason: Arm Triggered Protection (R)",
  ["F"] = "Trigger Reason: Arm 2 Firm Level Protection Initiated Hybrid Mass Cancel (F)",
  ["J"] = "Trigger Reason: Undefined Reason (J)",
  ["*"] = "Trigger Reason: Downgraded From Older Version (*)",
}

miax_sapphireoptions_expressorders_meo_v1_3_a.trigger_reason.display = function(value)
  return miax_sapphireoptions_expressorders_meo_v1_3_a.trigger_reason.labels[value] or "Trigger Reason: Unknown("..value..")"
end

-- Dissect: Trigger Reason
miax_sapphireoptions_expressorders_meo_v1_3_a.trigger_reason.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.trigger_reason.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.trigger_reason.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.trigger_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.trigger_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Triggering Bulk Order Index: Bulk Order Index assigned by Sapphire to each Order in Bulk
-- Liquidity (order position in the Bulk liquidity) that triggered Single Side Liquidity Protection

miax_sapphireoptions_expressorders_meo_v1_3_a.triggering_bulk_order_index = {}

-- Size: Triggering Bulk Order Index
miax_sapphireoptions_expressorders_meo_v1_3_a.triggering_bulk_order_index.size = 1

-- Parse: Triggering Bulk Order Index
miax_sapphireoptions_expressorders_meo_v1_3_a.triggering_bulk_order_index.parse = TvbRange.uint

-- Display: Triggering Bulk Order Index
miax_sapphireoptions_expressorders_meo_v1_3_a.triggering_bulk_order_index.display = function(value)
  return "Triggering Bulk Order Index: "..value
end

-- Dissect: Triggering Bulk Order Index
miax_sapphireoptions_expressorders_meo_v1_3_a.triggering_bulk_order_index.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.triggering_bulk_order_index.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.triggering_bulk_order_index.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.triggering_bulk_order_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.triggering_bulk_order_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Triggering Client Message Id: Client Message ID supplied by the firm in the Bulk order message
-- that triggered the Single Side Liquidity Protection

miax_sapphireoptions_expressorders_meo_v1_3_a.triggering_client_message_id = {}

-- Size: Triggering Client Message Id
miax_sapphireoptions_expressorders_meo_v1_3_a.triggering_client_message_id.size = 4

-- Parse: Triggering Client Message Id
miax_sapphireoptions_expressorders_meo_v1_3_a.triggering_client_message_id.parse = TvbRange.le_uint

-- Display: Triggering Client Message Id
miax_sapphireoptions_expressorders_meo_v1_3_a.triggering_client_message_id.display = function(value)
  return "Triggering Client Message Id: "..value
end

-- Dissect: Triggering Client Message Id
miax_sapphireoptions_expressorders_meo_v1_3_a.triggering_client_message_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.triggering_client_message_id.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.triggering_client_message_id.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.triggering_client_message_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.triggering_client_message_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Symbol: Stock Symbol for the option

miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_symbol = {}

-- Size: Underlying Symbol
miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_symbol.size = 11

-- Display: Underlying Symbol
miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_symbol.display = function(value)
  return "Underlying Symbol: "..value
end

-- Dissect: Underlying Symbol
miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_symbol.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.underlying_symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Unsequenced Message Type: Message type of the application message the unsequenced data packet
-- carries

miax_sapphireoptions_expressorders_meo_v1_3_a.unsequenced_message_type = {}

-- Size: Unsequenced Message Type
miax_sapphireoptions_expressorders_meo_v1_3_a.unsequenced_message_type.size = 2

-- Parse: Unsequenced Message Type
miax_sapphireoptions_expressorders_meo_v1_3_a.unsequenced_message_type.parse = TvbRange.string

-- Display: Unsequenced Message Type
miax_sapphireoptions_expressorders_meo_v1_3_a.unsequenced_message_type.labels = {
  ["RS"] = "Unsequenced Message Type: Arm Settings Update Request (RS)",
  ["AA"] = "Unsequenced Message Type: Arm Settings Update Response (AA)",
  ["2S"] = "Unsequenced Message Type: Arm 2 Underlying Level Protection Settings Update Request (2S)",
  ["2R"] = "Unsequenced Message Type: Arm 2 Underlying Level Protection Settings Update Response (2R)",
  ["SA"] = "Unsequenced Message Type: Series Assignment Request (SA)",
  ["AR"] = "Unsequenced Message Type: Series Assignment Response (AR)",
  ["lm"] = "Unsequenced Message Type: Simple Bulk Liquidity Message (lm)",
  ["LR"] = "Unsequenced Message Type: Simple Bulk Liquidity Message Response (LR)",
  ["CO"] = "Unsequenced Message Type: Complex Binary Order Request (CO)",
  ["xq"] = "Unsequenced Message Type: Liquidity Mass Cancel Request (xq)",
  ["XR"] = "Unsequenced Message Type: Liquidity Mass Cancel Response (XR)",
  ["P1"] = "Unsequenced Message Type: Liquidity Protection Reset Request (P1)",
  ["PR"] = "Unsequenced Message Type: Liquidity Protection Reset Response (PR)",
  ["SS"] = "Unsequenced Message Type: Single Side Liquidity Protection Reset Request (SS)",
  ["ST"] = "Unsequenced Message Type: Single Side Liquidity Protection Reset Response (ST)",
  ["QP"] = "Unsequenced Message Type: Liquidity Protection Trigger Notification (QP)",
  ["SL"] = "Unsequenced Message Type: Slap Protection Trigger Notification (SL)",
  ["XN"] = "Unsequenced Message Type: Cancel Notification (XN)",
}

miax_sapphireoptions_expressorders_meo_v1_3_a.unsequenced_message_type.display = function(value)
  return miax_sapphireoptions_expressorders_meo_v1_3_a.unsequenced_message_type.labels[value] or "Unsequenced Message Type: Unknown("..value..")"
end

-- Dissect: Unsequenced Message Type
miax_sapphireoptions_expressorders_meo_v1_3_a.unsequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.unsequenced_message_type.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.unsequenced_message_type.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.unsequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.unsequenced_message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Update Reason

miax_sapphireoptions_expressorders_meo_v1_3_a.update_reason = {}

-- Size: Update Reason
miax_sapphireoptions_expressorders_meo_v1_3_a.update_reason.size = 1

-- Parse: Update Reason
miax_sapphireoptions_expressorders_meo_v1_3_a.update_reason.parse = TvbRange.string

-- Display: Update Reason
miax_sapphireoptions_expressorders_meo_v1_3_a.update_reason.labels = {
  ["N"] = "Update Reason: New Strategy Created (N)",
  ["U"] = "Update Reason: Strategy Definition Updated (U)",
  ["*"] = "Update Reason: Downgraded For Older Version (*)",
}

miax_sapphireoptions_expressorders_meo_v1_3_a.update_reason.display = function(value)
  return miax_sapphireoptions_expressorders_meo_v1_3_a.update_reason.labels[value] or "Update Reason: Unknown("..value..")"
end

-- Dissect: Update Reason
miax_sapphireoptions_expressorders_meo_v1_3_a.update_reason.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.update_reason.size
  local range = buffer(offset, length)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.update_reason.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.update_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.update_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Username: Username issued by MIAX during initial setup

miax_sapphireoptions_expressorders_meo_v1_3_a.username = {}

-- Size: Username
miax_sapphireoptions_expressorders_meo_v1_3_a.username.size = 5

-- Display: Username
miax_sapphireoptions_expressorders_meo_v1_3_a.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
miax_sapphireoptions_expressorders_meo_v1_3_a.username.dissect = function(buffer, offset, packet, parent)
  local length = miax_sapphireoptions_expressorders_meo_v1_3_a.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.username, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Miax SapphireOptions ExpressOrders Meo 1.3.a
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Test Packet: A Test packet can be sent by either side of a SesM connection at anytime; Test
-- packets are intended to provide human readable text that may aid in debugging problems

miax_sapphireoptions_expressorders_meo_v1_3_a.test_packet = {}

-- Calculate size of: Test Packet
miax_sapphireoptions_expressorders_meo_v1_3_a.test_packet.size = function(buffer, offset)
  local index = 0

  -- Parse runtime size of: Test Text
  local sesm_packet_length = buffer(offset + index - 3, 2):le_uint()
  index = index + sesm_packet_length - 1

  return index
end

-- Display: Test Packet
miax_sapphireoptions_expressorders_meo_v1_3_a.test_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Test Packet
miax_sapphireoptions_expressorders_meo_v1_3_a.test_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 3, 2):le_uint()

  -- Runtime Size Of: Test Text
  local size_of_test_text = sesm_packet_length - 1

  -- Test Text: 0 Byte Ascii String
  index, test_text = miax_sapphireoptions_expressorders_meo_v1_3_a.test_text.dissect(buffer, index, packet, parent, size_of_test_text)

  return index
end

-- Dissect: Test Packet
miax_sapphireoptions_expressorders_meo_v1_3_a.test_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.test_packet, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.test_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.test_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.test_packet.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Client Heartbeat: The client should send a Client Heartbeat packet anytime more than 1 second
-- passes where no data has been sent to the server

miax_sapphireoptions_expressorders_meo_v1_3_a.client_heartbeat = {}

-- Display: Client Heartbeat
miax_sapphireoptions_expressorders_meo_v1_3_a.client_heartbeat.display = function(packet, parent, length)
  return "Client Heartbeat"
end


-- Dissect: Client Heartbeat
miax_sapphireoptions_expressorders_meo_v1_3_a.client_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.client_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Server Heartbeat: The server should send a Server Heartbeat packet anytime more than 1 second
-- passes where no data has been sent to the client

miax_sapphireoptions_expressorders_meo_v1_3_a.server_heartbeat = {}

-- Display: Server Heartbeat
miax_sapphireoptions_expressorders_meo_v1_3_a.server_heartbeat.display = function(packet, parent, length)
  return "Server Heartbeat"
end


-- Dissect: Server Heartbeat
miax_sapphireoptions_expressorders_meo_v1_3_a.server_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.server_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- End Of Session: The server will send an End of Session packet to denote that the current session
-- is finished

miax_sapphireoptions_expressorders_meo_v1_3_a.end_of_session = {}

-- Display: End Of Session
miax_sapphireoptions_expressorders_meo_v1_3_a.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
miax_sapphireoptions_expressorders_meo_v1_3_a.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Goodbye Packet: The server may send a GoodBye packet to inform the client a reason for
-- termination of the connection just before it terminates the connection

miax_sapphireoptions_expressorders_meo_v1_3_a.goodbye_packet = {}

-- Calculate size of: Goodbye Packet
miax_sapphireoptions_expressorders_meo_v1_3_a.goodbye_packet.size = function(buffer, offset)
  local index = 0

  index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.goodbye_reason.size

  -- Parse runtime size of: Logout Text
  local sesm_packet_length = buffer(offset + index - 4, 2):le_uint()
  index = index + sesm_packet_length - 2

  return index
end

-- Display: Goodbye Packet
miax_sapphireoptions_expressorders_meo_v1_3_a.goodbye_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Goodbye Packet
miax_sapphireoptions_expressorders_meo_v1_3_a.goodbye_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Goodbye Reason: 1 Byte Ascii String Enum with 3 values
  index, goodbye_reason = miax_sapphireoptions_expressorders_meo_v1_3_a.goodbye_reason.dissect(buffer, index, packet, parent)

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 3, 2):le_uint()

  -- Runtime Size Of: Logout Text
  local size_of_logout_text = sesm_packet_length - 2

  -- Logout Text: 0 Byte Ascii String
  index, logout_text = miax_sapphireoptions_expressorders_meo_v1_3_a.logout_text.dissect(buffer, index, packet, parent, size_of_logout_text)

  return index
end

-- Dissect: Goodbye Packet
miax_sapphireoptions_expressorders_meo_v1_3_a.goodbye_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.goodbye_packet, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.goodbye_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.goodbye_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.goodbye_packet.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Logout Request: The client may send a Logout request packet to request the connection be
-- terminated

miax_sapphireoptions_expressorders_meo_v1_3_a.logout_request = {}

-- Calculate size of: Logout Request
miax_sapphireoptions_expressorders_meo_v1_3_a.logout_request.size = function(buffer, offset)
  local index = 0

  index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.logout_reason.size

  -- Parse runtime size of: Logout Text
  local sesm_packet_length = buffer(offset + index - 4, 2):le_uint()
  index = index + sesm_packet_length - 2

  return index
end

-- Display: Logout Request
miax_sapphireoptions_expressorders_meo_v1_3_a.logout_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logout Request
miax_sapphireoptions_expressorders_meo_v1_3_a.logout_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Logout Reason: 1 Byte Ascii String Enum with 4 values
  index, logout_reason = miax_sapphireoptions_expressorders_meo_v1_3_a.logout_reason.dissect(buffer, index, packet, parent)

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 3, 2):le_uint()

  -- Runtime Size Of: Logout Text
  local size_of_logout_text = sesm_packet_length - 2

  -- Logout Text: 0 Byte Ascii String
  index, logout_text = miax_sapphireoptions_expressorders_meo_v1_3_a.logout_text.dissect(buffer, index, packet, parent, size_of_logout_text)

  return index
end

-- Dissect: Logout Request
miax_sapphireoptions_expressorders_meo_v1_3_a.logout_request.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.logout_request, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.logout_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.logout_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.logout_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Retransmission Request: The SesM client uses this packet to request the server to retransmit a
-- range of packets

miax_sapphireoptions_expressorders_meo_v1_3_a.retransmission_request = {}

-- Size: Retransmission Request
miax_sapphireoptions_expressorders_meo_v1_3_a.retransmission_request.size =
  miax_sapphireoptions_expressorders_meo_v1_3_a.start_sequence_number.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.end_sequence_number.size

-- Display: Retransmission Request
miax_sapphireoptions_expressorders_meo_v1_3_a.retransmission_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retransmission Request
miax_sapphireoptions_expressorders_meo_v1_3_a.retransmission_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Start Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, start_sequence_number = miax_sapphireoptions_expressorders_meo_v1_3_a.start_sequence_number.dissect(buffer, index, packet, parent)

  -- End Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, end_sequence_number = miax_sapphireoptions_expressorders_meo_v1_3_a.end_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retransmission Request
miax_sapphireoptions_expressorders_meo_v1_3_a.retransmission_request.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.retransmission_request, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.retransmission_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.retransmission_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.retransmission_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Synchronization Complete: The server sends a Synchronization complete packet when it is done
-- replaying all the old packets and is ready to start sending new packets

miax_sapphireoptions_expressorders_meo_v1_3_a.synchronization_complete = {}

-- Display: Synchronization Complete
miax_sapphireoptions_expressorders_meo_v1_3_a.synchronization_complete.display = function(packet, parent, length)
  return "Synchronization Complete"
end


-- Dissect: Synchronization Complete
miax_sapphireoptions_expressorders_meo_v1_3_a.synchronization_complete.dissect = function(buffer, offset, packet, parent)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.synchronization_complete.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Login Response: The SesM server sends a Login response packet in response to a Login request
-- packet from the client

miax_sapphireoptions_expressorders_meo_v1_3_a.login_response = {}

-- Size: Login Response
miax_sapphireoptions_expressorders_meo_v1_3_a.login_response.size =
  miax_sapphireoptions_expressorders_meo_v1_3_a.login_status.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.session_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.highest_sequence_number.size

-- Display: Login Response
miax_sapphireoptions_expressorders_meo_v1_3_a.login_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Response
miax_sapphireoptions_expressorders_meo_v1_3_a.login_response.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Login Status: 1 Byte Ascii String Enum with 7 values
  index, login_status = miax_sapphireoptions_expressorders_meo_v1_3_a.login_status.dissect(buffer, index, packet, parent)

  -- Session Id: BinaryU
  index, session_id = miax_sapphireoptions_expressorders_meo_v1_3_a.session_id.dissect(buffer, index, packet, parent)

  -- Highest Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, highest_sequence_number = miax_sapphireoptions_expressorders_meo_v1_3_a.highest_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Response
miax_sapphireoptions_expressorders_meo_v1_3_a.login_response.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.login_response, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.login_response.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.login_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.login_response.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Login Request: The SesM client uses this packet to allow the server to authenticate the client
-- and to convey to the server the last sequenced packet that the client received

miax_sapphireoptions_expressorders_meo_v1_3_a.login_request = {}

-- Size: Login Request
miax_sapphireoptions_expressorders_meo_v1_3_a.login_request.size =
  miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_version.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.username.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.computer_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.application_protocol.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.requested_session.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.requested_sequence_number.size

-- Display: Login Request
miax_sapphireoptions_expressorders_meo_v1_3_a.login_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request
miax_sapphireoptions_expressorders_meo_v1_3_a.login_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sesm Version: 5 Byte Ascii String
  index, sesm_version = miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_version.dissect(buffer, index, packet, parent)

  -- Username: 5 Byte Ascii String
  index, username = miax_sapphireoptions_expressorders_meo_v1_3_a.username.dissect(buffer, index, packet, parent)

  -- Computer Id: 8 Byte Ascii String
  index, computer_id = miax_sapphireoptions_expressorders_meo_v1_3_a.computer_id.dissect(buffer, index, packet, parent)

  -- Application Protocol: 8 Byte Ascii String
  index, application_protocol = miax_sapphireoptions_expressorders_meo_v1_3_a.application_protocol.dissect(buffer, index, packet, parent)

  -- Requested Session: 1 Byte Unsigned Fixed Width Integer
  index, requested_session = miax_sapphireoptions_expressorders_meo_v1_3_a.requested_session.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, requested_sequence_number = miax_sapphireoptions_expressorders_meo_v1_3_a.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request
miax_sapphireoptions_expressorders_meo_v1_3_a.login_request.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.login_request, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.login_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.login_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.login_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Cancel Notification: This is the message format that will be used to notify firms about Simple or
-- Complex order cancels. By default this is not a sequenced message; firms can request it to be
-- configured as a sequenced message

miax_sapphireoptions_expressorders_meo_v1_3_a.cancel_notification = {}

-- Size: Cancel Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.cancel_notification.size =
  miax_sapphireoptions_expressorders_meo_v1_3_a.notification_time.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.security_id_scope.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.security_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.client_order_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.bulk_order_index.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.side.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.size.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.engine_sequence_number.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.cancel_reason.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_8.size

-- Display: Cancel Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.cancel_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.cancel_notification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Notification Time: NanoTime
  index, notification_time = miax_sapphireoptions_expressorders_meo_v1_3_a.notification_time.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.dissect(buffer, index, packet, parent)

  -- Security Id Scope: Alphanumeric
  index, security_id_scope = miax_sapphireoptions_expressorders_meo_v1_3_a.security_id_scope.dissect(buffer, index, packet, parent)

  -- Security Id: BinaryU
  index, security_id = miax_sapphireoptions_expressorders_meo_v1_3_a.security_id.dissect(buffer, index, packet, parent)

  -- Client Message Id: BinaryU
  index, client_message_id = miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.dissect(buffer, index, packet, parent)

  -- Client Order Id: BinaryU
  index, client_order_id = miax_sapphireoptions_expressorders_meo_v1_3_a.client_order_id.dissect(buffer, index, packet, parent)

  -- Bulk Order Index: BinaryU
  index, bulk_order_index = miax_sapphireoptions_expressorders_meo_v1_3_a.bulk_order_index.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = miax_sapphireoptions_expressorders_meo_v1_3_a.side.dissect(buffer, index, packet, parent)

  -- Size: BinaryU
  index, size = miax_sapphireoptions_expressorders_meo_v1_3_a.size.dissect(buffer, index, packet, parent)

  -- Engine Sequence Number: BinaryU
  index, engine_sequence_number = miax_sapphireoptions_expressorders_meo_v1_3_a.engine_sequence_number.dissect(buffer, index, packet, parent)

  -- Cancel Reason: Alphanumeric
  index, cancel_reason = miax_sapphireoptions_expressorders_meo_v1_3_a.cancel_reason.dissect(buffer, index, packet, parent)

  -- Reserved 8: Alphanumeric
  if show.padding then
    index, reserved_8 = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_8.size
  end

  return index
end

-- Dissect: Cancel Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.cancel_notification.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.cancel_notification, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.cancel_notification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.cancel_notification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.cancel_notification.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Triggered Slap Codes: SLAP codes currently purged and not reset, one bit per code; bit 0 is the
-- least significant bit

miax_sapphireoptions_expressorders_meo_v1_3_a.triggered_slap_codes = {}

-- Size: Triggered Slap Codes
miax_sapphireoptions_expressorders_meo_v1_3_a.triggered_slap_codes.size = 1

-- Parse: Triggered Slap Codes
miax_sapphireoptions_expressorders_meo_v1_3_a.triggered_slap_codes.parse = TvbRange.le_uint

-- Display: Triggered Slap Codes
miax_sapphireoptions_expressorders_meo_v1_3_a.triggered_slap_codes.display = function(range, value, packet, parent)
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
miax_sapphireoptions_expressorders_meo_v1_3_a.triggered_slap_codes.bits = function(range, value, packet, parent)

  -- Slap Code 1: 1 Bit
  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.slap_code_1, range, value)

  -- Slap Code 2: 1 Bit
  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.slap_code_2, range, value)

  -- Slap Code 3: 1 Bit
  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.slap_code_3, range, value)

  -- Slap Code 4: 1 Bit
  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.slap_code_4, range, value)

  -- Slap Code 5: 1 Bit
  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.slap_code_5, range, value)

  -- Slap Code 6: 1 Bit
  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.slap_code_6, range, value)

  -- Slap Code 7: 1 Bit
  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.slap_code_7, range, value)

  -- Slap Code 8: 1 Bit
  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.slap_code_8, range, value)
end

-- Dissect: Triggered Slap Codes
miax_sapphireoptions_expressorders_meo_v1_3_a.triggered_slap_codes.dissect = function(buffer, offset, packet, parent)
  local size = miax_sapphireoptions_expressorders_meo_v1_3_a.triggered_slap_codes.size
  local range = buffer(offset, size)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.triggered_slap_codes.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.triggered_slap_codes.display(range, value, packet, parent)
  local element = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.triggered_slap_codes, range, display)

  if show.structs then
    miax_sapphireoptions_expressorders_meo_v1_3_a.triggered_slap_codes.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Requested Slap Codes: SLAP codes requested to be purged, one bit per code; bit 0 is the least
-- significant bit

miax_sapphireoptions_expressorders_meo_v1_3_a.requested_slap_codes = {}

-- Size: Requested Slap Codes
miax_sapphireoptions_expressorders_meo_v1_3_a.requested_slap_codes.size = 1

-- Parse: Requested Slap Codes
miax_sapphireoptions_expressorders_meo_v1_3_a.requested_slap_codes.parse = TvbRange.le_uint

-- Display: Requested Slap Codes
miax_sapphireoptions_expressorders_meo_v1_3_a.requested_slap_codes.display = function(range, value, packet, parent)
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
miax_sapphireoptions_expressorders_meo_v1_3_a.requested_slap_codes.bits = function(range, value, packet, parent)

  -- Slap Code 1: 1 Bit
  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.slap_code_1, range, value)

  -- Slap Code 2: 1 Bit
  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.slap_code_2, range, value)

  -- Slap Code 3: 1 Bit
  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.slap_code_3, range, value)

  -- Slap Code 4: 1 Bit
  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.slap_code_4, range, value)

  -- Slap Code 5: 1 Bit
  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.slap_code_5, range, value)

  -- Slap Code 6: 1 Bit
  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.slap_code_6, range, value)

  -- Slap Code 7: 1 Bit
  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.slap_code_7, range, value)

  -- Slap Code 8: 1 Bit
  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.slap_code_8, range, value)
end

-- Dissect: Requested Slap Codes
miax_sapphireoptions_expressorders_meo_v1_3_a.requested_slap_codes.dissect = function(buffer, offset, packet, parent)
  local size = miax_sapphireoptions_expressorders_meo_v1_3_a.requested_slap_codes.size
  local range = buffer(offset, size)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.requested_slap_codes.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.requested_slap_codes.display(range, value, packet, parent)
  local element = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.requested_slap_codes, range, display)

  if show.structs then
    miax_sapphireoptions_expressorders_meo_v1_3_a.requested_slap_codes.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Slap Protection Trigger Notification: This message format will be used to notify firms when SLAP
-- protection is triggered for an MPID and Underlying

miax_sapphireoptions_expressorders_meo_v1_3_a.slap_protection_trigger_notification = {}

-- Size: Slap Protection Trigger Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.slap_protection_trigger_notification.size =
  miax_sapphireoptions_expressorders_meo_v1_3_a.notification_time.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_symbol.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.requested_slap_codes.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.triggered_slap_codes.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_10.size

-- Display: Slap Protection Trigger Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.slap_protection_trigger_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Slap Protection Trigger Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.slap_protection_trigger_notification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Notification Time: NanoTime
  index, notification_time = miax_sapphireoptions_expressorders_meo_v1_3_a.notification_time.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Requested Slap Codes: Struct of 8 fields
  index, requested_slap_codes = miax_sapphireoptions_expressorders_meo_v1_3_a.requested_slap_codes.dissect(buffer, index, packet, parent)

  -- Triggered Slap Codes: Struct of 8 fields
  index, triggered_slap_codes = miax_sapphireoptions_expressorders_meo_v1_3_a.triggered_slap_codes.dissect(buffer, index, packet, parent)

  -- Reserved 10: BinaryU
  if show.padding then
    index, reserved_10 = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_10.dissect(buffer, index, packet, parent)
  else
    index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_10.size
  end

  return index
end

-- Dissect: Slap Protection Trigger Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.slap_protection_trigger_notification.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.slap_protection_trigger_notification, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.slap_protection_trigger_notification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.slap_protection_trigger_notification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.slap_protection_trigger_notification.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Liquidity Protection Trigger Notification: This message format will be used to notify firms when
-- order protection is triggered for an MPID

miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_protection_trigger_notification = {}

-- Size: Liquidity Protection Trigger Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_protection_trigger_notification.size =
  miax_sapphireoptions_expressorders_meo_v1_3_a.notification_time.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_symbol.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.trigger_reason.size

-- Display: Liquidity Protection Trigger Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_protection_trigger_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Liquidity Protection Trigger Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_protection_trigger_notification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Notification Time: NanoTime
  index, notification_time = miax_sapphireoptions_expressorders_meo_v1_3_a.notification_time.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Trigger Reason: Alphanumeric
  index, trigger_reason = miax_sapphireoptions_expressorders_meo_v1_3_a.trigger_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Liquidity Protection Trigger Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_protection_trigger_notification.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.liquidity_protection_trigger_notification, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_protection_trigger_notification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_protection_trigger_notification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_protection_trigger_notification.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Single Side Liquidity Protection Reset Response: Response to Single Side Liquidity Protection
-- Reset Request

miax_sapphireoptions_expressorders_meo_v1_3_a.single_side_liquidity_protection_reset_response = {}

-- Size: Single Side Liquidity Protection Reset Response
miax_sapphireoptions_expressorders_meo_v1_3_a.single_side_liquidity_protection_reset_response.size =
  miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_4.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.status.size

-- Display: Single Side Liquidity Protection Reset Response
miax_sapphireoptions_expressorders_meo_v1_3_a.single_side_liquidity_protection_reset_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Single Side Liquidity Protection Reset Response
miax_sapphireoptions_expressorders_meo_v1_3_a.single_side_liquidity_protection_reset_response.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.dissect(buffer, index, packet, parent)

  -- Reserved 4: BinaryU
  if show.padding then
    index, reserved_4 = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_4.size
  end

  -- Status: Alphanumeric
  index, status = miax_sapphireoptions_expressorders_meo_v1_3_a.status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Single Side Liquidity Protection Reset Response
miax_sapphireoptions_expressorders_meo_v1_3_a.single_side_liquidity_protection_reset_response.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.single_side_liquidity_protection_reset_response, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.single_side_liquidity_protection_reset_response.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.single_side_liquidity_protection_reset_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.single_side_liquidity_protection_reset_response.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Single Side Liquidity Protection Reset Request: Request to reset Single Side Liquidity Protection
-- for the specific Option or Complex Strategy

miax_sapphireoptions_expressorders_meo_v1_3_a.single_side_liquidity_protection_reset_request = {}

-- Size: Single Side Liquidity Protection Reset Request
miax_sapphireoptions_expressorders_meo_v1_3_a.single_side_liquidity_protection_reset_request.size =
  miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.security_id_scope.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.security_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.side.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_4.size

-- Display: Single Side Liquidity Protection Reset Request
miax_sapphireoptions_expressorders_meo_v1_3_a.single_side_liquidity_protection_reset_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Single Side Liquidity Protection Reset Request
miax_sapphireoptions_expressorders_meo_v1_3_a.single_side_liquidity_protection_reset_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.dissect(buffer, index, packet, parent)

  -- Security Id Scope: Alphanumeric
  index, security_id_scope = miax_sapphireoptions_expressorders_meo_v1_3_a.security_id_scope.dissect(buffer, index, packet, parent)

  -- Security Id: BinaryU
  index, security_id = miax_sapphireoptions_expressorders_meo_v1_3_a.security_id.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = miax_sapphireoptions_expressorders_meo_v1_3_a.side.dissect(buffer, index, packet, parent)

  -- Reserved 4: BinaryU
  if show.padding then
    index, reserved_4 = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_4.size
  end

  return index
end

-- Dissect: Single Side Liquidity Protection Reset Request
miax_sapphireoptions_expressorders_meo_v1_3_a.single_side_liquidity_protection_reset_request.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.single_side_liquidity_protection_reset_request, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.single_side_liquidity_protection_reset_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.single_side_liquidity_protection_reset_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.single_side_liquidity_protection_reset_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Liquidity Protection Reset Response: This message format is used to inform the firms of the
-- status of their Order Protection Reset Request

miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_protection_reset_response = {}

-- Size: Liquidity Protection Reset Response
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_protection_reset_response.size =
  miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.status.size

-- Display: Liquidity Protection Reset Response
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_protection_reset_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Liquidity Protection Reset Response
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_protection_reset_response.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.dissect(buffer, index, packet, parent)

  -- Status: Alphanumeric
  index, status = miax_sapphireoptions_expressorders_meo_v1_3_a.status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Liquidity Protection Reset Response
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_protection_reset_response.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.liquidity_protection_reset_response, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_protection_reset_response.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_protection_reset_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_protection_reset_response.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Slap Codes: SLAP codes, one bit per code; bit 0 is the least significant bit

miax_sapphireoptions_expressorders_meo_v1_3_a.slap_codes = {}

-- Size: Slap Codes
miax_sapphireoptions_expressorders_meo_v1_3_a.slap_codes.size = 1

-- Parse: Slap Codes
miax_sapphireoptions_expressorders_meo_v1_3_a.slap_codes.parse = TvbRange.le_uint

-- Display: Slap Codes
miax_sapphireoptions_expressorders_meo_v1_3_a.slap_codes.display = function(range, value, packet, parent)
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
miax_sapphireoptions_expressorders_meo_v1_3_a.slap_codes.bits = function(range, value, packet, parent)

  -- Slap Code 1: 1 Bit
  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.slap_code_1, range, value)

  -- Slap Code 2: 1 Bit
  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.slap_code_2, range, value)

  -- Slap Code 3: 1 Bit
  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.slap_code_3, range, value)

  -- Slap Code 4: 1 Bit
  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.slap_code_4, range, value)

  -- Slap Code 5: 1 Bit
  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.slap_code_5, range, value)

  -- Slap Code 6: 1 Bit
  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.slap_code_6, range, value)

  -- Slap Code 7: 1 Bit
  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.slap_code_7, range, value)

  -- Slap Code 8: 1 Bit
  tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.slap_code_8, range, value)
end

-- Dissect: Slap Codes
miax_sapphireoptions_expressorders_meo_v1_3_a.slap_codes.dissect = function(buffer, offset, packet, parent)
  local size = miax_sapphireoptions_expressorders_meo_v1_3_a.slap_codes.size
  local range = buffer(offset, size)
  local value = miax_sapphireoptions_expressorders_meo_v1_3_a.slap_codes.parse(range)
  local display = miax_sapphireoptions_expressorders_meo_v1_3_a.slap_codes.display(range, value, packet, parent)
  local element = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.slap_codes, range, display)

  if show.structs then
    miax_sapphireoptions_expressorders_meo_v1_3_a.slap_codes.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Liquidity Protection Reset Request: Following an order protection being engaged for a given MPID
-- and underlying, firms must use this message format to reset their Order Protection in order to
-- start sending orders for any option or a complex strategy of the specified underlying

miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_protection_reset_request = {}

-- Size: Liquidity Protection Reset Request
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_protection_reset_request.size =
  miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_symbol.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.scope.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.slap_codes.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_10.size

-- Display: Liquidity Protection Reset Request
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_protection_reset_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Liquidity Protection Reset Request
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_protection_reset_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Scope: Alphanumeric
  index, scope = miax_sapphireoptions_expressorders_meo_v1_3_a.scope.dissect(buffer, index, packet, parent)

  -- Slap Codes: Struct of 8 fields
  index, slap_codes = miax_sapphireoptions_expressorders_meo_v1_3_a.slap_codes.dissect(buffer, index, packet, parent)

  -- Reserved 10: BinaryU
  if show.padding then
    index, reserved_10 = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_10.dissect(buffer, index, packet, parent)
  else
    index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_10.size
  end

  return index
end

-- Dissect: Liquidity Protection Reset Request
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_protection_reset_request.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.liquidity_protection_reset_request, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_protection_reset_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_protection_reset_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_protection_reset_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Liquidity Mass Cancel Response: This message format will be used to inform the firm about the
-- status of their previous Mass Cancel request

miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_mass_cancel_response = {}

-- Size: Liquidity Mass Cancel Response
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_mass_cancel_response.size =
  miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.status.size

-- Display: Liquidity Mass Cancel Response
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_mass_cancel_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Liquidity Mass Cancel Response
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_mass_cancel_response.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.dissect(buffer, index, packet, parent)

  -- Status: Alphanumeric
  index, status = miax_sapphireoptions_expressorders_meo_v1_3_a.status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Liquidity Mass Cancel Response
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_mass_cancel_response.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.liquidity_mass_cancel_response, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_mass_cancel_response.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_mass_cancel_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_mass_cancel_response.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Liquidity Mass Cancel Request: Firms can use this message format to request the cancelation of
-- all Simple orders for an MPID for all series for an underlying

miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_mass_cancel_request = {}

-- Size: Liquidity Mass Cancel Request
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_mass_cancel_request.size =
  miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.client_send_time.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_symbol.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.mass_cancel_scope.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.slap_codes.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_6.size

-- Display: Liquidity Mass Cancel Request
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_mass_cancel_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Liquidity Mass Cancel Request
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_mass_cancel_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.dissect(buffer, index, packet, parent)

  -- Client Send Time: TimeStamp
  index, client_send_time = miax_sapphireoptions_expressorders_meo_v1_3_a.client_send_time.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Mass Cancel Scope: Alphanumeric
  index, mass_cancel_scope = miax_sapphireoptions_expressorders_meo_v1_3_a.mass_cancel_scope.dissect(buffer, index, packet, parent)

  -- Slap Codes: Struct of 8 fields
  index, slap_codes = miax_sapphireoptions_expressorders_meo_v1_3_a.slap_codes.dissect(buffer, index, packet, parent)

  -- Reserved 6: BinaryU
  if show.padding then
    index, reserved_6 = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_6.dissect(buffer, index, packet, parent)
  else
    index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_6.size
  end

  return index
end

-- Dissect: Liquidity Mass Cancel Request
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_mass_cancel_request.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.liquidity_mass_cancel_request, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_mass_cancel_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_mass_cancel_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_mass_cancel_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Complex Binary Order Request: This is the format for a Complex Binary Order message that can be
-- sent to match with a resting Complex orders on the complex book

miax_sapphireoptions_expressorders_meo_v1_3_a.complex_binary_order_request = {}

-- Size: Complex Binary Order Request
miax_sapphireoptions_expressorders_meo_v1_3_a.complex_binary_order_request.size =
  miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.client_send_time.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.strategy_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.time_in_force.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.net_price.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.size.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.side.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.stock_sell_short_indicator.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_16.size

-- Display: Complex Binary Order Request
miax_sapphireoptions_expressorders_meo_v1_3_a.complex_binary_order_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Binary Order Request
miax_sapphireoptions_expressorders_meo_v1_3_a.complex_binary_order_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.dissect(buffer, index, packet, parent)

  -- Client Send Time: TimeStamp
  index, client_send_time = miax_sapphireoptions_expressorders_meo_v1_3_a.client_send_time.dissect(buffer, index, packet, parent)

  -- Strategy Id: BinaryU
  index, strategy_id = miax_sapphireoptions_expressorders_meo_v1_3_a.strategy_id.dissect(buffer, index, packet, parent)

  -- Time In Force: Alphanumeric
  index, time_in_force = miax_sapphireoptions_expressorders_meo_v1_3_a.time_in_force.dissect(buffer, index, packet, parent)

  -- Net Price: BinaryPrc4S
  index, net_price = miax_sapphireoptions_expressorders_meo_v1_3_a.net_price.dissect(buffer, index, packet, parent)

  -- Size: BinaryU
  index, size = miax_sapphireoptions_expressorders_meo_v1_3_a.size.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = miax_sapphireoptions_expressorders_meo_v1_3_a.side.dissect(buffer, index, packet, parent)

  -- Stock Sell Short Indicator: Alphanumeric
  index, stock_sell_short_indicator = miax_sapphireoptions_expressorders_meo_v1_3_a.stock_sell_short_indicator.dissect(buffer, index, packet, parent)

  -- Reserved 16: BinaryU
  if show.padding then
    index, reserved_16 = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_16.size
  end

  return index
end

-- Dissect: Complex Binary Order Request
miax_sapphireoptions_expressorders_meo_v1_3_a.complex_binary_order_request.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.complex_binary_order_request, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.complex_binary_order_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.complex_binary_order_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.complex_binary_order_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Response: 1 to N single-side order responses

miax_sapphireoptions_expressorders_meo_v1_3_a.order_response = {}

-- Size: Order Response
miax_sapphireoptions_expressorders_meo_v1_3_a.order_response.size =
  miax_sapphireoptions_expressorders_meo_v1_3_a.order_status.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.engine_sequence_number.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.engine_transaction_time.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.open_size.size

-- Display: Order Response
miax_sapphireoptions_expressorders_meo_v1_3_a.order_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Response
miax_sapphireoptions_expressorders_meo_v1_3_a.order_response.fields = function(buffer, offset, packet, parent, order_response_index)
  local index = offset

  -- Implicit Order Response Index
  if order_response_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.order_response_index, order_response_index)
    tree.set_generated(iteration)
  end

  -- Order Status: Alphanumeric
  index, order_status = miax_sapphireoptions_expressorders_meo_v1_3_a.order_status.dissect(buffer, index, packet, parent)

  -- Engine Sequence Number: BinaryU
  index, engine_sequence_number = miax_sapphireoptions_expressorders_meo_v1_3_a.engine_sequence_number.dissect(buffer, index, packet, parent)

  -- Engine Transaction Time: NanoTime
  index, engine_transaction_time = miax_sapphireoptions_expressorders_meo_v1_3_a.engine_transaction_time.dissect(buffer, index, packet, parent)

  -- Open Size: BinaryU
  index, open_size = miax_sapphireoptions_expressorders_meo_v1_3_a.open_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Response
miax_sapphireoptions_expressorders_meo_v1_3_a.order_response.dissect = function(buffer, offset, packet, parent, order_response_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.order_response, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.order_response.fields(buffer, offset, packet, parent, order_response_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.order_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.order_response.fields(buffer, offset, packet, parent, order_response_index)
  end
end

-----------------------------------------------------------------------
-- Simple Bulk Liquidity Message Response: This message format will be used to inform the firm of
-- the status of Orders sent in the Bulk Liquidity Message request

miax_sapphireoptions_expressorders_meo_v1_3_a.simple_bulk_liquidity_message_response = {}

-- Calculate size of: Simple Bulk Liquidity Message Response
miax_sapphireoptions_expressorders_meo_v1_3_a.simple_bulk_liquidity_message_response.size = function(buffer, offset)
  local index = 0

  index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.size

  index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.bulk_order_status.size

  index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.order_count.size

  index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.invalid_order_count.size

  index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.order_ack_time.size

  -- Calculate field size from count
  local order_response_count = buffer(offset + index - 10, 1):uint()
  index = index + order_response_count * 21

  return index
end

-- Display: Simple Bulk Liquidity Message Response
miax_sapphireoptions_expressorders_meo_v1_3_a.simple_bulk_liquidity_message_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Simple Bulk Liquidity Message Response
miax_sapphireoptions_expressorders_meo_v1_3_a.simple_bulk_liquidity_message_response.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.dissect(buffer, index, packet, parent)

  -- Bulk Order Status: Alphanumeric
  index, bulk_order_status = miax_sapphireoptions_expressorders_meo_v1_3_a.bulk_order_status.dissect(buffer, index, packet, parent)

  -- Order Count: BinaryU
  index, order_count = miax_sapphireoptions_expressorders_meo_v1_3_a.order_count.dissect(buffer, index, packet, parent)

  -- Invalid Order Count: BinaryU
  index, invalid_order_count = miax_sapphireoptions_expressorders_meo_v1_3_a.invalid_order_count.dissect(buffer, index, packet, parent)

  -- Order Ack Time: NanoTime
  index, order_ack_time = miax_sapphireoptions_expressorders_meo_v1_3_a.order_ack_time.dissect(buffer, index, packet, parent)

  -- Repeating: Order Response
  for order_response_index = 1, order_count do
    index, order_response = miax_sapphireoptions_expressorders_meo_v1_3_a.order_response.dissect(buffer, index, packet, parent, order_response_index)
  end

  return index
end

-- Dissect: Simple Bulk Liquidity Message Response
miax_sapphireoptions_expressorders_meo_v1_3_a.simple_bulk_liquidity_message_response.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.simple_bulk_liquidity_message_response, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.simple_bulk_liquidity_message_response.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.simple_bulk_liquidity_message_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.simple_bulk_liquidity_message_response.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Standard Binary Order Cancel: Firms can use this format to send a single Cancel of a Standard
-- Order in the Liquidity Unit field of the Bulk Liquidity message

miax_sapphireoptions_expressorders_meo_v1_3_a.standard_binary_order_cancel = {}

-- Size: Standard Binary Order Cancel
miax_sapphireoptions_expressorders_meo_v1_3_a.standard_binary_order_cancel.size =
  miax_sapphireoptions_expressorders_meo_v1_3_a.client_order_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.product_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.target_client_order_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_23.size

-- Display: Standard Binary Order Cancel
miax_sapphireoptions_expressorders_meo_v1_3_a.standard_binary_order_cancel.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Standard Binary Order Cancel
miax_sapphireoptions_expressorders_meo_v1_3_a.standard_binary_order_cancel.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Order Id: BinaryU
  index, client_order_id = miax_sapphireoptions_expressorders_meo_v1_3_a.client_order_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_sapphireoptions_expressorders_meo_v1_3_a.product_id.dissect(buffer, index, packet, parent)

  -- Target Client Order Id: BinaryU
  index, target_client_order_id = miax_sapphireoptions_expressorders_meo_v1_3_a.target_client_order_id.dissect(buffer, index, packet, parent)

  -- Reserved 23: 23 Byte
  if show.padding then
    index, reserved_23 = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_23.dissect(buffer, index, packet, parent)
  else
    index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_23.size
  end

  return index
end

-- Dissect: Standard Binary Order Cancel
miax_sapphireoptions_expressorders_meo_v1_3_a.standard_binary_order_cancel.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.standard_binary_order_cancel, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.standard_binary_order_cancel.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.standard_binary_order_cancel.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.standard_binary_order_cancel.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Standard Binary Order Cancel Replace: Firms can use this format to send a single Cancel/Replace
-- of a Standard Order in the Liquidity Unit field of the Bulk Liquidity message

miax_sapphireoptions_expressorders_meo_v1_3_a.standard_binary_order_cancel_replace = {}

-- Size: Standard Binary Order Cancel Replace
miax_sapphireoptions_expressorders_meo_v1_3_a.standard_binary_order_cancel_replace.size =
  miax_sapphireoptions_expressorders_meo_v1_3_a.client_order_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.product_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.target_client_order_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.time_in_force_tif.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.order_instruction.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.mvp.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.price.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.size.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.side.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.slap_codes.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_10.size

-- Display: Standard Binary Order Cancel Replace
miax_sapphireoptions_expressorders_meo_v1_3_a.standard_binary_order_cancel_replace.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Standard Binary Order Cancel Replace
miax_sapphireoptions_expressorders_meo_v1_3_a.standard_binary_order_cancel_replace.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Order Id: BinaryU
  index, client_order_id = miax_sapphireoptions_expressorders_meo_v1_3_a.client_order_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_sapphireoptions_expressorders_meo_v1_3_a.product_id.dissect(buffer, index, packet, parent)

  -- Target Client Order Id: BinaryU
  index, target_client_order_id = miax_sapphireoptions_expressorders_meo_v1_3_a.target_client_order_id.dissect(buffer, index, packet, parent)

  -- Time In Force Tif: Alphanumeric
  index, time_in_force_tif = miax_sapphireoptions_expressorders_meo_v1_3_a.time_in_force_tif.dissect(buffer, index, packet, parent)

  -- Order Instruction: Alphanumeric
  index, order_instruction = miax_sapphireoptions_expressorders_meo_v1_3_a.order_instruction.dissect(buffer, index, packet, parent)

  -- Mvp: BinaryS
  index, mvp = miax_sapphireoptions_expressorders_meo_v1_3_a.mvp.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrc4U
  index, price = miax_sapphireoptions_expressorders_meo_v1_3_a.price.dissect(buffer, index, packet, parent)

  -- Size: BinaryU
  index, size = miax_sapphireoptions_expressorders_meo_v1_3_a.size.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = miax_sapphireoptions_expressorders_meo_v1_3_a.side.dissect(buffer, index, packet, parent)

  -- Slap Codes: Struct of 8 fields
  index, slap_codes = miax_sapphireoptions_expressorders_meo_v1_3_a.slap_codes.dissect(buffer, index, packet, parent)

  -- Reserved 10: BinaryU
  if show.padding then
    index, reserved_10 = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_10.dissect(buffer, index, packet, parent)
  else
    index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_10.size
  end

  return index
end

-- Dissect: Standard Binary Order Cancel Replace
miax_sapphireoptions_expressorders_meo_v1_3_a.standard_binary_order_cancel_replace.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.standard_binary_order_cancel_replace, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.standard_binary_order_cancel_replace.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.standard_binary_order_cancel_replace.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.standard_binary_order_cancel_replace.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Standard Binary Order New: Firms can use this format to send a single Standard Order in the
-- Liquidity Unit field of the Bulk Liquidity message

miax_sapphireoptions_expressorders_meo_v1_3_a.standard_binary_order_new = {}

-- Size: Standard Binary Order New
miax_sapphireoptions_expressorders_meo_v1_3_a.standard_binary_order_new.size =
  miax_sapphireoptions_expressorders_meo_v1_3_a.client_order_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.product_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.time_in_force_tif.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.order_instruction.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.mvp.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.price.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.size.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.side.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.slap_codes.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_14.size

-- Display: Standard Binary Order New
miax_sapphireoptions_expressorders_meo_v1_3_a.standard_binary_order_new.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Standard Binary Order New
miax_sapphireoptions_expressorders_meo_v1_3_a.standard_binary_order_new.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Order Id: BinaryU
  index, client_order_id = miax_sapphireoptions_expressorders_meo_v1_3_a.client_order_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_sapphireoptions_expressorders_meo_v1_3_a.product_id.dissect(buffer, index, packet, parent)

  -- Time In Force Tif: Alphanumeric
  index, time_in_force_tif = miax_sapphireoptions_expressorders_meo_v1_3_a.time_in_force_tif.dissect(buffer, index, packet, parent)

  -- Order Instruction: Alphanumeric
  index, order_instruction = miax_sapphireoptions_expressorders_meo_v1_3_a.order_instruction.dissect(buffer, index, packet, parent)

  -- Mvp: BinaryS
  index, mvp = miax_sapphireoptions_expressorders_meo_v1_3_a.mvp.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrc4U
  index, price = miax_sapphireoptions_expressorders_meo_v1_3_a.price.dissect(buffer, index, packet, parent)

  -- Size: BinaryU
  index, size = miax_sapphireoptions_expressorders_meo_v1_3_a.size.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = miax_sapphireoptions_expressorders_meo_v1_3_a.side.dissect(buffer, index, packet, parent)

  -- Slap Codes: Struct of 8 fields
  index, slap_codes = miax_sapphireoptions_expressorders_meo_v1_3_a.slap_codes.dissect(buffer, index, packet, parent)

  -- Reserved 14: 14 Byte
  if show.padding then
    index, reserved_14 = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_14.dissect(buffer, index, packet, parent)
  else
    index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_14.size
  end

  return index
end

-- Dissect: Standard Binary Order New
miax_sapphireoptions_expressorders_meo_v1_3_a.standard_binary_order_new.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.standard_binary_order_new, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.standard_binary_order_new.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.standard_binary_order_new.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.standard_binary_order_new.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Auto Replace Order: Firms can use this format to send a single AutoReplace Order in the Liquidity
-- Unit field of the Bulk Liquidity message

miax_sapphireoptions_expressorders_meo_v1_3_a.auto_replace_order = {}

-- Size: Auto Replace Order
miax_sapphireoptions_expressorders_meo_v1_3_a.auto_replace_order.size =
  miax_sapphireoptions_expressorders_meo_v1_3_a.client_order_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.product_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.time_in_force_tif.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.order_instruction.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.mvp.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.price.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.size.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.side.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.slap_codes.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_14.size

-- Display: Auto Replace Order
miax_sapphireoptions_expressorders_meo_v1_3_a.auto_replace_order.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auto Replace Order
miax_sapphireoptions_expressorders_meo_v1_3_a.auto_replace_order.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Order Id: BinaryU
  index, client_order_id = miax_sapphireoptions_expressorders_meo_v1_3_a.client_order_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_sapphireoptions_expressorders_meo_v1_3_a.product_id.dissect(buffer, index, packet, parent)

  -- Time In Force Tif: Alphanumeric
  index, time_in_force_tif = miax_sapphireoptions_expressorders_meo_v1_3_a.time_in_force_tif.dissect(buffer, index, packet, parent)

  -- Order Instruction: Alphanumeric
  index, order_instruction = miax_sapphireoptions_expressorders_meo_v1_3_a.order_instruction.dissect(buffer, index, packet, parent)

  -- Mvp: BinaryS
  index, mvp = miax_sapphireoptions_expressorders_meo_v1_3_a.mvp.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrc4U
  index, price = miax_sapphireoptions_expressorders_meo_v1_3_a.price.dissect(buffer, index, packet, parent)

  -- Size: BinaryU
  index, size = miax_sapphireoptions_expressorders_meo_v1_3_a.size.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = miax_sapphireoptions_expressorders_meo_v1_3_a.side.dissect(buffer, index, packet, parent)

  -- Slap Codes: Struct of 8 fields
  index, slap_codes = miax_sapphireoptions_expressorders_meo_v1_3_a.slap_codes.dissect(buffer, index, packet, parent)

  -- Reserved 14: 14 Byte
  if show.padding then
    index, reserved_14 = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_14.dissect(buffer, index, packet, parent)
  else
    index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_14.size
  end

  return index
end

-- Dissect: Auto Replace Order
miax_sapphireoptions_expressorders_meo_v1_3_a.auto_replace_order.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.auto_replace_order, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.auto_replace_order.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.auto_replace_order.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.auto_replace_order.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Liquidity Unit: Branch

miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_unit = {}

-- Size: Liquidity Unit
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_unit.size = 39

-- Dispatch: Liquidity Unit
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_unit.dispatch = {
  ["A"] = miax_sapphireoptions_expressorders_meo_v1_3_a.auto_replace_order.dissect,
  ["O"] = miax_sapphireoptions_expressorders_meo_v1_3_a.standard_binary_order_new.dissect,
  ["R"] = miax_sapphireoptions_expressorders_meo_v1_3_a.standard_binary_order_cancel_replace.dissect,
  ["C"] = miax_sapphireoptions_expressorders_meo_v1_3_a.standard_binary_order_cancel.dissect,
}

-- Dissect: Liquidity Unit
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_unit.dissect = function(buffer, offset, packet, parent, liquidity_unit_type)
  local dissect = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_unit.dispatch[liquidity_unit_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Dissect Liquidity Unit Bytes
  return miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_unit_bytes.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Liquidity Units: 1 to 25 single-side Order, cancel or replace

miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_units = {}

-- Size: Liquidity Units
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_units.size =
  miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_unit_type.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_unit.size

-- Display: Liquidity Units
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_units.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Liquidity Units
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_units.fields = function(buffer, offset, packet, parent, liquidity_units_index)
  local index = offset

  -- Implicit Liquidity Units Index
  if liquidity_units_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.liquidity_units_index, liquidity_units_index)
    tree.set_generated(iteration)
  end

  -- Liquidity Unit Type: Alphanumeric
  index, liquidity_unit_type = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_unit_type.dissect(buffer, index, packet, parent)

  -- Liquidity Unit: Runtime Type with 5 branches
  index = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_unit.dissect(buffer, index, packet, parent, liquidity_unit_type)

  return index
end

-- Dissect: Liquidity Units
miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_units.dissect = function(buffer, offset, packet, parent, liquidity_units_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.liquidity_units, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_units.fields(buffer, offset, packet, parent, liquidity_units_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_units.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_units.fields(buffer, offset, packet, parent, liquidity_units_index)
  end
end

-----------------------------------------------------------------------
-- Simple Bulk Liquidity Message: Firms can use this message format to send up to 25 orders, cancels
-- or cancel replaces. The orders are processed in the sequence according to their position in the
-- message

miax_sapphireoptions_expressorders_meo_v1_3_a.simple_bulk_liquidity_message = {}

-- Calculate size of: Simple Bulk Liquidity Message
miax_sapphireoptions_expressorders_meo_v1_3_a.simple_bulk_liquidity_message.size = function(buffer, offset)
  local index = 0

  index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.size

  index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.client_send_time.size

  index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_unit_count.size

  index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_4.size

  -- Calculate field size from count
  local liquidity_units_count = buffer(offset + index - 5, 1):uint()
  index = index + liquidity_units_count * 40

  return index
end

-- Display: Simple Bulk Liquidity Message
miax_sapphireoptions_expressorders_meo_v1_3_a.simple_bulk_liquidity_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Simple Bulk Liquidity Message
miax_sapphireoptions_expressorders_meo_v1_3_a.simple_bulk_liquidity_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.dissect(buffer, index, packet, parent)

  -- Client Send Time: TimeStamp
  index, client_send_time = miax_sapphireoptions_expressorders_meo_v1_3_a.client_send_time.dissect(buffer, index, packet, parent)

  -- Liquidity Unit Count: BinaryU
  index, liquidity_unit_count = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_unit_count.dissect(buffer, index, packet, parent)

  -- Reserved 4: BinaryU
  if show.padding then
    index, reserved_4 = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_4.size
  end

  -- Repeating: Liquidity Units
  for liquidity_units_index = 1, liquidity_unit_count do
    index, liquidity_units = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_units.dissect(buffer, index, packet, parent, liquidity_units_index)
  end

  return index
end

-- Dissect: Simple Bulk Liquidity Message
miax_sapphireoptions_expressorders_meo_v1_3_a.simple_bulk_liquidity_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.simple_bulk_liquidity_message, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.simple_bulk_liquidity_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.simple_bulk_liquidity_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.simple_bulk_liquidity_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Series Assignment Response: Sapphire uses this format to respond to the firm assignment request

miax_sapphireoptions_expressorders_meo_v1_3_a.series_assignment_response = {}

-- Size: Series Assignment Response
miax_sapphireoptions_expressorders_meo_v1_3_a.series_assignment_response.size =
  miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.assignment_settings_status.size

-- Display: Series Assignment Response
miax_sapphireoptions_expressorders_meo_v1_3_a.series_assignment_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Series Assignment Response
miax_sapphireoptions_expressorders_meo_v1_3_a.series_assignment_response.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.dissect(buffer, index, packet, parent)

  -- Assignment Settings Status: Alphanumeric
  index, assignment_settings_status = miax_sapphireoptions_expressorders_meo_v1_3_a.assignment_settings_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Series Assignment Response
miax_sapphireoptions_expressorders_meo_v1_3_a.series_assignment_response.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.series_assignment_response, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.series_assignment_response.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.series_assignment_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.series_assignment_response.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Series Assignment Request: Market Making firms can use this message format to communicate to
-- Sapphire which of their MM MPIDs is assigned or unassigned in a product

miax_sapphireoptions_expressorders_meo_v1_3_a.series_assignment_request = {}

-- Size: Series Assignment Request
miax_sapphireoptions_expressorders_meo_v1_3_a.series_assignment_request.size =
  miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.product_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.action.size

-- Display: Series Assignment Request
miax_sapphireoptions_expressorders_meo_v1_3_a.series_assignment_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Series Assignment Request
miax_sapphireoptions_expressorders_meo_v1_3_a.series_assignment_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_sapphireoptions_expressorders_meo_v1_3_a.product_id.dissect(buffer, index, packet, parent)

  -- Action: Alphanumeric
  index, action = miax_sapphireoptions_expressorders_meo_v1_3_a.action.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Series Assignment Request
miax_sapphireoptions_expressorders_meo_v1_3_a.series_assignment_request.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.series_assignment_request, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.series_assignment_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.series_assignment_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.series_assignment_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Arm 2 Underlying Level Protection Settings Update Response: Sapphire uses this format to respond
-- to the firm with a status of their ARM2 Underlying level protection Settings Update Request

miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_underlying_level_protection_settings_update_response = {}

-- Size: Arm 2 Underlying Level Protection Settings Update Response
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_underlying_level_protection_settings_update_response.size =
  miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_symbol.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_settings_update_status.size

-- Display: Arm 2 Underlying Level Protection Settings Update Response
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_underlying_level_protection_settings_update_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Arm 2 Underlying Level Protection Settings Update Response
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_underlying_level_protection_settings_update_response.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Arm 2 Settings Update Status: Alphanumeric
  index, arm_2_settings_update_status = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_settings_update_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Arm 2 Underlying Level Protection Settings Update Response
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_underlying_level_protection_settings_update_response.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.arm_2_underlying_level_protection_settings_update_response, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_underlying_level_protection_settings_update_response.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_underlying_level_protection_settings_update_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_underlying_level_protection_settings_update_response.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Arm 2 Underlying Level Protection Settings Update Request: Firms can use this message format to
-- set up their ARM2 Underlying Level protection settings for each session. Changes to these
-- settings can be made throughout the day

miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_underlying_level_protection_settings_update_request = {}

-- Size: Arm 2 Underlying Level Protection Settings Update Request
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_underlying_level_protection_settings_update_request.size =
  miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.action.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_symbol.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.arm_threshold_count.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_counting_period.size

-- Display: Arm 2 Underlying Level Protection Settings Update Request
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_underlying_level_protection_settings_update_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Arm 2 Underlying Level Protection Settings Update Request
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_underlying_level_protection_settings_update_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.dissect(buffer, index, packet, parent)

  -- Action: Alphanumeric
  index, action = miax_sapphireoptions_expressorders_meo_v1_3_a.action.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Arm Threshold Count: Binary4U
  index, arm_threshold_count = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_threshold_count.dissect(buffer, index, packet, parent)

  -- Arm 2 Counting Period: Binary4U
  index, arm_2_counting_period = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_counting_period.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Arm 2 Underlying Level Protection Settings Update Request
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_underlying_level_protection_settings_update_request.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.arm_2_underlying_level_protection_settings_update_request, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_underlying_level_protection_settings_update_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_underlying_level_protection_settings_update_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_underlying_level_protection_settings_update_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Arm Settings Update Response: Sapphire uses this format to respond to the firm with a status of
-- their ARM protection settings request

miax_sapphireoptions_expressorders_meo_v1_3_a.arm_settings_update_response = {}

-- Size: Arm Settings Update Response
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_settings_update_response.size =
  miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_symbol.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.arm_settings_update_status.size

-- Display: Arm Settings Update Response
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_settings_update_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Arm Settings Update Response
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_settings_update_response.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Arm Settings Update Status: Alphanumeric
  index, arm_settings_update_status = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_settings_update_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Arm Settings Update Response
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_settings_update_response.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.arm_settings_update_response, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_settings_update_response.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_settings_update_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.arm_settings_update_response.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Arm Settings Update Request: Firms can use this message format to set up their ARM protection
-- settings for each session. Changes to these settings can be made throughout the day

miax_sapphireoptions_expressorders_meo_v1_3_a.arm_settings_update_request = {}

-- Size: Arm Settings Update Request
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_settings_update_request.size =
  miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.action.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_symbol.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.allowable_engagement_percentage.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.counting_period.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.market_maker_origin_multiplier.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.away_market_maker_origin_multiplier.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.broker_dealer_origin_multiplier.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.firm_origin_multiplier.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.priority_customer_origin_multiplier.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.non_priority_customer_origin_multiplier.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_16.size

-- Display: Arm Settings Update Request
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_settings_update_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Arm Settings Update Request
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_settings_update_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.dissect(buffer, index, packet, parent)

  -- Action: Alphanumeric
  index, action = miax_sapphireoptions_expressorders_meo_v1_3_a.action.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Allowable Engagement Percentage: BinaryU
  index, allowable_engagement_percentage = miax_sapphireoptions_expressorders_meo_v1_3_a.allowable_engagement_percentage.dissect(buffer, index, packet, parent)

  -- Counting Period: BinaryU
  index, counting_period = miax_sapphireoptions_expressorders_meo_v1_3_a.counting_period.dissect(buffer, index, packet, parent)

  -- Market Maker Origin Multiplier: BinaryU
  index, market_maker_origin_multiplier = miax_sapphireoptions_expressorders_meo_v1_3_a.market_maker_origin_multiplier.dissect(buffer, index, packet, parent)

  -- Away Market Maker Origin Multiplier: BinaryU
  index, away_market_maker_origin_multiplier = miax_sapphireoptions_expressorders_meo_v1_3_a.away_market_maker_origin_multiplier.dissect(buffer, index, packet, parent)

  -- Broker Dealer Origin Multiplier: BinaryU
  index, broker_dealer_origin_multiplier = miax_sapphireoptions_expressorders_meo_v1_3_a.broker_dealer_origin_multiplier.dissect(buffer, index, packet, parent)

  -- Firm Origin Multiplier: BinaryU
  index, firm_origin_multiplier = miax_sapphireoptions_expressorders_meo_v1_3_a.firm_origin_multiplier.dissect(buffer, index, packet, parent)

  -- Priority Customer Origin Multiplier: BinaryU
  index, priority_customer_origin_multiplier = miax_sapphireoptions_expressorders_meo_v1_3_a.priority_customer_origin_multiplier.dissect(buffer, index, packet, parent)

  -- Non Priority Customer Origin Multiplier: BinaryU
  index, non_priority_customer_origin_multiplier = miax_sapphireoptions_expressorders_meo_v1_3_a.non_priority_customer_origin_multiplier.dissect(buffer, index, packet, parent)

  -- Reserved 16: BinaryU
  if show.padding then
    index, reserved_16 = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_16.size
  end

  return index
end

-- Dissect: Arm Settings Update Request
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_settings_update_request.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.arm_settings_update_request, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_settings_update_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_settings_update_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.arm_settings_update_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Unsequenced Message: Branch

miax_sapphireoptions_expressorders_meo_v1_3_a.unsequenced_message = {}

-- Dispatch: Unsequenced Message
miax_sapphireoptions_expressorders_meo_v1_3_a.unsequenced_message.dispatch = {
  ["RS"] = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_settings_update_request.dissect,
  ["AA"] = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_settings_update_response.dissect,
  ["2S"] = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_underlying_level_protection_settings_update_request.dissect,
  ["2R"] = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_underlying_level_protection_settings_update_response.dissect,
  ["SA"] = miax_sapphireoptions_expressorders_meo_v1_3_a.series_assignment_request.dissect,
  ["AR"] = miax_sapphireoptions_expressorders_meo_v1_3_a.series_assignment_response.dissect,
  ["lm"] = miax_sapphireoptions_expressorders_meo_v1_3_a.simple_bulk_liquidity_message.dissect,
  ["LR"] = miax_sapphireoptions_expressorders_meo_v1_3_a.simple_bulk_liquidity_message_response.dissect,
  ["CO"] = miax_sapphireoptions_expressorders_meo_v1_3_a.complex_binary_order_request.dissect,
  ["xq"] = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_mass_cancel_request.dissect,
  ["XR"] = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_mass_cancel_response.dissect,
  ["P1"] = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_protection_reset_request.dissect,
  ["PR"] = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_protection_reset_response.dissect,
  ["SS"] = miax_sapphireoptions_expressorders_meo_v1_3_a.single_side_liquidity_protection_reset_request.dissect,
  ["ST"] = miax_sapphireoptions_expressorders_meo_v1_3_a.single_side_liquidity_protection_reset_response.dissect,
  ["QP"] = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_protection_trigger_notification.dissect,
  ["SL"] = miax_sapphireoptions_expressorders_meo_v1_3_a.slap_protection_trigger_notification.dissect,
  ["XN"] = miax_sapphireoptions_expressorders_meo_v1_3_a.cancel_notification.dissect,
}

-- Dissect: Unsequenced Message
miax_sapphireoptions_expressorders_meo_v1_3_a.unsequenced_message.dissect = function(buffer, offset, packet, parent, unsequenced_message_type)
  local dissect = miax_sapphireoptions_expressorders_meo_v1_3_a.unsequenced_message.dispatch[unsequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Unsequenced Data Packet: Each unsequenced data packet carries one unsequenced message from the
-- higher-level protocol

miax_sapphireoptions_expressorders_meo_v1_3_a.unsequenced_data_packet = {}

-- Read runtime size of: Unsequenced Data Packet
miax_sapphireoptions_expressorders_meo_v1_3_a.unsequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 3, 2):le_uint()

  return sesm_packet_length - 1
end

-- Display: Unsequenced Data Packet
miax_sapphireoptions_expressorders_meo_v1_3_a.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
miax_sapphireoptions_expressorders_meo_v1_3_a.unsequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local index = offset

  -- Unsequenced Message Type: 2 Byte Ascii String Enum with 18 values
  index, unsequenced_message_type = miax_sapphireoptions_expressorders_meo_v1_3_a.unsequenced_message_type.dissect(buffer, index, packet, parent)

  -- Unsequenced Message: Runtime Type with 18 branches
  index = miax_sapphireoptions_expressorders_meo_v1_3_a.unsequenced_message.dissect(buffer, index, packet, parent, unsequenced_message_type)

  return index
end

-- Dissect: Unsequenced Data Packet
miax_sapphireoptions_expressorders_meo_v1_3_a.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local size_of_unsequenced_data_packet = miax_sapphireoptions_expressorders_meo_v1_3_a.unsequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_unsequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.unsequenced_data_packet, buffer(offset, 0))
    local current = miax_sapphireoptions_expressorders_meo_v1_3_a.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
    tree.set_len(parent, size_of_unsequenced_data_packet)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.unsequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    miax_sapphireoptions_expressorders_meo_v1_3_a.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)

    return index
  end
end

-----------------------------------------------------------------------
-- Stock Leg Execution Notification: This message format will be used to notify the firm of a stock
-- leg execution from a stock-tied complex binary order

miax_sapphireoptions_expressorders_meo_v1_3_a.stock_leg_execution_notification = {}

-- Size: Stock Leg Execution Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.stock_leg_execution_notification.size =
  miax_sapphireoptions_expressorders_meo_v1_3_a.notification_time.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_symbol.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_type.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.trade_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.execution_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.trade_status.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.last_price.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.side.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.stock_sell_short_indicator.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.last_size.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_16.size

-- Display: Stock Leg Execution Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.stock_leg_execution_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stock Leg Execution Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.stock_leg_execution_notification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Notification Time: NanoTime
  index, notification_time = miax_sapphireoptions_expressorders_meo_v1_3_a.notification_time.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Liquidity Type: Alphanumeric
  index, liquidity_type = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_type.dissect(buffer, index, packet, parent)

  -- Client Message Id: BinaryU
  index, client_message_id = miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.dissect(buffer, index, packet, parent)

  -- Trade Id: BinaryU
  index, trade_id = miax_sapphireoptions_expressorders_meo_v1_3_a.trade_id.dissect(buffer, index, packet, parent)

  -- Execution Id: BinaryU
  index, execution_id = miax_sapphireoptions_expressorders_meo_v1_3_a.execution_id.dissect(buffer, index, packet, parent)

  -- Trade Status: Alphanumeric
  index, trade_status = miax_sapphireoptions_expressorders_meo_v1_3_a.trade_status.dissect(buffer, index, packet, parent)

  -- Last Price: BinaryPrc4U
  index, last_price = miax_sapphireoptions_expressorders_meo_v1_3_a.last_price.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = miax_sapphireoptions_expressorders_meo_v1_3_a.side.dissect(buffer, index, packet, parent)

  -- Stock Sell Short Indicator: Alphanumeric
  index, stock_sell_short_indicator = miax_sapphireoptions_expressorders_meo_v1_3_a.stock_sell_short_indicator.dissect(buffer, index, packet, parent)

  -- Last Size: BinaryU
  index, last_size = miax_sapphireoptions_expressorders_meo_v1_3_a.last_size.dissect(buffer, index, packet, parent)

  -- Reserved 16: BinaryU
  if show.padding then
    index, reserved_16 = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_16.size
  end

  return index
end

-- Dissect: Stock Leg Execution Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.stock_leg_execution_notification.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.stock_leg_execution_notification, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.stock_leg_execution_notification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.stock_leg_execution_notification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.stock_leg_execution_notification.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Legs: 2 to 13 legs

miax_sapphireoptions_expressorders_meo_v1_3_a.legs = {}

-- Size: Legs
miax_sapphireoptions_expressorders_meo_v1_3_a.legs.size =
  miax_sapphireoptions_expressorders_meo_v1_3_a.product_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.leg_ratio_qty.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.leg_side.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_8.size

-- Display: Legs
miax_sapphireoptions_expressorders_meo_v1_3_a.legs.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Legs
miax_sapphireoptions_expressorders_meo_v1_3_a.legs.fields = function(buffer, offset, packet, parent, legs_index)
  local index = offset

  -- Implicit Legs Index
  if legs_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.legs_index, legs_index)
    tree.set_generated(iteration)
  end

  -- Product Id: BinaryU
  index, product_id = miax_sapphireoptions_expressorders_meo_v1_3_a.product_id.dissect(buffer, index, packet, parent)

  -- Leg Ratio Qty: BinaryU
  index, leg_ratio_qty = miax_sapphireoptions_expressorders_meo_v1_3_a.leg_ratio_qty.dissect(buffer, index, packet, parent)

  -- Leg Side: Alphanumeric
  index, leg_side = miax_sapphireoptions_expressorders_meo_v1_3_a.leg_side.dissect(buffer, index, packet, parent)

  -- Reserved 8: Alphanumeric
  if show.padding then
    index, reserved_8 = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_8.size
  end

  return index
end

-- Dissect: Legs
miax_sapphireoptions_expressorders_meo_v1_3_a.legs.dissect = function(buffer, offset, packet, parent, legs_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.legs, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.legs.fields(buffer, offset, packet, parent, legs_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.legs.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.legs.fields(buffer, offset, packet, parent, legs_index)
  end
end

-----------------------------------------------------------------------
-- Complex Strategy Definition Notification: This is the message format that will be used to
-- disseminate stock option strategies traded on Sapphire for the current session

miax_sapphireoptions_expressorders_meo_v1_3_a.complex_strategy_definition_notification = {}

-- Calculate size of: Complex Strategy Definition Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.complex_strategy_definition_notification.size = function(buffer, offset)
  local index = 0

  index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.notification_time.size

  index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.strategy_id.size

  index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_symbol.size

  index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.active_on_sapphire.size

  index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_1.size

  index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.update_reason.size

  index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_10.size

  index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.number_of_legs.size

  -- Calculate field size from count
  local legs_count = buffer(offset + index - 1, 1):uint()
  index = index + legs_count * 17

  return index
end

-- Display: Complex Strategy Definition Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.complex_strategy_definition_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Strategy Definition Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.complex_strategy_definition_notification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Notification Time: NanoTime
  index, notification_time = miax_sapphireoptions_expressorders_meo_v1_3_a.notification_time.dissect(buffer, index, packet, parent)

  -- Strategy Id: BinaryU
  index, strategy_id = miax_sapphireoptions_expressorders_meo_v1_3_a.strategy_id.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Active On Sapphire: Alphanumeric
  index, active_on_sapphire = miax_sapphireoptions_expressorders_meo_v1_3_a.active_on_sapphire.dissect(buffer, index, packet, parent)

  -- Reserved 1: BinaryU
  if show.padding then
    index, reserved_1 = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_1.size
  end

  -- Update Reason: Alphanumeric
  index, update_reason = miax_sapphireoptions_expressorders_meo_v1_3_a.update_reason.dissect(buffer, index, packet, parent)

  -- Reserved 10: BinaryU
  if show.padding then
    index, reserved_10 = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_10.dissect(buffer, index, packet, parent)
  else
    index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_10.size
  end

  -- Number Of Legs: BinaryU
  index, number_of_legs = miax_sapphireoptions_expressorders_meo_v1_3_a.number_of_legs.dissect(buffer, index, packet, parent)

  -- Repeating: Legs
  for legs_index = 1, number_of_legs do
    index, legs = miax_sapphireoptions_expressorders_meo_v1_3_a.legs.dissect(buffer, index, packet, parent, legs_index)
  end

  return index
end

-- Dissect: Complex Strategy Definition Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.complex_strategy_definition_notification.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.complex_strategy_definition_notification, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.complex_strategy_definition_notification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.complex_strategy_definition_notification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.complex_strategy_definition_notification.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Execution Notification: This message format will be used to notify the firms of executions of
-- their orders

miax_sapphireoptions_expressorders_meo_v1_3_a.execution_notification = {}

-- Size: Execution Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.execution_notification.size =
  miax_sapphireoptions_expressorders_meo_v1_3_a.notification_time.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_type.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.product_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.client_order_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.bulk_order_index.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.trade_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.execution_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.trade_status.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.last_price.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.side.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.last_size.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_indicator.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_15.size

-- Display: Execution Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.execution_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.execution_notification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Notification Time: NanoTime
  index, notification_time = miax_sapphireoptions_expressorders_meo_v1_3_a.notification_time.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.dissect(buffer, index, packet, parent)

  -- Liquidity Type: Alphanumeric
  index, liquidity_type = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_type.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_sapphireoptions_expressorders_meo_v1_3_a.product_id.dissect(buffer, index, packet, parent)

  -- Client Message Id: BinaryU
  index, client_message_id = miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.dissect(buffer, index, packet, parent)

  -- Client Order Id: BinaryU
  index, client_order_id = miax_sapphireoptions_expressorders_meo_v1_3_a.client_order_id.dissect(buffer, index, packet, parent)

  -- Bulk Order Index: BinaryU
  index, bulk_order_index = miax_sapphireoptions_expressorders_meo_v1_3_a.bulk_order_index.dissect(buffer, index, packet, parent)

  -- Trade Id: BinaryU
  index, trade_id = miax_sapphireoptions_expressorders_meo_v1_3_a.trade_id.dissect(buffer, index, packet, parent)

  -- Execution Id: BinaryU
  index, execution_id = miax_sapphireoptions_expressorders_meo_v1_3_a.execution_id.dissect(buffer, index, packet, parent)

  -- Trade Status: Alphanumeric
  index, trade_status = miax_sapphireoptions_expressorders_meo_v1_3_a.trade_status.dissect(buffer, index, packet, parent)

  -- Last Price: BinaryPrc4U
  index, last_price = miax_sapphireoptions_expressorders_meo_v1_3_a.last_price.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = miax_sapphireoptions_expressorders_meo_v1_3_a.side.dissect(buffer, index, packet, parent)

  -- Last Size: BinaryU
  index, last_size = miax_sapphireoptions_expressorders_meo_v1_3_a.last_size.dissect(buffer, index, packet, parent)

  -- Liquidity Indicator: Alphanumeric
  index, liquidity_indicator = miax_sapphireoptions_expressorders_meo_v1_3_a.liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Reserved 15: BinaryU
  if show.padding then
    index, reserved_15 = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_15.dissect(buffer, index, packet, parent)
  else
    index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_15.size
  end

  return index
end

-- Dissect: Execution Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.execution_notification.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.execution_notification, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.execution_notification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.execution_notification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.execution_notification.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Arm 2 Firm Level Protection Notification: This message format will be used to notify firms about
-- ARM2 Firm Level protection events

miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_firm_level_protection_notification = {}

-- Size: Arm 2 Firm Level Protection Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_firm_level_protection_notification.size =
  miax_sapphireoptions_expressorders_meo_v1_3_a.notification_time.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.arm_threshold_count.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_counting_period.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.notification_type.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_16.size

-- Display: Arm 2 Firm Level Protection Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_firm_level_protection_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Arm 2 Firm Level Protection Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_firm_level_protection_notification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Notification Time: NanoTime
  index, notification_time = miax_sapphireoptions_expressorders_meo_v1_3_a.notification_time.dissect(buffer, index, packet, parent)

  -- Arm Threshold Count: Binary4U
  index, arm_threshold_count = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_threshold_count.dissect(buffer, index, packet, parent)

  -- Arm 2 Counting Period: Binary4U
  index, arm_2_counting_period = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_counting_period.dissect(buffer, index, packet, parent)

  -- Notification Type: Alphanumeric
  index, notification_type = miax_sapphireoptions_expressorders_meo_v1_3_a.notification_type.dissect(buffer, index, packet, parent)

  -- Reserved 16: BinaryU
  if show.padding then
    index, reserved_16 = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_16.size
  end

  return index
end

-- Dissect: Arm 2 Firm Level Protection Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_firm_level_protection_notification.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.arm_2_firm_level_protection_notification, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_firm_level_protection_notification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_firm_level_protection_notification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_firm_level_protection_notification.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Arm 2 Underlying Level Protection Notification: This message format will be used to notify firms
-- about ARM2 Underlying Level protection events

miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_underlying_level_protection_notification = {}

-- Size: Arm 2 Underlying Level Protection Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_underlying_level_protection_notification.size =
  miax_sapphireoptions_expressorders_meo_v1_3_a.notification_time.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_symbol.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.notification_type.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.arm_threshold_count.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_counting_period.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_16.size

-- Display: Arm 2 Underlying Level Protection Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_underlying_level_protection_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Arm 2 Underlying Level Protection Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_underlying_level_protection_notification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Notification Time: NanoTime
  index, notification_time = miax_sapphireoptions_expressorders_meo_v1_3_a.notification_time.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Notification Type: Alphanumeric
  index, notification_type = miax_sapphireoptions_expressorders_meo_v1_3_a.notification_type.dissect(buffer, index, packet, parent)

  -- Arm Threshold Count: Binary4U
  index, arm_threshold_count = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_threshold_count.dissect(buffer, index, packet, parent)

  -- Arm 2 Counting Period: Binary4U
  index, arm_2_counting_period = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_counting_period.dissect(buffer, index, packet, parent)

  -- Reserved 16: BinaryU
  if show.padding then
    index, reserved_16 = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_16.size
  end

  return index
end

-- Dissect: Arm 2 Underlying Level Protection Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_underlying_level_protection_notification.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.arm_2_underlying_level_protection_notification, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_underlying_level_protection_notification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_underlying_level_protection_notification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_underlying_level_protection_notification.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Single Side Liquidity Protection Trigger Notification: This message format will be used to notify
-- firms when a Single Side Liquidity Protection is triggered for an Option or Strategy

miax_sapphireoptions_expressorders_meo_v1_3_a.single_side_liquidity_protection_trigger_notification = {}

-- Size: Single Side Liquidity Protection Trigger Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.single_side_liquidity_protection_trigger_notification.size =
  miax_sapphireoptions_expressorders_meo_v1_3_a.notification_time.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.security_id_scope.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.security_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.side.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.triggering_client_message_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.triggering_bulk_order_index.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_4.size

-- Display: Single Side Liquidity Protection Trigger Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.single_side_liquidity_protection_trigger_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Single Side Liquidity Protection Trigger Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.single_side_liquidity_protection_trigger_notification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Notification Time: NanoTime
  index, notification_time = miax_sapphireoptions_expressorders_meo_v1_3_a.notification_time.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.dissect(buffer, index, packet, parent)

  -- Security Id Scope: Alphanumeric
  index, security_id_scope = miax_sapphireoptions_expressorders_meo_v1_3_a.security_id_scope.dissect(buffer, index, packet, parent)

  -- Security Id: BinaryU
  index, security_id = miax_sapphireoptions_expressorders_meo_v1_3_a.security_id.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = miax_sapphireoptions_expressorders_meo_v1_3_a.side.dissect(buffer, index, packet, parent)

  -- Triggering Client Message Id: BinaryU
  index, triggering_client_message_id = miax_sapphireoptions_expressorders_meo_v1_3_a.triggering_client_message_id.dissect(buffer, index, packet, parent)

  -- Triggering Bulk Order Index: BinaryU
  index, triggering_bulk_order_index = miax_sapphireoptions_expressorders_meo_v1_3_a.triggering_bulk_order_index.dissect(buffer, index, packet, parent)

  -- Reserved 4: BinaryU
  if show.padding then
    index, reserved_4 = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_4.size
  end

  return index
end

-- Dissect: Single Side Liquidity Protection Trigger Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.single_side_liquidity_protection_trigger_notification.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.single_side_liquidity_protection_trigger_notification, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.single_side_liquidity_protection_trigger_notification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.single_side_liquidity_protection_trigger_notification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.single_side_liquidity_protection_trigger_notification.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Arm 2 Underlying Level Protection Settings Notification: This message format will be used to
-- notify firms of their ARM2 Underlying Level protection settings

miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_underlying_level_protection_settings_notification = {}

-- Size: Arm 2 Underlying Level Protection Settings Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_underlying_level_protection_settings_notification.size =
  miax_sapphireoptions_expressorders_meo_v1_3_a.notification_time.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.action.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_symbol.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.arm_threshold_count.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_counting_period.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_16.size

-- Display: Arm 2 Underlying Level Protection Settings Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_underlying_level_protection_settings_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Arm 2 Underlying Level Protection Settings Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_underlying_level_protection_settings_notification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Notification Time: NanoTime
  index, notification_time = miax_sapphireoptions_expressorders_meo_v1_3_a.notification_time.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.dissect(buffer, index, packet, parent)

  -- Action: Alphanumeric
  index, action = miax_sapphireoptions_expressorders_meo_v1_3_a.action.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Arm Threshold Count: Binary4U
  index, arm_threshold_count = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_threshold_count.dissect(buffer, index, packet, parent)

  -- Arm 2 Counting Period: Binary4U
  index, arm_2_counting_period = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_counting_period.dissect(buffer, index, packet, parent)

  -- Reserved 16: BinaryU
  if show.padding then
    index, reserved_16 = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_16.size
  end

  return index
end

-- Dissect: Arm 2 Underlying Level Protection Settings Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_underlying_level_protection_settings_notification.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.arm_2_underlying_level_protection_settings_notification, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_underlying_level_protection_settings_notification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_underlying_level_protection_settings_notification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_underlying_level_protection_settings_notification.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Arm Protection Settings Notification: This message format will be used to notify firms of their
-- ARM settings

miax_sapphireoptions_expressorders_meo_v1_3_a.arm_protection_settings_notification = {}

-- Size: Arm Protection Settings Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_protection_settings_notification.size =
  miax_sapphireoptions_expressorders_meo_v1_3_a.notification_time.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_symbol.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.allowable_engagement_percentage.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.counting_period.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.action.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.source.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.market_maker_origin_multiplier.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.away_market_maker_origin_multiplier.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.broker_dealer_origin_multiplier.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.firm_origin_multiplier.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.priority_customer_origin_multiplier.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.non_priority_customer_origin_multiplier.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_16.size

-- Display: Arm Protection Settings Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_protection_settings_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Arm Protection Settings Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_protection_settings_notification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Notification Time: NanoTime
  index, notification_time = miax_sapphireoptions_expressorders_meo_v1_3_a.notification_time.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Allowable Engagement Percentage: BinaryU
  index, allowable_engagement_percentage = miax_sapphireoptions_expressorders_meo_v1_3_a.allowable_engagement_percentage.dissect(buffer, index, packet, parent)

  -- Counting Period: BinaryU
  index, counting_period = miax_sapphireoptions_expressorders_meo_v1_3_a.counting_period.dissect(buffer, index, packet, parent)

  -- Action: Alphanumeric
  index, action = miax_sapphireoptions_expressorders_meo_v1_3_a.action.dissect(buffer, index, packet, parent)

  -- Source: Alphanumeric
  index, source = miax_sapphireoptions_expressorders_meo_v1_3_a.source.dissect(buffer, index, packet, parent)

  -- Market Maker Origin Multiplier: BinaryU
  index, market_maker_origin_multiplier = miax_sapphireoptions_expressorders_meo_v1_3_a.market_maker_origin_multiplier.dissect(buffer, index, packet, parent)

  -- Away Market Maker Origin Multiplier: BinaryU
  index, away_market_maker_origin_multiplier = miax_sapphireoptions_expressorders_meo_v1_3_a.away_market_maker_origin_multiplier.dissect(buffer, index, packet, parent)

  -- Broker Dealer Origin Multiplier: BinaryU
  index, broker_dealer_origin_multiplier = miax_sapphireoptions_expressorders_meo_v1_3_a.broker_dealer_origin_multiplier.dissect(buffer, index, packet, parent)

  -- Firm Origin Multiplier: BinaryU
  index, firm_origin_multiplier = miax_sapphireoptions_expressorders_meo_v1_3_a.firm_origin_multiplier.dissect(buffer, index, packet, parent)

  -- Priority Customer Origin Multiplier: BinaryU
  index, priority_customer_origin_multiplier = miax_sapphireoptions_expressorders_meo_v1_3_a.priority_customer_origin_multiplier.dissect(buffer, index, packet, parent)

  -- Non Priority Customer Origin Multiplier: BinaryU
  index, non_priority_customer_origin_multiplier = miax_sapphireoptions_expressorders_meo_v1_3_a.non_priority_customer_origin_multiplier.dissect(buffer, index, packet, parent)

  -- Reserved 16: BinaryU
  if show.padding then
    index, reserved_16 = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_16.size
  end

  return index
end

-- Dissect: Arm Protection Settings Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.arm_protection_settings_notification.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.arm_protection_settings_notification, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_protection_settings_notification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_protection_settings_notification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.arm_protection_settings_notification.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Opening Width Relief Notification: This message format will be used to notify the firms if and
-- when Sapphire grants relief from valid opening width parameters for Opening as specified by
-- regulatory circulars of Sapphire

miax_sapphireoptions_expressorders_meo_v1_3_a.opening_width_relief_notification = {}

-- Size: Opening Width Relief Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.opening_width_relief_notification.size =
  miax_sapphireoptions_expressorders_meo_v1_3_a.notification_time.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_symbol.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.relief_multiplier.size

-- Display: Opening Width Relief Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.opening_width_relief_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Opening Width Relief Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.opening_width_relief_notification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Notification Time: NanoTime
  index, notification_time = miax_sapphireoptions_expressorders_meo_v1_3_a.notification_time.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Relief Multiplier: BinaryPrc4U
  index, relief_multiplier = miax_sapphireoptions_expressorders_meo_v1_3_a.relief_multiplier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Opening Width Relief Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.opening_width_relief_notification.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.opening_width_relief_notification, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.opening_width_relief_notification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.opening_width_relief_notification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.opening_width_relief_notification.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Underlying Trading Status Notification: This message format will be used to notify the firms of
-- changes to the trading status of all the options of an underlying

miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_trading_status_notification = {}

-- Size: Underlying Trading Status Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_trading_status_notification.size =
  miax_sapphireoptions_expressorders_meo_v1_3_a.notification_time.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_symbol.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.trading_status.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.event_reason.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.expected_event_time.size

-- Display: Underlying Trading Status Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_trading_status_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Underlying Trading Status Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_trading_status_notification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Notification Time: NanoTime
  index, notification_time = miax_sapphireoptions_expressorders_meo_v1_3_a.notification_time.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Trading Status: Alphanumeric
  index, trading_status = miax_sapphireoptions_expressorders_meo_v1_3_a.trading_status.dissect(buffer, index, packet, parent)

  -- Event Reason: Alphanumeric
  index, event_reason = miax_sapphireoptions_expressorders_meo_v1_3_a.event_reason.dissect(buffer, index, packet, parent)

  -- Expected Event Time: NanoTime
  index, expected_event_time = miax_sapphireoptions_expressorders_meo_v1_3_a.expected_event_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Underlying Trading Status Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_trading_status_notification.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.underlying_trading_status_notification, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_trading_status_notification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_trading_status_notification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_trading_status_notification.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- System State Notification: This message format is used to notify the firms of the state changes
-- of the system. This is an exchange-wide notification and not a symbol or member-based
-- notification

miax_sapphireoptions_expressorders_meo_v1_3_a.system_state_notification = {}

-- Size: System State Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.system_state_notification.size =
  miax_sapphireoptions_expressorders_meo_v1_3_a.notification_time.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.meo_version.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.session_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.system_status.size

-- Display: System State Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.system_state_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System State Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.system_state_notification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Notification Time: NanoTime
  index, notification_time = miax_sapphireoptions_expressorders_meo_v1_3_a.notification_time.dissect(buffer, index, packet, parent)

  -- Meo Version: Alphanumeric
  index, meo_version = miax_sapphireoptions_expressorders_meo_v1_3_a.meo_version.dissect(buffer, index, packet, parent)

  -- Session Id: BinaryU
  index, session_id = miax_sapphireoptions_expressorders_meo_v1_3_a.session_id.dissect(buffer, index, packet, parent)

  -- System Status: Alphanumeric
  index, system_status = miax_sapphireoptions_expressorders_meo_v1_3_a.system_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System State Notification
miax_sapphireoptions_expressorders_meo_v1_3_a.system_state_notification.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.system_state_notification, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.system_state_notification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.system_state_notification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.system_state_notification.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Complex Binary Order Response: This message indicates if the complex binary order is accepted or
-- rejected. Note that this message does not report executions

miax_sapphireoptions_expressorders_meo_v1_3_a.complex_binary_order_response = {}

-- Size: Complex Binary Order Response
miax_sapphireoptions_expressorders_meo_v1_3_a.complex_binary_order_response.size =
  miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.order_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.status.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_16.size

-- Display: Complex Binary Order Response
miax_sapphireoptions_expressorders_meo_v1_3_a.complex_binary_order_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Binary Order Response
miax_sapphireoptions_expressorders_meo_v1_3_a.complex_binary_order_response.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Id: BinaryU
  index, client_message_id = miax_sapphireoptions_expressorders_meo_v1_3_a.client_message_id.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = miax_sapphireoptions_expressorders_meo_v1_3_a.mpid.dissect(buffer, index, packet, parent)

  -- Order Id: BinaryU
  index, order_id = miax_sapphireoptions_expressorders_meo_v1_3_a.order_id.dissect(buffer, index, packet, parent)

  -- Status: Alphanumeric
  index, status = miax_sapphireoptions_expressorders_meo_v1_3_a.status.dissect(buffer, index, packet, parent)

  -- Reserved 16: BinaryU
  if show.padding then
    index, reserved_16 = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_16.size
  end

  return index
end

-- Dissect: Complex Binary Order Response
miax_sapphireoptions_expressorders_meo_v1_3_a.complex_binary_order_response.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.complex_binary_order_response, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.complex_binary_order_response.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.complex_binary_order_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.complex_binary_order_response.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Series Update: This is the message format that will be used to disseminate all Option series
-- traded on Sapphire for the current session on the cloud associated for this connection

miax_sapphireoptions_expressorders_meo_v1_3_a.series_update = {}

-- Size: Series Update
miax_sapphireoptions_expressorders_meo_v1_3_a.series_update.size =
  miax_sapphireoptions_expressorders_meo_v1_3_a.product_add_update_time.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.product_id.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_symbol.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.security_symbol.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.expiration_date.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.strike_price.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.call_or_put.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.opening_time.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.closing_time.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.restricted_option.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.long_term_option.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.active_on_sapphire.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.sapphire_bbo_posting_increment_indicator.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.order_acceptance_increment_indicator.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.opening_underlying_market_code.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_12.size

-- Display: Series Update
miax_sapphireoptions_expressorders_meo_v1_3_a.series_update.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Series Update
miax_sapphireoptions_expressorders_meo_v1_3_a.series_update.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Product Add Update Time: NanoTime
  index, product_add_update_time = miax_sapphireoptions_expressorders_meo_v1_3_a.product_add_update_time.dissect(buffer, index, packet, parent)

  -- Product Id: BinaryU
  index, product_id = miax_sapphireoptions_expressorders_meo_v1_3_a.product_id.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = miax_sapphireoptions_expressorders_meo_v1_3_a.security_symbol.dissect(buffer, index, packet, parent)

  -- Expiration Date: Alphanumeric
  index, expiration_date = miax_sapphireoptions_expressorders_meo_v1_3_a.expiration_date.dissect(buffer, index, packet, parent)

  -- Strike Price: BinaryPrc4U
  index, strike_price = miax_sapphireoptions_expressorders_meo_v1_3_a.strike_price.dissect(buffer, index, packet, parent)

  -- Call Or Put: Alphanumeric
  index, call_or_put = miax_sapphireoptions_expressorders_meo_v1_3_a.call_or_put.dissect(buffer, index, packet, parent)

  -- Opening Time: Alphanumeric
  index, opening_time = miax_sapphireoptions_expressorders_meo_v1_3_a.opening_time.dissect(buffer, index, packet, parent)

  -- Closing Time: Alphanumeric
  index, closing_time = miax_sapphireoptions_expressorders_meo_v1_3_a.closing_time.dissect(buffer, index, packet, parent)

  -- Restricted Option: Alphanumeric
  index, restricted_option = miax_sapphireoptions_expressorders_meo_v1_3_a.restricted_option.dissect(buffer, index, packet, parent)

  -- Long Term Option: Alphanumeric
  index, long_term_option = miax_sapphireoptions_expressorders_meo_v1_3_a.long_term_option.dissect(buffer, index, packet, parent)

  -- Active On Sapphire: Alphanumeric
  index, active_on_sapphire = miax_sapphireoptions_expressorders_meo_v1_3_a.active_on_sapphire.dissect(buffer, index, packet, parent)

  -- Sapphire Bbo Posting Increment Indicator: Alphanumeric
  index, sapphire_bbo_posting_increment_indicator = miax_sapphireoptions_expressorders_meo_v1_3_a.sapphire_bbo_posting_increment_indicator.dissect(buffer, index, packet, parent)

  -- Order Acceptance Increment Indicator: Alphanumeric
  index, order_acceptance_increment_indicator = miax_sapphireoptions_expressorders_meo_v1_3_a.order_acceptance_increment_indicator.dissect(buffer, index, packet, parent)

  -- Opening Underlying Market Code: Alphanumeric
  index, opening_underlying_market_code = miax_sapphireoptions_expressorders_meo_v1_3_a.opening_underlying_market_code.dissect(buffer, index, packet, parent)

  -- Reserved 12: BinaryU
  if show.padding then
    index, reserved_12 = miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_12.dissect(buffer, index, packet, parent)
  else
    index = index + miax_sapphireoptions_expressorders_meo_v1_3_a.reserved_12.size
  end

  return index
end

-- Dissect: Series Update
miax_sapphireoptions_expressorders_meo_v1_3_a.series_update.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.series_update, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.series_update.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.series_update.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.series_update.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Sequenced Message: Branch

miax_sapphireoptions_expressorders_meo_v1_3_a.sequenced_message = {}

-- Dispatch: Sequenced Message
miax_sapphireoptions_expressorders_meo_v1_3_a.sequenced_message.dispatch = {
  ["SU"] = miax_sapphireoptions_expressorders_meo_v1_3_a.series_update.dissect,
  ["CR"] = miax_sapphireoptions_expressorders_meo_v1_3_a.complex_binary_order_response.dissect,
  ["SN"] = miax_sapphireoptions_expressorders_meo_v1_3_a.system_state_notification.dissect,
  ["UN"] = miax_sapphireoptions_expressorders_meo_v1_3_a.underlying_trading_status_notification.dissect,
  ["QN"] = miax_sapphireoptions_expressorders_meo_v1_3_a.opening_width_relief_notification.dissect,
  ["RN"] = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_protection_settings_notification.dissect,
  ["A2"] = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_underlying_level_protection_settings_notification.dissect,
  ["QX"] = miax_sapphireoptions_expressorders_meo_v1_3_a.single_side_liquidity_protection_trigger_notification.dissect,
  ["UP"] = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_underlying_level_protection_notification.dissect,
  ["FP"] = miax_sapphireoptions_expressorders_meo_v1_3_a.arm_2_firm_level_protection_notification.dissect,
  ["XN"] = miax_sapphireoptions_expressorders_meo_v1_3_a.cancel_notification.dissect,
  ["EN"] = miax_sapphireoptions_expressorders_meo_v1_3_a.execution_notification.dissect,
  ["SC"] = miax_sapphireoptions_expressorders_meo_v1_3_a.complex_strategy_definition_notification.dissect,
  ["CS"] = miax_sapphireoptions_expressorders_meo_v1_3_a.stock_leg_execution_notification.dissect,
}

-- Dissect: Sequenced Message
miax_sapphireoptions_expressorders_meo_v1_3_a.sequenced_message.dissect = function(buffer, offset, packet, parent, sequenced_message_type)
  local dissect = miax_sapphireoptions_expressorders_meo_v1_3_a.sequenced_message.dispatch[sequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Sequenced Data Packet: The Server application can choose to use Sequenced data packets to send
-- all messages that must be recoverable by the client in case of a connection loss

miax_sapphireoptions_expressorders_meo_v1_3_a.sequenced_data_packet = {}

-- Read runtime size of: Sequenced Data Packet
miax_sapphireoptions_expressorders_meo_v1_3_a.sequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 3, 2):le_uint()

  return sesm_packet_length - 1
end

-- Display: Sequenced Data Packet
miax_sapphireoptions_expressorders_meo_v1_3_a.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
miax_sapphireoptions_expressorders_meo_v1_3_a.sequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local index = offset

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = miax_sapphireoptions_expressorders_meo_v1_3_a.sequence_number.dissect(buffer, index, packet, parent)

  -- Sequenced Message Type: 2 Byte Ascii String Enum with 14 values
  index, sequenced_message_type = miax_sapphireoptions_expressorders_meo_v1_3_a.sequenced_message_type.dissect(buffer, index, packet, parent)

  -- Sequenced Message: Runtime Type with 14 branches
  index = miax_sapphireoptions_expressorders_meo_v1_3_a.sequenced_message.dissect(buffer, index, packet, parent, sequenced_message_type)

  return index
end

-- Dissect: Sequenced Data Packet
miax_sapphireoptions_expressorders_meo_v1_3_a.sequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local size_of_sequenced_data_packet = miax_sapphireoptions_expressorders_meo_v1_3_a.sequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_sequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.sequenced_data_packet, buffer(offset, 0))
    local current = miax_sapphireoptions_expressorders_meo_v1_3_a.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)
    tree.set_len(parent, size_of_sequenced_data_packet)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.sequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    miax_sapphireoptions_expressorders_meo_v1_3_a.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)

    return index
  end
end

-----------------------------------------------------------------------
-- Sesm Payload: Branch

miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_payload = {}

-- Dispatch: Sesm Payload
miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_payload.dispatch = {
  ["S"] = miax_sapphireoptions_expressorders_meo_v1_3_a.sequenced_data_packet.dissect,
  ["U"] = miax_sapphireoptions_expressorders_meo_v1_3_a.unsequenced_data_packet.dissect,
  ["L"] = miax_sapphireoptions_expressorders_meo_v1_3_a.login_request.dissect,
  ["R"] = miax_sapphireoptions_expressorders_meo_v1_3_a.login_response.dissect,
  ["C"] = miax_sapphireoptions_expressorders_meo_v1_3_a.synchronization_complete.dissect,
  ["A"] = miax_sapphireoptions_expressorders_meo_v1_3_a.retransmission_request.dissect,
  ["X"] = miax_sapphireoptions_expressorders_meo_v1_3_a.logout_request.dissect,
  ["G"] = miax_sapphireoptions_expressorders_meo_v1_3_a.goodbye_packet.dissect,
  ["E"] = miax_sapphireoptions_expressorders_meo_v1_3_a.end_of_session.dissect,
  ["0"] = miax_sapphireoptions_expressorders_meo_v1_3_a.server_heartbeat.dissect,
  ["1"] = miax_sapphireoptions_expressorders_meo_v1_3_a.client_heartbeat.dissect,
  ["T"] = miax_sapphireoptions_expressorders_meo_v1_3_a.test_packet.dissect,
}

-- Dissect: Sesm Payload
miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_payload.dissect = function(buffer, offset, packet, parent, sesm_packet_type)
  local dissect = miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_payload.dispatch[sesm_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Sesm Packet Header

miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_packet_header = {}

-- Size: Sesm Packet Header
miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_packet_header.size =
  miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_packet_length.size + 
  miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_packet_type.size

-- Display: Sesm Packet Header
miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sesm Packet Header
miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sesm Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, sesm_packet_length = miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_packet_length.dissect(buffer, index, packet, parent)

  -- Sesm Packet Type: 1 Byte Ascii String Enum with 12 values
  index, sesm_packet_type = miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sesm Packet Header
miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.sesm_packet_header, buffer(offset, 0))
    local index = miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Sesm Tcp Packet

miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_tcp_packet = {}

-- Display: Sesm Tcp Packet
miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sesm Tcp Packet
miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_sesm_tcp_packet)
  local index = offset

  -- Sesm Packet Header: Struct of 2 fields
  index, sesm_packet_header = miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Sesm Packet Type
  local sesm_packet_type = buffer(index - 1, 1):string()

  -- Sesm Payload: Runtime Type with 12 branches
  index = miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_payload.dissect(buffer, index, packet, parent, sesm_packet_type)

  return index
end

-- Dissect: Sesm Tcp Packet
miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_sesm_tcp_packet)
  local index = offset + size_of_sesm_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.fields.sesm_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_tcp_packet.fields, bounded, offset, packet, parent, size_of_sesm_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.experts.undecoded, "Sesm Tcp Packet does not decode within its "..size_of_sesm_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_sapphireoptions_expressorders_meo_v1_3_a.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Sesm Tcp Packet reads "..(failure - offset).." of its "..size_of_sesm_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_sesm_tcp_packet)
    local display = miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_tcp_packet.fields, bounded, offset, packet, parent, size_of_sesm_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a.experts.undecoded, "Sesm Tcp Packet does not decode within its "..size_of_sesm_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_sapphireoptions_expressorders_meo_v1_3_a.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Sesm Tcp Packet reads "..(failure - offset).." of its "..size_of_sesm_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Sesm Tcp Packet
local sesm_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_packet_header.size then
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

miax_sapphireoptions_expressorders_meo_v1_3_a.packet = {}

-- Verify required size of Tcp packet
miax_sapphireoptions_expressorders_meo_v1_3_a.packet.requiredsize = function(buffer)
  return buffer:len() >= miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_packet_header.size
end

-- Dissect Packet
miax_sapphireoptions_expressorders_meo_v1_3_a.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Sesm Tcp Packet
  local end_of_payload = buffer:len()

  -- Sesm Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_sesm_tcp_packet = sesm_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_sesm_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_miax_sapphireoptions_expressorders_meo_v1_3_a.experts.sesm_packet_length_too_small, "Sesm Tcp Packet of "..size_of_sesm_tcp_packet.." bytes ends inside its Sesm Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_sesm_tcp_packet):tvb()
      index = miax_sapphireoptions_expressorders_meo_v1_3_a.sesm_tcp_packet.dissect(frame, index, packet, parent, size_of_sesm_tcp_packet)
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
function omi_miax_sapphireoptions_expressorders_meo_v1_3_a.init()
end

-- Dissector for Miax SapphireOptions ExpressOrders Meo 1.3.a
function omi_miax_sapphireoptions_expressorders_meo_v1_3_a.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_miax_sapphireoptions_expressorders_meo_v1_3_a.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_miax_sapphireoptions_expressorders_meo_v1_3_a, buffer(), omi_miax_sapphireoptions_expressorders_meo_v1_3_a.description, "("..buffer:len().." Bytes)")
  return miax_sapphireoptions_expressorders_meo_v1_3_a.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Miax SapphireOptions ExpressOrders Meo 1.3.a (Tcp)
local function omi_miax_sapphireoptions_expressorders_meo_v1_3_a_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not miax_sapphireoptions_expressorders_meo_v1_3_a.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_miax_sapphireoptions_expressorders_meo_v1_3_a
  omi_miax_sapphireoptions_expressorders_meo_v1_3_a.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Miax SapphireOptions ExpressOrders Meo 1.3.a
omi_miax_sapphireoptions_expressorders_meo_v1_3_a:register_heuristic("tcp", omi_miax_sapphireoptions_expressorders_meo_v1_3_a_tcp_heuristic)

-- Register Miax SapphireOptions ExpressOrders Meo 1.3.a for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_miax_sapphireoptions_expressorders_meo_v1_3_a)
