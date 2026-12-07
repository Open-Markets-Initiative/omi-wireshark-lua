-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nasdaq NsmEquities NlsPlus Itch 4.0.2026 Protocol
local omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026 = Proto("Omi.Nasdaq.NsmEquities.NlsPlus.Itch.v4.0.2026", "Nasdaq NsmEquities NlsPlus Itch 4.0.2026")

-- Protocol table
local nasdaq_nsmequities_nlsplus_itch_v4_0_2026 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nasdaq NsmEquities NlsPlus Itch 4.0.2026 Fields
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.adjusted_closing_price = ProtoField.new("Adjusted Closing Price", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.adjustedclosingprice", ftypes.DOUBLE, nil, nil, nil, "The previous trading day's official closing price adjusted for any applicable corporate actions.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.authenticity = ProtoField.new("Authenticity", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.authenticity", ftypes.STRING, nil, nil, nil, "Denotes if an issue or quoting participant record is set-up in Nasdaq systems in a live/production, test, or demo state.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.bloomberg_id = ProtoField.new("Bloomberg Id", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.bloombergid", ftypes.STRING, nil, nil, nil, "The composite ID that Bloomberg has assigned to the security.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.breached_level = ProtoField.new("Breached Level", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.breachedlevel", ftypes.STRING, nil, nil, nil, "Denotes the MWCB Level that was breached.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.client_timestamp = ProtoField.new("Client Timestamp", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.clienttimestamp", ftypes.UINT64, nil, nil, nil, "TRF Reported timestamp. Set to 0 for non-TRF trades.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.consolidated_closing_price = ProtoField.new("Consolidated Closing Price", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.consolidatedclosingprice", ftypes.DOUBLE, nil, nil, nil, "The final last sale eligible transaction on Tapes A, B or C received on the trading day.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.consolidated_high_price = ProtoField.new("Consolidated High Price", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.consolidatedhighprice", ftypes.DOUBLE, nil, nil, nil, "The highest price of any high/low eligible transaction on Tapes A, B or C received on the trading day.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.consolidated_low_price = ProtoField.new("Consolidated Low Price", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.consolidatedlowprice", ftypes.DOUBLE, nil, nil, nil, "The lowest price of any high/low eligible transaction on Tapes A, B or C received on the trading day.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.consolidated_open_price = ProtoField.new("Consolidated Open Price", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.consolidatedopenprice", ftypes.DOUBLE, nil, nil, nil, "The first last sale eligible transactions received on the trading day for Tapes A, B or C.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.consolidated_volume = ProtoField.new("Consolidated Volume", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.consolidatedvolume", ftypes.DOUBLE, nil, nil, nil, "Reflects the volume for the Issue Symbol as reported on the consolidated market data feed at the time that the trade message was generated.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.corrected_sale_condition_modifier = ProtoField.new("Corrected Sale Condition Modifier", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.correctedsaleconditionmodifier", ftypes.STRING, nil, nil, nil, "Denotes the sale condition modifiers associated with the corrected trade transaction.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.corrected_trade_control_number = ProtoField.new("Corrected Trade Control Number", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.correctedtradecontrolnumber", ftypes.STRING, nil, nil, nil, "Indicates the Nasdaq internal control number associated with the adjusted trade transaction.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.corrected_trade_price = ProtoField.new("Corrected Trade Price", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.correctedtradeprice", ftypes.DOUBLE, nil, nil, nil, "Indicates the price for the corrected trade transaction.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.corrected_trade_size = ProtoField.new("Corrected Trade Size", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.correctedtradesize", ftypes.DOUBLE, nil, nil, nil, "Indicates the number of shares for the corrected trade transaction.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.current_trading_state = ProtoField.new("Current Trading State", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.currenttradingstate", ftypes.STRING, nil, nil, nil, "Reflects the current trading state for the issue.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.etp_flag = ProtoField.new("Etp Flag", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.etpflag", ftypes.STRING, nil, nil, nil, "Indicates whether the security is an exchange traded product.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.etp_leverage_factor = ProtoField.new("Etp Leverage Factor", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.etpleveragefactor", ftypes.UINT32, nil, nil, nil, "Tracks the integral relationship of the ETP to the underlying index.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.event_code = ProtoField.new("Event Code", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.eventcode", ftypes.STRING, nil, nil, nil, "System Event Codes")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.financial_status_indicator = ProtoField.new("Financial Status Indicator", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.financialstatusindicator", ftypes.STRING, nil, nil, nil, "Indicates when a firm is not in compliance with Nasdaq continued listing requirements.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.inverse_indicator = ProtoField.new("Inverse Indicator", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.inverseindicator", ftypes.STRING, nil, nil, nil, "Indicates the directional relationship between the ETP and underlying index.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.ipo_flag = ProtoField.new("Ipo Flag", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.ipoflag", ftypes.STRING, nil, nil, nil, "Indicates if the Nasdaq security is set up for IPO release.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.ipo_price = ProtoField.new("Ipo Price", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.ipoprice", ftypes.DOUBLE, nil, nil, nil, "Denotes the IPO price to be used for intraday net change calculations.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.ipo_quotation_release_qualifier = ProtoField.new("Ipo Quotation Release Qualifier", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.ipoquotationreleasequalifier", ftypes.STRING, nil, nil, nil, "IPO Quotation Release Qualifier.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.ipo_quotation_release_time = ProtoField.new("Ipo Quotation Release Time", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.ipoquotationreleasetime", ftypes.UINT32, nil, nil, nil, "Denotes the IPO release time, in seconds since midnight, for quotation to the nearest second.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.issue_classification = ProtoField.new("Issue Classification", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.issueclassification", ftypes.STRING, nil, nil, nil, "Identifies the security class for the issue as assigned by Nasdaq.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.issue_sub_type = ProtoField.new("Issue Sub Type", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.issuesubtype", ftypes.STRING, nil, nil, nil, "Identifies the security sub-type for the issue as assigned by Nasdaq.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.issue_symbol = ProtoField.new("Issue Symbol", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.issuesymbol", ftypes.STRING, nil, nil, nil, "Denotes the Nasdaq-assigned issue symbol of the security for which the trade report is being generated.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.level_1 = ProtoField.new("Level 1", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.level1", ftypes.DOUBLE, nil, nil, nil, "Denotes the MWCB Level 1 Value.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.level_2 = ProtoField.new("Level 2", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.level2", ftypes.DOUBLE, nil, nil, nil, "Denotes the MWCB Level 2 Value.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.level_3 = ProtoField.new("Level 3", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.level3", ftypes.DOUBLE, nil, nil, nil, "Denotes the MWCB Level 3 Value.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.luld_reference_price_tier = ProtoField.new("Luld Reference Price Tier", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.luldreferencepricetier", ftypes.STRING, nil, nil, nil, "Indicates which Limit Up / Limit Down price band calculation parameter is to be used for the instrument.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.market_category = ProtoField.new("Market Category", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.marketcategory", ftypes.STRING, nil, nil, nil, "Indicates listing market or listing market tier for the issue.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.market_code = ProtoField.new("Market Code", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.marketcode", ftypes.STRING, nil, nil, nil, "Market Code.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.message_count = ProtoField.new("Message Count", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages to follow this header")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.message_length = ProtoField.new("Message Length", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.messagelength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.message_type = ProtoField.new("Message Type", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.operational_halt_action = ProtoField.new("Operational Halt Action", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.operationalhaltaction", ftypes.STRING, nil, nil, nil, "Indicates the operational halt action for the security.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.original_sale_condition_modifier = ProtoField.new("Original Sale Condition Modifier", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.originalsaleconditionmodifier", ftypes.STRING, nil, nil, nil, "Defines the sale condition modifiers as reported on the original trade transaction.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.original_trade_control_number = ProtoField.new("Original Trade Control Number", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.originaltradecontrolnumber", ftypes.STRING, nil, nil, nil, "Indicates the source's internal control number associated with the given trade transaction.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.original_trade_price = ProtoField.new("Original Trade Price", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.originaltradeprice", ftypes.DOUBLE, nil, nil, nil, "Reported price for the transaction.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.original_trade_size = ProtoField.new("Original Trade Size", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.originaltradesize", ftypes.DOUBLE, nil, nil, nil, "Reported number of shares for transaction.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.originating_market_center_identifier = ProtoField.new("Originating Market Center Identifier", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.originatingmarketcenteridentifier", ftypes.STRING, nil, nil, nil, "Denotes the Nasdaq market system that generated the trade report message.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.reason = ProtoField.new("Reason", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.reason", ftypes.STRING, nil, nil, nil, "Reflects the Market Ops or Market Watch code for the trading state change.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.reference_for_net_change = ProtoField.new("Reference For Net Change", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.referencefornetchange", ftypes.STRING, nil, nil, nil, "Reflects the current trading state for the issue.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.reference_price = ProtoField.new("Reference Price", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.referenceprice", ftypes.DOUBLE, nil, nil, nil, "Reference Price.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.reg_sho_action = ProtoField.new("Reg Sho Action", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.regshoaction", ftypes.STRING, nil, nil, nil, "Denotes the Reg SHO Short Sale Price Test Restriction status for the issue at the time of the message dissemination.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.round_lot_size = ProtoField.new("Round Lot Size", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.roundlotsize", ftypes.UINT32, nil, nil, nil, "Denotes the number of shares that represent a round lot for the issue.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.round_lots_only = ProtoField.new("Round Lots Only", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.roundlotsonly", ftypes.STRING, nil, nil, nil, "Indicates if Nasdaq system limits order entry for issue.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.sale_condition_modifier = ProtoField.new("Sale Condition Modifier", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.saleconditionmodifier", ftypes.STRING, nil, nil, nil, "Denotes the settlement type of the transaction.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.security_class = ProtoField.new("Security Class", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.securityclass", ftypes.STRING, nil, nil, nil, "Indicates the primary listing market for the issue.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.sequence_number = ProtoField.new("Sequence Number", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.sequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the first message to follow this header")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.session = ProtoField.new("Session", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.session", ftypes.STRING, nil, nil, nil, "Identity of the multicast session")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.short_sale_threshold_indicator = ProtoField.new("Short Sale Threshold Indicator", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.shortsalethresholdindicator", ftypes.STRING, nil, nil, nil, "Indicates if a security is subject to mandatory close-out of short sales under SEC Rule 203(b)(3).")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.stock = ProtoField.new("Stock", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.stock", ftypes.STRING, nil, nil, nil, "Denotes the security symbol for the issue in Nasdaq execution system.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.timestamp = ProtoField.new("Timestamp", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.timestamp", ftypes.UINT64)
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.tracking_number = ProtoField.new("Tracking Number", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.trackingnumber", ftypes.UINT16, nil, nil, nil, "Nasdaq internal tracking number")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.trade_control_number = ProtoField.new("Trade Control Number", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.tradecontrolnumber", ftypes.STRING, nil, nil, nil, "Indicates the source's internal control number associated with the given trade transaction.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.trade_price = ProtoField.new("Trade Price", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.tradeprice", ftypes.DOUBLE, nil, nil, nil, "Denotes the report price on the trade transaction.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.trade_size = ProtoField.new("Trade Size", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.tradesize", ftypes.DOUBLE, nil, nil, nil, "Indicates the reported number of shares on the trade transaction.")

-- Nasdaq NsmEquities NlsPlus Itch 4.0.2026 Framing
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.message = ProtoField.new("Message", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.message", ftypes.STRING, nil, nil, nil, "Mold Udp64 Message")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.message_header = ProtoField.new("Message Header", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.messageheader", ftypes.STRING, nil, nil, nil, "Mold Udp 64 Message Header")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.packet = ProtoField.new("Packet", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.packet", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.packet_header = ProtoField.new("Packet Header", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.packetheader", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet Header")

-- Nasdaq NsmEquities NlsPlus 4.0.2026 Application Messages
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.adjusted_closing_price_message = ProtoField.new("Adjusted Closing Price Message", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.adjustedclosingpricemessage", ftypes.STRING, nil, nil, nil, "At the start of each trading day, Nasdaq disseminates the adjusted closing price for all active symbols in the Nasdaq system.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.end_of_day_trade_summary_message = ProtoField.new("End Of Day Trade Summary Message", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.endofdaytradesummarymessage", ftypes.STRING, nil, nil, nil, "At the close of each trading day, Nasdaq will disseminate end of day trade summary messages for all active Nasdaq- and non-Nasdaq-listed securities.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.ipo_information_message = ProtoField.new("Ipo Information Message", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.ipoinformationmessage", ftypes.STRING, nil, nil, nil, "Nasdaq will disseminate IPO messages from the UTP feeds for Initial Public Offerings for all Nasdaq-listed securities.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.ipo_quoting_period_update_message = ProtoField.new("Ipo Quoting Period Update Message", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.ipoquotingperiodupdatemessage", ftypes.STRING, nil, nil, nil, "Indicates the anticipated IPO quotation release time of a security.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.mwcb_decline_level_message = ProtoField.new("Mwcb Decline Level Message", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.mwcbdeclinelevelmessage", ftypes.STRING, nil, nil, nil, "Informs data recipients what the daily MWCB breach points are set to for the current trading day.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.mwcb_status_message = ProtoField.new("Mwcb Status Message", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.mwcbstatusmessage", ftypes.STRING, nil, nil, nil, "Informs data recipients when a MWCB has breached one of the established levels.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.operational_halt_message = ProtoField.new("Operational Halt Message", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.operationalhaltmessage", ftypes.STRING, nil, nil, nil, "An Operational Halt means that there has been an interruption of service on the identified security impacting only the designated Market Center.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.reg_sho_short_sale_price_test_restricted_indicator_message = ProtoField.new("Reg Sho Short Sale Price Test Restricted Indicator Message", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.regshoshortsalepricetestrestrictedindicatormessage", ftypes.STRING, nil, nil, nil, "Nasdaq processes orders based on the most Reg SHO Restriction status value.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.stock_directory_message = ProtoField.new("Stock Directory Message", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.stockdirectorymessage", ftypes.STRING, nil, nil, nil, "At the start of each trading day, Nasdaq disseminates stock directory messages for all active Nasdaq and non Nasdaq listed security symbols.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.stock_trading_action_message = ProtoField.new("Stock Trading Action Message", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.stocktradingactionmessage", ftypes.STRING, nil, nil, nil, "Nasdaq uses this administrative message to indicate the current trading status of a security to the trading community.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.system_event_message = ProtoField.new("System Event Message", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.systemeventmessage", ftypes.STRING, nil, nil, nil, "System Event Messages is used to signal key market or data feed control events.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.trade_cancel_error_message = ProtoField.new("Trade Cancel Error Message", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.tradecancelerrormessage", ftypes.STRING, nil, nil, nil, "The following message is used in the event that a transaction is cancelled on the same business day that it is reported.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.trade_correction_message = ProtoField.new("Trade Correction Message", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.tradecorrectionmessage", ftypes.STRING, nil, nil, nil, "The following message is used in the event that a trade transaction is corrected on the same business day that it is reported.")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.trade_report_message = ProtoField.new("Trade Report Message", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.tradereportmessage", ftypes.STRING, nil, nil, nil, "The following message is used to relay trade transactions that are reported for the current business day. Please note that Nasdaq only reports one-side of a trade execution on the Last Sale feeds.")

-- Nasdaq NsmEquities NlsPlus 4.0.2026 Session Messages
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.end_of_session = ProtoField.new("End Of Session", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.endofsession", ftypes.BYTES, nil, nil, nil, "Mold Udp64 end of session")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.heartbeat = ProtoField.new("Heartbeat", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.heartbeat", ftypes.BYTES, nil, nil, nil, "Mold Udp64 heartbeat")

-- Nasdaq NsmEquities NlsPlus Itch 4.0.2026 Generated Fields
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.message_index = ProtoField.new("Message Index", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.messageindex", ftypes.UINT16)
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "nasdaq.nsmequities.nlsplus.itch.v4.0.2026.messagesequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Nasdaq NsmEquities NlsPlus Itch 4.0.2026 Formatting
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
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Nasdaq NsmEquities NlsPlus Itch 4.0.2026 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.indexes = true
show.sequences = true

-- Register Nasdaq NsmEquities NlsPlus Itch 4.0.2026 Show Options
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.prefs.show_application_messages then
    show.application_messages = omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.prefs.show_application_messages
  end
  if show.headers ~= omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.prefs.show_headers then
    show.headers = omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.prefs.show_headers
  end
  if show.structs ~= omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.prefs.show_structs then
    show.structs = omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.prefs.show_structs
  end
  if show.indexes ~= omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.prefs.show_indexes then
    show.indexes = omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.prefs.show_indexes
  end
  if show.sequences ~= omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.prefs.show_sequences then
    show.sequences = omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.prefs.show_sequences
  end
  if nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp_format ~= omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.prefs.timestamp_format then
    nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp_format = omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.prefs.timestamp_format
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
-- Nasdaq NsmEquities NlsPlus Itch 4.0.2026 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Adjusted Closing Price: The previous trading day's official closing price adjusted for any
-- applicable corporate actions.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.adjusted_closing_price = {}

-- Size: Adjusted Closing Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.adjusted_closing_price.size = 8

-- Parse: Adjusted Closing Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.adjusted_closing_price.parse = TvbRange.uint64

-- Display: Adjusted Closing Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.adjusted_closing_price.display = function(value)
  return "Adjusted Closing Price: "..value
end

-- Translate: Adjusted Closing Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.adjusted_closing_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Adjusted Closing Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.adjusted_closing_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.adjusted_closing_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.adjusted_closing_price.parse(range)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.adjusted_closing_price.translate(raw)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.adjusted_closing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.adjusted_closing_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Authenticity: Denotes if an issue or quoting participant record is set-up in Nasdaq systems in a
-- live/production, test, or demo state.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.authenticity = {}

-- Size: Authenticity
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.authenticity.size = 1

-- Parse: Authenticity
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.authenticity.parse = TvbRange.string

-- Display: Authenticity
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.authenticity.labels = {
  ["P"] = "Authenticity: Live Production (P)",
  ["T"] = "Authenticity: Test (T)",
}

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.authenticity.display = function(value)
  return nasdaq_nsmequities_nlsplus_itch_v4_0_2026.authenticity.labels[value] or "Authenticity: Unknown("..value..")"
end

-- Dissect: Authenticity
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.authenticity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.authenticity.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.authenticity.parse(range)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.authenticity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.authenticity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bloomberg Id: The composite ID that Bloomberg has assigned to the security.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.bloomberg_id = {}

-- Size: Bloomberg Id
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.bloomberg_id.size = 12

-- Display: Bloomberg Id
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.bloomberg_id.display = function(value)
  return "Bloomberg Id: "..value
end

-- Dissect: Bloomberg Id
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.bloomberg_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.bloomberg_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.bloomberg_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.bloomberg_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Breached Level: Denotes the MWCB Level that was breached.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.breached_level = {}

-- Size: Breached Level
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.breached_level.size = 1

-- Parse: Breached Level
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.breached_level.parse = TvbRange.string

-- Display: Breached Level
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.breached_level.labels = {
  ["1"] = "Breached Level: Level 1 (1)",
  ["2"] = "Breached Level: Level 2 (2)",
  ["3"] = "Breached Level: Level 3 (3)",
}

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.breached_level.display = function(value)
  return nasdaq_nsmequities_nlsplus_itch_v4_0_2026.breached_level.labels[value] or "Breached Level: Unknown("..value..")"
end

-- Dissect: Breached Level
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.breached_level.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.breached_level.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.breached_level.parse(range)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.breached_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.breached_level, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Timestamp: TRF Reported timestamp. Set to 0 for non-TRF trades.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.client_timestamp = {}

-- Size: Client Timestamp
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.client_timestamp.size = 8

-- Parse: Client Timestamp
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.client_timestamp.parse = TvbRange.uint64

-- Display: Client Timestamp
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.client_timestamp.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp_format == 0 then
    return "Client Timestamp: "..value
  end

  -- Parse nanoseconds since midnight
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  -- Full datetime mode (the day the frame that carried it settled on)
  if nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Client Timestamp: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%09d", nanoseconds).." America/New York"
      end

      local format = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Client Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", nanoseconds)
    end
  end

  -- Time of day mode
  return "Client Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", nanoseconds)
end

-- Dissect: Client Timestamp
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.client_timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.client_timestamp.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.client_timestamp.parse(range)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.client_timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.client_timestamp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Consolidated Closing Price: The final last sale eligible transaction on Tapes A, B or C received
-- on the trading day.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_closing_price = {}

-- Size: Consolidated Closing Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_closing_price.size = 8

-- Parse: Consolidated Closing Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_closing_price.parse = TvbRange.uint64

-- Display: Consolidated Closing Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_closing_price.display = function(value)
  return "Consolidated Closing Price: "..value
end

-- Translate: Consolidated Closing Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_closing_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Consolidated Closing Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_closing_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_closing_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_closing_price.parse(range)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_closing_price.translate(raw)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_closing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.consolidated_closing_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Consolidated High Price: The highest price of any high/low eligible transaction on Tapes A, B or
-- C received on the trading day.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_high_price = {}

-- Size: Consolidated High Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_high_price.size = 8

-- Parse: Consolidated High Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_high_price.parse = TvbRange.uint64

-- Display: Consolidated High Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_high_price.display = function(value)
  return "Consolidated High Price: "..value
end

-- Translate: Consolidated High Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_high_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Consolidated High Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_high_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_high_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_high_price.parse(range)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_high_price.translate(raw)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_high_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.consolidated_high_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Consolidated Low Price: The lowest price of any high/low eligible transaction on Tapes A, B or C
-- received on the trading day.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_low_price = {}

-- Size: Consolidated Low Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_low_price.size = 8

-- Parse: Consolidated Low Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_low_price.parse = TvbRange.uint64

-- Display: Consolidated Low Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_low_price.display = function(value)
  return "Consolidated Low Price: "..value
end

-- Translate: Consolidated Low Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_low_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Consolidated Low Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_low_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_low_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_low_price.parse(range)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_low_price.translate(raw)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_low_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.consolidated_low_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Consolidated Open Price: The first last sale eligible transactions received on the trading day
-- for Tapes A, B or C.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_open_price = {}

-- Size: Consolidated Open Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_open_price.size = 8

-- Parse: Consolidated Open Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_open_price.parse = TvbRange.uint64

-- Display: Consolidated Open Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_open_price.display = function(value)
  return "Consolidated Open Price: "..value
end

-- Translate: Consolidated Open Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_open_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Consolidated Open Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_open_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_open_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_open_price.parse(range)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_open_price.translate(raw)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_open_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.consolidated_open_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Consolidated Volume: Reflects the volume for the Issue Symbol as reported on the consolidated
-- market data feed at the time that the trade message was generated.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_volume = {}

-- Size: Consolidated Volume
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_volume.size = 8

-- Parse: Consolidated Volume
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_volume.parse = TvbRange.uint64

-- Display: Consolidated Volume
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_volume.display = function(value)
  return "Consolidated Volume: "..value
end

-- Translate: Consolidated Volume
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_volume.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Consolidated Volume
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_volume.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_volume.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_volume.parse(range)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_volume.translate(raw)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.consolidated_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Sale Condition Modifier: Denotes the sale condition modifiers associated with the
-- corrected trade transaction.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_sale_condition_modifier = {}

-- Size: Corrected Sale Condition Modifier
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_sale_condition_modifier.size = 4

-- Display: Corrected Sale Condition Modifier
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_sale_condition_modifier.display = function(value)
  return "Corrected Sale Condition Modifier: "..value
end

-- Dissect: Corrected Sale Condition Modifier
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_sale_condition_modifier.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_sale_condition_modifier.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_sale_condition_modifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.corrected_sale_condition_modifier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Trade Control Number: Indicates the Nasdaq internal control number associated with the
-- adjusted trade transaction.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_trade_control_number = {}

-- Size: Corrected Trade Control Number
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_trade_control_number.size = 10

-- Display: Corrected Trade Control Number
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_trade_control_number.display = function(value)
  return "Corrected Trade Control Number: "..value
end

-- Dissect: Corrected Trade Control Number
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_trade_control_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_trade_control_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_trade_control_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.corrected_trade_control_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Trade Price: Indicates the price for the corrected trade transaction.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_trade_price = {}

-- Size: Corrected Trade Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_trade_price.size = 8

-- Parse: Corrected Trade Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_trade_price.parse = TvbRange.uint64

-- Display: Corrected Trade Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_trade_price.display = function(value)
  return "Corrected Trade Price: "..value
end

-- Translate: Corrected Trade Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_trade_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Corrected Trade Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_trade_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_trade_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_trade_price.parse(range)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_trade_price.translate(raw)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.corrected_trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Trade Size: Indicates the number of shares for the corrected trade transaction.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_trade_size = {}

-- Size: Corrected Trade Size
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_trade_size.size = 8

-- Parse: Corrected Trade Size
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_trade_size.parse = TvbRange.uint64

-- Display: Corrected Trade Size
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_trade_size.display = function(value)
  return "Corrected Trade Size: "..value
end

-- Translate: Corrected Trade Size
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_trade_size.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Corrected Trade Size
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_trade_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_trade_size.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_trade_size.parse(range)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_trade_size.translate(raw)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_trade_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.corrected_trade_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Trading State: Reflects the current trading state for the issue.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.current_trading_state = {}

-- Size: Current Trading State
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.current_trading_state.size = 1

-- Parse: Current Trading State
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.current_trading_state.parse = TvbRange.string

-- Display: Current Trading State
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.current_trading_state.labels = {
  ["H"] = "Current Trading State: Halted (H)",
  ["P"] = "Current Trading State: Paused (P)",
  ["Q"] = "Current Trading State: Quotation Only (Q)",
  ["T"] = "Current Trading State: Trading (T)",
}

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.current_trading_state.display = function(value)
  return nasdaq_nsmequities_nlsplus_itch_v4_0_2026.current_trading_state.labels[value] or "Current Trading State: Unknown("..value..")"
end

-- Dissect: Current Trading State
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.current_trading_state.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.current_trading_state.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.current_trading_state.parse(range)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.current_trading_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.current_trading_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Etp Flag: Indicates whether the security is an exchange traded product.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.etp_flag = {}

-- Size: Etp Flag
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.etp_flag.size = 1

-- Parse: Etp Flag
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.etp_flag.parse = TvbRange.string

-- Display: Etp Flag
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.etp_flag.display = function(value)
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
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.etp_flag.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.etp_flag.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.etp_flag.parse(range)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.etp_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.etp_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Etp Leverage Factor: Tracks the integral relationship of the ETP to the underlying index.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.etp_leverage_factor = {}

-- Size: Etp Leverage Factor
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.etp_leverage_factor.size = 4

-- Parse: Etp Leverage Factor
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.etp_leverage_factor.parse = TvbRange.uint

-- Display: Etp Leverage Factor
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.etp_leverage_factor.display = function(value)
  return "Etp Leverage Factor: "..value
end

-- Dissect: Etp Leverage Factor
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.etp_leverage_factor.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.etp_leverage_factor.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.etp_leverage_factor.parse(range)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.etp_leverage_factor.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.etp_leverage_factor, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Code: System Event Codes

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.event_code = {}

-- Size: Event Code
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.event_code.size = 1

-- Parse: Event Code
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.event_code.parse = TvbRange.string

-- Display: Event Code
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.event_code.labels = {
  ["O"] = "Event Code: Start Of Transmissions (O)",
  ["S"] = "Event Code: Start Of System Hours (S)",
  ["Q"] = "Event Code: Start Of Market Hours (Q)",
  ["M"] = "Event Code: End Of Market Hours (M)",
  ["E"] = "Event Code: End Of System Hours (E)",
  ["C"] = "Event Code: End Of Transmissions (C)",
}

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.event_code.display = function(value)
  return nasdaq_nsmequities_nlsplus_itch_v4_0_2026.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.event_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.event_code.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.event_code.parse(range)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Financial Status Indicator: Indicates when a firm is not in compliance with Nasdaq continued
-- listing requirements.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.financial_status_indicator = {}

-- Size: Financial Status Indicator
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.financial_status_indicator.size = 1

-- Parse: Financial Status Indicator
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.financial_status_indicator.parse = TvbRange.string

-- Display: Financial Status Indicator
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.financial_status_indicator.display = function(value)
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
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.financial_status_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.financial_status_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.financial_status_indicator.parse(range)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.financial_status_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.financial_status_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Inverse Indicator: Indicates the directional relationship between the ETP and underlying index.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.inverse_indicator = {}

-- Size: Inverse Indicator
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.inverse_indicator.size = 1

-- Parse: Inverse Indicator
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.inverse_indicator.parse = TvbRange.string

-- Display: Inverse Indicator
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.inverse_indicator.labels = {
  ["Y"] = "Inverse Indicator: Inverse Etp (Y)",
  ["N"] = "Inverse Indicator: Not Inverse Etp (N)",
}

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.inverse_indicator.display = function(value)
  return nasdaq_nsmequities_nlsplus_itch_v4_0_2026.inverse_indicator.labels[value] or "Inverse Indicator: Unknown("..value..")"
end

-- Dissect: Inverse Indicator
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.inverse_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.inverse_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.inverse_indicator.parse(range)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.inverse_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.inverse_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ipo Flag: Indicates if the Nasdaq security is set up for IPO release.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_flag = {}

-- Size: Ipo Flag
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_flag.size = 1

-- Parse: Ipo Flag
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_flag.parse = TvbRange.string

-- Display: Ipo Flag
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_flag.display = function(value)
  if value == "Y" then
    return "Ipo Flag: Yes (Y)"
  end
  if value == "N" then
    return "Ipo Flag: No (N)"
  end
  if value == "Z" then
    return "Ipo Flag: Non Ipo New Listed (Z)"
  end
  if value == " " then
    return "Ipo Flag: Not Available (<whitespace>)"
  end

  return "Ipo Flag: Unknown("..value..")"
end

-- Dissect: Ipo Flag
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_flag.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_flag.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_flag.parse(range)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.ipo_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ipo Price: Denotes the IPO price to be used for intraday net change calculations.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_price = {}

-- Size: Ipo Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_price.size = 8

-- Parse: Ipo Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_price.parse = TvbRange.uint64

-- Display: Ipo Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_price.display = function(value)
  return "Ipo Price: "..value
end

-- Translate: Ipo Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Ipo Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_price.parse(range)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_price.translate(raw)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.ipo_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ipo Quotation Release Qualifier: IPO Quotation Release Qualifier.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_quotation_release_qualifier = {}

-- Size: Ipo Quotation Release Qualifier
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_quotation_release_qualifier.size = 1

-- Parse: Ipo Quotation Release Qualifier
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_quotation_release_qualifier.parse = TvbRange.string

-- Display: Ipo Quotation Release Qualifier
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_quotation_release_qualifier.labels = {
  ["A"] = "Ipo Quotation Release Qualifier: Anticipated (A)",
  ["C"] = "Ipo Quotation Release Qualifier: Canceled Postponed (C)",
}

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_quotation_release_qualifier.display = function(value)
  return nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_quotation_release_qualifier.labels[value] or "Ipo Quotation Release Qualifier: Unknown("..value..")"
end

-- Dissect: Ipo Quotation Release Qualifier
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_quotation_release_qualifier.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_quotation_release_qualifier.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_quotation_release_qualifier.parse(range)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_quotation_release_qualifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.ipo_quotation_release_qualifier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ipo Quotation Release Time: Denotes the IPO release time, in seconds since midnight, for
-- quotation to the nearest second.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_quotation_release_time = {}

-- Size: Ipo Quotation Release Time
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_quotation_release_time.size = 4

-- Parse: Ipo Quotation Release Time
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_quotation_release_time.parse = TvbRange.uint

-- Display: Ipo Quotation Release Time
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_quotation_release_time.display = function(value)
  return "Ipo Quotation Release Time: "..value
end

-- Dissect: Ipo Quotation Release Time
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_quotation_release_time.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_quotation_release_time.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_quotation_release_time.parse(range)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_quotation_release_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.ipo_quotation_release_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issue Classification: Identifies the security class for the issue as assigned by Nasdaq.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_classification = {}

-- Size: Issue Classification
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_classification.size = 1

-- Parse: Issue Classification
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_classification.parse = TvbRange.string

-- Display: Issue Classification
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_classification.labels = {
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

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_classification.display = function(value)
  return nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_classification.labels[value] or "Issue Classification: Unknown("..value..")"
end

-- Dissect: Issue Classification
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_classification.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_classification.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_classification.parse(range)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_classification.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.issue_classification, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issue Sub Type: Identifies the security sub-type for the issue as assigned by Nasdaq.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_sub_type = {}

-- Size: Issue Sub Type
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_sub_type.size = 2

-- Display: Issue Sub Type
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_sub_type.display = function(value)
  return "Issue Sub Type: "..value
end

-- Dissect: Issue Sub Type
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_sub_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_sub_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_sub_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.issue_sub_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issue Symbol: Denotes the Nasdaq-assigned issue symbol of the security for which the trade report
-- is being generated.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_symbol = {}

-- Size: Issue Symbol
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_symbol.size = 8

-- Display: Issue Symbol
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_symbol.display = function(value)
  return "Issue Symbol: "..value
end

-- Dissect: Issue Symbol
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.issue_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Level 1: Denotes the MWCB Level 1 Value.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.level_1 = {}

-- Size: Level 1
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.level_1.size = 8

-- Parse: Level 1
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.level_1.parse = TvbRange.uint64

-- Display: Level 1
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.level_1.display = function(value)
  return "Level 1: "..value
end

-- Translate: Level 1
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.level_1.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Level 1
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.level_1.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.level_1.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.level_1.parse(range)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.level_1.translate(raw)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.level_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.level_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Level 2: Denotes the MWCB Level 2 Value.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.level_2 = {}

-- Size: Level 2
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.level_2.size = 8

-- Parse: Level 2
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.level_2.parse = TvbRange.uint64

-- Display: Level 2
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.level_2.display = function(value)
  return "Level 2: "..value
end

-- Translate: Level 2
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.level_2.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Level 2
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.level_2.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.level_2.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.level_2.parse(range)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.level_2.translate(raw)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.level_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.level_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Level 3: Denotes the MWCB Level 3 Value.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.level_3 = {}

-- Size: Level 3
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.level_3.size = 8

-- Parse: Level 3
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.level_3.parse = TvbRange.uint64

-- Display: Level 3
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.level_3.display = function(value)
  return "Level 3: "..value
end

-- Translate: Level 3
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.level_3.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Level 3
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.level_3.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.level_3.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.level_3.parse(range)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.level_3.translate(raw)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.level_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.level_3, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Luld Reference Price Tier: Indicates which Limit Up / Limit Down price band calculation parameter
-- is to be used for the instrument.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.luld_reference_price_tier = {}

-- Size: Luld Reference Price Tier
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.luld_reference_price_tier.size = 1

-- Parse: Luld Reference Price Tier
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.luld_reference_price_tier.parse = TvbRange.string

-- Display: Luld Reference Price Tier
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.luld_reference_price_tier.display = function(value)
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
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.luld_reference_price_tier.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.luld_reference_price_tier.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.luld_reference_price_tier.parse(range)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.luld_reference_price_tier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.luld_reference_price_tier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Category: Indicates listing market or listing market tier for the issue.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.market_category = {}

-- Size: Market Category
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.market_category.size = 1

-- Parse: Market Category
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.market_category.parse = TvbRange.string

-- Display: Market Category
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.market_category.display = function(value)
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
  if value == "M" then
    return "Market Category: Nyse Texas (M)"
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
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.market_category.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.market_category.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.market_category.parse(range)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.market_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.market_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Code: Market Code.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.market_code = {}

-- Size: Market Code
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.market_code.size = 1

-- Parse: Market Code
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.market_code.parse = TvbRange.string

-- Display: Market Code
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.market_code.labels = {
  ["Q"] = "Market Code: Nasdaq (Q)",
  ["B"] = "Market Code: Nasdaq Texas (B)",
  ["X"] = "Market Code: Psx (X)",
}

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.market_code.display = function(value)
  return nasdaq_nsmequities_nlsplus_itch_v4_0_2026.market_code.labels[value] or "Market Code: Unknown("..value..")"
end

-- Dissect: Market Code
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.market_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.market_code.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.market_code.parse(range)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.market_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.market_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_count = {}

-- Size: Message Count
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_count.size = 2

-- Parse: Message Count
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_count.parse = TvbRange.uint

-- Display: Message Count
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_count.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_count.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_count.parse(range)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of data message not including this field

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_length = {}

-- Size: Message Length
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_length.size = 2

-- Parse: Message Length
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_length.parse = TvbRange.uint

-- Display: Message Length
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_length.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_length.parse(range)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_type = {}

-- Size: Message Type
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_type.size = 1

-- Parse: Message Type
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_type.parse = TvbRange.string

-- Display: Message Type
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_type.labels = {
  ["S"] = "Message Type: System Event Message (S)",
  ["e"] = "Message Type: Trade Report Message (e)",
  ["o"] = "Message Type: Trade Cancel Error Message (o)",
  ["b"] = "Message Type: Trade Correction Message (b)",
  ["H"] = "Message Type: Stock Trading Action Message (H)",
  ["Y"] = "Message Type: Reg Sho Short Sale Price Test Restricted Indicator Message (Y)",
  ["R"] = "Message Type: Stock Directory Message (R)",
  ["g"] = "Message Type: Adjusted Closing Price Message (g)",
  ["p"] = "Message Type: End Of Day Trade Summary Message (p)",
  ["i"] = "Message Type: Ipo Information Message (i)",
  ["V"] = "Message Type: Mwcb Decline Level Message (V)",
  ["W"] = "Message Type: Mwcb Status Message (W)",
  ["k"] = "Message Type: Ipo Quoting Period Update Message (k)",
  ["h"] = "Message Type: Operational Halt Message (h)",
}

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_type.display = function(value)
  return nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_type.parse(range)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Operational Halt Action: Indicates the operational halt action for the security.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.operational_halt_action = {}

-- Size: Operational Halt Action
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.operational_halt_action.size = 1

-- Parse: Operational Halt Action
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.operational_halt_action.parse = TvbRange.string

-- Display: Operational Halt Action
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.operational_halt_action.labels = {
  ["H"] = "Operational Halt Action: Operationally Halted (H)",
  ["T"] = "Operational Halt Action: Operational Halt Lifted (T)",
}

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.operational_halt_action.display = function(value)
  return nasdaq_nsmequities_nlsplus_itch_v4_0_2026.operational_halt_action.labels[value] or "Operational Halt Action: Unknown("..value..")"
end

-- Dissect: Operational Halt Action
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.operational_halt_action.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.operational_halt_action.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.operational_halt_action.parse(range)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.operational_halt_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.operational_halt_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Sale Condition Modifier: Defines the sale condition modifiers as reported on the
-- original trade transaction.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_sale_condition_modifier = {}

-- Size: Original Sale Condition Modifier
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_sale_condition_modifier.size = 4

-- Display: Original Sale Condition Modifier
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_sale_condition_modifier.display = function(value)
  return "Original Sale Condition Modifier: "..value
end

-- Dissect: Original Sale Condition Modifier
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_sale_condition_modifier.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_sale_condition_modifier.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_sale_condition_modifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.original_sale_condition_modifier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Trade Control Number: Indicates the source's internal control number associated with the
-- given trade transaction.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_trade_control_number = {}

-- Size: Original Trade Control Number
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_trade_control_number.size = 10

-- Display: Original Trade Control Number
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_trade_control_number.display = function(value)
  return "Original Trade Control Number: "..value
end

-- Dissect: Original Trade Control Number
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_trade_control_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_trade_control_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_trade_control_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.original_trade_control_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Trade Price: Reported price for the transaction.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_trade_price = {}

-- Size: Original Trade Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_trade_price.size = 8

-- Parse: Original Trade Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_trade_price.parse = TvbRange.uint64

-- Display: Original Trade Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_trade_price.display = function(value)
  return "Original Trade Price: "..value
end

-- Translate: Original Trade Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_trade_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Original Trade Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_trade_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_trade_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_trade_price.parse(range)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_trade_price.translate(raw)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.original_trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Trade Size: Reported number of shares for transaction.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_trade_size = {}

-- Size: Original Trade Size
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_trade_size.size = 8

-- Parse: Original Trade Size
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_trade_size.parse = TvbRange.uint64

-- Display: Original Trade Size
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_trade_size.display = function(value)
  return "Original Trade Size: "..value
end

-- Translate: Original Trade Size
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_trade_size.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Original Trade Size
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_trade_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_trade_size.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_trade_size.parse(range)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_trade_size.translate(raw)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_trade_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.original_trade_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Originating Market Center Identifier: Denotes the Nasdaq market system that generated the trade
-- report message.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.originating_market_center_identifier = {}

-- Size: Originating Market Center Identifier
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.originating_market_center_identifier.size = 1

-- Parse: Originating Market Center Identifier
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.originating_market_center_identifier.parse = TvbRange.string

-- Display: Originating Market Center Identifier
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.originating_market_center_identifier.labels = {
  ["Q"] = "Originating Market Center Identifier: Nasdaq (Q)",
  ["L"] = "Originating Market Center Identifier: Trf Carteret (L)",
  ["2"] = "Originating Market Center Identifier: Trf Chicago (2)",
  ["B"] = "Originating Market Center Identifier: Nasdaq Texas (B)",
  ["X"] = "Originating Market Center Identifier: Psx (X)",
}

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.originating_market_center_identifier.display = function(value)
  return nasdaq_nsmequities_nlsplus_itch_v4_0_2026.originating_market_center_identifier.labels[value] or "Originating Market Center Identifier: Unknown("..value..")"
end

-- Dissect: Originating Market Center Identifier
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.originating_market_center_identifier.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.originating_market_center_identifier.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.originating_market_center_identifier.parse(range)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.originating_market_center_identifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.originating_market_center_identifier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reason: Reflects the Market Ops or Market Watch code for the trading state change.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reason = {}

-- Size: Reason
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reason.size = 4

-- Display: Reason
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reason.display = function(value)
  return "Reason: "..value
end

-- Dissect: Reason
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reason.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reason.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference For Net Change: Reflects the current trading state for the issue.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reference_for_net_change = {}

-- Size: Reference For Net Change
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reference_for_net_change.size = 1

-- Parse: Reference For Net Change
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reference_for_net_change.parse = TvbRange.string

-- Display: Reference For Net Change
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reference_for_net_change.labels = {
  ["F"] = "Reference For Net Change: First Trade Price (F)",
  ["W"] = "Reference For Net Change: Underwriter Price (W)",
}

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reference_for_net_change.display = function(value)
  return nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reference_for_net_change.labels[value] or "Reference For Net Change: Unknown("..value..")"
end

-- Dissect: Reference For Net Change
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reference_for_net_change.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reference_for_net_change.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reference_for_net_change.parse(range)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reference_for_net_change.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.reference_for_net_change, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Price: Reference Price.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reference_price = {}

-- Size: Reference Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reference_price.size = 8

-- Parse: Reference Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reference_price.parse = TvbRange.uint64

-- Display: Reference Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reference_price.display = function(value)
  return "Reference Price: "..value
end

-- Translate: Reference Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reference_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Reference Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reference_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reference_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reference_price.parse(range)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reference_price.translate(raw)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reg Sho Action: Denotes the Reg SHO Short Sale Price Test Restriction status for the issue at the
-- time of the message dissemination.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reg_sho_action = {}

-- Size: Reg Sho Action
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reg_sho_action.size = 1

-- Parse: Reg Sho Action
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reg_sho_action.parse = TvbRange.string

-- Display: Reg Sho Action
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reg_sho_action.labels = {
  ["0"] = "Reg Sho Action: No Price Test (0)",
  ["1"] = "Reg Sho Action: Restriction In Effect (1)",
  ["2"] = "Reg Sho Action: Restriction Remains (2)",
}

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reg_sho_action.display = function(value)
  return nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reg_sho_action.labels[value] or "Reg Sho Action: Unknown("..value..")"
end

-- Dissect: Reg Sho Action
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reg_sho_action.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reg_sho_action.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reg_sho_action.parse(range)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reg_sho_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.reg_sho_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Size: Denotes the number of shares that represent a round lot for the issue.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.round_lot_size = {}

-- Size: Round Lot Size
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.round_lot_size.size = 4

-- Parse: Round Lot Size
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.round_lot_size.parse = TvbRange.uint

-- Display: Round Lot Size
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.round_lot_size.display = function(value)
  return "Round Lot Size: "..value
end

-- Dissect: Round Lot Size
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.round_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.round_lot_size.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.round_lot_size.parse(range)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.round_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.round_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lots Only: Indicates if Nasdaq system limits order entry for issue.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.round_lots_only = {}

-- Size: Round Lots Only
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.round_lots_only.size = 1

-- Parse: Round Lots Only
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.round_lots_only.parse = TvbRange.string

-- Display: Round Lots Only
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.round_lots_only.labels = {
  ["Y"] = "Round Lots Only: Round Lots Only (Y)",
  ["N"] = "Round Lots Only: No Restrictions (N)",
}

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.round_lots_only.display = function(value)
  return nasdaq_nsmequities_nlsplus_itch_v4_0_2026.round_lots_only.labels[value] or "Round Lots Only: Unknown("..value..")"
end

-- Dissect: Round Lots Only
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.round_lots_only.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.round_lots_only.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.round_lots_only.parse(range)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.round_lots_only.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.round_lots_only, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sale Condition Modifier: Denotes the settlement type of the transaction.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.sale_condition_modifier = {}

-- Size: Sale Condition Modifier
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.sale_condition_modifier.size = 4

-- Display: Sale Condition Modifier
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.sale_condition_modifier.display = function(value)
  return "Sale Condition Modifier: "..value
end

-- Dissect: Sale Condition Modifier
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.sale_condition_modifier.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.sale_condition_modifier.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.sale_condition_modifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.sale_condition_modifier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Class: Indicates the primary listing market for the issue.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.security_class = {}

-- Size: Security Class
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.security_class.size = 1

-- Parse: Security Class
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.security_class.parse = TvbRange.string

-- Display: Security Class
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.security_class.labels = {
  ["Q"] = "Security Class: Nasdaq (Q)",
  ["N"] = "Security Class: Nyse (N)",
  ["A"] = "Security Class: Nyse American (A)",
  ["P"] = "Security Class: Nyse Arca (P)",
  ["M"] = "Security Class: Nyse Texas (M)",
  ["Z"] = "Security Class: Bats (Z)",
  ["V"] = "Security Class: Iex (V)",
  ["F"] = "Security Class: Texas Stock Exchange (F)",
}

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.security_class.display = function(value)
  return nasdaq_nsmequities_nlsplus_itch_v4_0_2026.security_class.labels[value] or "Security Class: Unknown("..value..")"
end

-- Dissect: Security Class
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.security_class.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.security_class.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.security_class.parse(range)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.security_class.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.security_class, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of the first message to follow this header

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.sequence_number = {}

-- Size: Sequence Number
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.sequence_number.size = 8

-- Parse: Sequence Number
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.sequence_number.parse = TvbRange.uint64

-- Display: Sequence Number
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.sequence_number.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.sequence_number.parse(range)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session: Identity of the multicast session

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.session = {}

-- Size: Session
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.session.size = 10

-- Display: Session
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.session.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Session: No Value"
  end

  return "Session: "..value
end

-- Dissect: Session
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.session.size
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

  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Short Sale Threshold Indicator: Indicates if a security is subject to mandatory close-out of
-- short sales under SEC Rule 203(b)(3).

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.short_sale_threshold_indicator = {}

-- Size: Short Sale Threshold Indicator
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.short_sale_threshold_indicator.size = 1

-- Parse: Short Sale Threshold Indicator
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.short_sale_threshold_indicator.parse = TvbRange.string

-- Display: Short Sale Threshold Indicator
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.short_sale_threshold_indicator.display = function(value)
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
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.short_sale_threshold_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.short_sale_threshold_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.short_sale_threshold_indicator.parse(range)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.short_sale_threshold_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.short_sale_threshold_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stock: Denotes the security symbol for the issue in Nasdaq execution system.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.stock = {}

-- Size: Stock
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.stock.size = 8

-- Display: Stock
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.stock.display = function(value)
  return "Stock: "..value
end

-- Dissect: Stock
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.stock.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.stock.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.stock.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.stock, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp = {}

-- Size: Timestamp
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp.size = 6

-- Parse: Timestamp
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp.parse = TvbRange.uint64

-- Display: Timestamp
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp_format == 0 then
    return "Timestamp: "..value
  end

  -- Parse nanoseconds since midnight
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  -- Full datetime mode (the day the frame that carried it settled on)
  if nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Timestamp: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%09d", nanoseconds).." America/New York"
      end

      local format = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", nanoseconds)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", nanoseconds)
end

-- Dissect: Timestamp
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp.parse(range)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.timestamp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tracking Number: Nasdaq internal tracking number

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.tracking_number = {}

-- Size: Tracking Number
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.tracking_number.size = 2

-- Parse: Tracking Number
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.tracking_number.parse = TvbRange.uint

-- Display: Tracking Number
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.tracking_number.display = function(value)
  return "Tracking Number: "..value
end

-- Dissect: Tracking Number
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.tracking_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.tracking_number.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.tracking_number.parse(range)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.tracking_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.tracking_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Control Number: Indicates the source's internal control number associated with the given
-- trade transaction.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_control_number = {}

-- Size: Trade Control Number
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_control_number.size = 10

-- Display: Trade Control Number
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_control_number.display = function(value)
  return "Trade Control Number: "..value
end

-- Dissect: Trade Control Number
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_control_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_control_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_control_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.trade_control_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Price: Denotes the report price on the trade transaction.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_price = {}

-- Size: Trade Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_price.size = 8

-- Parse: Trade Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_price.parse = TvbRange.uint64

-- Display: Trade Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_price.display = function(value)
  return "Trade Price: "..value
end

-- Translate: Trade Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Trade Price
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_price.parse(range)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_price.translate(raw)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Size: Indicates the reported number of shares on the trade transaction.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_size = {}

-- Size: Trade Size
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_size.size = 8

-- Parse: Trade Size
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_size.parse = TvbRange.uint64

-- Display: Trade Size
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_size.display = function(value)
  return "Trade Size: "..value
end

-- Translate: Trade Size
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_size.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Trade Size
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_size.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_size.parse(range)
  local value = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_size.translate(raw)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.trade_size, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nasdaq NsmEquities NlsPlus Itch 4.0.2026
-----------------------------------------------------------------------

-- ***********************************************************************
-- Operational Halt Message: An Operational Halt means that there has been an interruption of
-- service on the identified security impacting only the designated Market Center.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.operational_halt_message = {}

-- Size: Operational Halt Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.operational_halt_message.size =
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.tracking_number.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.stock.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.market_code.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.operational_halt_action.size

-- Display: Operational Halt Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.operational_halt_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Operational Halt Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.operational_halt_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.stock.dissect(buffer, index, packet, parent)

  -- Market Code: Alpha
  index, market_code = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.market_code.dissect(buffer, index, packet, parent)

  -- Operational Halt Action: Alpha
  index, operational_halt_action = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.operational_halt_action.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Operational Halt Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.operational_halt_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.operational_halt_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.operational_halt_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.operational_halt_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_nlsplus_itch_v4_0_2026.operational_halt_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ipo Quoting Period Update Message: Indicates the anticipated IPO quotation release time of a
-- security.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_quoting_period_update_message = {}

-- Size: Ipo Quoting Period Update Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_quoting_period_update_message.size =
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.tracking_number.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.stock.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_quotation_release_time.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_quotation_release_qualifier.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_price.size

-- Display: Ipo Quoting Period Update Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_quoting_period_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ipo Quoting Period Update Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_quoting_period_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.stock.dissect(buffer, index, packet, parent)

  -- Ipo Quotation Release Time: Integer
  index, ipo_quotation_release_time = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_quotation_release_time.dissect(buffer, index, packet, parent)

  -- Ipo Quotation Release Qualifier: Alphanumeric
  index, ipo_quotation_release_qualifier = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_quotation_release_qualifier.dissect(buffer, index, packet, parent)

  -- Ipo Price: Price (4)
  index, ipo_price = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ipo Quoting Period Update Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_quoting_period_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.ipo_quoting_period_update_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_quoting_period_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_quoting_period_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_quoting_period_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mwcb Status Message: Informs data recipients when a MWCB has breached one of the established
-- levels.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.mwcb_status_message = {}

-- Size: Mwcb Status Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.mwcb_status_message.size =
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.tracking_number.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.breached_level.size

-- Display: Mwcb Status Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.mwcb_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mwcb Status Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.mwcb_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Breached Level: Alphanumeric
  index, breached_level = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.breached_level.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mwcb Status Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.mwcb_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.mwcb_status_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.mwcb_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.mwcb_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_nlsplus_itch_v4_0_2026.mwcb_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mwcb Decline Level Message: Informs data recipients what the daily MWCB breach points are set to
-- for the current trading day.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.mwcb_decline_level_message = {}

-- Size: Mwcb Decline Level Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.mwcb_decline_level_message.size =
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.tracking_number.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.level_1.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.level_2.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.level_3.size

-- Display: Mwcb Decline Level Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.mwcb_decline_level_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mwcb Decline Level Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.mwcb_decline_level_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Level 1: Price (8)
  index, level_1 = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.level_1.dissect(buffer, index, packet, parent)

  -- Level 2: Price (8)
  index, level_2 = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.level_2.dissect(buffer, index, packet, parent)

  -- Level 3: Price (8)
  index, level_3 = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.level_3.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mwcb Decline Level Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.mwcb_decline_level_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.mwcb_decline_level_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.mwcb_decline_level_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.mwcb_decline_level_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_nlsplus_itch_v4_0_2026.mwcb_decline_level_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ipo Information Message: Nasdaq will disseminate IPO messages from the UTP feeds for Initial
-- Public Offerings for all Nasdaq-listed securities.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_information_message = {}

-- Size: Ipo Information Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_information_message.size =
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.tracking_number.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_symbol.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.security_class.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reference_for_net_change.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reference_price.size

-- Display: Ipo Information Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_information_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ipo Information Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_information_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Issue Symbol: Alphanumeric
  index, issue_symbol = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_symbol.dissect(buffer, index, packet, parent)

  -- Security Class: Alphanumeric
  index, security_class = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.security_class.dissect(buffer, index, packet, parent)

  -- Reference For Net Change: Alphanumeric
  index, reference_for_net_change = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reference_for_net_change.dissect(buffer, index, packet, parent)

  -- Reference Price: Price (4)
  index, reference_price = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reference_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ipo Information Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_information_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.ipo_information_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_information_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_information_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_information_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Day Trade Summary Message: At the close of each trading day, Nasdaq will disseminate end
-- of day trade summary messages for all active Nasdaq- and non-Nasdaq-listed securities.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.end_of_day_trade_summary_message = {}

-- Size: End Of Day Trade Summary Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.end_of_day_trade_summary_message.size =
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.tracking_number.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_symbol.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.security_class.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_high_price.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_low_price.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_closing_price.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_volume.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_open_price.size

-- Display: End Of Day Trade Summary Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.end_of_day_trade_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Day Trade Summary Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.end_of_day_trade_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Issue Symbol: Alphanumeric
  index, issue_symbol = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_symbol.dissect(buffer, index, packet, parent)

  -- Security Class: Alphanumeric
  index, security_class = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.security_class.dissect(buffer, index, packet, parent)

  -- Consolidated High Price: Price (4)
  index, consolidated_high_price = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_high_price.dissect(buffer, index, packet, parent)

  -- Consolidated Low Price: Price (4)
  index, consolidated_low_price = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_low_price.dissect(buffer, index, packet, parent)

  -- Consolidated Closing Price: Price (4)
  index, consolidated_closing_price = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_closing_price.dissect(buffer, index, packet, parent)

  -- Consolidated Volume: Size (6)
  index, consolidated_volume = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_volume.dissect(buffer, index, packet, parent)

  -- Consolidated Open Price: Price (4)
  index, consolidated_open_price = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_open_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Day Trade Summary Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.end_of_day_trade_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.end_of_day_trade_summary_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.end_of_day_trade_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.end_of_day_trade_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_nlsplus_itch_v4_0_2026.end_of_day_trade_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Adjusted Closing Price Message: At the start of each trading day, Nasdaq disseminates the
-- adjusted closing price for all active symbols in the Nasdaq system.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.adjusted_closing_price_message = {}

-- Size: Adjusted Closing Price Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.adjusted_closing_price_message.size =
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.tracking_number.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_symbol.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.security_class.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.adjusted_closing_price.size

-- Display: Adjusted Closing Price Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.adjusted_closing_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Adjusted Closing Price Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.adjusted_closing_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Issue Symbol: Alphanumeric
  index, issue_symbol = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_symbol.dissect(buffer, index, packet, parent)

  -- Security Class: Alphanumeric
  index, security_class = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.security_class.dissect(buffer, index, packet, parent)

  -- Adjusted Closing Price: Price (4)
  index, adjusted_closing_price = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.adjusted_closing_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Adjusted Closing Price Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.adjusted_closing_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.adjusted_closing_price_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.adjusted_closing_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.adjusted_closing_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_nlsplus_itch_v4_0_2026.adjusted_closing_price_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Stock Directory Message: At the start of each trading day, Nasdaq disseminates stock directory
-- messages for all active Nasdaq and non Nasdaq listed security symbols.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.stock_directory_message = {}

-- Size: Stock Directory Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.stock_directory_message.size =
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.tracking_number.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.stock.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.market_category.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.financial_status_indicator.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.round_lot_size.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.round_lots_only.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_classification.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_sub_type.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.authenticity.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.short_sale_threshold_indicator.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_flag.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.luld_reference_price_tier.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.etp_flag.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.etp_leverage_factor.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.inverse_indicator.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.bloomberg_id.size

-- Display: Stock Directory Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.stock_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stock Directory Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.stock_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.stock.dissect(buffer, index, packet, parent)

  -- Market Category: Alphanumeric
  index, market_category = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.market_category.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Alphanumeric
  index, financial_status_indicator = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Round Lot Size: Integer
  index, round_lot_size = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.round_lot_size.dissect(buffer, index, packet, parent)

  -- Round Lots Only: Alphanumeric
  index, round_lots_only = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.round_lots_only.dissect(buffer, index, packet, parent)

  -- Issue Classification: Alphanumeric
  index, issue_classification = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_classification.dissect(buffer, index, packet, parent)

  -- Issue Sub Type: Alphanumeric
  index, issue_sub_type = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_sub_type.dissect(buffer, index, packet, parent)

  -- Authenticity: Alphanumeric
  index, authenticity = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.authenticity.dissect(buffer, index, packet, parent)

  -- Short Sale Threshold Indicator: Alphanumeric
  index, short_sale_threshold_indicator = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.short_sale_threshold_indicator.dissect(buffer, index, packet, parent)

  -- Ipo Flag: Alphanumeric
  index, ipo_flag = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_flag.dissect(buffer, index, packet, parent)

  -- Luld Reference Price Tier: Alphanumeric
  index, luld_reference_price_tier = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.luld_reference_price_tier.dissect(buffer, index, packet, parent)

  -- Etp Flag: Alphanumeric
  index, etp_flag = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.etp_flag.dissect(buffer, index, packet, parent)

  -- Etp Leverage Factor: Integer
  index, etp_leverage_factor = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.etp_leverage_factor.dissect(buffer, index, packet, parent)

  -- Inverse Indicator: Alphanumeric
  index, inverse_indicator = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.inverse_indicator.dissect(buffer, index, packet, parent)

  -- Bloomberg Id: Alphanumeric
  index, bloomberg_id = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.bloomberg_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stock Directory Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.stock_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.stock_directory_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.stock_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.stock_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_nlsplus_itch_v4_0_2026.stock_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reg Sho Short Sale Price Test Restricted Indicator Message: Nasdaq processes orders based on the
-- most Reg SHO Restriction status value.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reg_sho_short_sale_price_test_restricted_indicator_message = {}

-- Size: Reg Sho Short Sale Price Test Restricted Indicator Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reg_sho_short_sale_price_test_restricted_indicator_message.size =
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.tracking_number.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_symbol.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reg_sho_action.size

-- Display: Reg Sho Short Sale Price Test Restricted Indicator Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reg_sho_short_sale_price_test_restricted_indicator_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reg Sho Short Sale Price Test Restricted Indicator Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reg_sho_short_sale_price_test_restricted_indicator_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Issue Symbol: Alphanumeric
  index, issue_symbol = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_symbol.dissect(buffer, index, packet, parent)

  -- Reg Sho Action: Alphanumeric
  index, reg_sho_action = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reg_sho_action.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reg Sho Short Sale Price Test Restricted Indicator Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reg_sho_short_sale_price_test_restricted_indicator_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.reg_sho_short_sale_price_test_restricted_indicator_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reg_sho_short_sale_price_test_restricted_indicator_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reg_sho_short_sale_price_test_restricted_indicator_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reg_sho_short_sale_price_test_restricted_indicator_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Stock Trading Action Message: Nasdaq uses this administrative message to indicate the current
-- trading status of a security to the trading community.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.stock_trading_action_message = {}

-- Size: Stock Trading Action Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.stock_trading_action_message.size =
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.tracking_number.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_symbol.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.security_class.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.current_trading_state.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reason.size

-- Display: Stock Trading Action Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.stock_trading_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stock Trading Action Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.stock_trading_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Issue Symbol: Alphanumeric
  index, issue_symbol = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_symbol.dissect(buffer, index, packet, parent)

  -- Security Class: Alphanumeric
  index, security_class = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.security_class.dissect(buffer, index, packet, parent)

  -- Current Trading State: Alphanumeric
  index, current_trading_state = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.current_trading_state.dissect(buffer, index, packet, parent)

  -- Reason: Alphanumeric
  index, reason = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stock Trading Action Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.stock_trading_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.stock_trading_action_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.stock_trading_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.stock_trading_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_nlsplus_itch_v4_0_2026.stock_trading_action_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Correction Message: The following message is used in the event that a trade transaction is
-- corrected on the same business day that it is reported.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_correction_message = {}

-- Size: Trade Correction Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_correction_message.size =
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.tracking_number.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.client_timestamp.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.originating_market_center_identifier.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_symbol.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.security_class.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_trade_control_number.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_trade_price.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_trade_size.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_sale_condition_modifier.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_trade_control_number.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_trade_price.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_trade_size.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_sale_condition_modifier.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_volume.size

-- Display: Trade Correction Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_correction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Correction Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_correction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Client Timestamp: Timestamp
  index, client_timestamp = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.client_timestamp.dissect(buffer, index, packet, parent)

  -- Originating Market Center Identifier: Alphanumeric
  index, originating_market_center_identifier = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.originating_market_center_identifier.dissect(buffer, index, packet, parent)

  -- Issue Symbol: Alphanumeric
  index, issue_symbol = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_symbol.dissect(buffer, index, packet, parent)

  -- Security Class: Alphanumeric
  index, security_class = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.security_class.dissect(buffer, index, packet, parent)

  -- Original Trade Control Number: Alphanumeric
  index, original_trade_control_number = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_trade_control_number.dissect(buffer, index, packet, parent)

  -- Original Trade Price: Price (4)
  index, original_trade_price = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_trade_price.dissect(buffer, index, packet, parent)

  -- Original Trade Size: Size (6)
  index, original_trade_size = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_trade_size.dissect(buffer, index, packet, parent)

  -- Original Sale Condition Modifier: Alphanumeric
  index, original_sale_condition_modifier = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_sale_condition_modifier.dissect(buffer, index, packet, parent)

  -- Corrected Trade Control Number: Alphanumeric
  index, corrected_trade_control_number = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_trade_control_number.dissect(buffer, index, packet, parent)

  -- Corrected Trade Price: Price (4)
  index, corrected_trade_price = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_trade_price.dissect(buffer, index, packet, parent)

  -- Corrected Trade Size: Size (6)
  index, corrected_trade_size = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_trade_size.dissect(buffer, index, packet, parent)

  -- Corrected Sale Condition Modifier: Alphanumeric
  index, corrected_sale_condition_modifier = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.corrected_sale_condition_modifier.dissect(buffer, index, packet, parent)

  -- Consolidated Volume: Size (6)
  index, consolidated_volume = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_volume.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Correction Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_correction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.trade_correction_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_correction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_correction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_correction_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Cancel Error Message: The following message is used in the event that a transaction is
-- cancelled on the same business day that it is reported.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_cancel_error_message = {}

-- Size: Trade Cancel Error Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_cancel_error_message.size =
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.tracking_number.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.client_timestamp.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.originating_market_center_identifier.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_symbol.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.security_class.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_trade_control_number.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_trade_price.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_trade_size.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_sale_condition_modifier.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_volume.size

-- Display: Trade Cancel Error Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_cancel_error_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Cancel Error Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_cancel_error_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Client Timestamp: Timestamp
  index, client_timestamp = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.client_timestamp.dissect(buffer, index, packet, parent)

  -- Originating Market Center Identifier: Alphanumeric
  index, originating_market_center_identifier = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.originating_market_center_identifier.dissect(buffer, index, packet, parent)

  -- Issue Symbol: Alphanumeric
  index, issue_symbol = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_symbol.dissect(buffer, index, packet, parent)

  -- Security Class: Alphanumeric
  index, security_class = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.security_class.dissect(buffer, index, packet, parent)

  -- Original Trade Control Number: Alphanumeric
  index, original_trade_control_number = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_trade_control_number.dissect(buffer, index, packet, parent)

  -- Original Trade Price: Price (4)
  index, original_trade_price = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_trade_price.dissect(buffer, index, packet, parent)

  -- Original Trade Size: Size (6)
  index, original_trade_size = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_trade_size.dissect(buffer, index, packet, parent)

  -- Original Sale Condition Modifier: Alphanumeric
  index, original_sale_condition_modifier = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.original_sale_condition_modifier.dissect(buffer, index, packet, parent)

  -- Consolidated Volume: Size (6)
  index, consolidated_volume = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_volume.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Cancel Error Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_cancel_error_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.trade_cancel_error_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_cancel_error_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_cancel_error_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_cancel_error_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Report Message: The following message is used to relay trade transactions that are reported
-- for the current business day. Please note that Nasdaq only reports one-side of a trade execution
-- on the Last Sale feeds.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_report_message = {}

-- Size: Trade Report Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_report_message.size =
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.tracking_number.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.client_timestamp.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.originating_market_center_identifier.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_symbol.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.security_class.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_control_number.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_price.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_size.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.sale_condition_modifier.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_volume.size

-- Display: Trade Report Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Report Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Client Timestamp: Timestamp
  index, client_timestamp = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.client_timestamp.dissect(buffer, index, packet, parent)

  -- Originating Market Center Identifier: Alphanumeric
  index, originating_market_center_identifier = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.originating_market_center_identifier.dissect(buffer, index, packet, parent)

  -- Issue Symbol: Alphanumeric
  index, issue_symbol = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.issue_symbol.dissect(buffer, index, packet, parent)

  -- Security Class: Alphanumeric
  index, security_class = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.security_class.dissect(buffer, index, packet, parent)

  -- Trade Control Number: Alphanumeric
  index, trade_control_number = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_control_number.dissect(buffer, index, packet, parent)

  -- Trade Price: Price (4)
  index, trade_price = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Size: Size (6)
  index, trade_size = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_size.dissect(buffer, index, packet, parent)

  -- Sale Condition Modifier: Alphanumeric
  index, sale_condition_modifier = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.sale_condition_modifier.dissect(buffer, index, packet, parent)

  -- Consolidated Volume: Size (6)
  index, consolidated_volume = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.consolidated_volume.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Report Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.trade_report_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: System Event Messages is used to signal key market or data feed control
-- events.

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.system_event_message = {}

-- Size: System Event Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.system_event_message.size =
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.tracking_number.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.event_code.size

-- Display: System Event Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Event Code: Alphanumeric
  index, event_code = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.event_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.system_event_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_nlsplus_itch_v4_0_2026.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.payload = {}

-- Dispatch: Payload
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.payload.dispatch = {
  ["S"] = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.system_event_message.dissect,
  ["e"] = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_report_message.dissect,
  ["o"] = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_cancel_error_message.dissect,
  ["b"] = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.trade_correction_message.dissect,
  ["H"] = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.stock_trading_action_message.dissect,
  ["Y"] = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.reg_sho_short_sale_price_test_restricted_indicator_message.dissect,
  ["R"] = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.stock_directory_message.dissect,
  ["g"] = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.adjusted_closing_price_message.dissect,
  ["p"] = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.end_of_day_trade_summary_message.dissect,
  ["i"] = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_information_message.dissect,
  ["V"] = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.mwcb_decline_level_message.dissect,
  ["W"] = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.mwcb_status_message.dissect,
  ["k"] = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.ipo_quoting_period_update_message.dissect,
  ["h"] = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.operational_halt_message.dissect,
}

-- Dissect: Payload
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Mold Udp 64 Message Header

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_header = {}

-- Size: Message Header
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_header.size =
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_length.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_type.size

-- Display: Message Header
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 14 values
  index, message_type = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.message_header, buffer(offset, 0))
    local index = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Mold Udp64 Message

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message = {}

-- Read runtime size of: Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 2):uint()

  return message_length + 2
end

-- Display: Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and nasdaq_nsmequities_nlsplus_itch_v4_0_2026.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.message_sequence_number, UInt64.new(nasdaq_nsmequities_nlsplus_itch_v4_0_2026.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Payload: Runtime Type with 14 branches
  index = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.message, buffer(offset, 0))
    local current = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- End Of Session: Mold Udp64 end of session

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.end_of_session = {}

-- Display: End Of Session
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Heartbeat: Mold Udp64 heartbeat

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.heartbeat = {}

-- Display: Heartbeat
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.messages = {}

-- Dispatch: Messages
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.messages.dispatch = {
  [0] = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.heartbeat.dissect,
  [65535] = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.end_of_session.dissect,
}

-- Dissect: Messages
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.messages.dispatch[message_count]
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
    offset = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header: Itch Mold Udp 64 Packet Header

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.packet_header = {}

-- Size: Packet Header
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.packet_header.size =
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.session.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.sequence_number.size + 
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_count.size

-- Display: Packet Header
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session: 10 Byte Ascii String
  index, session = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.session.dissect(buffer, index, packet, parent)

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.sequence_number.dissect(buffer, index, packet, parent)

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.message_count.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  nasdaq_nsmequities_nlsplus_itch_v4_0_2026.packet_sequence = sequence_number

  return index
end

-- Dissect: Packet Header
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.fields.packet_header, buffer(offset, 0))
    local index = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_nlsplus_itch_v4_0_2026.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Itch Mold Udp 64 Packet

nasdaq_nsmequities_nlsplus_itch_v4_0_2026.packet = {}

-- Verify required size of Udp packet
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_nsmequities_nlsplus_itch_v4_0_2026.packet_header.size
end

-- Dissect Packet
nasdaq_nsmequities_nlsplus_itch_v4_0_2026.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 3 fields
  index, packet_header = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 2, 2):uint()

  -- Messages: Runtime Type with 3 branches
  index = nasdaq_nsmequities_nlsplus_itch_v4_0_2026.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.init()
end

-- Dissector for Nasdaq NsmEquities NlsPlus Itch 4.0.2026
function omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026, buffer(), omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.description, "("..buffer:len().." Bytes)")
  return nasdaq_nsmequities_nlsplus_itch_v4_0_2026.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nasdaq NsmEquities NlsPlus Itch 4.0.2026 (Udp)
local function omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_nsmequities_nlsplus_itch_v4_0_2026.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026
  omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Nasdaq NsmEquities NlsPlus Itch 4.0.2026
omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026:register_heuristic("udp", omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026_udp_heuristic)

-- Register Nasdaq NsmEquities NlsPlus Itch 4.0.2026 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nasdaq_nsmequities_nlsplus_itch_v4_0_2026)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
--   Version: 4.0.2026
--   Date: Wednesday, June 17, 2026
--   Specification: NLS4.0_06172026.pdf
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
