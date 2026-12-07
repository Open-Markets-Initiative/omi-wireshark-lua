-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nasdaq NsmEquities LastSaleTrfTradesFilterView Itch 3.0.2024 Protocol
local omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024 = Proto("Omi.Nasdaq.NsmEquities.LastSaleTrfTradesFilterView.Itch.v3.0.2024", "Nasdaq NsmEquities LastSaleTrfTradesFilterView Itch 3.0.2024")

-- Protocol table
local nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nasdaq NsmEquities LastSaleTrfTradesFilterView Itch 3.0.2024 Fields
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.adjusted_closing_price = ProtoField.new("Adjusted Closing Price", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.adjustedclosingprice", ftypes.DOUBLE, nil, nil, nil, "The previous trading day's official closing price adjusted for any applicable corporate actions.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.adjusted_closing_price_long = ProtoField.new("Adjusted Closing Price Long", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.adjustedclosingpricelong", ftypes.DOUBLE, nil, nil, nil, "The previous trading day's official closing price adjusted for any applicable corporate actions.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.authenticity = ProtoField.new("Authenticity", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.authenticity", ftypes.STRING, nil, nil, nil, "Denotes if an issue or quoting participant record is set-up in Nasdaq systems in a live/production, test, or demo state.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.bloomberg_id = ProtoField.new("Bloomberg Id", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.bloombergid", ftypes.STRING, nil, nil, nil, "The composite ID that Bloomberg has assigned to the security.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.breached_level = ProtoField.new("Breached Level", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.breachedlevel", ftypes.STRING, nil, nil, nil, "Denotes the MWCB Level that was breached.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.corrected_extended_hours_or_sold_code = ProtoField.new("Corrected Extended Hours Or Sold Code", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.correctedextendedhoursorsoldcode", ftypes.STRING, nil, nil, nil, "Sale Condition Modifier Level 3, used for Extended Hours or Sold Codes")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.corrected_nav_premium_discount_amount = ProtoField.new("Corrected Nav Premium Discount Amount", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.correctednavpremiumdiscountamount", ftypes.DOUBLE, nil, nil, nil, "Indicates the corrected NAV premium or discount originally applied to the Proxy Price. This is a signed (+/-) field.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.corrected_sale_condition_modifier = ProtoField.new("Corrected Sale Condition Modifier", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.correctedsaleconditionmodifier", ftypes.STRING, nil, nil, nil, "The sale condition modifiers associated with the corrected trade transaction")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.corrected_settlement_type = ProtoField.new("Corrected Settlement Type", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.correctedsettlementtype", ftypes.STRING, nil, nil, nil, "Sale Condition Modifier Level 1, used for Settlement Type information")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.corrected_special_sale_condition = ProtoField.new("Corrected Special Sale Condition", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.correctedspecialsalecondition", ftypes.STRING, nil, nil, nil, "Sale Condition Modifier Level 4, used for special sale condition codes")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.corrected_trade_control_number = ProtoField.new("Corrected Trade Control Number", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.correctedtradecontrolnumber", ftypes.STRING, nil, nil, nil, "Indicates the Nasdaq internal control number associated with the adjusted trade transaction.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.corrected_trade_price = ProtoField.new("Corrected Trade Price", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.correctedtradeprice", ftypes.DOUBLE, nil, nil, nil, "Indicates the price for the corrected trade transaction.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.corrected_trade_price_long = ProtoField.new("Corrected Trade Price Long", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.correctedtradepricelong", ftypes.DOUBLE, nil, nil, nil, "Indicates the price for the corrected trade transaction.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.corrected_trade_size = ProtoField.new("Corrected Trade Size", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.correctedtradesize", ftypes.UINT32, nil, nil, nil, "Indicates the number of shares for the corrected trade transaction.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.corrected_trade_through_exemption = ProtoField.new("Corrected Trade Through Exemption", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.correctedtradethroughexemption", ftypes.STRING, nil, nil, nil, "Sale Condition Modifier Level 2, used for SEC Regulation NMS Trade Through Exemption Codes")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.current_trading_state = ProtoField.new("Current Trading State", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.currenttradingstate", ftypes.STRING, nil, nil, nil, "Reflects the current trading state for the issue.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.etp_flag = ProtoField.new("Etp Flag", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.etpflag", ftypes.STRING, nil, nil, nil, "Indicates whether the security is an exchange traded product (ETP).")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.etp_leverage_factor = ProtoField.new("Etp Leverage Factor", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.etpleveragefactor", ftypes.UINT32, nil, nil, nil, "Tracks the integral relationship of the ETP to the underlying index.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.event_code = ProtoField.new("Event Code", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.eventcode", ftypes.STRING, nil, nil, nil, "Denotes the NLS type of system event for which the message is being generated.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.extended_hours_or_sold_code = ProtoField.new("Extended Hours Or Sold Code", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.extendedhoursorsoldcode", ftypes.STRING, nil, nil, nil, "Sale Condition Modifier Level 3, used for Extended Hours or Sold Codes")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.financial_status_indicator = ProtoField.new("Financial Status Indicator", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.financialstatusindicator", ftypes.STRING, nil, nil, nil, "For Nasdaq-listed issues, this field indicates when a firm is not in compliance with Nasdaq continued listing requirements.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.inverse_indicator = ProtoField.new("Inverse Indicator", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.inverseindicator", ftypes.STRING, nil, nil, nil, "Indicates the directional relationship between the ETP and underlying index.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.ipo_flag = ProtoField.new("Ipo Flag", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.ipoflag", ftypes.STRING, nil, nil, nil, "Indicates if the Nasdaq security is set up for IPO release.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.ipo_price = ProtoField.new("Ipo Price", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.ipoprice", ftypes.DOUBLE, nil, nil, nil, "Denotes the IPO price to be used for intraday net change calculations.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.ipo_quotation_release_qualifier = ProtoField.new("Ipo Quotation Release Qualifier", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.ipoquotationreleasequalifier", ftypes.STRING, nil, nil, nil, "IPO Quotation Release Qualifier.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.ipo_quotation_release_time = ProtoField.new("Ipo Quotation Release Time", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.ipoquotationreleasetime", ftypes.UINT32, nil, nil, nil, "Denotes the IPO release time, in seconds since midnight, for quotation to the nearest second.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.issue_classification = ProtoField.new("Issue Classification", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.issueclassification", ftypes.STRING, nil, nil, nil, "Identifies the security class for the issue as assigned by Nasdaq.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.issue_sub_type = ProtoField.new("Issue Sub Type", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.issuesubtype", ftypes.STRING, nil, nil, nil, "Identifies the security sub-type for the issue as assigned by Nasdaq.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.issue_symbol = ProtoField.new("Issue Symbol", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.issuesymbol", ftypes.STRING, nil, nil, nil, "Denotes the Nasdaq-assigned issue symbol of the security for which the trade report is being generated.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.level_1 = ProtoField.new("Level 1", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.level1", ftypes.DOUBLE, nil, nil, nil, "Denotes the MWCB Level 1 Value.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.level_2 = ProtoField.new("Level 2", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.level2", ftypes.DOUBLE, nil, nil, nil, "Denotes the MWCB Level 2 Value.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.level_3 = ProtoField.new("Level 3", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.level3", ftypes.DOUBLE, nil, nil, nil, "Denotes the MWCB Level 3 Value.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.luld_reference_price_tier = ProtoField.new("Luld Reference Price Tier", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.luldreferencepricetier", ftypes.STRING, nil, nil, nil, "Indicates which Limit Up / Limit Down price band calculation parameter is to be used for the instrument.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.market_category = ProtoField.new("Market Category", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.marketcategory", ftypes.STRING, nil, nil, nil, "Indicates Listing market or listing market tier for the issue.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.market_center_identifier = ProtoField.new("Market Center Identifier", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.marketcenteridentifier", ftypes.STRING, nil, nil, nil, "Denotes the Nasdaq market system that generated the trade report message.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.market_code = ProtoField.new("Market Code", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.marketcode", ftypes.STRING, nil, nil, nil, "Market Code.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.message_count = ProtoField.new("Message Count", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages to follow this header")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.message_length = ProtoField.new("Message Length", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.messagelength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.message_type = ProtoField.new("Message Type", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.nav_premium_discount_amount = ProtoField.new("Nav Premium Discount Amount", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.navpremiumdiscountamount", ftypes.DOUBLE, nil, nil, nil, "The NAV premium or discount that should be applied to the Proxy Price. This is a signed (+/-) field.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.next_shares_symbol = ProtoField.new("Next Shares Symbol", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.nextsharessymbol", ftypes.STRING, nil, nil, nil, "Denotes the symbol of the NextShares for which the trade report is being generated.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.operational_halt_action = ProtoField.new("Operational Halt Action", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.operationalhaltaction", ftypes.STRING, nil, nil, nil, "Indicates the operational halt action for the security.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.original_extended_hours_or_sold_code = ProtoField.new("Original Extended Hours Or Sold Code", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.originalextendedhoursorsoldcode", ftypes.STRING, nil, nil, nil, "Sale Condition Modifier Level 3, used for Extended Hours or Sold Codes")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.original_nav_premium_discount_amount = ProtoField.new("Original Nav Premium Discount Amount", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.originalnavpremiumdiscountamount", ftypes.DOUBLE, nil, nil, nil, "Original NAV premium or discount originally applied to the Proxy Price. This is a signed (+/-) field.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.original_sale_condition_modifier = ProtoField.new("Original Sale Condition Modifier", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.originalsaleconditionmodifier", ftypes.STRING, nil, nil, nil, "The sale condition modifiers as reported on the original trade transaction")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.original_settlement_type = ProtoField.new("Original Settlement Type", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.originalsettlementtype", ftypes.STRING, nil, nil, nil, "Sale Condition Modifier Level 1, used for Settlement Type information")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.original_special_sale_condition = ProtoField.new("Original Special Sale Condition", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.originalspecialsalecondition", ftypes.STRING, nil, nil, nil, "Sale Condition Modifier Level 4, used for special sale condition codes")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.original_trade_control_number = ProtoField.new("Original Trade Control Number", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.originaltradecontrolnumber", ftypes.STRING, nil, nil, nil, "Indicates the source's internal control number associated with the given trade transaction.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.original_trade_price = ProtoField.new("Original Trade Price", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.originaltradeprice", ftypes.DOUBLE, nil, nil, nil, "Reported price for the transaction.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.original_trade_price_long = ProtoField.new("Original Trade Price Long", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.originaltradepricelong", ftypes.DOUBLE, nil, nil, nil, "Reported price for the original trade transaction.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.original_trade_size = ProtoField.new("Original Trade Size", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.originaltradesize", ftypes.UINT32, nil, nil, nil, "Reported number of shares for transaction.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.original_trade_through_exemption = ProtoField.new("Original Trade Through Exemption", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.originaltradethroughexemption", ftypes.STRING, nil, nil, nil, "Sale Condition Modifier Level 2, used for SEC Regulation NMS Trade Through Exemption Codes")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.originating_market_center_identifier = ProtoField.new("Originating Market Center Identifier", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.originatingmarketcenteridentifier", ftypes.STRING, nil, nil, nil, "Denotes the Nasdaq market system that generated the trade report message.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.proxy_price = ProtoField.new("Proxy Price", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.proxyprice", ftypes.DOUBLE, nil, nil, nil, "Denotes the proxy price on the NextShares trade transaction.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.reason = ProtoField.new("Reason", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.reason", ftypes.STRING, nil, nil, nil, "Reflects the Market Ops or Market Watch code for the trading state change (Appendix C).")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.reg_sho_action = ProtoField.new("Reg Sho Action", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.regshoaction", ftypes.STRING, nil, nil, nil, "Denotes the Reg SHO Short Sale Price Test Restriction status for the issue at the time of the message dissemination.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.round_lot_size = ProtoField.new("Round Lot Size", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.roundlotsize", ftypes.UINT32, nil, nil, nil, "Denotes the number of shares that represent a round lot for the issue.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.round_lots_only = ProtoField.new("Round Lots Only", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.roundlotsonly", ftypes.STRING, nil, nil, nil, "Indicates if Nasdaq system limits order entry for issue.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.sale_condition_modifier = ProtoField.new("Sale Condition Modifier", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.saleconditionmodifier", ftypes.STRING, nil, nil, nil, "Sale condition modifier consists of four levels")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.security_class = ProtoField.new("Security Class", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.securityclass", ftypes.STRING, nil, nil, nil, "Indicates the primary listing market for the issue.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.sequence_number = ProtoField.new("Sequence Number", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.sequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the first message to follow this header")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.session = ProtoField.new("Session", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.session", ftypes.STRING, nil, nil, nil, "Identity of the multicast session")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.settlement_type = ProtoField.new("Settlement Type", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.settlementtype", ftypes.STRING, nil, nil, nil, "Sale Condition Modifier Level 1, used for Settlement Type information")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.short_sale_threshold_indicator = ProtoField.new("Short Sale Threshold Indicator", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.shortsalethresholdindicator", ftypes.STRING, nil, nil, nil, "Indicates if a security is subject to mandatory close-out of short sales under SEC Rule 203(b)(3).")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.special_sale_condition = ProtoField.new("Special Sale Condition", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.specialsalecondition", ftypes.STRING, nil, nil, nil, "Sale Condition Modifier Level 4, used for special sale condition codes")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.stock = ProtoField.new("Stock", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.stock", ftypes.STRING, nil, nil, nil, "Denotes the security symbol for the issue in Nasdaq execution system.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.timestamp = ProtoField.new("Timestamp", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.timestamp", ftypes.UINT64, nil, nil, nil, "Number of nanoseconds past midnight")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.tracking_number = ProtoField.new("Tracking Number", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.trackingnumber", ftypes.UINT16, nil, nil, nil, "Internal tracking number")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.trade_control_number = ProtoField.new("Trade Control Number", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.tradecontrolnumber", ftypes.STRING, nil, nil, nil, "Indicates the source's internal control number associated with the given trade transaction.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.trade_price = ProtoField.new("Trade Price", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.tradeprice", ftypes.DOUBLE, nil, nil, nil, "Denotes the report price on the trade transaction.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.trade_price_long = ProtoField.new("Trade Price Long", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.tradepricelong", ftypes.DOUBLE, nil, nil, nil, "The price associated with the trade transaction being reported.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.trade_size = ProtoField.new("Trade Size", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.tradesize", ftypes.UINT32, nil, nil, nil, "Indicates the reported number of shares on the trade transaction.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.trade_through_exemption = ProtoField.new("Trade Through Exemption", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.tradethroughexemption", ftypes.STRING, nil, nil, nil, "Sale Condition Modifier Level 2, used for SEC Regulation NMS Trade Through Exemption Codes")

-- Nasdaq NsmEquities LastSaleTrfTradesFilterView Itch 3.0.2024 Framing
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.message = ProtoField.new("Message", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.message", ftypes.STRING, nil, nil, nil, "Itch Message")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.message_header = ProtoField.new("Message Header", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.messageheader", ftypes.STRING)
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.packet = ProtoField.new("Packet", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.packet", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.packet_header = ProtoField.new("Packet Header", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.packetheader", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet Header")

-- Nasdaq NsmEquities LastSaleTrfTradesFilterView 3.0.2024 Application Messages
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.adjusted_closing_price_message = ProtoField.new("Adjusted Closing Price Message", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.adjustedclosingpricemessage", ftypes.STRING, nil, nil, nil, "At the start of each trading day, Nasdaq disseminates the adjusted closing price for all active symbols in the Nasdaq system.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.ipo_quoting_period_update_message = ProtoField.new("Ipo Quoting Period Update Message", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.ipoquotingperiodupdatemessage", ftypes.STRING, nil, nil, nil, "Indicates the anticipated IPO quotation release time of a security.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.long_form_adjusted_closing_price_message = ProtoField.new("Long Form Adjusted Closing Price Message", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.longformadjustedclosingpricemessage", ftypes.STRING, nil, nil, nil, "At the start of each trading day, Nasdaq disseminates the adjusted closing price for all active symbols in the Nasdaq system, only for securities that have exceeded the upper limit of a 4-byte price.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.long_form_trade_cancel_error_message = ProtoField.new("Long Form Trade Cancel Error Message", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.longformtradecancelerrormessage", ftypes.STRING, nil, nil, nil, "The following message is used in the event that a Nasdaq trade transaction, exceeding the upper limit of a 4-byte price, is cancelled on the same business day that it is reported.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.long_form_trade_correction_message = ProtoField.new("Long Form Trade Correction Message", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.longformtradecorrectionmessage", ftypes.STRING, nil, nil, nil, "The following message is used in the event that a Nasdaq trade transaction is corrected on the same business day that it is reported, only for trades that have exceeded the upper limit of a 4-byte price.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.long_form_trade_report_message = ProtoField.new("Long Form Trade Report Message", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.longformtradereportmessage", ftypes.STRING, nil, nil, nil, "The following message is used to relay Nasdaq execution system and TRF trade transactions that are reported for the current business day, for long form trades exceeding the upper limit of a 4-byte price.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.mwcb_decline_level_message = ProtoField.new("Mwcb Decline Level Message", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.mwcbdeclinelevelmessage", ftypes.STRING, nil, nil, nil, "Informs data recipients what the daily MWCB breach points are set to for the current trading day.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.mwcb_status_message = ProtoField.new("Mwcb Status Message", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.mwcbstatusmessage", ftypes.STRING, nil, nil, nil, "Informs data recipients when a MWCB has breached one of the established levels.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.next_shares_trade_cancel_error_message = ProtoField.new("Next Shares Trade Cancel Error Message", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.nextsharestradecancelerrormessage", ftypes.STRING, nil, nil, nil, "The following message is used in the event that a Nasdaq or TRF trade transaction for an NextShares is cancelled on the same business day that it is reported.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.next_shares_trade_correction_message = ProtoField.new("Next Shares Trade Correction Message", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.nextsharestradecorrectionmessage", ftypes.STRING, nil, nil, nil, "The following message is used in the event that a TRF trade transaction for an NextShares is corrected on the same business day that it is reported.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.next_shares_trade_report_message = ProtoField.new("Next Shares Trade Report Message", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.nextsharestradereportmessage", ftypes.STRING, nil, nil, nil, "The following message is used to relay Nasdaq execution system and TRF trade transactions for Exchange Traded Managed Funds (NextShares) that are reported for the current business day.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.operational_halt_message = ProtoField.new("Operational Halt Message", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.operationalhaltmessage", ftypes.STRING, nil, nil, nil, "An Operational Halt means that there has been an interruption of service on the identified security impacting only the designated Market Center.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.reg_sho_short_sale_price_test_restricted_indicator_message = ProtoField.new("Reg Sho Short Sale Price Test Restricted Indicator Message", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.regshoshortsalepricetestrestrictedindicatormessage", ftypes.STRING, nil, nil, nil, "Nasdaq processes orders based on the most recent Reg SHO Restriction status value.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.stock_directory_message = ProtoField.new("Stock Directory Message", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.stockdirectorymessage", ftypes.STRING, nil, nil, nil, "At the start of each trading day, Nasdaq disseminates stock directory messages for all active symbols in the Nasdaq system.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.stock_trading_action_message = ProtoField.new("Stock Trading Action Message", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.stocktradingactionmessage", ftypes.STRING, nil, nil, nil, "Nasdaq uses this administrative message to indicate the current trading status of a security to the trading community.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.system_event_message = ProtoField.new("System Event Message", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.systemeventmessage", ftypes.STRING, nil, nil, nil, "System Event Messages is used to signal key market or data feed control events.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.trade_cancel_error_message = ProtoField.new("Trade Cancel Error Message", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.tradecancelerrormessage", ftypes.STRING, nil, nil, nil, "The following message is used in the event that a Nasdaq or TRF trade transaction is cancelled on the same business day that it is reported.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.trade_correction_message = ProtoField.new("Trade Correction Message", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.tradecorrectionmessage", ftypes.STRING, nil, nil, nil, "The following message is used in the event that a TRF trade transaction is corrected on the same business day that it is reported.")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.trade_report_message = ProtoField.new("Trade Report Message", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.tradereportmessage", ftypes.STRING, nil, nil, nil, "The following message is used to relay Nasdaq execution system and TRF trade transactions that are reported for the current business day. Please note that Nasdaq only reports one-side of a trade execution on the Nasdaq Last Sale (NLS) feed and other data feed products.")

-- Nasdaq NsmEquities LastSaleTrfTradesFilterView 3.0.2024 Session Messages
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.end_of_session = ProtoField.new("End Of Session", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.endofsession", ftypes.BYTES, nil, nil, nil, "Mold Udp64 end of session")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.heartbeat = ProtoField.new("Heartbeat", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.heartbeat", ftypes.BYTES, nil, nil, nil, "Mold Udp64 heartbeat")

-- Nasdaq NsmEquities LastSaleTrfTradesFilterView Itch 3.0.2024 Generated Fields
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.message_index = ProtoField.new("Message Index", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.messageindex", ftypes.UINT16)
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "nasdaq.nsmequities.lastsaletrftradesfilterview.itch.v3.0.2024.messagesequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Nasdaq NsmEquities LastSaleTrfTradesFilterView Itch 3.0.2024 Formatting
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
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Nasdaq NsmEquities LastSaleTrfTradesFilterView Itch 3.0.2024 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.indexes = true
show.sequences = true

-- Register Nasdaq NsmEquities LastSaleTrfTradesFilterView Itch 3.0.2024 Show Options
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.prefs.show_application_messages then
    show.application_messages = omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.prefs.show_application_messages
  end
  if show.headers ~= omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.prefs.show_headers then
    show.headers = omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.prefs.show_headers
  end
  if show.structs ~= omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.prefs.show_structs then
    show.structs = omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.prefs.show_structs
  end
  if show.indexes ~= omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.prefs.show_indexes then
    show.indexes = omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.prefs.show_indexes
  end
  if show.sequences ~= omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.prefs.show_sequences then
    show.sequences = omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.prefs.show_sequences
  end
  if nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.timestamp_format ~= omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.prefs.timestamp_format then
    nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.timestamp_format = omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.prefs.timestamp_format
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


-----------------------------------------------------------------------
-- Nasdaq NsmEquities LastSaleTrfTradesFilterView Itch 3.0.2024 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Adjusted Closing Price: The previous trading day's official closing price adjusted for any
-- applicable corporate actions.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.adjusted_closing_price = {}

-- Size: Adjusted Closing Price
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.adjusted_closing_price.size = 4

-- Parse: Adjusted Closing Price
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.adjusted_closing_price.parse = TvbRange.uint

-- Display: Adjusted Closing Price
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.adjusted_closing_price.display = function(value)
  return "Adjusted Closing Price: "..value
end

-- Translate: Adjusted Closing Price
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.adjusted_closing_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Adjusted Closing Price
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.adjusted_closing_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.adjusted_closing_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.adjusted_closing_price.parse(range)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.adjusted_closing_price.translate(raw)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.adjusted_closing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.adjusted_closing_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Adjusted Closing Price Long: The previous trading day's official closing price adjusted for any
-- applicable corporate actions.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.adjusted_closing_price_long = {}

-- Size: Adjusted Closing Price Long
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.adjusted_closing_price_long.size = 8

-- Parse: Adjusted Closing Price Long
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.adjusted_closing_price_long.parse = TvbRange.uint64

-- Display: Adjusted Closing Price Long
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.adjusted_closing_price_long.display = function(value)
  return "Adjusted Closing Price Long: "..value
end

-- Translate: Adjusted Closing Price Long
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.adjusted_closing_price_long.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Adjusted Closing Price Long
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.adjusted_closing_price_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.adjusted_closing_price_long.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.adjusted_closing_price_long.parse(range)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.adjusted_closing_price_long.translate(raw)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.adjusted_closing_price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.adjusted_closing_price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Authenticity: Denotes if an issue or quoting participant record is set-up in Nasdaq systems in a
-- live/production, test, or demo state.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.authenticity = {}

-- Size: Authenticity
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.authenticity.size = 1

-- Parse: Authenticity
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.authenticity.parse = TvbRange.string

-- Display: Authenticity
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.authenticity.labels = {
  ["P"] = "Authenticity: Live Production (P)",
  ["T"] = "Authenticity: Test (T)",
}

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.authenticity.display = function(value)
  return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.authenticity.labels[value] or "Authenticity: Unknown("..value..")"
end

-- Dissect: Authenticity
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.authenticity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.authenticity.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.authenticity.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.authenticity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.authenticity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bloomberg Id: The composite ID that Bloomberg has assigned to the security.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.bloomberg_id = {}

-- Size: Bloomberg Id
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.bloomberg_id.size = 12

-- Display: Bloomberg Id
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.bloomberg_id.display = function(value)
  return "Bloomberg Id: "..value
end

-- Dissect: Bloomberg Id
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.bloomberg_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.bloomberg_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.bloomberg_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.bloomberg_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Breached Level: Denotes the MWCB Level that was breached.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.breached_level = {}

-- Size: Breached Level
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.breached_level.size = 1

-- Parse: Breached Level
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.breached_level.parse = TvbRange.string

-- Display: Breached Level
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.breached_level.labels = {
  ["1"] = "Breached Level: Level 1 (1)",
  ["2"] = "Breached Level: Level 2 (2)",
  ["3"] = "Breached Level: Level 3 (3)",
}

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.breached_level.display = function(value)
  return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.breached_level.labels[value] or "Breached Level: Unknown("..value..")"
end

-- Dissect: Breached Level
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.breached_level.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.breached_level.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.breached_level.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.breached_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.breached_level, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Extended Hours Or Sold Code: Sale Condition Modifier Level 3, used for Extended Hours
-- or Sold Codes

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_extended_hours_or_sold_code = {}

-- Size: Corrected Extended Hours Or Sold Code
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_extended_hours_or_sold_code.size = 1

-- Parse: Corrected Extended Hours Or Sold Code
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_extended_hours_or_sold_code.parse = TvbRange.string

-- Display: Corrected Extended Hours Or Sold Code
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_extended_hours_or_sold_code.display = function(value)
  if value == "T" then
    return "Corrected Extended Hours Or Sold Code: Extended Hours Trade (T)"
  end
  if value == "U" then
    return "Corrected Extended Hours Or Sold Code: Extended Hours Trade Reported Late Or Out Of Sequence (U)"
  end
  if value == "L" then
    return "Corrected Extended Hours Or Sold Code: Sold Last Reported Late But In Sequence (L)"
  end
  if value == "Z" then
    return "Corrected Extended Hours Or Sold Code: Sold Out Of Sequence (Z)"
  end
  if value == " " then
    return "Corrected Extended Hours Or Sold Code: Not Applicable (<whitespace>)"
  end

  return "Corrected Extended Hours Or Sold Code: Unknown("..value..")"
end

-- Dissect: Corrected Extended Hours Or Sold Code
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_extended_hours_or_sold_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_extended_hours_or_sold_code.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_extended_hours_or_sold_code.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_extended_hours_or_sold_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.corrected_extended_hours_or_sold_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Nav Premium Discount Amount: Indicates the corrected NAV premium or discount originally
-- applied to the Proxy Price. This is a signed (+/-) field.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_nav_premium_discount_amount = {}

-- Size: Corrected Nav Premium Discount Amount
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_nav_premium_discount_amount.size = 4

-- Parse: Corrected Nav Premium Discount Amount
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_nav_premium_discount_amount.parse = TvbRange.int

-- Display: Corrected Nav Premium Discount Amount
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_nav_premium_discount_amount.display = function(value)
  return "Corrected Nav Premium Discount Amount: "..value
end

-- Translate: Corrected Nav Premium Discount Amount
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_nav_premium_discount_amount.translate = function(raw)
  return raw/10000
end

-- Dissect: Corrected Nav Premium Discount Amount
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_nav_premium_discount_amount.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_nav_premium_discount_amount.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_nav_premium_discount_amount.parse(range)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_nav_premium_discount_amount.translate(raw)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_nav_premium_discount_amount.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.corrected_nav_premium_discount_amount, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Settlement Type: Sale Condition Modifier Level 1, used for Settlement Type information

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_settlement_type = {}

-- Size: Corrected Settlement Type
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_settlement_type.size = 1

-- Parse: Corrected Settlement Type
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_settlement_type.parse = TvbRange.string

-- Display: Corrected Settlement Type
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_settlement_type.labels = {
  ["@"] = "Corrected Settlement Type: Regular Settlement (@)",
  ["C"] = "Corrected Settlement Type: Cash Settlement (C)",
  ["N"] = "Corrected Settlement Type: Next Day Settlement (N)",
  ["R"] = "Corrected Settlement Type: Seller Settlement (R)",
}

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_settlement_type.display = function(value)
  return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_settlement_type.labels[value] or "Corrected Settlement Type: Unknown("..value..")"
end

-- Dissect: Corrected Settlement Type
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_settlement_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_settlement_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_settlement_type.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_settlement_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.corrected_settlement_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Special Sale Condition: Sale Condition Modifier Level 4, used for special sale
-- condition codes

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_special_sale_condition = {}

-- Size: Corrected Special Sale Condition
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_special_sale_condition.size = 1

-- Parse: Corrected Special Sale Condition
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_special_sale_condition.parse = TvbRange.string

-- Display: Corrected Special Sale Condition
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_special_sale_condition.display = function(value)
  if value == "A" then
    return "Corrected Special Sale Condition: Acquisition (A)"
  end
  if value == "B" then
    return "Corrected Special Sale Condition: Bunched (B)"
  end
  if value == "D" then
    return "Corrected Special Sale Condition: Distribution (D)"
  end
  if value == "H" then
    return "Corrected Special Sale Condition: Price Variation Transaction (H)"
  end
  if value == "M" then
    return "Corrected Special Sale Condition: Official Close Price (M)"
  end
  if value == "P" then
    return "Corrected Special Sale Condition: Prior Reference Price (P)"
  end
  if value == "Q" then
    return "Corrected Special Sale Condition: Official Opening Price (Q)"
  end
  if value == "S" then
    return "Corrected Special Sale Condition: Split Trade (S)"
  end
  if value == "V" then
    return "Corrected Special Sale Condition: Contingent Trade (V)"
  end
  if value == "W" then
    return "Corrected Special Sale Condition: Average Price Trade (W)"
  end
  if value == "X" then
    return "Corrected Special Sale Condition: Cross Trade (X)"
  end
  if value == "o" then
    return "Corrected Special Sale Condition: Odd Lot Execution (o)"
  end
  if value == "x" then
    return "Corrected Special Sale Condition: Odd Lot Cross Execution (x)"
  end
  if value == " " then
    return "Corrected Special Sale Condition: Not Applicable (<whitespace>)"
  end

  return "Corrected Special Sale Condition: Unknown("..value..")"
end

-- Dissect: Corrected Special Sale Condition
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_special_sale_condition.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_special_sale_condition.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_special_sale_condition.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_special_sale_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.corrected_special_sale_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Trade Control Number: Indicates the Nasdaq internal control number associated with the
-- adjusted trade transaction.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_control_number = {}

-- Size: Corrected Trade Control Number
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_control_number.size = 10

-- Display: Corrected Trade Control Number
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_control_number.display = function(value)
  return "Corrected Trade Control Number: "..value
end

-- Dissect: Corrected Trade Control Number
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_control_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_control_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_control_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.corrected_trade_control_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Trade Price: Indicates the price for the corrected trade transaction.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_price = {}

-- Size: Corrected Trade Price
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_price.size = 4

-- Parse: Corrected Trade Price
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_price.parse = TvbRange.uint

-- Display: Corrected Trade Price
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_price.display = function(value)
  return "Corrected Trade Price: "..value
end

-- Translate: Corrected Trade Price
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Corrected Trade Price
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_price.parse(range)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_price.translate(raw)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.corrected_trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Trade Price Long: Indicates the price for the corrected trade transaction.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_price_long = {}

-- Size: Corrected Trade Price Long
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_price_long.size = 8

-- Parse: Corrected Trade Price Long
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_price_long.parse = TvbRange.uint64

-- Display: Corrected Trade Price Long
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_price_long.display = function(value)
  return "Corrected Trade Price Long: "..value
end

-- Translate: Corrected Trade Price Long
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_price_long.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Corrected Trade Price Long
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_price_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_price_long.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_price_long.parse(range)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_price_long.translate(raw)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.corrected_trade_price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Trade Size: Indicates the number of shares for the corrected trade transaction.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_size = {}

-- Size: Corrected Trade Size
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_size.size = 4

-- Parse: Corrected Trade Size
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_size.parse = TvbRange.uint

-- Display: Corrected Trade Size
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_size.display = function(value)
  return "Corrected Trade Size: "..value
end

-- Dissect: Corrected Trade Size
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_size.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_size.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.corrected_trade_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Trade Through Exemption: Sale Condition Modifier Level 2, used for SEC Regulation NMS
-- Trade Through Exemption Codes

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_through_exemption = {}

-- Size: Corrected Trade Through Exemption
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_through_exemption.size = 1

-- Parse: Corrected Trade Through Exemption
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_through_exemption.parse = TvbRange.string

-- Display: Corrected Trade Through Exemption
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_through_exemption.display = function(value)
  if value == "F" then
    return "Corrected Trade Through Exemption: Intermarket Sweep (F)"
  end
  if value == "O" then
    return "Corrected Trade Through Exemption: Opening Print (O)"
  end
  if value == "4" then
    return "Corrected Trade Through Exemption: Derivative Priced (4)"
  end
  if value == "5" then
    return "Corrected Trade Through Exemption: Re Opening Print (5)"
  end
  if value == "6" then
    return "Corrected Trade Through Exemption: Closing Print (6)"
  end
  if value == "7" then
    return "Corrected Trade Through Exemption: Qualified Contingent Trade (7)"
  end
  if value == " " then
    return "Corrected Trade Through Exemption: Not Applicable (<whitespace>)"
  end

  return "Corrected Trade Through Exemption: Unknown("..value..")"
end

-- Dissect: Corrected Trade Through Exemption
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_through_exemption.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_through_exemption.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_through_exemption.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_through_exemption.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.corrected_trade_through_exemption, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Trading State: Reflects the current trading state for the issue.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.current_trading_state = {}

-- Size: Current Trading State
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.current_trading_state.size = 1

-- Parse: Current Trading State
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.current_trading_state.parse = TvbRange.string

-- Display: Current Trading State
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.current_trading_state.labels = {
  ["H"] = "Current Trading State: Halted (H)",
  ["P"] = "Current Trading State: Paused (P)",
  ["Q"] = "Current Trading State: Quotation Only (Q)",
  ["T"] = "Current Trading State: Trading (T)",
}

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.current_trading_state.display = function(value)
  return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.current_trading_state.labels[value] or "Current Trading State: Unknown("..value..")"
end

-- Dissect: Current Trading State
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.current_trading_state.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.current_trading_state.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.current_trading_state.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.current_trading_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.current_trading_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Etp Flag: Indicates whether the security is an exchange traded product (ETP).

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.etp_flag = {}

-- Size: Etp Flag
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.etp_flag.size = 1

-- Parse: Etp Flag
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.etp_flag.parse = TvbRange.string

-- Display: Etp Flag
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.etp_flag.display = function(value)
  if value == "Y" then
    return "Etp Flag: Etp (Y)"
  end
  if value == "N" then
    return "Etp Flag: Not Etp (N)"
  end
  if value == " " then
    return "Etp Flag: Not Available (<whitespace>)"
  end

  return "Etp Flag: Unknown("..value..")"
end

-- Dissect: Etp Flag
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.etp_flag.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.etp_flag.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.etp_flag.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.etp_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.etp_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Etp Leverage Factor: Tracks the integral relationship of the ETP to the underlying index.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.etp_leverage_factor = {}

-- Size: Etp Leverage Factor
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.etp_leverage_factor.size = 4

-- Parse: Etp Leverage Factor
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.etp_leverage_factor.parse = TvbRange.uint

-- Display: Etp Leverage Factor
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.etp_leverage_factor.display = function(value)
  return "Etp Leverage Factor: "..value
end

-- Dissect: Etp Leverage Factor
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.etp_leverage_factor.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.etp_leverage_factor.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.etp_leverage_factor.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.etp_leverage_factor.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.etp_leverage_factor, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Code: Denotes the NLS type of system event for which the message is being generated.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.event_code = {}

-- Size: Event Code
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.event_code.size = 1

-- Parse: Event Code
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.event_code.parse = TvbRange.string

-- Display: Event Code
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.event_code.labels = {
  ["O"] = "Event Code: Start Of Transmissions (O)",
  ["S"] = "Event Code: Start Of System Hours (S)",
  ["Q"] = "Event Code: Start Of Market Hours (Q)",
  ["M"] = "Event Code: End Of Market Hours (M)",
  ["E"] = "Event Code: End Of System Hours (E)",
  ["C"] = "Event Code: End Of Transmissions (C)",
}

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.event_code.display = function(value)
  return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.event_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.event_code.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.event_code.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Extended Hours Or Sold Code: Sale Condition Modifier Level 3, used for Extended Hours or Sold
-- Codes

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.extended_hours_or_sold_code = {}

-- Size: Extended Hours Or Sold Code
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.extended_hours_or_sold_code.size = 1

-- Parse: Extended Hours Or Sold Code
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.extended_hours_or_sold_code.parse = TvbRange.string

-- Display: Extended Hours Or Sold Code
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.extended_hours_or_sold_code.display = function(value)
  if value == "T" then
    return "Extended Hours Or Sold Code: Extended Hours Trade (T)"
  end
  if value == "U" then
    return "Extended Hours Or Sold Code: Extended Hours Trade Reported Late Or Out Of Sequence (U)"
  end
  if value == "L" then
    return "Extended Hours Or Sold Code: Sold Last Reported Late But In Sequence (L)"
  end
  if value == "Z" then
    return "Extended Hours Or Sold Code: Sold Out Of Sequence (Z)"
  end
  if value == " " then
    return "Extended Hours Or Sold Code: Not Applicable (<whitespace>)"
  end

  return "Extended Hours Or Sold Code: Unknown("..value..")"
end

-- Dissect: Extended Hours Or Sold Code
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.extended_hours_or_sold_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.extended_hours_or_sold_code.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.extended_hours_or_sold_code.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.extended_hours_or_sold_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.extended_hours_or_sold_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Financial Status Indicator: For Nasdaq-listed issues, this field indicates when a firm is not in
-- compliance with Nasdaq continued listing requirements.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.financial_status_indicator = {}

-- Size: Financial Status Indicator
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.financial_status_indicator.size = 1

-- Parse: Financial Status Indicator
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.financial_status_indicator.parse = TvbRange.string

-- Display: Financial Status Indicator
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.financial_status_indicator.display = function(value)
  if value == "D" then
    return "Financial Status Indicator: Deficient (D)"
  end
  if value == "E" then
    return "Financial Status Indicator: Delinquent (E)"
  end
  if value == "Q" then
    return "Financial Status Indicator: Bankrupt (Q)"
  end
  if value == "S" then
    return "Financial Status Indicator: Suspended (S)"
  end
  if value == "G" then
    return "Financial Status Indicator: Deficient And Bankrupt (G)"
  end
  if value == "H" then
    return "Financial Status Indicator: Deficient And Delinquent (H)"
  end
  if value == "J" then
    return "Financial Status Indicator: Delinquent And Bankrupt (J)"
  end
  if value == "K" then
    return "Financial Status Indicator: Deficient Delinquent And Bankrupt (K)"
  end
  if value == "C" then
    return "Financial Status Indicator: Creations Redemptions Suspended (C)"
  end
  if value == "N" then
    return "Financial Status Indicator: Normal (N)"
  end
  if value == " " then
    return "Financial Status Indicator: Not Available (<whitespace>)"
  end

  return "Financial Status Indicator: Unknown("..value..")"
end

-- Dissect: Financial Status Indicator
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.financial_status_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.financial_status_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.financial_status_indicator.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.financial_status_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.financial_status_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Inverse Indicator: Indicates the directional relationship between the ETP and underlying index.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.inverse_indicator = {}

-- Size: Inverse Indicator
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.inverse_indicator.size = 1

-- Parse: Inverse Indicator
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.inverse_indicator.parse = TvbRange.string

-- Display: Inverse Indicator
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.inverse_indicator.labels = {
  ["Y"] = "Inverse Indicator: Inverse Etp (Y)",
  ["N"] = "Inverse Indicator: Not Inverse Etp (N)",
}

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.inverse_indicator.display = function(value)
  return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.inverse_indicator.labels[value] or "Inverse Indicator: Unknown("..value..")"
end

-- Dissect: Inverse Indicator
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.inverse_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.inverse_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.inverse_indicator.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.inverse_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.inverse_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ipo Flag: Indicates if the Nasdaq security is set up for IPO release.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_flag = {}

-- Size: Ipo Flag
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_flag.size = 1

-- Parse: Ipo Flag
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_flag.parse = TvbRange.string

-- Display: Ipo Flag
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_flag.display = function(value)
  if value == "Y" then
    return "Ipo Flag: Yes (Y)"
  end
  if value == "N" then
    return "Ipo Flag: No (N)"
  end
  if value == " " then
    return "Ipo Flag: Not Available (<whitespace>)"
  end

  return "Ipo Flag: Unknown("..value..")"
end

-- Dissect: Ipo Flag
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_flag.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_flag.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_flag.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.ipo_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ipo Price: Denotes the IPO price to be used for intraday net change calculations.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_price = {}

-- Size: Ipo Price
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_price.size = 4

-- Parse: Ipo Price
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_price.parse = TvbRange.uint

-- Display: Ipo Price
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_price.display = function(value)
  return "Ipo Price: "..value
end

-- Translate: Ipo Price
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Ipo Price
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_price.parse(range)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_price.translate(raw)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.ipo_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ipo Quotation Release Qualifier: IPO Quotation Release Qualifier.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_quotation_release_qualifier = {}

-- Size: Ipo Quotation Release Qualifier
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_quotation_release_qualifier.size = 1

-- Parse: Ipo Quotation Release Qualifier
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_quotation_release_qualifier.parse = TvbRange.string

-- Display: Ipo Quotation Release Qualifier
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_quotation_release_qualifier.labels = {
  ["A"] = "Ipo Quotation Release Qualifier: Anticipated (A)",
  ["C"] = "Ipo Quotation Release Qualifier: Canceled Postponed (C)",
}

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_quotation_release_qualifier.display = function(value)
  return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_quotation_release_qualifier.labels[value] or "Ipo Quotation Release Qualifier: Unknown("..value..")"
end

-- Dissect: Ipo Quotation Release Qualifier
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_quotation_release_qualifier.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_quotation_release_qualifier.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_quotation_release_qualifier.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_quotation_release_qualifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.ipo_quotation_release_qualifier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ipo Quotation Release Time: Denotes the IPO release time, in seconds since midnight, for
-- quotation to the nearest second.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_quotation_release_time = {}

-- Size: Ipo Quotation Release Time
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_quotation_release_time.size = 4

-- Parse: Ipo Quotation Release Time
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_quotation_release_time.parse = TvbRange.uint

-- Display: Ipo Quotation Release Time
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_quotation_release_time.display = function(value)
  return "Ipo Quotation Release Time: "..value
end

-- Dissect: Ipo Quotation Release Time
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_quotation_release_time.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_quotation_release_time.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_quotation_release_time.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_quotation_release_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.ipo_quotation_release_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issue Classification: Identifies the security class for the issue as assigned by Nasdaq.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_classification = {}

-- Size: Issue Classification
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_classification.size = 1

-- Parse: Issue Classification
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_classification.parse = TvbRange.string

-- Display: Issue Classification
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_classification.labels = {
  ["A"] = "Issue Classification: Ads (A)",
  ["B"] = "Issue Classification: Bond (B)",
  ["C"] = "Issue Classification: Common (C)",
  ["F"] = "Issue Classification: Depository (F)",
  ["I"] = "Issue Classification: Sec 144 A (I)",
  ["L"] = "Issue Classification: Limited (L)",
  ["N"] = "Issue Classification: Notes (N)",
  ["O"] = "Issue Classification: Ordinary (O)",
  ["P"] = "Issue Classification: Preferred (P)",
  ["Q"] = "Issue Classification: Other (Q)",
  ["R"] = "Issue Classification: Right (R)",
  ["S"] = "Issue Classification: Shares (S)",
  ["T"] = "Issue Classification: Convertible (T)",
  ["U"] = "Issue Classification: Unit (U)",
  ["V"] = "Issue Classification: Units Bi (V)",
  ["W"] = "Issue Classification: Warrant (W)",
}

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_classification.display = function(value)
  return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_classification.labels[value] or "Issue Classification: Unknown("..value..")"
end

-- Dissect: Issue Classification
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_classification.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_classification.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_classification.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_classification.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.issue_classification, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issue Sub Type: Identifies the security sub-type for the issue as assigned by Nasdaq.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_sub_type = {}

-- Size: Issue Sub Type
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_sub_type.size = 2

-- Display: Issue Sub Type
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_sub_type.labels = {
  ["A"] = "Issue Sub Type: Preferred Trust Securities (A)",
  ["AI"] = "Issue Sub Type: Alpha Index Et Ns (AI)",
  ["B"] = "Issue Sub Type: Index Based Derivative (B)",
  ["C"] = "Issue Sub Type: Common Shares (C)",
  ["CB"] = "Issue Sub Type: Commodity Based Trust Shares (CB)",
  ["CF"] = "Issue Sub Type: Commodity Futures Trust Shares (CF)",
  ["CL"] = "Issue Sub Type: Commodity Linked Securities (CL)",
  ["CM"] = "Issue Sub Type: Commodity Index Trust Shares (CM)",
  ["CO"] = "Issue Sub Type: Collateralized Mortgage Obligation (CO)",
  ["CT"] = "Issue Sub Type: Currency Trust Shares (CT)",
  ["CU"] = "Issue Sub Type: Commodity Currency Linked Securities (CU)",
  ["CW"] = "Issue Sub Type: Currency Warrants (CW)",
  ["D"] = "Issue Sub Type: Global Depositary Shares (D)",
  ["E"] = "Issue Sub Type: Etf Portfolio Depositary Receipt (E)",
  ["EG"] = "Issue Sub Type: Equity Gold Shares (EG)",
  ["EI"] = "Issue Sub Type: Etn Equity Index Linked Securities (EI)",
  ["EM"] = "Issue Sub Type: Next Shares (EM)",
  ["EN"] = "Issue Sub Type: Exchange Traded Notes (EN)",
  ["EU"] = "Issue Sub Type: Equity Units (EU)",
  ["F"] = "Issue Sub Type: Holdrs (F)",
  ["FI"] = "Issue Sub Type: Etn Fixed Income Linked Securities (FI)",
  ["FL"] = "Issue Sub Type: Etn Futures Linked Securities (FL)",
  ["G"] = "Issue Sub Type: Global Shares (G)",
  ["I"] = "Issue Sub Type: Etf Index Fund Shares (I)",
  ["IR"] = "Issue Sub Type: Interest Rate (IR)",
  ["IW"] = "Issue Sub Type: Index Warrant (IW)",
  ["IX"] = "Issue Sub Type: Index Linked Exchangeable Notes (IX)",
  ["J"] = "Issue Sub Type: Corporate Backed Trust Security (J)",
  ["L"] = "Issue Sub Type: Contingent Litigation Right (L)",
  ["LL"] = "Issue Sub Type: Identifies Securities Of Companies That Are Set Up As A Limited Liability Company Llc (LL)",
  ["M"] = "Issue Sub Type: Equity Based Derivative (M)",
  ["MF"] = "Issue Sub Type: Managed Fund Shares (MF)",
  ["ML"] = "Issue Sub Type: Etn Multi Factor Index Linked Securities (ML)",
  ["MT"] = "Issue Sub Type: Managed Trust Securities (MT)",
  ["N"] = "Issue Sub Type: Ny Registry Shares (N)",
  ["O"] = "Issue Sub Type: Open Ended Mutual Fund (O)",
  ["P"] = "Issue Sub Type: Privately Held Security (P)",
  ["PP"] = "Issue Sub Type: Poison Pill (PP)",
  ["PU"] = "Issue Sub Type: Partnership Units (PU)",
  ["Q"] = "Issue Sub Type: Closed End Funds (Q)",
  ["R"] = "Issue Sub Type: Reg S (R)",
  ["RC"] = "Issue Sub Type: Commodity Redeemable Commodity Linked Securities (RC)",
  ["RF"] = "Issue Sub Type: Etn Redeemable Futures Linked Securities (RF)",
  ["RT"] = "Issue Sub Type: Reit (RT)",
  ["RU"] = "Issue Sub Type: Commodity Redeemable Currency Linked Securities (RU)",
  ["S"] = "Issue Sub Type: Seed (S)",
  ["SC"] = "Issue Sub Type: Spot Rate Closing (SC)",
  ["SI"] = "Issue Sub Type: Spot Rate Intraday (SI)",
  ["T"] = "Issue Sub Type: Tracking Stock (T)",
  ["TC"] = "Issue Sub Type: Trust Certificates (TC)",
  ["TU"] = "Issue Sub Type: Trust Units (TU)",
  ["U"] = "Issue Sub Type: Portal (U)",
  ["V"] = "Issue Sub Type: Contingent Value Right (V)",
  ["W"] = "Issue Sub Type: Trust Issued Receipts (W)",
  ["WC"] = "Issue Sub Type: World Currency Option (WC)",
  ["X"] = "Issue Sub Type: Trust (X)",
  ["Y"] = "Issue Sub Type: Other (Y)",
  ["Z"] = "Issue Sub Type: Not Applicable (Z)",
}

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_sub_type.display = function(value)
  return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_sub_type.labels[value] or "Issue Sub Type: Unknown("..value..")"
end

-- Dissect: Issue Sub Type
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_sub_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_sub_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_sub_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.issue_sub_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issue Symbol: Denotes the Nasdaq-assigned issue symbol of the security for which the trade report
-- is being generated.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_symbol = {}

-- Size: Issue Symbol
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_symbol.size = 8

-- Display: Issue Symbol
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_symbol.display = function(value)
  return "Issue Symbol: "..value
end

-- Dissect: Issue Symbol
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.issue_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Level 1: Denotes the MWCB Level 1 Value.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.level_1 = {}

-- Size: Level 1
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.level_1.size = 8

-- Parse: Level 1
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.level_1.parse = TvbRange.uint64

-- Display: Level 1
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.level_1.display = function(value)
  return "Level 1: "..value
end

-- Translate: Level 1
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.level_1.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Level 1
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.level_1.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.level_1.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.level_1.parse(range)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.level_1.translate(raw)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.level_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.level_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Level 2: Denotes the MWCB Level 2 Value.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.level_2 = {}

-- Size: Level 2
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.level_2.size = 8

-- Parse: Level 2
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.level_2.parse = TvbRange.uint64

-- Display: Level 2
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.level_2.display = function(value)
  return "Level 2: "..value
end

-- Translate: Level 2
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.level_2.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Level 2
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.level_2.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.level_2.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.level_2.parse(range)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.level_2.translate(raw)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.level_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.level_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Level 3: Denotes the MWCB Level 3 Value.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.level_3 = {}

-- Size: Level 3
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.level_3.size = 8

-- Parse: Level 3
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.level_3.parse = TvbRange.uint64

-- Display: Level 3
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.level_3.display = function(value)
  return "Level 3: "..value
end

-- Translate: Level 3
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.level_3.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Level 3
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.level_3.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.level_3.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.level_3.parse(range)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.level_3.translate(raw)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.level_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.level_3, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Luld Reference Price Tier: Indicates which Limit Up / Limit Down price band calculation parameter
-- is to be used for the instrument.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.luld_reference_price_tier = {}

-- Size: Luld Reference Price Tier
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.luld_reference_price_tier.size = 1

-- Parse: Luld Reference Price Tier
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.luld_reference_price_tier.parse = TvbRange.string

-- Display: Luld Reference Price Tier
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.luld_reference_price_tier.display = function(value)
  if value == "1" then
    return "Luld Reference Price Tier: Tier 1 (1)"
  end
  if value == "2" then
    return "Luld Reference Price Tier: Tier 2 (2)"
  end
  if value == " " then
    return "Luld Reference Price Tier: Not Applicable (<whitespace>)"
  end

  return "Luld Reference Price Tier: Unknown("..value..")"
end

-- Dissect: Luld Reference Price Tier
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.luld_reference_price_tier.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.luld_reference_price_tier.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.luld_reference_price_tier.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.luld_reference_price_tier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.luld_reference_price_tier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Category: Indicates Listing market or listing market tier for the issue.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_category = {}

-- Size: Market Category
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_category.size = 1

-- Parse: Market Category
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_category.parse = TvbRange.string

-- Display: Market Category
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_category.display = function(value)
  if value == "Q" then
    return "Market Category: Nasdaq Global Select Market (Q)"
  end
  if value == "G" then
    return "Market Category: Nasdaq Global Market (G)"
  end
  if value == "S" then
    return "Market Category: Nasdaq Capital Market (S)"
  end
  if value == "N" then
    return "Market Category: Nyse (N)"
  end
  if value == "A" then
    return "Market Category: Nyse American (A)"
  end
  if value == "P" then
    return "Market Category: Nyse Arca (P)"
  end
  if value == "Z" then
    return "Market Category: Bats Z (Z)"
  end
  if value == "V" then
    return "Market Category: Iex (V)"
  end
  if value == " " then
    return "Market Category: Not Available (<whitespace>)"
  end

  return "Market Category: Unknown("..value..")"
end

-- Dissect: Market Category
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_category.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_category.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_category.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.market_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Center Identifier: Denotes the Nasdaq market system that generated the trade report
-- message.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_center_identifier = {}

-- Size: Market Center Identifier
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_center_identifier.size = 1

-- Parse: Market Center Identifier
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_center_identifier.parse = TvbRange.string

-- Display: Market Center Identifier
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_center_identifier.labels = {
  ["Q"] = "Market Center Identifier: Nasdaq (Q)",
  ["L"] = "Market Center Identifier: Trf Carteret (L)",
  ["2"] = "Market Center Identifier: Trf Chicago (2)",
}

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_center_identifier.display = function(value)
  return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_center_identifier.labels[value] or "Market Center Identifier: Unknown("..value..")"
end

-- Dissect: Market Center Identifier
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_center_identifier.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_center_identifier.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_center_identifier.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_center_identifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.market_center_identifier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Code: Market Code.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_code = {}

-- Size: Market Code
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_code.size = 1

-- Parse: Market Code
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_code.parse = TvbRange.string

-- Display: Market Code
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_code.labels = {
  ["Q"] = "Market Code: Nasdaq (Q)",
  ["B"] = "Market Code: Bx (B)",
  ["X"] = "Market Code: Psx (X)",
}

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_code.display = function(value)
  return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_code.labels[value] or "Market Code: Unknown("..value..")"
end

-- Dissect: Market Code
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_code.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_code.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.market_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_count = {}

-- Size: Message Count
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_count.size = 2

-- Parse: Message Count
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_count.parse = TvbRange.uint

-- Display: Message Count
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_count.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_count.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_count.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of data message not including this field

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_length = {}

-- Size: Message Length
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_length.size = 2

-- Parse: Message Length
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_length.parse = TvbRange.uint

-- Display: Message Length
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_length.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_length.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_type = {}

-- Size: Message Type
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_type.size = 1

-- Parse: Message Type
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_type.parse = TvbRange.string

-- Display: Message Type
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_type.labels = {
  ["S"] = "Message Type: System Event Message (S)",
  ["T"] = "Message Type: Trade Report Message (T)",
  ["t"] = "Message Type: Long Form Trade Report Message (t)",
  ["M"] = "Message Type: Next Shares Trade Report Message (M)",
  ["X"] = "Message Type: Trade Cancel Error Message (X)",
  ["x"] = "Message Type: Long Form Trade Cancel Error Message (x)",
  ["O"] = "Message Type: Next Shares Trade Cancel Error Message (O)",
  ["C"] = "Message Type: Trade Correction Message (C)",
  ["c"] = "Message Type: Long Form Trade Correction Message (c)",
  ["Z"] = "Message Type: Next Shares Trade Correction Message (Z)",
  ["H"] = "Message Type: Stock Trading Action Message (H)",
  ["Y"] = "Message Type: Reg Sho Short Sale Price Test Restricted Indicator Message (Y)",
  ["R"] = "Message Type: Stock Directory Message (R)",
  ["G"] = "Message Type: Adjusted Closing Price Message (G)",
  ["g"] = "Message Type: Long Form Adjusted Closing Price Message (g)",
  ["V"] = "Message Type: Mwcb Decline Level Message (V)",
  ["W"] = "Message Type: Mwcb Status Message (W)",
  ["K"] = "Message Type: Ipo Quoting Period Update Message (K)",
  ["h"] = "Message Type: Operational Halt Message (h)",
}

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_type.display = function(value)
  return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_type.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nav Premium Discount Amount: The NAV premium or discount that should be applied to the Proxy
-- Price. This is a signed (+/-) field.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.nav_premium_discount_amount = {}

-- Size: Nav Premium Discount Amount
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.nav_premium_discount_amount.size = 4

-- Parse: Nav Premium Discount Amount
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.nav_premium_discount_amount.parse = TvbRange.int

-- Display: Nav Premium Discount Amount
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.nav_premium_discount_amount.display = function(value)
  return "Nav Premium Discount Amount: "..value
end

-- Translate: Nav Premium Discount Amount
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.nav_premium_discount_amount.translate = function(raw)
  return raw/10000
end

-- Dissect: Nav Premium Discount Amount
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.nav_premium_discount_amount.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.nav_premium_discount_amount.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.nav_premium_discount_amount.parse(range)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.nav_premium_discount_amount.translate(raw)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.nav_premium_discount_amount.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.nav_premium_discount_amount, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Next Shares Symbol: Denotes the symbol of the NextShares for which the trade report is being
-- generated.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.next_shares_symbol = {}

-- Size: Next Shares Symbol
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.next_shares_symbol.size = 8

-- Display: Next Shares Symbol
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.next_shares_symbol.display = function(value)
  return "Next Shares Symbol: "..value
end

-- Dissect: Next Shares Symbol
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.next_shares_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.next_shares_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.next_shares_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.next_shares_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Operational Halt Action: Indicates the operational halt action for the security.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.operational_halt_action = {}

-- Size: Operational Halt Action
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.operational_halt_action.size = 1

-- Parse: Operational Halt Action
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.operational_halt_action.parse = TvbRange.string

-- Display: Operational Halt Action
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.operational_halt_action.labels = {
  ["H"] = "Operational Halt Action: Operationally Halted (H)",
  ["T"] = "Operational Halt Action: Operational Halt Lifted (T)",
}

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.operational_halt_action.display = function(value)
  return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.operational_halt_action.labels[value] or "Operational Halt Action: Unknown("..value..")"
end

-- Dissect: Operational Halt Action
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.operational_halt_action.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.operational_halt_action.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.operational_halt_action.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.operational_halt_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.operational_halt_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Extended Hours Or Sold Code: Sale Condition Modifier Level 3, used for Extended Hours or
-- Sold Codes

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_extended_hours_or_sold_code = {}

-- Size: Original Extended Hours Or Sold Code
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_extended_hours_or_sold_code.size = 1

-- Parse: Original Extended Hours Or Sold Code
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_extended_hours_or_sold_code.parse = TvbRange.string

-- Display: Original Extended Hours Or Sold Code
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_extended_hours_or_sold_code.display = function(value)
  if value == "T" then
    return "Original Extended Hours Or Sold Code: Extended Hours Trade (T)"
  end
  if value == "U" then
    return "Original Extended Hours Or Sold Code: Extended Hours Trade Reported Late Or Out Of Sequence (U)"
  end
  if value == "L" then
    return "Original Extended Hours Or Sold Code: Sold Last Reported Late But In Sequence (L)"
  end
  if value == "Z" then
    return "Original Extended Hours Or Sold Code: Sold Out Of Sequence (Z)"
  end
  if value == " " then
    return "Original Extended Hours Or Sold Code: Not Applicable (<whitespace>)"
  end

  return "Original Extended Hours Or Sold Code: Unknown("..value..")"
end

-- Dissect: Original Extended Hours Or Sold Code
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_extended_hours_or_sold_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_extended_hours_or_sold_code.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_extended_hours_or_sold_code.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_extended_hours_or_sold_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.original_extended_hours_or_sold_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Nav Premium Discount Amount: Original NAV premium or discount originally applied to the
-- Proxy Price. This is a signed (+/-) field.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_nav_premium_discount_amount = {}

-- Size: Original Nav Premium Discount Amount
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_nav_premium_discount_amount.size = 4

-- Parse: Original Nav Premium Discount Amount
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_nav_premium_discount_amount.parse = TvbRange.int

-- Display: Original Nav Premium Discount Amount
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_nav_premium_discount_amount.display = function(value)
  return "Original Nav Premium Discount Amount: "..value
end

-- Translate: Original Nav Premium Discount Amount
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_nav_premium_discount_amount.translate = function(raw)
  return raw/10000
end

-- Dissect: Original Nav Premium Discount Amount
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_nav_premium_discount_amount.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_nav_premium_discount_amount.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_nav_premium_discount_amount.parse(range)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_nav_premium_discount_amount.translate(raw)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_nav_premium_discount_amount.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.original_nav_premium_discount_amount, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Settlement Type: Sale Condition Modifier Level 1, used for Settlement Type information

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_settlement_type = {}

-- Size: Original Settlement Type
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_settlement_type.size = 1

-- Parse: Original Settlement Type
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_settlement_type.parse = TvbRange.string

-- Display: Original Settlement Type
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_settlement_type.labels = {
  ["@"] = "Original Settlement Type: Regular Settlement (@)",
  ["C"] = "Original Settlement Type: Cash Settlement (C)",
  ["N"] = "Original Settlement Type: Next Day Settlement (N)",
  ["R"] = "Original Settlement Type: Seller Settlement (R)",
}

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_settlement_type.display = function(value)
  return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_settlement_type.labels[value] or "Original Settlement Type: Unknown("..value..")"
end

-- Dissect: Original Settlement Type
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_settlement_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_settlement_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_settlement_type.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_settlement_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.original_settlement_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Special Sale Condition: Sale Condition Modifier Level 4, used for special sale condition
-- codes

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_special_sale_condition = {}

-- Size: Original Special Sale Condition
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_special_sale_condition.size = 1

-- Parse: Original Special Sale Condition
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_special_sale_condition.parse = TvbRange.string

-- Display: Original Special Sale Condition
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_special_sale_condition.display = function(value)
  if value == "A" then
    return "Original Special Sale Condition: Acquisition (A)"
  end
  if value == "B" then
    return "Original Special Sale Condition: Bunched (B)"
  end
  if value == "D" then
    return "Original Special Sale Condition: Distribution (D)"
  end
  if value == "H" then
    return "Original Special Sale Condition: Price Variation Transaction (H)"
  end
  if value == "M" then
    return "Original Special Sale Condition: Official Close Price (M)"
  end
  if value == "P" then
    return "Original Special Sale Condition: Prior Reference Price (P)"
  end
  if value == "Q" then
    return "Original Special Sale Condition: Official Opening Price (Q)"
  end
  if value == "S" then
    return "Original Special Sale Condition: Split Trade (S)"
  end
  if value == "V" then
    return "Original Special Sale Condition: Contingent Trade (V)"
  end
  if value == "W" then
    return "Original Special Sale Condition: Average Price Trade (W)"
  end
  if value == "X" then
    return "Original Special Sale Condition: Cross Trade (X)"
  end
  if value == "o" then
    return "Original Special Sale Condition: Odd Lot Execution (o)"
  end
  if value == "x" then
    return "Original Special Sale Condition: Odd Lot Cross Execution (x)"
  end
  if value == " " then
    return "Original Special Sale Condition: Not Applicable (<whitespace>)"
  end

  return "Original Special Sale Condition: Unknown("..value..")"
end

-- Dissect: Original Special Sale Condition
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_special_sale_condition.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_special_sale_condition.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_special_sale_condition.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_special_sale_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.original_special_sale_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Trade Control Number: Indicates the source's internal control number associated with the
-- given trade transaction.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_control_number = {}

-- Size: Original Trade Control Number
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_control_number.size = 10

-- Display: Original Trade Control Number
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_control_number.display = function(value)
  return "Original Trade Control Number: "..value
end

-- Dissect: Original Trade Control Number
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_control_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_control_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_control_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.original_trade_control_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Trade Price: Reported price for the transaction.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_price = {}

-- Size: Original Trade Price
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_price.size = 4

-- Parse: Original Trade Price
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_price.parse = TvbRange.uint

-- Display: Original Trade Price
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_price.display = function(value)
  return "Original Trade Price: "..value
end

-- Translate: Original Trade Price
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Original Trade Price
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_price.parse(range)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_price.translate(raw)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.original_trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Trade Price Long: Reported price for the original trade transaction.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_price_long = {}

-- Size: Original Trade Price Long
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_price_long.size = 8

-- Parse: Original Trade Price Long
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_price_long.parse = TvbRange.uint64

-- Display: Original Trade Price Long
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_price_long.display = function(value)
  return "Original Trade Price Long: "..value
end

-- Translate: Original Trade Price Long
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_price_long.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Original Trade Price Long
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_price_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_price_long.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_price_long.parse(range)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_price_long.translate(raw)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.original_trade_price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Trade Size: Reported number of shares for transaction.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_size = {}

-- Size: Original Trade Size
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_size.size = 4

-- Parse: Original Trade Size
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_size.parse = TvbRange.uint

-- Display: Original Trade Size
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_size.display = function(value)
  return "Original Trade Size: "..value
end

-- Dissect: Original Trade Size
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_size.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_size.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.original_trade_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Trade Through Exemption: Sale Condition Modifier Level 2, used for SEC Regulation NMS
-- Trade Through Exemption Codes

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_through_exemption = {}

-- Size: Original Trade Through Exemption
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_through_exemption.size = 1

-- Parse: Original Trade Through Exemption
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_through_exemption.parse = TvbRange.string

-- Display: Original Trade Through Exemption
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_through_exemption.display = function(value)
  if value == "F" then
    return "Original Trade Through Exemption: Intermarket Sweep (F)"
  end
  if value == "O" then
    return "Original Trade Through Exemption: Opening Print (O)"
  end
  if value == "4" then
    return "Original Trade Through Exemption: Derivative Priced (4)"
  end
  if value == "5" then
    return "Original Trade Through Exemption: Re Opening Print (5)"
  end
  if value == "6" then
    return "Original Trade Through Exemption: Closing Print (6)"
  end
  if value == "7" then
    return "Original Trade Through Exemption: Qualified Contingent Trade (7)"
  end
  if value == " " then
    return "Original Trade Through Exemption: Not Applicable (<whitespace>)"
  end

  return "Original Trade Through Exemption: Unknown("..value..")"
end

-- Dissect: Original Trade Through Exemption
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_through_exemption.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_through_exemption.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_through_exemption.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_through_exemption.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.original_trade_through_exemption, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Originating Market Center Identifier: Denotes the Nasdaq market system that generated the trade
-- report message.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.originating_market_center_identifier = {}

-- Size: Originating Market Center Identifier
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.originating_market_center_identifier.size = 1

-- Parse: Originating Market Center Identifier
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.originating_market_center_identifier.parse = TvbRange.string

-- Display: Originating Market Center Identifier
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.originating_market_center_identifier.labels = {
  ["Q"] = "Originating Market Center Identifier: Nasdaq (Q)",
  ["L"] = "Originating Market Center Identifier: Trf Carteret (L)",
  ["2"] = "Originating Market Center Identifier: Trf Chicago (2)",
}

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.originating_market_center_identifier.display = function(value)
  return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.originating_market_center_identifier.labels[value] or "Originating Market Center Identifier: Unknown("..value..")"
end

-- Dissect: Originating Market Center Identifier
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.originating_market_center_identifier.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.originating_market_center_identifier.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.originating_market_center_identifier.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.originating_market_center_identifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.originating_market_center_identifier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Proxy Price: Denotes the proxy price on the NextShares trade transaction.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.proxy_price = {}

-- Size: Proxy Price
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.proxy_price.size = 4

-- Parse: Proxy Price
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.proxy_price.parse = TvbRange.uint

-- Display: Proxy Price
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.proxy_price.display = function(value)
  return "Proxy Price: "..value
end

-- Translate: Proxy Price
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.proxy_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Proxy Price
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.proxy_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.proxy_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.proxy_price.parse(range)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.proxy_price.translate(raw)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.proxy_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.proxy_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reason: Reflects the Market Ops or Market Watch code for the trading state change (Appendix C).

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.reason = {}

-- Size: Reason
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.reason.size = 4

-- Display: Reason
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.reason.display = function(value)
  if value == "T1" then
    return "Reason: Halt News Pending (T1)"
  end
  if value == "T2" then
    return "Reason: Halt News Disseminated (T2)"
  end
  if value == "T5" then
    return "Reason: Single Stock Trading Pause In Effect (T5)"
  end
  if value == "T6" then
    return "Reason: Regulatory Halt Extraordinary Market Activity (T6)"
  end
  if value == "T8" then
    return "Reason: Halt Etf (T8)"
  end
  if value == "T12" then
    return "Reason: Trading Halted For Information Requested By Listing Market (T12)"
  end
  if value == "H4" then
    return "Reason: Halt Non Compliance (H4)"
  end
  if value == "H9" then
    return "Reason: Halt Filings Not Current (H9)"
  end
  if value == "H10" then
    return "Reason: Halt Sec Trading Suspension (H10)"
  end
  if value == "H11" then
    return "Reason: Halt Regulatory Concern (H11)"
  end
  if value == "O1" then
    return "Reason: Operations Halt Contact Market Operations (O1)"
  end
  if value == "LUDP" then
    return "Reason: Volatility Trading Pause (LUDP)"
  end
  if value == "LUDS" then
    return "Reason: Volatility Trading Pause Straddle Condition (LUDS)"
  end
  if value == "MWC1" then
    return "Reason: Market Wide Circuit Breaker Halt Level 1 (MWC1)"
  end
  if value == "MWC2" then
    return "Reason: Market Wide Circuit Breaker Halt Level 2 (MWC2)"
  end
  if value == "MWC3" then
    return "Reason: Market Wide Circuit Breaker Halt Level 3 (MWC3)"
  end
  if value == "MWC0" then
    return "Reason: Market Wide Circuit Breaker Halt Carry Over From Previous Day (MWC0)"
  end
  if value == "IPO1" then
    return "Reason: Ipo Issue Not Yet Trading (IPO1)"
  end
  if value == "M1" then
    return "Reason: Corporate Action (M1)"
  end
  if value == "M2" then
    return "Reason: Quotation Not Available (M2)"
  end
  if value == "T3" then
    return "Reason: News And Resumption Times (T3)"
  end
  if value == "T7" then
    return "Reason: Single Stock Trading Pause Quotation Only Period (T7)"
  end
  if value == "R4" then
    return "Reason: Qualifications Issues Reviewed Resolved Quotations Trading To Resume (R4)"
  end
  if value == "R9" then
    return "Reason: Filing Requirements Satisfied Resolved Quotations Trading To Resume (R9)"
  end
  if value == "C3" then
    return "Reason: Issuer News Not Forthcoming Quotations Trading To Resume (C3)"
  end
  if value == "C4" then
    return "Reason: Qualifications Halt Ended Maintenance Requirements Met Resume (C4)"
  end
  if value == "C9" then
    return "Reason: Qualifications Halt Concluded Filings Met Quotes Trades To Resume (C9)"
  end
  if value == "C11" then
    return "Reason: Trade Halt Concluded By Other Regulatory Auth Quotes Trades Resume (C11)"
  end
  if value == "MWCQ" then
    return "Reason: Market Wide Circuit Breaker Resumption (MWCQ)"
  end
  if value == "R1" then
    return "Reason: New Issue Available (R1)"
  end
  if value == "R2" then
    return "Reason: Issue Available (R2)"
  end
  if value == "IPOQ" then
    return "Reason: Ipo Security Released For Quotation Nasdaq Securities Only (IPOQ)"
  end
  if value == "IPOE" then
    return "Reason: Ipo Security Positioning Window Extension Nasdaq Securities Only (IPOE)"
  end
  if value == "" then
    return "Reason: Reason Not Available (<whitespace>)"
  end

  return "Reason: Unknown("..value..")"
end

-- Dissect: Reason
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.reason.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.reason.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reg Sho Action: Denotes the Reg SHO Short Sale Price Test Restriction status for the issue at the
-- time of the message dissemination.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.reg_sho_action = {}

-- Size: Reg Sho Action
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.reg_sho_action.size = 1

-- Parse: Reg Sho Action
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.reg_sho_action.parse = TvbRange.string

-- Display: Reg Sho Action
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.reg_sho_action.labels = {
  ["0"] = "Reg Sho Action: No Price Test (0)",
  ["1"] = "Reg Sho Action: Restriction In Effect (1)",
  ["2"] = "Reg Sho Action: Restriction Remains (2)",
}

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.reg_sho_action.display = function(value)
  return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.reg_sho_action.labels[value] or "Reg Sho Action: Unknown("..value..")"
end

-- Dissect: Reg Sho Action
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.reg_sho_action.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.reg_sho_action.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.reg_sho_action.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.reg_sho_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.reg_sho_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Size: Denotes the number of shares that represent a round lot for the issue.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.round_lot_size = {}

-- Size: Round Lot Size
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.round_lot_size.size = 4

-- Parse: Round Lot Size
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.round_lot_size.parse = TvbRange.uint

-- Display: Round Lot Size
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.round_lot_size.display = function(value)
  return "Round Lot Size: "..value
end

-- Dissect: Round Lot Size
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.round_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.round_lot_size.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.round_lot_size.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.round_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.round_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lots Only: Indicates if Nasdaq system limits order entry for issue.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.round_lots_only = {}

-- Size: Round Lots Only
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.round_lots_only.size = 1

-- Parse: Round Lots Only
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.round_lots_only.parse = TvbRange.string

-- Display: Round Lots Only
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.round_lots_only.labels = {
  ["Y"] = "Round Lots Only: Round Lots Only (Y)",
  ["N"] = "Round Lots Only: No Restrictions (N)",
}

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.round_lots_only.display = function(value)
  return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.round_lots_only.labels[value] or "Round Lots Only: Unknown("..value..")"
end

-- Dissect: Round Lots Only
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.round_lots_only.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.round_lots_only.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.round_lots_only.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.round_lots_only.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.round_lots_only, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Class: Indicates the primary listing market for the issue.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.security_class = {}

-- Size: Security Class
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.security_class.size = 1

-- Parse: Security Class
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.security_class.parse = TvbRange.string

-- Display: Security Class
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.security_class.labels = {
  ["Q"] = "Security Class: Nasdaq (Q)",
  ["N"] = "Security Class: Nyse (N)",
  ["A"] = "Security Class: Nyse American (A)",
  ["P"] = "Security Class: Nyse Arca (P)",
  ["Z"] = "Security Class: Bats (Z)",
  ["V"] = "Security Class: Iex (V)",
}

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.security_class.display = function(value)
  return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.security_class.labels[value] or "Security Class: Unknown("..value..")"
end

-- Dissect: Security Class
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.security_class.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.security_class.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.security_class.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.security_class.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.security_class, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of the first message to follow this header

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.sequence_number = {}

-- Size: Sequence Number
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.sequence_number.size = 8

-- Parse: Sequence Number
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.sequence_number.parse = TvbRange.uint64

-- Display: Sequence Number
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.sequence_number.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.sequence_number.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session: Identity of the multicast session

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.session = {}

-- Size: Session
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.session.size = 10

-- Display: Session
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.session.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Session: No Value"
  end

  return "Session: "..value
end

-- Dissect: Session
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.session.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Type: Sale Condition Modifier Level 1, used for Settlement Type information

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.settlement_type = {}

-- Size: Settlement Type
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.settlement_type.size = 1

-- Parse: Settlement Type
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.settlement_type.parse = TvbRange.string

-- Display: Settlement Type
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.settlement_type.labels = {
  ["@"] = "Settlement Type: Regular Settlement (@)",
  ["C"] = "Settlement Type: Cash Settlement (C)",
  ["N"] = "Settlement Type: Next Day Settlement (N)",
  ["R"] = "Settlement Type: Seller Settlement (R)",
}

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.settlement_type.display = function(value)
  return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.settlement_type.labels[value] or "Settlement Type: Unknown("..value..")"
end

-- Dissect: Settlement Type
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.settlement_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.settlement_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.settlement_type.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.settlement_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.settlement_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Short Sale Threshold Indicator: Indicates if a security is subject to mandatory close-out of
-- short sales under SEC Rule 203(b)(3).

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.short_sale_threshold_indicator = {}

-- Size: Short Sale Threshold Indicator
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.short_sale_threshold_indicator.size = 1

-- Parse: Short Sale Threshold Indicator
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.short_sale_threshold_indicator.parse = TvbRange.string

-- Display: Short Sale Threshold Indicator
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.short_sale_threshold_indicator.display = function(value)
  if value == "Y" then
    return "Short Sale Threshold Indicator: Restricted (Y)"
  end
  if value == "N" then
    return "Short Sale Threshold Indicator: Not Restricted (N)"
  end
  if value == " " then
    return "Short Sale Threshold Indicator: Not Available (<whitespace>)"
  end

  return "Short Sale Threshold Indicator: Unknown("..value..")"
end

-- Dissect: Short Sale Threshold Indicator
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.short_sale_threshold_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.short_sale_threshold_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.short_sale_threshold_indicator.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.short_sale_threshold_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.short_sale_threshold_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Special Sale Condition: Sale Condition Modifier Level 4, used for special sale condition codes

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.special_sale_condition = {}

-- Size: Special Sale Condition
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.special_sale_condition.size = 1

-- Parse: Special Sale Condition
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.special_sale_condition.parse = TvbRange.string

-- Display: Special Sale Condition
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.special_sale_condition.display = function(value)
  if value == "A" then
    return "Special Sale Condition: Acquisition (A)"
  end
  if value == "B" then
    return "Special Sale Condition: Bunched (B)"
  end
  if value == "D" then
    return "Special Sale Condition: Distribution (D)"
  end
  if value == "H" then
    return "Special Sale Condition: Price Variation Transaction (H)"
  end
  if value == "M" then
    return "Special Sale Condition: Official Close Price (M)"
  end
  if value == "P" then
    return "Special Sale Condition: Prior Reference Price (P)"
  end
  if value == "Q" then
    return "Special Sale Condition: Official Opening Price (Q)"
  end
  if value == "S" then
    return "Special Sale Condition: Split Trade (S)"
  end
  if value == "V" then
    return "Special Sale Condition: Contingent Trade (V)"
  end
  if value == "W" then
    return "Special Sale Condition: Average Price Trade (W)"
  end
  if value == "X" then
    return "Special Sale Condition: Cross Trade (X)"
  end
  if value == "o" then
    return "Special Sale Condition: Odd Lot Execution (o)"
  end
  if value == "x" then
    return "Special Sale Condition: Odd Lot Cross Execution (x)"
  end
  if value == " " then
    return "Special Sale Condition: Not Applicable (<whitespace>)"
  end

  return "Special Sale Condition: Unknown("..value..")"
end

-- Dissect: Special Sale Condition
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.special_sale_condition.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.special_sale_condition.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.special_sale_condition.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.special_sale_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.special_sale_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stock: Denotes the security symbol for the issue in Nasdaq execution system.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.stock = {}

-- Size: Stock
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.stock.size = 8

-- Display: Stock
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.stock.display = function(value)
  return "Stock: "..value
end

-- Dissect: Stock
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.stock.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.stock.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.stock.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.stock, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Number of nanoseconds past midnight

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.timestamp = {}

-- Size: Timestamp
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.timestamp.size = 6

-- Parse: Timestamp
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.timestamp.parse = TvbRange.uint64

-- Display: Timestamp
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.timestamp.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.timestamp_format == 0 then
    return "Timestamp: "..value
  end

  -- Parse nanoseconds since midnight
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  -- Full datetime mode (the day the frame that carried it settled on)
  if nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Timestamp: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%09d", nanoseconds).." America/New York"
      end

      local format = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", nanoseconds)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", nanoseconds)
end

-- Dissect: Timestamp
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.timestamp.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.timestamp.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.timestamp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tracking Number: Internal tracking number

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.tracking_number = {}

-- Size: Tracking Number
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.tracking_number.size = 2

-- Parse: Tracking Number
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.tracking_number.parse = TvbRange.uint

-- Display: Tracking Number
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.tracking_number.display = function(value)
  return "Tracking Number: "..value
end

-- Dissect: Tracking Number
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.tracking_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.tracking_number.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.tracking_number.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.tracking_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.tracking_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Control Number: Indicates the source's internal control number associated with the given
-- trade transaction.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_control_number = {}

-- Size: Trade Control Number
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_control_number.size = 10

-- Display: Trade Control Number
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_control_number.display = function(value)
  return "Trade Control Number: "..value
end

-- Dissect: Trade Control Number
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_control_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_control_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_control_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.trade_control_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Price: Denotes the report price on the trade transaction.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_price = {}

-- Size: Trade Price
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_price.size = 4

-- Parse: Trade Price
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_price.parse = TvbRange.uint

-- Display: Trade Price
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_price.display = function(value)
  return "Trade Price: "..value
end

-- Translate: Trade Price
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Trade Price
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_price.parse(range)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_price.translate(raw)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Price Long: The price associated with the trade transaction being reported.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_price_long = {}

-- Size: Trade Price Long
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_price_long.size = 8

-- Parse: Trade Price Long
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_price_long.parse = TvbRange.uint64

-- Display: Trade Price Long
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_price_long.display = function(value)
  return "Trade Price Long: "..value
end

-- Translate: Trade Price Long
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_price_long.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Trade Price Long
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_price_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_price_long.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_price_long.parse(range)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_price_long.translate(raw)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.trade_price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Size: Indicates the reported number of shares on the trade transaction.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_size = {}

-- Size: Trade Size
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_size.size = 4

-- Parse: Trade Size
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_size.parse = TvbRange.uint

-- Display: Trade Size
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_size.display = function(value)
  return "Trade Size: "..value
end

-- Dissect: Trade Size
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_size.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_size.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.trade_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Through Exemption: Sale Condition Modifier Level 2, used for SEC Regulation NMS Trade
-- Through Exemption Codes

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_through_exemption = {}

-- Size: Trade Through Exemption
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_through_exemption.size = 1

-- Parse: Trade Through Exemption
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_through_exemption.parse = TvbRange.string

-- Display: Trade Through Exemption
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_through_exemption.display = function(value)
  if value == "F" then
    return "Trade Through Exemption: Intermarket Sweep (F)"
  end
  if value == "O" then
    return "Trade Through Exemption: Opening Print (O)"
  end
  if value == "4" then
    return "Trade Through Exemption: Derivative Priced (4)"
  end
  if value == "5" then
    return "Trade Through Exemption: Re Opening Print (5)"
  end
  if value == "6" then
    return "Trade Through Exemption: Closing Print (6)"
  end
  if value == "7" then
    return "Trade Through Exemption: Qualified Contingent Trade (7)"
  end
  if value == " " then
    return "Trade Through Exemption: Not Applicable (<whitespace>)"
  end

  return "Trade Through Exemption: Unknown("..value..")"
end

-- Dissect: Trade Through Exemption
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_through_exemption.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_through_exemption.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_through_exemption.parse(range)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_through_exemption.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.trade_through_exemption, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nasdaq NsmEquities LastSaleTrfTradesFilterView Itch 3.0.2024
-----------------------------------------------------------------------

-- ***********************************************************************
-- Operational Halt Message: An Operational Halt means that there has been an interruption of
-- service on the identified security impacting only the designated Market Center.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.operational_halt_message = {}

-- Size: Operational Halt Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.operational_halt_message.size =
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.stock.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_code.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.operational_halt_action.size

-- Display: Operational Halt Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.operational_halt_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Operational Halt Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.operational_halt_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.stock.dissect(buffer, index, packet, parent)

  -- Market Code: Alpha
  index, market_code = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_code.dissect(buffer, index, packet, parent)

  -- Operational Halt Action: Alpha
  index, operational_halt_action = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.operational_halt_action.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Operational Halt Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.operational_halt_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.operational_halt_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.operational_halt_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.operational_halt_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.operational_halt_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ipo Quoting Period Update Message: Indicates the anticipated IPO quotation release time of a
-- security.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_quoting_period_update_message = {}

-- Size: Ipo Quoting Period Update Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_quoting_period_update_message.size =
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.stock.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_quotation_release_time.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_quotation_release_qualifier.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_price.size

-- Display: Ipo Quoting Period Update Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_quoting_period_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ipo Quoting Period Update Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_quoting_period_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.stock.dissect(buffer, index, packet, parent)

  -- Ipo Quotation Release Time: Integer
  index, ipo_quotation_release_time = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_quotation_release_time.dissect(buffer, index, packet, parent)

  -- Ipo Quotation Release Qualifier: Alphanumeric
  index, ipo_quotation_release_qualifier = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_quotation_release_qualifier.dissect(buffer, index, packet, parent)

  -- Ipo Price: Price (4)
  index, ipo_price = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ipo Quoting Period Update Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_quoting_period_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.ipo_quoting_period_update_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_quoting_period_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_quoting_period_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_quoting_period_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mwcb Status Message: Informs data recipients when a MWCB has breached one of the established
-- levels.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.mwcb_status_message = {}

-- Size: Mwcb Status Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.mwcb_status_message.size =
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.breached_level.size

-- Display: Mwcb Status Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.mwcb_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mwcb Status Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.mwcb_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Breached Level: Alphanumeric
  index, breached_level = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.breached_level.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mwcb Status Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.mwcb_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.mwcb_status_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.mwcb_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.mwcb_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.mwcb_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mwcb Decline Level Message: Informs data recipients what the daily MWCB breach points are set to
-- for the current trading day.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.mwcb_decline_level_message = {}

-- Size: Mwcb Decline Level Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.mwcb_decline_level_message.size =
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.level_1.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.level_2.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.level_3.size

-- Display: Mwcb Decline Level Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.mwcb_decline_level_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mwcb Decline Level Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.mwcb_decline_level_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Level 1: Price (8)
  index, level_1 = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.level_1.dissect(buffer, index, packet, parent)

  -- Level 2: Price (8)
  index, level_2 = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.level_2.dissect(buffer, index, packet, parent)

  -- Level 3: Price (8)
  index, level_3 = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.level_3.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mwcb Decline Level Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.mwcb_decline_level_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.mwcb_decline_level_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.mwcb_decline_level_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.mwcb_decline_level_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.mwcb_decline_level_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Long Form Adjusted Closing Price Message: At the start of each trading day, Nasdaq disseminates
-- the adjusted closing price for all active symbols in the Nasdaq system, only for securities that
-- have exceeded the upper limit of a 4-byte price.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.long_form_adjusted_closing_price_message = {}

-- Size: Long Form Adjusted Closing Price Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.long_form_adjusted_closing_price_message.size =
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_symbol.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.security_class.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.adjusted_closing_price_long.size

-- Display: Long Form Adjusted Closing Price Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.long_form_adjusted_closing_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Form Adjusted Closing Price Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.long_form_adjusted_closing_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Issue Symbol: Alphanumeric
  index, issue_symbol = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_symbol.dissect(buffer, index, packet, parent)

  -- Security Class: Alphanumeric
  index, security_class = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.security_class.dissect(buffer, index, packet, parent)

  -- Adjusted Closing Price Long: Price (4)
  index, adjusted_closing_price_long = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.adjusted_closing_price_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Long Form Adjusted Closing Price Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.long_form_adjusted_closing_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.long_form_adjusted_closing_price_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.long_form_adjusted_closing_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.long_form_adjusted_closing_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.long_form_adjusted_closing_price_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Adjusted Closing Price Message: At the start of each trading day, Nasdaq disseminates the
-- adjusted closing price for all active symbols in the Nasdaq system.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.adjusted_closing_price_message = {}

-- Size: Adjusted Closing Price Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.adjusted_closing_price_message.size =
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.stock.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.security_class.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.adjusted_closing_price.size

-- Display: Adjusted Closing Price Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.adjusted_closing_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Adjusted Closing Price Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.adjusted_closing_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.stock.dissect(buffer, index, packet, parent)

  -- Security Class: Alphanumeric
  index, security_class = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.security_class.dissect(buffer, index, packet, parent)

  -- Adjusted Closing Price: Price (4)
  index, adjusted_closing_price = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.adjusted_closing_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Adjusted Closing Price Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.adjusted_closing_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.adjusted_closing_price_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.adjusted_closing_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.adjusted_closing_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.adjusted_closing_price_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Stock Directory Message: At the start of each trading day, Nasdaq disseminates stock directory
-- messages for all active symbols in the Nasdaq system.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.stock_directory_message = {}

-- Size: Stock Directory Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.stock_directory_message.size =
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.stock.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_category.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.financial_status_indicator.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.round_lot_size.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.round_lots_only.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_classification.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_sub_type.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.authenticity.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.short_sale_threshold_indicator.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_flag.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.luld_reference_price_tier.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.etp_flag.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.etp_leverage_factor.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.inverse_indicator.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.bloomberg_id.size

-- Display: Stock Directory Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.stock_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stock Directory Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.stock_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.stock.dissect(buffer, index, packet, parent)

  -- Market Category: Alphanumeric
  index, market_category = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_category.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Alphanumeric
  index, financial_status_indicator = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Round Lot Size: Integer
  index, round_lot_size = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.round_lot_size.dissect(buffer, index, packet, parent)

  -- Round Lots Only: Alphanumeric
  index, round_lots_only = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.round_lots_only.dissect(buffer, index, packet, parent)

  -- Issue Classification: Alphanumeric
  index, issue_classification = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_classification.dissect(buffer, index, packet, parent)

  -- Issue Sub Type: Alphanumeric
  index, issue_sub_type = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_sub_type.dissect(buffer, index, packet, parent)

  -- Authenticity: Alphanumeric
  index, authenticity = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.authenticity.dissect(buffer, index, packet, parent)

  -- Short Sale Threshold Indicator: Alphanumeric
  index, short_sale_threshold_indicator = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.short_sale_threshold_indicator.dissect(buffer, index, packet, parent)

  -- Ipo Flag: Alphanumeric
  index, ipo_flag = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_flag.dissect(buffer, index, packet, parent)

  -- Luld Reference Price Tier: Alphanumeric
  index, luld_reference_price_tier = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.luld_reference_price_tier.dissect(buffer, index, packet, parent)

  -- Etp Flag: Alphanumeric
  index, etp_flag = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.etp_flag.dissect(buffer, index, packet, parent)

  -- Etp Leverage Factor: Integer
  index, etp_leverage_factor = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.etp_leverage_factor.dissect(buffer, index, packet, parent)

  -- Inverse Indicator: Alphanumeric
  index, inverse_indicator = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.inverse_indicator.dissect(buffer, index, packet, parent)

  -- Bloomberg Id: Alphanumeric
  index, bloomberg_id = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.bloomberg_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stock Directory Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.stock_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.stock_directory_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.stock_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.stock_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.stock_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reg Sho Short Sale Price Test Restricted Indicator Message: Nasdaq processes orders based on the
-- most recent Reg SHO Restriction status value.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.reg_sho_short_sale_price_test_restricted_indicator_message = {}

-- Size: Reg Sho Short Sale Price Test Restricted Indicator Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.reg_sho_short_sale_price_test_restricted_indicator_message.size =
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.stock.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.reg_sho_action.size

-- Display: Reg Sho Short Sale Price Test Restricted Indicator Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.reg_sho_short_sale_price_test_restricted_indicator_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reg Sho Short Sale Price Test Restricted Indicator Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.reg_sho_short_sale_price_test_restricted_indicator_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.stock.dissect(buffer, index, packet, parent)

  -- Reg Sho Action: Alphanumeric
  index, reg_sho_action = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.reg_sho_action.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reg Sho Short Sale Price Test Restricted Indicator Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.reg_sho_short_sale_price_test_restricted_indicator_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.reg_sho_short_sale_price_test_restricted_indicator_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.reg_sho_short_sale_price_test_restricted_indicator_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.reg_sho_short_sale_price_test_restricted_indicator_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.reg_sho_short_sale_price_test_restricted_indicator_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Stock Trading Action Message: Nasdaq uses this administrative message to indicate the current
-- trading status of a security to the trading community.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.stock_trading_action_message = {}

-- Size: Stock Trading Action Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.stock_trading_action_message.size =
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_symbol.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.security_class.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.current_trading_state.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.reason.size

-- Display: Stock Trading Action Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.stock_trading_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stock Trading Action Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.stock_trading_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Issue Symbol: Alphanumeric
  index, issue_symbol = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_symbol.dissect(buffer, index, packet, parent)

  -- Security Class: Alphanumeric
  index, security_class = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.security_class.dissect(buffer, index, packet, parent)

  -- Current Trading State: Alphanumeric
  index, current_trading_state = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.current_trading_state.dissect(buffer, index, packet, parent)

  -- Reason: Alphanumeric
  index, reason = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stock Trading Action Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.stock_trading_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.stock_trading_action_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.stock_trading_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.stock_trading_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.stock_trading_action_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Corrected Sale Condition Modifier: The sale condition modifiers associated with the corrected
-- trade transaction

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_sale_condition_modifier = {}

-- Size: Corrected Sale Condition Modifier
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_sale_condition_modifier.size =
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_settlement_type.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_through_exemption.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_extended_hours_or_sold_code.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_special_sale_condition.size

-- Display: Corrected Sale Condition Modifier
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_sale_condition_modifier.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Corrected Sale Condition Modifier
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_sale_condition_modifier.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Corrected Settlement Type: Alphanumeric
  index, corrected_settlement_type = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_settlement_type.dissect(buffer, index, packet, parent)

  -- Corrected Trade Through Exemption: Alphanumeric
  index, corrected_trade_through_exemption = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_through_exemption.dissect(buffer, index, packet, parent)

  -- Corrected Extended Hours Or Sold Code: Alphanumeric
  index, corrected_extended_hours_or_sold_code = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_extended_hours_or_sold_code.dissect(buffer, index, packet, parent)

  -- Corrected Special Sale Condition: Alphanumeric
  index, corrected_special_sale_condition = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_special_sale_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Corrected Sale Condition Modifier
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_sale_condition_modifier.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.corrected_sale_condition_modifier, buffer(offset, 0))
    local index = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_sale_condition_modifier.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_sale_condition_modifier.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_sale_condition_modifier.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Original Sale Condition Modifier: The sale condition modifiers as reported on the original trade
-- transaction

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_sale_condition_modifier = {}

-- Size: Original Sale Condition Modifier
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_sale_condition_modifier.size =
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_settlement_type.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_through_exemption.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_extended_hours_or_sold_code.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_special_sale_condition.size

-- Display: Original Sale Condition Modifier
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_sale_condition_modifier.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Original Sale Condition Modifier
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_sale_condition_modifier.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Original Settlement Type: Alphanumeric
  index, original_settlement_type = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_settlement_type.dissect(buffer, index, packet, parent)

  -- Original Trade Through Exemption: Alphanumeric
  index, original_trade_through_exemption = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_through_exemption.dissect(buffer, index, packet, parent)

  -- Original Extended Hours Or Sold Code: Alphanumeric
  index, original_extended_hours_or_sold_code = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_extended_hours_or_sold_code.dissect(buffer, index, packet, parent)

  -- Original Special Sale Condition: Alphanumeric
  index, original_special_sale_condition = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_special_sale_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Original Sale Condition Modifier
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_sale_condition_modifier.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.original_sale_condition_modifier, buffer(offset, 0))
    local index = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_sale_condition_modifier.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_sale_condition_modifier.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_sale_condition_modifier.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Next Shares Trade Correction Message: The following message is used in the event that a TRF trade
-- transaction for an NextShares is corrected on the same business day that it is reported.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.next_shares_trade_correction_message = {}

-- Size: Next Shares Trade Correction Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.next_shares_trade_correction_message.size =
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_center_identifier.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_symbol.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.security_class.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_control_number.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_price.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_nav_premium_discount_amount.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_size.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_sale_condition_modifier.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_control_number.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_price.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_nav_premium_discount_amount.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_size.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_sale_condition_modifier.size

-- Display: Next Shares Trade Correction Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.next_shares_trade_correction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Next Shares Trade Correction Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.next_shares_trade_correction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Center Identifier: Alphanumeric
  index, market_center_identifier = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_center_identifier.dissect(buffer, index, packet, parent)

  -- Issue Symbol: Alphanumeric
  index, issue_symbol = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_symbol.dissect(buffer, index, packet, parent)

  -- Security Class: Alphanumeric
  index, security_class = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.security_class.dissect(buffer, index, packet, parent)

  -- Original Trade Control Number: Alphanumeric
  index, original_trade_control_number = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_control_number.dissect(buffer, index, packet, parent)

  -- Original Trade Price: Price (4)
  index, original_trade_price = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_price.dissect(buffer, index, packet, parent)

  -- Original Nav Premium Discount Amount: Signed Price (4)
  index, original_nav_premium_discount_amount = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_nav_premium_discount_amount.dissect(buffer, index, packet, parent)

  -- Original Trade Size: Integer
  index, original_trade_size = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_size.dissect(buffer, index, packet, parent)

  -- Original Sale Condition Modifier: Struct of 4 fields
  index, original_sale_condition_modifier = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_sale_condition_modifier.dissect(buffer, index, packet, parent)

  -- Corrected Trade Control Number: Alphanumeric
  index, corrected_trade_control_number = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_control_number.dissect(buffer, index, packet, parent)

  -- Corrected Trade Price: Price (4)
  index, corrected_trade_price = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_price.dissect(buffer, index, packet, parent)

  -- Corrected Nav Premium Discount Amount: Signed Price (4)
  index, corrected_nav_premium_discount_amount = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_nav_premium_discount_amount.dissect(buffer, index, packet, parent)

  -- Corrected Trade Size: Integer
  index, corrected_trade_size = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_size.dissect(buffer, index, packet, parent)

  -- Corrected Sale Condition Modifier: Struct of 4 fields
  index, corrected_sale_condition_modifier = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_sale_condition_modifier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Next Shares Trade Correction Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.next_shares_trade_correction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.next_shares_trade_correction_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.next_shares_trade_correction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.next_shares_trade_correction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.next_shares_trade_correction_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Long Form Trade Correction Message: The following message is used in the event that a Nasdaq
-- trade transaction is corrected on the same business day that it is reported, only for trades that
-- have exceeded the upper limit of a 4-byte price.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.long_form_trade_correction_message = {}

-- Size: Long Form Trade Correction Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.long_form_trade_correction_message.size =
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.originating_market_center_identifier.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_symbol.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.security_class.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_control_number.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_price_long.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_size.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_sale_condition_modifier.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_control_number.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_price_long.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_size.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_sale_condition_modifier.size

-- Display: Long Form Trade Correction Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.long_form_trade_correction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Form Trade Correction Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.long_form_trade_correction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Originating Market Center Identifier: Alphanumeric
  index, originating_market_center_identifier = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.originating_market_center_identifier.dissect(buffer, index, packet, parent)

  -- Issue Symbol: Alphanumeric
  index, issue_symbol = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_symbol.dissect(buffer, index, packet, parent)

  -- Security Class: Alphanumeric
  index, security_class = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.security_class.dissect(buffer, index, packet, parent)

  -- Original Trade Control Number: Alphanumeric
  index, original_trade_control_number = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_control_number.dissect(buffer, index, packet, parent)

  -- Original Trade Price Long: Price (4)
  index, original_trade_price_long = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_price_long.dissect(buffer, index, packet, parent)

  -- Original Trade Size: Integer
  index, original_trade_size = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_size.dissect(buffer, index, packet, parent)

  -- Original Sale Condition Modifier: Struct of 4 fields
  index, original_sale_condition_modifier = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_sale_condition_modifier.dissect(buffer, index, packet, parent)

  -- Corrected Trade Control Number: Alphanumeric
  index, corrected_trade_control_number = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_control_number.dissect(buffer, index, packet, parent)

  -- Corrected Trade Price Long: Price (4)
  index, corrected_trade_price_long = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_price_long.dissect(buffer, index, packet, parent)

  -- Corrected Trade Size: Integer
  index, corrected_trade_size = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_size.dissect(buffer, index, packet, parent)

  -- Corrected Sale Condition Modifier: Struct of 4 fields
  index, corrected_sale_condition_modifier = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_sale_condition_modifier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Long Form Trade Correction Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.long_form_trade_correction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.long_form_trade_correction_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.long_form_trade_correction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.long_form_trade_correction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.long_form_trade_correction_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Correction Message: The following message is used in the event that a TRF trade transaction
-- is corrected on the same business day that it is reported.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_correction_message = {}

-- Size: Trade Correction Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_correction_message.size =
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_center_identifier.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_symbol.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.security_class.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_control_number.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_price.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_size.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_sale_condition_modifier.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_control_number.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_price.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_size.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_sale_condition_modifier.size

-- Display: Trade Correction Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_correction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Correction Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_correction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Center Identifier: Alphanumeric
  index, market_center_identifier = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_center_identifier.dissect(buffer, index, packet, parent)

  -- Issue Symbol: Alphanumeric
  index, issue_symbol = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_symbol.dissect(buffer, index, packet, parent)

  -- Security Class: Alphanumeric
  index, security_class = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.security_class.dissect(buffer, index, packet, parent)

  -- Original Trade Control Number: Alphanumeric
  index, original_trade_control_number = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_control_number.dissect(buffer, index, packet, parent)

  -- Original Trade Price: Price (4)
  index, original_trade_price = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_price.dissect(buffer, index, packet, parent)

  -- Original Trade Size: Integer
  index, original_trade_size = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_size.dissect(buffer, index, packet, parent)

  -- Original Sale Condition Modifier: Struct of 4 fields
  index, original_sale_condition_modifier = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_sale_condition_modifier.dissect(buffer, index, packet, parent)

  -- Corrected Trade Control Number: Alphanumeric
  index, corrected_trade_control_number = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_control_number.dissect(buffer, index, packet, parent)

  -- Corrected Trade Price: Price (4)
  index, corrected_trade_price = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_price.dissect(buffer, index, packet, parent)

  -- Corrected Trade Size: Integer
  index, corrected_trade_size = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_trade_size.dissect(buffer, index, packet, parent)

  -- Corrected Sale Condition Modifier: Struct of 4 fields
  index, corrected_sale_condition_modifier = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.corrected_sale_condition_modifier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Correction Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_correction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.trade_correction_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_correction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_correction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_correction_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Next Shares Trade Cancel Error Message: The following message is used in the event that a Nasdaq
-- or TRF trade transaction for an NextShares is cancelled on the same business day that it is
-- reported.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.next_shares_trade_cancel_error_message = {}

-- Size: Next Shares Trade Cancel Error Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.next_shares_trade_cancel_error_message.size =
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_center_identifier.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_symbol.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.security_class.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_control_number.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_price.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_nav_premium_discount_amount.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_size.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_sale_condition_modifier.size

-- Display: Next Shares Trade Cancel Error Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.next_shares_trade_cancel_error_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Next Shares Trade Cancel Error Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.next_shares_trade_cancel_error_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Center Identifier: Alphanumeric
  index, market_center_identifier = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_center_identifier.dissect(buffer, index, packet, parent)

  -- Issue Symbol: Alphanumeric
  index, issue_symbol = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_symbol.dissect(buffer, index, packet, parent)

  -- Security Class: Alphanumeric
  index, security_class = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.security_class.dissect(buffer, index, packet, parent)

  -- Original Trade Control Number: Alphanumeric
  index, original_trade_control_number = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_control_number.dissect(buffer, index, packet, parent)

  -- Original Trade Price: Price (4)
  index, original_trade_price = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_price.dissect(buffer, index, packet, parent)

  -- Original Nav Premium Discount Amount: Signed Price (4)
  index, original_nav_premium_discount_amount = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_nav_premium_discount_amount.dissect(buffer, index, packet, parent)

  -- Original Trade Size: Integer
  index, original_trade_size = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_size.dissect(buffer, index, packet, parent)

  -- Original Sale Condition Modifier: Struct of 4 fields
  index, original_sale_condition_modifier = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_sale_condition_modifier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Next Shares Trade Cancel Error Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.next_shares_trade_cancel_error_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.next_shares_trade_cancel_error_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.next_shares_trade_cancel_error_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.next_shares_trade_cancel_error_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.next_shares_trade_cancel_error_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Long Form Trade Cancel Error Message: The following message is used in the event that a Nasdaq
-- trade transaction, exceeding the upper limit of a 4-byte price, is cancelled on the same business
-- day that it is reported.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.long_form_trade_cancel_error_message = {}

-- Size: Long Form Trade Cancel Error Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.long_form_trade_cancel_error_message.size =
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.originating_market_center_identifier.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_symbol.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.security_class.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_control_number.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_price_long.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_size.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_sale_condition_modifier.size

-- Display: Long Form Trade Cancel Error Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.long_form_trade_cancel_error_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Form Trade Cancel Error Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.long_form_trade_cancel_error_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Originating Market Center Identifier: Alphanumeric
  index, originating_market_center_identifier = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.originating_market_center_identifier.dissect(buffer, index, packet, parent)

  -- Issue Symbol: Alphanumeric
  index, issue_symbol = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_symbol.dissect(buffer, index, packet, parent)

  -- Security Class: Alphanumeric
  index, security_class = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.security_class.dissect(buffer, index, packet, parent)

  -- Original Trade Control Number: Alphanumeric
  index, original_trade_control_number = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_control_number.dissect(buffer, index, packet, parent)

  -- Original Trade Price Long: Price (4)
  index, original_trade_price_long = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_price_long.dissect(buffer, index, packet, parent)

  -- Original Trade Size: Integer
  index, original_trade_size = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_size.dissect(buffer, index, packet, parent)

  -- Original Sale Condition Modifier: Struct of 4 fields
  index, original_sale_condition_modifier = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_sale_condition_modifier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Long Form Trade Cancel Error Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.long_form_trade_cancel_error_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.long_form_trade_cancel_error_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.long_form_trade_cancel_error_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.long_form_trade_cancel_error_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.long_form_trade_cancel_error_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Cancel Error Message: The following message is used in the event that a Nasdaq or TRF trade
-- transaction is cancelled on the same business day that it is reported.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_cancel_error_message = {}

-- Size: Trade Cancel Error Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_cancel_error_message.size =
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_center_identifier.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_symbol.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.security_class.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_control_number.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_price.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_size.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_sale_condition_modifier.size

-- Display: Trade Cancel Error Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_cancel_error_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Cancel Error Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_cancel_error_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Center Identifier: Alphanumeric
  index, market_center_identifier = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_center_identifier.dissect(buffer, index, packet, parent)

  -- Issue Symbol: Alphanumeric
  index, issue_symbol = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_symbol.dissect(buffer, index, packet, parent)

  -- Security Class: Alphanumeric
  index, security_class = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.security_class.dissect(buffer, index, packet, parent)

  -- Original Trade Control Number: Alphanumeric
  index, original_trade_control_number = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_control_number.dissect(buffer, index, packet, parent)

  -- Original Trade Price: Price (4)
  index, original_trade_price = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_price.dissect(buffer, index, packet, parent)

  -- Original Trade Size: Integer
  index, original_trade_size = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_trade_size.dissect(buffer, index, packet, parent)

  -- Original Sale Condition Modifier: Struct of 4 fields
  index, original_sale_condition_modifier = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.original_sale_condition_modifier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Cancel Error Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_cancel_error_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.trade_cancel_error_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_cancel_error_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_cancel_error_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_cancel_error_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sale Condition Modifier: Sale condition modifier consists of four levels

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.sale_condition_modifier = {}

-- Size: Sale Condition Modifier
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.sale_condition_modifier.size =
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.settlement_type.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_through_exemption.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.extended_hours_or_sold_code.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.special_sale_condition.size

-- Display: Sale Condition Modifier
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.sale_condition_modifier.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sale Condition Modifier
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.sale_condition_modifier.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Settlement Type: Alphanumeric
  index, settlement_type = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.settlement_type.dissect(buffer, index, packet, parent)

  -- Trade Through Exemption: Alphanumeric
  index, trade_through_exemption = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_through_exemption.dissect(buffer, index, packet, parent)

  -- Extended Hours Or Sold Code: Alphanumeric
  index, extended_hours_or_sold_code = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.extended_hours_or_sold_code.dissect(buffer, index, packet, parent)

  -- Special Sale Condition: Alphanumeric
  index, special_sale_condition = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.special_sale_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sale Condition Modifier
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.sale_condition_modifier.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.sale_condition_modifier, buffer(offset, 0))
    local index = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.sale_condition_modifier.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.sale_condition_modifier.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.sale_condition_modifier.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Next Shares Trade Report Message: The following message is used to relay Nasdaq execution system
-- and TRF trade transactions for Exchange Traded Managed Funds (NextShares) that are reported for
-- the current business day.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.next_shares_trade_report_message = {}

-- Size: Next Shares Trade Report Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.next_shares_trade_report_message.size =
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_center_identifier.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.next_shares_symbol.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.security_class.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_control_number.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.proxy_price.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_size.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.nav_premium_discount_amount.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.sale_condition_modifier.size

-- Display: Next Shares Trade Report Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.next_shares_trade_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Next Shares Trade Report Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.next_shares_trade_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Center Identifier: Alphanumeric
  index, market_center_identifier = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_center_identifier.dissect(buffer, index, packet, parent)

  -- Next Shares Symbol: Alphanumeric
  index, next_shares_symbol = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.next_shares_symbol.dissect(buffer, index, packet, parent)

  -- Security Class: Alphanumeric
  index, security_class = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.security_class.dissect(buffer, index, packet, parent)

  -- Trade Control Number: Alphanumeric
  index, trade_control_number = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_control_number.dissect(buffer, index, packet, parent)

  -- Proxy Price: Price (4)
  index, proxy_price = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.proxy_price.dissect(buffer, index, packet, parent)

  -- Trade Size: Integer
  index, trade_size = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_size.dissect(buffer, index, packet, parent)

  -- Nav Premium Discount Amount: Signed Price (4)
  index, nav_premium_discount_amount = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.nav_premium_discount_amount.dissect(buffer, index, packet, parent)

  -- Sale Condition Modifier: Struct of 4 fields
  index, sale_condition_modifier = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.sale_condition_modifier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Next Shares Trade Report Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.next_shares_trade_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.next_shares_trade_report_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.next_shares_trade_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.next_shares_trade_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.next_shares_trade_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Long Form Trade Report Message: The following message is used to relay Nasdaq execution system
-- and TRF trade transactions that are reported for the current business day, for long form trades
-- exceeding the upper limit of a 4-byte price.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.long_form_trade_report_message = {}

-- Size: Long Form Trade Report Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.long_form_trade_report_message.size =
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.originating_market_center_identifier.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_symbol.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.security_class.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_control_number.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_price_long.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_size.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.sale_condition_modifier.size

-- Display: Long Form Trade Report Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.long_form_trade_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Form Trade Report Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.long_form_trade_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Originating Market Center Identifier: Alphanumeric
  index, originating_market_center_identifier = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.originating_market_center_identifier.dissect(buffer, index, packet, parent)

  -- Issue Symbol: Alphanumeric
  index, issue_symbol = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_symbol.dissect(buffer, index, packet, parent)

  -- Security Class: Alphanumeric
  index, security_class = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.security_class.dissect(buffer, index, packet, parent)

  -- Trade Control Number: Alphanumeric
  index, trade_control_number = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_control_number.dissect(buffer, index, packet, parent)

  -- Trade Price Long: Price (4)
  index, trade_price_long = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_price_long.dissect(buffer, index, packet, parent)

  -- Trade Size: Integer
  index, trade_size = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_size.dissect(buffer, index, packet, parent)

  -- Sale Condition Modifier: Struct of 4 fields
  index, sale_condition_modifier = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.sale_condition_modifier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Long Form Trade Report Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.long_form_trade_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.long_form_trade_report_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.long_form_trade_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.long_form_trade_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.long_form_trade_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Report Message: The following message is used to relay Nasdaq execution system and TRF
-- trade transactions that are reported for the current business day. Please note that Nasdaq only
-- reports one-side of a trade execution on the Nasdaq Last Sale (NLS) feed and other data feed
-- products.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_report_message = {}

-- Size: Trade Report Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_report_message.size =
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_center_identifier.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_symbol.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.security_class.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_control_number.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_price.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_size.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.sale_condition_modifier.size

-- Display: Trade Report Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Report Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Center Identifier: Alphanumeric
  index, market_center_identifier = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.market_center_identifier.dissect(buffer, index, packet, parent)

  -- Issue Symbol: Alphanumeric
  index, issue_symbol = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.issue_symbol.dissect(buffer, index, packet, parent)

  -- Security Class: Alphanumeric
  index, security_class = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.security_class.dissect(buffer, index, packet, parent)

  -- Trade Control Number: Alphanumeric
  index, trade_control_number = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_control_number.dissect(buffer, index, packet, parent)

  -- Trade Price: Price (4)
  index, trade_price = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Size: Integer
  index, trade_size = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_size.dissect(buffer, index, packet, parent)

  -- Sale Condition Modifier: Struct of 4 fields
  index, sale_condition_modifier = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.sale_condition_modifier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Report Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.trade_report_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: System Event Messages is used to signal key market or data feed control
-- events.

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.system_event_message = {}

-- Size: System Event Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.system_event_message.size =
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.event_code.size

-- Display: System Event Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Event Code: Alphanumeric
  index, event_code = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.event_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.system_event_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.payload = {}

-- Dispatch: Payload
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.payload.dispatch = {
  ["S"] = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.system_event_message.dissect,
  ["T"] = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_report_message.dissect,
  ["t"] = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.long_form_trade_report_message.dissect,
  ["M"] = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.next_shares_trade_report_message.dissect,
  ["X"] = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_cancel_error_message.dissect,
  ["x"] = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.long_form_trade_cancel_error_message.dissect,
  ["O"] = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.next_shares_trade_cancel_error_message.dissect,
  ["C"] = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.trade_correction_message.dissect,
  ["c"] = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.long_form_trade_correction_message.dissect,
  ["Z"] = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.next_shares_trade_correction_message.dissect,
  ["H"] = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.stock_trading_action_message.dissect,
  ["Y"] = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.reg_sho_short_sale_price_test_restricted_indicator_message.dissect,
  ["R"] = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.stock_directory_message.dissect,
  ["G"] = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.adjusted_closing_price_message.dissect,
  ["g"] = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.long_form_adjusted_closing_price_message.dissect,
  ["V"] = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.mwcb_decline_level_message.dissect,
  ["W"] = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.mwcb_status_message.dissect,
  ["K"] = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.ipo_quoting_period_update_message.dissect,
  ["h"] = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.operational_halt_message.dissect,
}

-- Dissect: Payload
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_header = {}

-- Size: Message Header
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_header.size =
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_length.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.tracking_number.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.timestamp.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_type.size

-- Display: Message Header
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_length.dissect(buffer, index, packet, parent)

  -- Tracking Number: 2 Byte Unsigned Fixed Width Integer
  index, tracking_number = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: 6 Byte Unsigned Fixed Width Integer
  index, timestamp = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.timestamp.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 19 values
  index, message_type = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.message_header, buffer(offset, 0))
    local index = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Itch Message

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message = {}

-- Read runtime size of: Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 2):uint()

  return message_length + 2
end

-- Display: Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.message_sequence_number, UInt64.new(nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 4 fields
  index, message_header = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Payload: Runtime Type with 19 branches
  index = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.message, buffer(offset, 0))
    local current = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- End Of Session: Mold Udp64 end of session

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.end_of_session = {}

-- Display: End Of Session
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Heartbeat: Mold Udp64 heartbeat

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.heartbeat = {}

-- Display: Heartbeat
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.messages = {}

-- Dispatch: Messages
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.messages.dispatch = {
  [0] = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.heartbeat.dissect,
  [65535] = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.end_of_session.dissect,
}

-- Dissect: Messages
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.messages.dispatch[message_count]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(offset, 2):uint()

    -- Runtime Size Of: Message
    local size_of_message = message_length + 2

    -- Message: Struct of 2 fields
    offset = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header: Itch Mold Udp 64 Packet Header

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.packet_header = {}

-- Size: Packet Header
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.packet_header.size =
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.session.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.sequence_number.size + 
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_count.size

-- Display: Packet Header
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session: 10 Byte Ascii String
  index, session = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.session.dissect(buffer, index, packet, parent)

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.sequence_number.dissect(buffer, index, packet, parent)

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.message_count.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.packet_sequence = sequence_number

  return index
end

-- Dissect: Packet Header
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.fields.packet_header, buffer(offset, 0))
    local index = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Itch Mold Udp 64 Packet

nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.packet = {}

-- Verify required size of Udp packet
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.packet_header.size
end

-- Dissect Packet
nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 3 fields
  index, packet_header = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 2, 2):uint()

  -- Messages: Runtime Type with 3 branches
  index = nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.init()
end

-- Dissector for Nasdaq NsmEquities LastSaleTrfTradesFilterView Itch 3.0.2024
function omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024, buffer(), omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.description, "("..buffer:len().." Bytes)")
  return nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nasdaq NsmEquities LastSaleTrfTradesFilterView Itch 3.0.2024 (Udp)
local function omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024
  omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Nasdaq NsmEquities LastSaleTrfTradesFilterView Itch 3.0.2024
omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024:register_heuristic("udp", omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024_udp_heuristic)

-- Register Nasdaq NsmEquities LastSaleTrfTradesFilterView Itch 3.0.2024 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nasdaq_nsmequities_lastsaletrftradesfilterview_itch_v3_0_2024)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
--   Version: 3.0.2024
--   Since: 2.1
--   Date: Tuesday, May 28, 2024
--   Specification: NLSTRFFilterview3.0.pdf
--   Specification: NLSTRFFilterview3.0.pdf
--   Specification: NLSSpecification2.1.pdf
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
