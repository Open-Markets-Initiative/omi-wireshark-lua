-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nasdaq NsmEquities Aggregated Itch 2.0.2026 Protocol
local omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026 = Proto("Omi.Nasdaq.NsmEquities.Aggregated.Itch.v2.0.2026", "Nasdaq NsmEquities Aggregated Itch 2.0.2026")

-- Protocol table
local nasdaq_nsmequities_aggregated_itch_v2_0_2026 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nasdaq NsmEquities Aggregated Itch 2.0.2026 Fields
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.aggregate_shares = ProtoField.new("Aggregate Shares", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.aggregateshares", ftypes.UINT32, nil, nil, nil, "Reflects the total number of shares displayed in the Nasdaq execution system for ALL participants at this price level")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.auction_collar_extension = ProtoField.new("Auction Collar Extension", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.auctioncollarextension", ftypes.UINT32, nil, nil, nil, "Indicates the number of the extensions to the Reopening Auction")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.auction_collar_reference_price = ProtoField.new("Auction Collar Reference Price", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.auctioncollarreferenceprice", ftypes.DOUBLE, nil, nil, nil, "Reference price used to set the Auction Collars")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.authenticity = ProtoField.new("Authenticity", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.authenticity", ftypes.STRING, nil, nil, nil, "Denotes if an issue or quoting participant record is set up in live/production, test, or demo state")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.breached_level = ProtoField.new("Breached Level", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.breachedlevel", ftypes.STRING, nil, nil, nil, "Denotes the MWCB Level that was breached")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.cross_type = ProtoField.new("Cross Type", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.crosstype", ftypes.STRING, nil, nil, nil, "The type of Nasdaq cross for which the NOII message is being generated")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.current_reference_price = ProtoField.new("Current Reference Price", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.currentreferenceprice", ftypes.DOUBLE, nil, nil, nil, "The price at which the NOII shares are being calculated")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.etp_flag = ProtoField.new("Etp Flag", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.etpflag", ftypes.STRING, nil, nil, nil, "Indicates whether the security is an exchange traded product")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.etp_leverage_factor = ProtoField.new("Etp Leverage Factor", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.etpleveragefactor", ftypes.UINT32, nil, nil, nil, "Tracks the integral relationship of the ETP to the underlying index")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.event_code = ProtoField.new("Event Code", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.eventcode", ftypes.STRING, nil, nil, nil, "See System Event Codes below")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.far_price = ProtoField.new("Far Price", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.farprice", ftypes.DOUBLE, nil, nil, nil, "A hypothetical auction-clearing price for cross orders only")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.financial_status_indicator = ProtoField.new("Financial Status Indicator", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.financialstatusindicator", ftypes.STRING, nil, nil, nil, "For Nasdaq-listed issues, indicates when a firm is not in compliance with Nasdaq continued listing requirements")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.imbalance_direction = ProtoField.new("Imbalance Direction", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.imbalancedirection", ftypes.STRING, nil, nil, nil, "The market side of the order imbalance")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.imbalance_shares = ProtoField.new("Imbalance Shares", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.imbalanceshares", ftypes.UINT64, nil, nil, nil, "The number of shares not paired at the Current Reference Price")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.interest_flag = ProtoField.new("Interest Flag", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.interestflag", ftypes.STRING, nil, nil, nil, "Indicates the side(s) on which RPI orders are available")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.inverse_indicator = ProtoField.new("Inverse Indicator", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.inverseindicator", ftypes.STRING, nil, nil, nil, "Indicates the directional relationship between the ETP and Underlying index")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.ipo_flag = ProtoField.new("Ipo Flag", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.ipoflag", ftypes.STRING, nil, nil, nil, "Indicates if the Nasdaq security is set up for IPO release")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.ipo_price = ProtoField.new("Ipo Price", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.ipoprice", ftypes.DOUBLE, nil, nil, nil, "Denotes the IPO Price to be used for intraday net change calculations")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.ipo_quotation_release_qualifier = ProtoField.new("Ipo Quotation Release Qualifier", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.ipoquotationreleasequalifier", ftypes.STRING, nil, nil, nil, "Indicates the status of the IPO quotation release")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.ipo_quotation_release_time = ProtoField.new("Ipo Quotation Release Time", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.ipoquotationreleasetime", ftypes.UINT32, nil, nil, nil, "Denotes the IPO release time, in seconds since midnight, for quotation to the nearest second")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.issue_classification = ProtoField.new("Issue Classification", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.issueclassification", ftypes.STRING, nil, nil, nil, "Identifies the security class for the issue as assigned by Nasdaq")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.issue_sub_type = ProtoField.new("Issue Sub Type", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.issuesubtype", ftypes.STRING, nil, nil, nil, "Identifies the security sub-type for the issue as assigned by Nasdaq")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.level_1 = ProtoField.new("Level 1", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.level1", ftypes.DOUBLE, nil, nil, nil, "Denotes the MWCB Level 1 Value")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.level_2 = ProtoField.new("Level 2", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.level2", ftypes.DOUBLE, nil, nil, nil, "Denotes the MWCB Level 2 Value")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.level_3 = ProtoField.new("Level 3", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.level3", ftypes.DOUBLE, nil, nil, nil, "Denotes the MWCB Level 3 Value")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.lower_auction_collar_price = ProtoField.new("Lower Auction Collar Price", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.lowerauctioncollarprice", ftypes.DOUBLE, nil, nil, nil, "Indicates the price of the Lower Auction Collar Threshold")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.lower_price_range_collar = ProtoField.new("Lower Price Range Collar", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.lowerpricerangecollar", ftypes.DOUBLE, nil, nil, nil, "Indicates the price of the Lower Auction Collar Threshold (10% below the Near Execution Price)")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.luld_reference_price_tier = ProtoField.new("Luld Reference Price Tier", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.luldreferencepricetier", ftypes.STRING, nil, nil, nil, "Indicates which Limit Up / Limit Down price band calculation parameter is to be used for the instrument")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.market_category = ProtoField.new("Market Category", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.marketcategory", ftypes.STRING, nil, nil, nil, "Indicates Listing market or listing market tier for the issue")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.market_code = ProtoField.new("Market Code", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.marketcode", ftypes.STRING, nil, nil, nil, "Identifies the Market Center for which the Operational Halt is declared")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.market_maker_mode = ProtoField.new("Market Maker Mode", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.marketmakermode", ftypes.STRING, nil, nil, nil, "Indicates the quoting participant's registration status in relation to SEC Rules 101 and 104 of Regulation M")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.market_participant_state = ProtoField.new("Market Participant State", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.marketparticipantstate", ftypes.STRING, nil, nil, nil, "Indicates the market participant's current registration status in the issue")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.market_side = ProtoField.new("Market Side", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.marketside", ftypes.STRING, nil, nil, nil, "Denotes the side of the market associated with the price level update")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.maximum_allowable_price = ProtoField.new("Maximum Allowable Price", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.maximumallowableprice", ftypes.DOUBLE, nil, nil, nil, "80% above Registration Statement Highest Price")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.message_count = ProtoField.new("Message Count", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages to follow this header")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.message_length = ProtoField.new("Message Length", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.messagelength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.message_type = ProtoField.new("Message Type", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.minimum_allowable_price = ProtoField.new("Minimum Allowable Price", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.minimumallowableprice", ftypes.DOUBLE, nil, nil, nil, "20% below Registration Statement Lower Price")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.mpid = ProtoField.new("Mpid", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.mpid", ftypes.STRING, nil, nil, nil, "Denotes the market participant identifier for which the position message is being generated")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.near_execution_price = ProtoField.new("Near Execution Price", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.nearexecutionprice", ftypes.DOUBLE, nil, nil, nil, "The current reference price when the DLCR volatility test has successfully passed")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.near_execution_time = ProtoField.new("Near Execution Time", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.nearexecutiontime", ftypes.UINT64, nil, nil, nil, "The time at which the near execution price was set")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.near_price = ProtoField.new("Near Price", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.nearprice", ftypes.DOUBLE, nil, nil, nil, "A hypothetical auction-clearing price for cross orders as well as continuous orders")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.open_eligibility_status = ProtoField.new("Open Eligibility Status", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.openeligibilitystatus", ftypes.STRING, nil, nil, nil, "Indicates if the security is eligible to be released for trading")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.operational_halt_action = ProtoField.new("Operational Halt Action", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.operationalhaltaction", ftypes.STRING, nil, nil, nil, "Indicates the current operational halt status")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.paired_shares = ProtoField.new("Paired Shares", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.pairedshares", ftypes.UINT64, nil, nil, nil, "The total number of shares that are eligible to be matched at the Current Reference Price")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.participant_shares = ProtoField.new("Participant Shares", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.participantshares", ftypes.UINT32, nil, nil, nil, "Reflects the current number of shares displayed by this participant at this price level")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.price = ProtoField.new("Price", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.price", ftypes.DOUBLE, nil, nil, nil, "Reflects the price associated with the update")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.price_variation_indicator = ProtoField.new("Price Variation Indicator", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.pricevariationindicator", ftypes.STRING, nil, nil, nil, "Indicates the absolute value of the percentage of deviation of the Near Indicative Clearing Price to the nearest Current Reference Price")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.primary_market_maker = ProtoField.new("Primary Market Maker", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.primarymarketmaker", ftypes.STRING, nil, nil, nil, "Indicates if the market participant firm qualifies as a Primary Market Maker in accordance with Nasdaq marketplace rules")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.reason = ProtoField.new("Reason", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.reason", ftypes.STRING, nil, nil, nil, "Trading Action reason")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.reg_sho_action = ProtoField.new("Reg Sho Action", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.regshoaction", ftypes.STRING, nil, nil, nil, "Denotes the Reg SHO Short Sale Price Test Restriction status for the issue")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.round_lot_size = ProtoField.new("Round Lot Size", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.roundlotsize", ftypes.UINT32, nil, nil, nil, "Denotes the number of shares that represent a round lot for the issue")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.round_lots_only = ProtoField.new("Round Lots Only", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.roundlotsonly", ftypes.STRING, nil, nil, nil, "Indicates if Nasdaq system limits order entry for issue")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.sequence_number = ProtoField.new("Sequence Number", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.sequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the first message to follow this header")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.session = ProtoField.new("Session", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.session", ftypes.STRING, nil, nil, nil, "Identity of the multicast session")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.short_sale_threshold_indicator = ProtoField.new("Short Sale Threshold Indicator", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.shortsalethresholdindicator", ftypes.STRING, nil, nil, nil, "Indicates if a security is subject to mandatory close-out of short sales under SEC Rule 203(b)(3)")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.stock = ProtoField.new("Stock", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.stock", ftypes.STRING, nil, nil, nil, "Denotes the security symbol for the issue in the Nasdaq execution system")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.timestamp = ProtoField.new("Timestamp", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.timestamp", ftypes.UINT64, nil, nil, nil, "Nanoseconds since midnight")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.tracking_number = ProtoField.new("Tracking Number", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.trackingnumber", ftypes.UINT16, nil, nil, nil, "Nasdaq internal tracking number")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.trading_state = ProtoField.new("Trading State", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.tradingstate", ftypes.STRING, nil, nil, nil, "Indicates the current trading state for the stock")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.upper_auction_collar_price = ProtoField.new("Upper Auction Collar Price", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.upperauctioncollarprice", ftypes.DOUBLE, nil, nil, nil, "Indicates the price of the Upper Auction Collar Threshold")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.upper_price_range_collar = ProtoField.new("Upper Price Range Collar", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.upperpricerangecollar", ftypes.DOUBLE, nil, nil, nil, "Indicates the price of the Upper Auction Collar Threshold (10% above the Near Execution Price)")

-- Nasdaq NsmEquities Aggregated Itch 2.0.2026 Framing
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.message = ProtoField.new("Message", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.message", ftypes.STRING, nil, nil, nil, "Mold Udp64 Message")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.message_header = ProtoField.new("Message Header", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.messageheader", ftypes.STRING, nil, nil, nil, "Mold Udp 64 Message Header")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.packet = ProtoField.new("Packet", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.packet", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.packet_header = ProtoField.new("Packet Header", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.packetheader", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet Header")

-- Nasdaq NsmEquities Aggregated 2.0.2026 Application Messages
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.direct_listing_with_capital_raise_price_discovery_message = ProtoField.new("Direct Listing With Capital Raise Price Discovery Message", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.directlistingwithcapitalraisepricediscoverymessage", ftypes.STRING, nil, nil, nil, "Disseminated only for Direct Listing with Capital Raise securities once per second after the DLCR volatility test has successfully passed")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.ipo_quoting_period_update_message = ProtoField.new("Ipo Quoting Period Update Message", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.ipoquotingperiodupdatemessage", ftypes.STRING, nil, nil, nil, "Indicates the anticipated IPO quotation release time of a security")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.luld_auction_collar_message = ProtoField.new("Luld Auction Collar Message", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.luldauctioncollarmessage", ftypes.STRING, nil, nil, nil, "Indicates the auction collar thresholds within which a paused security can reopen following a LULD Trading Pause")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.market_participant_position_message = ProtoField.new("Market Participant Position Message", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.marketparticipantpositionmessage", ftypes.STRING, nil, nil, nil, "Provides the Primary Market Maker status, Market Maker mode and Market Participant state for each Nasdaq market participant firm registered in an issue")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.mwcb_decline_level_message = ProtoField.new("Mwcb Decline Level Message", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.mwcbdeclinelevelmessage", ftypes.STRING, nil, nil, nil, "Informs data recipients what the daily MWCB breach points are set to for the current trading day")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.mwcb_status_message = ProtoField.new("Mwcb Status Message", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.mwcbstatusmessage", ftypes.STRING, nil, nil, nil, "Informs data recipients when a MWCB has breached one of the established levels")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.net_order_imbalance_indicator_message = ProtoField.new("Net Order Imbalance Indicator Message", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.netorderimbalanceindicatormessage", ftypes.STRING, nil, nil, nil, "Net Order Imbalance Indicator disseminated for Opening, Closing, Halt/IPO/Pause, and Extended Trading Close crosses")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.operational_halt_message = ProtoField.new("Operational Halt Message", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.operationalhaltmessage", ftypes.STRING, nil, nil, nil, "Indicates the current Operational Status of a security specific to the designated Market Center")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.price_level_update_message = ProtoField.new("Price Level Update Message", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.pricelevelupdatemessage", ftypes.STRING, nil, nil, nil, "Disseminated whenever the aggregated position at a price level changes")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.reg_sho_short_sale_price_test_restricted_indicator_message = ProtoField.new("Reg Sho Short Sale Price Test Restricted Indicator Message", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.regshoshortsalepricetestrestrictedindicatormessage", ftypes.STRING, nil, nil, nil, "Indicates the Reg SHO Short Sale Price Test Restriction status for a security")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.retail_price_improvement_indicator_message = ProtoField.new("Retail Price Improvement Indicator Message", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.retailpriceimprovementindicatormessage", ftypes.STRING, nil, nil, nil, "Identifies a retail interest indication of the Bid, Ask or both for Nasdaq-listed securities")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.stock_directory_message = ProtoField.new("Stock Directory Message", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.stockdirectorymessage", ftypes.STRING, nil, nil, nil, "Disseminates stock directory information for all active symbols in the Nasdaq execution system")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.stock_trading_action_message = ProtoField.new("Stock Trading Action Message", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.stocktradingactionmessage", ftypes.STRING, nil, nil, nil, "Indicates the current trading status of a security to the trading community")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.system_event_message = ProtoField.new("System Event Message", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.systemeventmessage", ftypes.STRING, nil, nil, nil, "Signal a market or data feed handler event")

-- Nasdaq NsmEquities Aggregated 2.0.2026 Session Messages
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.end_of_session = ProtoField.new("End Of Session", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.endofsession", ftypes.BYTES, nil, nil, nil, "Mold Udp64 end of session")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.heartbeat = ProtoField.new("Heartbeat", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.heartbeat", ftypes.BYTES, nil, nil, nil, "Mold Udp64 heartbeat")

-- Nasdaq NsmEquities Aggregated Itch 2.0.2026 Generated Fields
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.message_index = ProtoField.new("Message Index", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.messageindex", ftypes.UINT16)
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "nasdaq.nsmequities.aggregated.itch.v2.0.2026.messagesequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Nasdaq NsmEquities Aggregated Itch 2.0.2026 Formatting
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
nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Nasdaq NsmEquities Aggregated Itch 2.0.2026 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.indexes = true
show.sequences = true

-- Register Nasdaq NsmEquities Aggregated Itch 2.0.2026 Show Options
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.prefs.show_application_messages then
    show.application_messages = omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.prefs.show_application_messages
  end
  if show.headers ~= omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.prefs.show_headers then
    show.headers = omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.prefs.show_headers
  end
  if show.structs ~= omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.prefs.show_structs then
    show.structs = omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.prefs.show_structs
  end
  if show.indexes ~= omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.prefs.show_indexes then
    show.indexes = omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.prefs.show_indexes
  end
  if show.sequences ~= omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.prefs.show_sequences then
    show.sequences = omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.prefs.show_sequences
  end
  if nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp_format ~= omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.prefs.timestamp_format then
    nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp_format = omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.prefs.timestamp_format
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
-- Nasdaq NsmEquities Aggregated Itch 2.0.2026 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Aggregate Shares: Reflects the total number of shares displayed in the Nasdaq execution system
-- for ALL participants at this price level

nasdaq_nsmequities_aggregated_itch_v2_0_2026.aggregate_shares = {}

-- Size: Aggregate Shares
nasdaq_nsmequities_aggregated_itch_v2_0_2026.aggregate_shares.size = 4

-- Parse: Aggregate Shares
nasdaq_nsmequities_aggregated_itch_v2_0_2026.aggregate_shares.parse = TvbRange.uint

-- Display: Aggregate Shares
nasdaq_nsmequities_aggregated_itch_v2_0_2026.aggregate_shares.display = function(value)
  return "Aggregate Shares: "..value
end

-- Dissect: Aggregate Shares
nasdaq_nsmequities_aggregated_itch_v2_0_2026.aggregate_shares.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.aggregate_shares.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.aggregate_shares.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.aggregate_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.aggregate_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Collar Extension: Indicates the number of the extensions to the Reopening Auction

nasdaq_nsmequities_aggregated_itch_v2_0_2026.auction_collar_extension = {}

-- Size: Auction Collar Extension
nasdaq_nsmequities_aggregated_itch_v2_0_2026.auction_collar_extension.size = 4

-- Parse: Auction Collar Extension
nasdaq_nsmequities_aggregated_itch_v2_0_2026.auction_collar_extension.parse = TvbRange.uint

-- Display: Auction Collar Extension
nasdaq_nsmequities_aggregated_itch_v2_0_2026.auction_collar_extension.display = function(value)
  return "Auction Collar Extension: "..value
end

-- Dissect: Auction Collar Extension
nasdaq_nsmequities_aggregated_itch_v2_0_2026.auction_collar_extension.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.auction_collar_extension.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.auction_collar_extension.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.auction_collar_extension.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.auction_collar_extension, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Collar Reference Price: Reference price used to set the Auction Collars

nasdaq_nsmequities_aggregated_itch_v2_0_2026.auction_collar_reference_price = {}

-- Size: Auction Collar Reference Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.auction_collar_reference_price.size = 4

-- Parse: Auction Collar Reference Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.auction_collar_reference_price.parse = TvbRange.uint

-- Display: Auction Collar Reference Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.auction_collar_reference_price.display = function(value)
  return "Auction Collar Reference Price: "..value
end

-- Translate: Auction Collar Reference Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.auction_collar_reference_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Auction Collar Reference Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.auction_collar_reference_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.auction_collar_reference_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_aggregated_itch_v2_0_2026.auction_collar_reference_price.parse(range)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.auction_collar_reference_price.translate(raw)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.auction_collar_reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.auction_collar_reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Authenticity: Denotes if an issue or quoting participant record is set up in live/production,
-- test, or demo state

nasdaq_nsmequities_aggregated_itch_v2_0_2026.authenticity = {}

-- Size: Authenticity
nasdaq_nsmequities_aggregated_itch_v2_0_2026.authenticity.size = 1

-- Parse: Authenticity
nasdaq_nsmequities_aggregated_itch_v2_0_2026.authenticity.parse = TvbRange.string

-- Display: Authenticity
nasdaq_nsmequities_aggregated_itch_v2_0_2026.authenticity.labels = {
  ["P"] = "Authenticity: Live Production (P)",
  ["T"] = "Authenticity: Test (T)",
}

nasdaq_nsmequities_aggregated_itch_v2_0_2026.authenticity.display = function(value)
  return nasdaq_nsmequities_aggregated_itch_v2_0_2026.authenticity.labels[value] or "Authenticity: Unknown("..value..")"
end

-- Dissect: Authenticity
nasdaq_nsmequities_aggregated_itch_v2_0_2026.authenticity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.authenticity.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.authenticity.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.authenticity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.authenticity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Breached Level: Denotes the MWCB Level that was breached

nasdaq_nsmequities_aggregated_itch_v2_0_2026.breached_level = {}

-- Size: Breached Level
nasdaq_nsmequities_aggregated_itch_v2_0_2026.breached_level.size = 1

-- Parse: Breached Level
nasdaq_nsmequities_aggregated_itch_v2_0_2026.breached_level.parse = TvbRange.string

-- Display: Breached Level
nasdaq_nsmequities_aggregated_itch_v2_0_2026.breached_level.labels = {
  ["1"] = "Breached Level: Level 1 (1)",
  ["2"] = "Breached Level: Level 2 (2)",
  ["3"] = "Breached Level: Level 3 (3)",
}

nasdaq_nsmequities_aggregated_itch_v2_0_2026.breached_level.display = function(value)
  return nasdaq_nsmequities_aggregated_itch_v2_0_2026.breached_level.labels[value] or "Breached Level: Unknown("..value..")"
end

-- Dissect: Breached Level
nasdaq_nsmequities_aggregated_itch_v2_0_2026.breached_level.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.breached_level.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.breached_level.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.breached_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.breached_level, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross Type: The type of Nasdaq cross for which the NOII message is being generated

nasdaq_nsmequities_aggregated_itch_v2_0_2026.cross_type = {}

-- Size: Cross Type
nasdaq_nsmequities_aggregated_itch_v2_0_2026.cross_type.size = 1

-- Parse: Cross Type
nasdaq_nsmequities_aggregated_itch_v2_0_2026.cross_type.parse = TvbRange.string

-- Display: Cross Type
nasdaq_nsmequities_aggregated_itch_v2_0_2026.cross_type.labels = {
  ["O"] = "Cross Type: Nasdaq Opening Cross (O)",
  ["C"] = "Cross Type: Nasdaq Closing Cross (C)",
  ["H"] = "Cross Type: Cross For Ipo And Halted Paused Securities (H)",
  ["A"] = "Cross Type: Extended Trading Close (A)",
}

nasdaq_nsmequities_aggregated_itch_v2_0_2026.cross_type.display = function(value)
  return nasdaq_nsmequities_aggregated_itch_v2_0_2026.cross_type.labels[value] or "Cross Type: Unknown("..value..")"
end

-- Dissect: Cross Type
nasdaq_nsmequities_aggregated_itch_v2_0_2026.cross_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.cross_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.cross_type.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.cross_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.cross_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Reference Price: The price at which the NOII shares are being calculated

nasdaq_nsmequities_aggregated_itch_v2_0_2026.current_reference_price = {}

-- Size: Current Reference Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.current_reference_price.size = 4

-- Parse: Current Reference Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.current_reference_price.parse = TvbRange.uint

-- Display: Current Reference Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.current_reference_price.display = function(value)
  return "Current Reference Price: "..value
end

-- Translate: Current Reference Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.current_reference_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Current Reference Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.current_reference_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.current_reference_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_aggregated_itch_v2_0_2026.current_reference_price.parse(range)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.current_reference_price.translate(raw)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.current_reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.current_reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Etp Flag: Indicates whether the security is an exchange traded product

nasdaq_nsmequities_aggregated_itch_v2_0_2026.etp_flag = {}

-- Size: Etp Flag
nasdaq_nsmequities_aggregated_itch_v2_0_2026.etp_flag.size = 1

-- Parse: Etp Flag
nasdaq_nsmequities_aggregated_itch_v2_0_2026.etp_flag.parse = TvbRange.string

-- Display: Etp Flag
nasdaq_nsmequities_aggregated_itch_v2_0_2026.etp_flag.display = function(value)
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
nasdaq_nsmequities_aggregated_itch_v2_0_2026.etp_flag.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.etp_flag.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.etp_flag.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.etp_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.etp_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Etp Leverage Factor: Tracks the integral relationship of the ETP to the underlying index

nasdaq_nsmequities_aggregated_itch_v2_0_2026.etp_leverage_factor = {}

-- Size: Etp Leverage Factor
nasdaq_nsmequities_aggregated_itch_v2_0_2026.etp_leverage_factor.size = 4

-- Parse: Etp Leverage Factor
nasdaq_nsmequities_aggregated_itch_v2_0_2026.etp_leverage_factor.parse = TvbRange.uint

-- Display: Etp Leverage Factor
nasdaq_nsmequities_aggregated_itch_v2_0_2026.etp_leverage_factor.display = function(value)
  return "Etp Leverage Factor: "..value
end

-- Dissect: Etp Leverage Factor
nasdaq_nsmequities_aggregated_itch_v2_0_2026.etp_leverage_factor.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.etp_leverage_factor.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.etp_leverage_factor.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.etp_leverage_factor.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.etp_leverage_factor, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Code: See System Event Codes below

nasdaq_nsmequities_aggregated_itch_v2_0_2026.event_code = {}

-- Size: Event Code
nasdaq_nsmequities_aggregated_itch_v2_0_2026.event_code.size = 1

-- Parse: Event Code
nasdaq_nsmequities_aggregated_itch_v2_0_2026.event_code.parse = TvbRange.string

-- Display: Event Code
nasdaq_nsmequities_aggregated_itch_v2_0_2026.event_code.labels = {
  ["O"] = "Event Code: Start Of Messages (O)",
  ["S"] = "Event Code: Start Of System Hours (S)",
  ["Q"] = "Event Code: Start Of Market Hours (Q)",
  ["X"] = "Event Code: Clear Noii (X)",
  ["M"] = "Event Code: End Of Market Hours (M)",
  ["E"] = "Event Code: End Of System Hours (E)",
  ["C"] = "Event Code: End Of Messages (C)",
}

nasdaq_nsmequities_aggregated_itch_v2_0_2026.event_code.display = function(value)
  return nasdaq_nsmequities_aggregated_itch_v2_0_2026.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
nasdaq_nsmequities_aggregated_itch_v2_0_2026.event_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.event_code.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.event_code.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Far Price: A hypothetical auction-clearing price for cross orders only

nasdaq_nsmequities_aggregated_itch_v2_0_2026.far_price = {}

-- Size: Far Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.far_price.size = 4

-- Parse: Far Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.far_price.parse = TvbRange.uint

-- Display: Far Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.far_price.display = function(value)
  return "Far Price: "..value
end

-- Translate: Far Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.far_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Far Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.far_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.far_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_aggregated_itch_v2_0_2026.far_price.parse(range)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.far_price.translate(raw)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.far_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.far_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Financial Status Indicator: For Nasdaq-listed issues, indicates when a firm is not in compliance
-- with Nasdaq continued listing requirements

nasdaq_nsmequities_aggregated_itch_v2_0_2026.financial_status_indicator = {}

-- Size: Financial Status Indicator
nasdaq_nsmequities_aggregated_itch_v2_0_2026.financial_status_indicator.size = 1

-- Parse: Financial Status Indicator
nasdaq_nsmequities_aggregated_itch_v2_0_2026.financial_status_indicator.parse = TvbRange.string

-- Display: Financial Status Indicator
nasdaq_nsmequities_aggregated_itch_v2_0_2026.financial_status_indicator.display = function(value)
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
    return "Financial Status Indicator: Creations Andor Redemptions Suspended For Exchange Traded Product (C)"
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
nasdaq_nsmequities_aggregated_itch_v2_0_2026.financial_status_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.financial_status_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.financial_status_indicator.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.financial_status_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.financial_status_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Imbalance Direction: The market side of the order imbalance

nasdaq_nsmequities_aggregated_itch_v2_0_2026.imbalance_direction = {}

-- Size: Imbalance Direction
nasdaq_nsmequities_aggregated_itch_v2_0_2026.imbalance_direction.size = 1

-- Parse: Imbalance Direction
nasdaq_nsmequities_aggregated_itch_v2_0_2026.imbalance_direction.parse = TvbRange.string

-- Display: Imbalance Direction
nasdaq_nsmequities_aggregated_itch_v2_0_2026.imbalance_direction.labels = {
  ["B"] = "Imbalance Direction: Buy Imbalance (B)",
  ["S"] = "Imbalance Direction: Sell Imbalance (S)",
  ["N"] = "Imbalance Direction: No Imbalance (N)",
  ["O"] = "Imbalance Direction: Insufficient Orders (O)",
  ["P"] = "Imbalance Direction: Paused (P)",
}

nasdaq_nsmequities_aggregated_itch_v2_0_2026.imbalance_direction.display = function(value)
  return nasdaq_nsmequities_aggregated_itch_v2_0_2026.imbalance_direction.labels[value] or "Imbalance Direction: Unknown("..value..")"
end

-- Dissect: Imbalance Direction
nasdaq_nsmequities_aggregated_itch_v2_0_2026.imbalance_direction.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.imbalance_direction.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.imbalance_direction.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.imbalance_direction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.imbalance_direction, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Imbalance Shares: The number of shares not paired at the Current Reference Price

nasdaq_nsmequities_aggregated_itch_v2_0_2026.imbalance_shares = {}

-- Size: Imbalance Shares
nasdaq_nsmequities_aggregated_itch_v2_0_2026.imbalance_shares.size = 8

-- Parse: Imbalance Shares
nasdaq_nsmequities_aggregated_itch_v2_0_2026.imbalance_shares.parse = TvbRange.uint64

-- Display: Imbalance Shares
nasdaq_nsmequities_aggregated_itch_v2_0_2026.imbalance_shares.display = function(value)
  return "Imbalance Shares: "..value
end

-- Dissect: Imbalance Shares
nasdaq_nsmequities_aggregated_itch_v2_0_2026.imbalance_shares.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.imbalance_shares.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.imbalance_shares.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.imbalance_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.imbalance_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Interest Flag: Indicates the side(s) on which RPI orders are available

nasdaq_nsmequities_aggregated_itch_v2_0_2026.interest_flag = {}

-- Size: Interest Flag
nasdaq_nsmequities_aggregated_itch_v2_0_2026.interest_flag.size = 1

-- Parse: Interest Flag
nasdaq_nsmequities_aggregated_itch_v2_0_2026.interest_flag.parse = TvbRange.string

-- Display: Interest Flag
nasdaq_nsmequities_aggregated_itch_v2_0_2026.interest_flag.labels = {
  ["B"] = "Interest Flag: Buy Side (B)",
  ["S"] = "Interest Flag: Sell Side (S)",
  ["A"] = "Interest Flag: Both Sides (A)",
  ["N"] = "Interest Flag: No Rpi Orders (N)",
}

nasdaq_nsmequities_aggregated_itch_v2_0_2026.interest_flag.display = function(value)
  return nasdaq_nsmequities_aggregated_itch_v2_0_2026.interest_flag.labels[value] or "Interest Flag: Unknown("..value..")"
end

-- Dissect: Interest Flag
nasdaq_nsmequities_aggregated_itch_v2_0_2026.interest_flag.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.interest_flag.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.interest_flag.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.interest_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.interest_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Inverse Indicator: Indicates the directional relationship between the ETP and Underlying index

nasdaq_nsmequities_aggregated_itch_v2_0_2026.inverse_indicator = {}

-- Size: Inverse Indicator
nasdaq_nsmequities_aggregated_itch_v2_0_2026.inverse_indicator.size = 1

-- Parse: Inverse Indicator
nasdaq_nsmequities_aggregated_itch_v2_0_2026.inverse_indicator.parse = TvbRange.string

-- Display: Inverse Indicator
nasdaq_nsmequities_aggregated_itch_v2_0_2026.inverse_indicator.labels = {
  ["Y"] = "Inverse Indicator: Inverse (Y)",
  ["N"] = "Inverse Indicator: Not Inverse (N)",
}

nasdaq_nsmequities_aggregated_itch_v2_0_2026.inverse_indicator.display = function(value)
  return nasdaq_nsmequities_aggregated_itch_v2_0_2026.inverse_indicator.labels[value] or "Inverse Indicator: Unknown("..value..")"
end

-- Dissect: Inverse Indicator
nasdaq_nsmequities_aggregated_itch_v2_0_2026.inverse_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.inverse_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.inverse_indicator.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.inverse_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.inverse_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ipo Flag: Indicates if the Nasdaq security is set up for IPO release

nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_flag = {}

-- Size: Ipo Flag
nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_flag.size = 1

-- Parse: Ipo Flag
nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_flag.parse = TvbRange.string

-- Display: Ipo Flag
nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_flag.display = function(value)
  if value == "Y" then
    return "Ipo Flag: Ipo Security (Y)"
  end
  if value == "N" then
    return "Ipo Flag: Not Ipo (N)"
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
nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_flag.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_flag.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_flag.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.ipo_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ipo Price: Denotes the IPO Price to be used for intraday net change calculations

nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_price = {}

-- Size: Ipo Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_price.size = 4

-- Parse: Ipo Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_price.parse = TvbRange.uint

-- Display: Ipo Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_price.display = function(value)
  return "Ipo Price: "..value
end

-- Translate: Ipo Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Ipo Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_price.parse(range)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_price.translate(raw)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.ipo_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ipo Quotation Release Qualifier: Indicates the status of the IPO quotation release

nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_quotation_release_qualifier = {}

-- Size: Ipo Quotation Release Qualifier
nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_quotation_release_qualifier.size = 1

-- Parse: Ipo Quotation Release Qualifier
nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_quotation_release_qualifier.parse = TvbRange.string

-- Display: Ipo Quotation Release Qualifier
nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_quotation_release_qualifier.labels = {
  ["A"] = "Ipo Quotation Release Qualifier: Anticipated Quotation Release Time (A)",
  ["C"] = "Ipo Quotation Release Qualifier: Ipo Release Canceled Postponed (C)",
}

nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_quotation_release_qualifier.display = function(value)
  return nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_quotation_release_qualifier.labels[value] or "Ipo Quotation Release Qualifier: Unknown("..value..")"
end

-- Dissect: Ipo Quotation Release Qualifier
nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_quotation_release_qualifier.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_quotation_release_qualifier.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_quotation_release_qualifier.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_quotation_release_qualifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.ipo_quotation_release_qualifier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ipo Quotation Release Time: Denotes the IPO release time, in seconds since midnight, for
-- quotation to the nearest second

nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_quotation_release_time = {}

-- Size: Ipo Quotation Release Time
nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_quotation_release_time.size = 4

-- Parse: Ipo Quotation Release Time
nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_quotation_release_time.parse = TvbRange.uint

-- Display: Ipo Quotation Release Time
nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_quotation_release_time.display = function(value)
  return "Ipo Quotation Release Time: "..value
end

-- Dissect: Ipo Quotation Release Time
nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_quotation_release_time.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_quotation_release_time.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_quotation_release_time.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_quotation_release_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.ipo_quotation_release_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issue Classification: Identifies the security class for the issue as assigned by Nasdaq

nasdaq_nsmequities_aggregated_itch_v2_0_2026.issue_classification = {}

-- Size: Issue Classification
nasdaq_nsmequities_aggregated_itch_v2_0_2026.issue_classification.size = 1

-- Parse: Issue Classification
nasdaq_nsmequities_aggregated_itch_v2_0_2026.issue_classification.parse = TvbRange.string

-- Display: Issue Classification
nasdaq_nsmequities_aggregated_itch_v2_0_2026.issue_classification.labels = {
  ["A"] = "Issue Classification: American Depositary Share (A)",
  ["B"] = "Issue Classification: Bond (B)",
  ["C"] = "Issue Classification: Common Stock (C)",
  ["F"] = "Issue Classification: Depository Receipt (F)",
  ["I"] = "Issue Classification: Sec 144 A (I)",
  ["L"] = "Issue Classification: Limited Partnership (L)",
  ["N"] = "Issue Classification: Notes (N)",
  ["O"] = "Issue Classification: Ordinary Share (O)",
  ["P"] = "Issue Classification: Preferred Stock (P)",
  ["Q"] = "Issue Classification: Other Securities (Q)",
  ["R"] = "Issue Classification: Right (R)",
  ["S"] = "Issue Classification: Shares Of Beneficial Interest (S)",
  ["T"] = "Issue Classification: Convertible Debenture (T)",
  ["U"] = "Issue Classification: Unit (U)",
  ["V"] = "Issue Classification: Units Benif Int (V)",
  ["W"] = "Issue Classification: Warrant (W)",
}

nasdaq_nsmequities_aggregated_itch_v2_0_2026.issue_classification.display = function(value)
  return nasdaq_nsmequities_aggregated_itch_v2_0_2026.issue_classification.labels[value] or "Issue Classification: Unknown("..value..")"
end

-- Dissect: Issue Classification
nasdaq_nsmequities_aggregated_itch_v2_0_2026.issue_classification.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.issue_classification.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.issue_classification.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.issue_classification.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.issue_classification, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issue Sub Type: Identifies the security sub-type for the issue as assigned by Nasdaq

nasdaq_nsmequities_aggregated_itch_v2_0_2026.issue_sub_type = {}

-- Size: Issue Sub Type
nasdaq_nsmequities_aggregated_itch_v2_0_2026.issue_sub_type.size = 2

-- Display: Issue Sub Type
nasdaq_nsmequities_aggregated_itch_v2_0_2026.issue_sub_type.labels = {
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
  ["EN"] = "Issue Sub Type: Exchange Traded Notes (EN)",
  ["EM"] = "Issue Sub Type: Exchange Traded Managed Funds (EM)",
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
  ["LL"] = "Issue Sub Type: Limited Liability Company (LL)",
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

nasdaq_nsmequities_aggregated_itch_v2_0_2026.issue_sub_type.display = function(value)
  return nasdaq_nsmequities_aggregated_itch_v2_0_2026.issue_sub_type.labels[value] or "Issue Sub Type: Unknown("..value..")"
end

-- Dissect: Issue Sub Type
nasdaq_nsmequities_aggregated_itch_v2_0_2026.issue_sub_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.issue_sub_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.issue_sub_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.issue_sub_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Level 1: Denotes the MWCB Level 1 Value

nasdaq_nsmequities_aggregated_itch_v2_0_2026.level_1 = {}

-- Size: Level 1
nasdaq_nsmequities_aggregated_itch_v2_0_2026.level_1.size = 8

-- Parse: Level 1
nasdaq_nsmequities_aggregated_itch_v2_0_2026.level_1.parse = TvbRange.uint64

-- Display: Level 1
nasdaq_nsmequities_aggregated_itch_v2_0_2026.level_1.display = function(value)
  return "Level 1: "..value
end

-- Translate: Level 1
nasdaq_nsmequities_aggregated_itch_v2_0_2026.level_1.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Level 1
nasdaq_nsmequities_aggregated_itch_v2_0_2026.level_1.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.level_1.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_aggregated_itch_v2_0_2026.level_1.parse(range)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.level_1.translate(raw)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.level_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.level_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Level 2: Denotes the MWCB Level 2 Value

nasdaq_nsmequities_aggregated_itch_v2_0_2026.level_2 = {}

-- Size: Level 2
nasdaq_nsmequities_aggregated_itch_v2_0_2026.level_2.size = 8

-- Parse: Level 2
nasdaq_nsmequities_aggregated_itch_v2_0_2026.level_2.parse = TvbRange.uint64

-- Display: Level 2
nasdaq_nsmequities_aggregated_itch_v2_0_2026.level_2.display = function(value)
  return "Level 2: "..value
end

-- Translate: Level 2
nasdaq_nsmequities_aggregated_itch_v2_0_2026.level_2.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Level 2
nasdaq_nsmequities_aggregated_itch_v2_0_2026.level_2.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.level_2.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_aggregated_itch_v2_0_2026.level_2.parse(range)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.level_2.translate(raw)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.level_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.level_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Level 3: Denotes the MWCB Level 3 Value

nasdaq_nsmequities_aggregated_itch_v2_0_2026.level_3 = {}

-- Size: Level 3
nasdaq_nsmequities_aggregated_itch_v2_0_2026.level_3.size = 8

-- Parse: Level 3
nasdaq_nsmequities_aggregated_itch_v2_0_2026.level_3.parse = TvbRange.uint64

-- Display: Level 3
nasdaq_nsmequities_aggregated_itch_v2_0_2026.level_3.display = function(value)
  return "Level 3: "..value
end

-- Translate: Level 3
nasdaq_nsmequities_aggregated_itch_v2_0_2026.level_3.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Level 3
nasdaq_nsmequities_aggregated_itch_v2_0_2026.level_3.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.level_3.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_aggregated_itch_v2_0_2026.level_3.parse(range)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.level_3.translate(raw)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.level_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.level_3, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lower Auction Collar Price: Indicates the price of the Lower Auction Collar Threshold

nasdaq_nsmequities_aggregated_itch_v2_0_2026.lower_auction_collar_price = {}

-- Size: Lower Auction Collar Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.lower_auction_collar_price.size = 4

-- Parse: Lower Auction Collar Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.lower_auction_collar_price.parse = TvbRange.uint

-- Display: Lower Auction Collar Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.lower_auction_collar_price.display = function(value)
  return "Lower Auction Collar Price: "..value
end

-- Translate: Lower Auction Collar Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.lower_auction_collar_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Lower Auction Collar Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.lower_auction_collar_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.lower_auction_collar_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_aggregated_itch_v2_0_2026.lower_auction_collar_price.parse(range)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.lower_auction_collar_price.translate(raw)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.lower_auction_collar_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.lower_auction_collar_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lower Price Range Collar: Indicates the price of the Lower Auction Collar Threshold (10% below
-- the Near Execution Price)

nasdaq_nsmequities_aggregated_itch_v2_0_2026.lower_price_range_collar = {}

-- Size: Lower Price Range Collar
nasdaq_nsmequities_aggregated_itch_v2_0_2026.lower_price_range_collar.size = 4

-- Parse: Lower Price Range Collar
nasdaq_nsmequities_aggregated_itch_v2_0_2026.lower_price_range_collar.parse = TvbRange.uint

-- Display: Lower Price Range Collar
nasdaq_nsmequities_aggregated_itch_v2_0_2026.lower_price_range_collar.display = function(value)
  return "Lower Price Range Collar: "..value
end

-- Translate: Lower Price Range Collar
nasdaq_nsmequities_aggregated_itch_v2_0_2026.lower_price_range_collar.translate = function(raw)
  return raw/10000
end

-- Dissect: Lower Price Range Collar
nasdaq_nsmequities_aggregated_itch_v2_0_2026.lower_price_range_collar.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.lower_price_range_collar.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_aggregated_itch_v2_0_2026.lower_price_range_collar.parse(range)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.lower_price_range_collar.translate(raw)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.lower_price_range_collar.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.lower_price_range_collar, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Luld Reference Price Tier: Indicates which Limit Up / Limit Down price band calculation parameter
-- is to be used for the instrument

nasdaq_nsmequities_aggregated_itch_v2_0_2026.luld_reference_price_tier = {}

-- Size: Luld Reference Price Tier
nasdaq_nsmequities_aggregated_itch_v2_0_2026.luld_reference_price_tier.size = 1

-- Parse: Luld Reference Price Tier
nasdaq_nsmequities_aggregated_itch_v2_0_2026.luld_reference_price_tier.parse = TvbRange.string

-- Display: Luld Reference Price Tier
nasdaq_nsmequities_aggregated_itch_v2_0_2026.luld_reference_price_tier.display = function(value)
  if value == "1" then
    return "Luld Reference Price Tier: Tier 1 (1)"
  end
  if value == "2" then
    return "Luld Reference Price Tier: Tier 2 (2)"
  end
  if value == " " then
    return "Luld Reference Price Tier: Not Available (<whitespace>)"
  end

  return "Luld Reference Price Tier: Unknown("..value..")"
end

-- Dissect: Luld Reference Price Tier
nasdaq_nsmequities_aggregated_itch_v2_0_2026.luld_reference_price_tier.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.luld_reference_price_tier.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.luld_reference_price_tier.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.luld_reference_price_tier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.luld_reference_price_tier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Category: Indicates Listing market or listing market tier for the issue

nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_category = {}

-- Size: Market Category
nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_category.size = 1

-- Parse: Market Category
nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_category.parse = TvbRange.string

-- Display: Market Category
nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_category.display = function(value)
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
    return "Market Category: New York Stock Exchange (N)"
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
    return "Market Category: Bats Z Exchange (Z)"
  end
  if value == "V" then
    return "Market Category: Investors Exchange Llc (V)"
  end
  if value == "F" then
    return "Market Category: Texas Exchange (F)"
  end
  if value == " " then
    return "Market Category: Not Available (<whitespace>)"
  end

  return "Market Category: Unknown("..value..")"
end

-- Dissect: Market Category
nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_category.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_category.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_category.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.market_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Code: Identifies the Market Center for which the Operational Halt is declared

nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_code = {}

-- Size: Market Code
nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_code.size = 1

-- Parse: Market Code
nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_code.parse = TvbRange.string

-- Display: Market Code
nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_code.labels = {
  ["Q"] = "Market Code: Nasdaq (Q)",
  ["B"] = "Market Code: Nasdaq Texas (B)",
  ["X"] = "Market Code: Psx (X)",
}

nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_code.display = function(value)
  return nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_code.labels[value] or "Market Code: Unknown("..value..")"
end

-- Dissect: Market Code
nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_code.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_code.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.market_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Maker Mode: Indicates the quoting participant's registration status in relation to SEC
-- Rules 101 and 104 of Regulation M

nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_maker_mode = {}

-- Size: Market Maker Mode
nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_maker_mode.size = 1

-- Parse: Market Maker Mode
nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_maker_mode.parse = TvbRange.string

-- Display: Market Maker Mode
nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_maker_mode.labels = {
  ["N"] = "Market Maker Mode: Normal (N)",
  ["P"] = "Market Maker Mode: Passive (P)",
  ["S"] = "Market Maker Mode: Syndicate (S)",
  ["R"] = "Market Maker Mode: Pre Syndicate (R)",
  ["L"] = "Market Maker Mode: Penalty (L)",
}

nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_maker_mode.display = function(value)
  return nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_maker_mode.labels[value] or "Market Maker Mode: Unknown("..value..")"
end

-- Dissect: Market Maker Mode
nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_maker_mode.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_maker_mode.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_maker_mode.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_maker_mode.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.market_maker_mode, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Participant State: Indicates the market participant's current registration status in the
-- issue

nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_participant_state = {}

-- Size: Market Participant State
nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_participant_state.size = 1

-- Parse: Market Participant State
nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_participant_state.parse = TvbRange.string

-- Display: Market Participant State
nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_participant_state.labels = {
  ["A"] = "Market Participant State: Active (A)",
  ["E"] = "Market Participant State: Excused Withdrawn (E)",
  ["W"] = "Market Participant State: Withdrawn (W)",
  ["S"] = "Market Participant State: Suspended (S)",
  ["D"] = "Market Participant State: Deleted (D)",
}

nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_participant_state.display = function(value)
  return nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_participant_state.labels[value] or "Market Participant State: Unknown("..value..")"
end

-- Dissect: Market Participant State
nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_participant_state.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_participant_state.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_participant_state.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_participant_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.market_participant_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Side: Denotes the side of the market associated with the price level update

nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_side = {}

-- Size: Market Side
nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_side.size = 1

-- Parse: Market Side
nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_side.parse = TvbRange.string

-- Display: Market Side
nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_side.labels = {
  ["B"] = "Market Side: Buy Order (B)",
  ["S"] = "Market Side: Sell Order (S)",
}

nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_side.display = function(value)
  return nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_side.labels[value] or "Market Side: Unknown("..value..")"
end

-- Dissect: Market Side
nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_side.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_side.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_side.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.market_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Maximum Allowable Price: 80% above Registration Statement Highest Price

nasdaq_nsmequities_aggregated_itch_v2_0_2026.maximum_allowable_price = {}

-- Size: Maximum Allowable Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.maximum_allowable_price.size = 4

-- Parse: Maximum Allowable Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.maximum_allowable_price.parse = TvbRange.uint

-- Display: Maximum Allowable Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.maximum_allowable_price.display = function(value)
  return "Maximum Allowable Price: "..value
end

-- Translate: Maximum Allowable Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.maximum_allowable_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Maximum Allowable Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.maximum_allowable_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.maximum_allowable_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_aggregated_itch_v2_0_2026.maximum_allowable_price.parse(range)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.maximum_allowable_price.translate(raw)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.maximum_allowable_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.maximum_allowable_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_count = {}

-- Size: Message Count
nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_count.size = 2

-- Parse: Message Count
nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_count.parse = TvbRange.uint

-- Display: Message Count
nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_count.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_count.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_count.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of data message not including this field

nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_length = {}

-- Size: Message Length
nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_length.size = 2

-- Parse: Message Length
nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_length.parse = TvbRange.uint

-- Display: Message Length
nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_length.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_length.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_type = {}

-- Size: Message Type
nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_type.size = 1

-- Parse: Message Type
nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_type.parse = TvbRange.string

-- Display: Message Type
nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_type.labels = {
  ["S"] = "Message Type: System Event Message (S)",
  ["R"] = "Message Type: Stock Directory Message (R)",
  ["H"] = "Message Type: Stock Trading Action Message (H)",
  ["Y"] = "Message Type: Reg Sho Short Sale Price Test Restricted Indicator Message (Y)",
  ["P"] = "Message Type: Market Participant Position Message (P)",
  ["V"] = "Message Type: Mwcb Decline Level Message (V)",
  ["W"] = "Message Type: Mwcb Status Message (W)",
  ["K"] = "Message Type: Ipo Quoting Period Update Message (K)",
  ["J"] = "Message Type: Luld Auction Collar Message (J)",
  ["h"] = "Message Type: Operational Halt Message (h)",
  ["U"] = "Message Type: Price Level Update Message (U)",
  ["I"] = "Message Type: Net Order Imbalance Indicator Message (I)",
  ["N"] = "Message Type: Retail Price Improvement Indicator Message (N)",
  ["O"] = "Message Type: Direct Listing With Capital Raise Price Discovery Message (O)",
}

nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_type.display = function(value)
  return nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_type.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Minimum Allowable Price: 20% below Registration Statement Lower Price

nasdaq_nsmequities_aggregated_itch_v2_0_2026.minimum_allowable_price = {}

-- Size: Minimum Allowable Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.minimum_allowable_price.size = 4

-- Parse: Minimum Allowable Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.minimum_allowable_price.parse = TvbRange.uint

-- Display: Minimum Allowable Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.minimum_allowable_price.display = function(value)
  return "Minimum Allowable Price: "..value
end

-- Translate: Minimum Allowable Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.minimum_allowable_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Minimum Allowable Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.minimum_allowable_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.minimum_allowable_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_aggregated_itch_v2_0_2026.minimum_allowable_price.parse(range)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.minimum_allowable_price.translate(raw)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.minimum_allowable_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.minimum_allowable_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mpid: Denotes the market participant identifier for which the position message is being generated

nasdaq_nsmequities_aggregated_itch_v2_0_2026.mpid = {}

-- Size: Mpid
nasdaq_nsmequities_aggregated_itch_v2_0_2026.mpid.size = 4

-- Display: Mpid
nasdaq_nsmequities_aggregated_itch_v2_0_2026.mpid.display = function(value)
  return "Mpid: "..value
end

-- Dissect: Mpid
nasdaq_nsmequities_aggregated_itch_v2_0_2026.mpid.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.mpid.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.mpid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.mpid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Near Execution Price: The current reference price when the DLCR volatility test has successfully
-- passed

nasdaq_nsmequities_aggregated_itch_v2_0_2026.near_execution_price = {}

-- Size: Near Execution Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.near_execution_price.size = 4

-- Parse: Near Execution Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.near_execution_price.parse = TvbRange.uint

-- Display: Near Execution Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.near_execution_price.display = function(value)
  return "Near Execution Price: "..value
end

-- Translate: Near Execution Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.near_execution_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Near Execution Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.near_execution_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.near_execution_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_aggregated_itch_v2_0_2026.near_execution_price.parse(range)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.near_execution_price.translate(raw)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.near_execution_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.near_execution_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Near Execution Time: The time at which the near execution price was set

nasdaq_nsmequities_aggregated_itch_v2_0_2026.near_execution_time = {}

-- Size: Near Execution Time
nasdaq_nsmequities_aggregated_itch_v2_0_2026.near_execution_time.size = 8

-- Parse: Near Execution Time
nasdaq_nsmequities_aggregated_itch_v2_0_2026.near_execution_time.parse = TvbRange.uint64

-- Display: Near Execution Time
nasdaq_nsmequities_aggregated_itch_v2_0_2026.near_execution_time.display = function(value)
  return "Near Execution Time: "..value
end

-- Dissect: Near Execution Time
nasdaq_nsmequities_aggregated_itch_v2_0_2026.near_execution_time.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.near_execution_time.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.near_execution_time.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.near_execution_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.near_execution_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Near Price: A hypothetical auction-clearing price for cross orders as well as continuous orders

nasdaq_nsmequities_aggregated_itch_v2_0_2026.near_price = {}

-- Size: Near Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.near_price.size = 4

-- Parse: Near Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.near_price.parse = TvbRange.uint

-- Display: Near Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.near_price.display = function(value)
  return "Near Price: "..value
end

-- Translate: Near Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.near_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Near Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.near_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.near_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_aggregated_itch_v2_0_2026.near_price.parse(range)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.near_price.translate(raw)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.near_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.near_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Eligibility Status: Indicates if the security is eligible to be released for trading

nasdaq_nsmequities_aggregated_itch_v2_0_2026.open_eligibility_status = {}

-- Size: Open Eligibility Status
nasdaq_nsmequities_aggregated_itch_v2_0_2026.open_eligibility_status.size = 1

-- Parse: Open Eligibility Status
nasdaq_nsmequities_aggregated_itch_v2_0_2026.open_eligibility_status.parse = TvbRange.string

-- Display: Open Eligibility Status
nasdaq_nsmequities_aggregated_itch_v2_0_2026.open_eligibility_status.labels = {
  ["N"] = "Open Eligibility Status: Not Eligible (N)",
  ["Y"] = "Open Eligibility Status: Eligible (Y)",
}

nasdaq_nsmequities_aggregated_itch_v2_0_2026.open_eligibility_status.display = function(value)
  return nasdaq_nsmequities_aggregated_itch_v2_0_2026.open_eligibility_status.labels[value] or "Open Eligibility Status: Unknown("..value..")"
end

-- Dissect: Open Eligibility Status
nasdaq_nsmequities_aggregated_itch_v2_0_2026.open_eligibility_status.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.open_eligibility_status.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.open_eligibility_status.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.open_eligibility_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.open_eligibility_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Operational Halt Action: Indicates the current operational halt status

nasdaq_nsmequities_aggregated_itch_v2_0_2026.operational_halt_action = {}

-- Size: Operational Halt Action
nasdaq_nsmequities_aggregated_itch_v2_0_2026.operational_halt_action.size = 1

-- Parse: Operational Halt Action
nasdaq_nsmequities_aggregated_itch_v2_0_2026.operational_halt_action.parse = TvbRange.string

-- Display: Operational Halt Action
nasdaq_nsmequities_aggregated_itch_v2_0_2026.operational_halt_action.labels = {
  ["H"] = "Operational Halt Action: Operationally Halted (H)",
  ["T"] = "Operational Halt Action: Trading Resumed (T)",
}

nasdaq_nsmequities_aggregated_itch_v2_0_2026.operational_halt_action.display = function(value)
  return nasdaq_nsmequities_aggregated_itch_v2_0_2026.operational_halt_action.labels[value] or "Operational Halt Action: Unknown("..value..")"
end

-- Dissect: Operational Halt Action
nasdaq_nsmequities_aggregated_itch_v2_0_2026.operational_halt_action.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.operational_halt_action.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.operational_halt_action.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.operational_halt_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.operational_halt_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Paired Shares: The total number of shares that are eligible to be matched at the Current
-- Reference Price

nasdaq_nsmequities_aggregated_itch_v2_0_2026.paired_shares = {}

-- Size: Paired Shares
nasdaq_nsmequities_aggregated_itch_v2_0_2026.paired_shares.size = 8

-- Parse: Paired Shares
nasdaq_nsmequities_aggregated_itch_v2_0_2026.paired_shares.parse = TvbRange.uint64

-- Display: Paired Shares
nasdaq_nsmequities_aggregated_itch_v2_0_2026.paired_shares.display = function(value)
  return "Paired Shares: "..value
end

-- Dissect: Paired Shares
nasdaq_nsmequities_aggregated_itch_v2_0_2026.paired_shares.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.paired_shares.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.paired_shares.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.paired_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.paired_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Shares: Reflects the current number of shares displayed by this participant at this
-- price level

nasdaq_nsmequities_aggregated_itch_v2_0_2026.participant_shares = {}

-- Size: Participant Shares
nasdaq_nsmequities_aggregated_itch_v2_0_2026.participant_shares.size = 4

-- Parse: Participant Shares
nasdaq_nsmequities_aggregated_itch_v2_0_2026.participant_shares.parse = TvbRange.uint

-- Display: Participant Shares
nasdaq_nsmequities_aggregated_itch_v2_0_2026.participant_shares.display = function(value)
  return "Participant Shares: "..value
end

-- Dissect: Participant Shares
nasdaq_nsmequities_aggregated_itch_v2_0_2026.participant_shares.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.participant_shares.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.participant_shares.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.participant_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.participant_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Reflects the price associated with the update

nasdaq_nsmequities_aggregated_itch_v2_0_2026.price = {}

-- Size: Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.price.size = 4

-- Parse: Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.price.parse = TvbRange.uint

-- Display: Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.price.translate = function(raw)
  return raw/10000
end

-- Dissect: Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_aggregated_itch_v2_0_2026.price.parse(range)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.price.translate(raw)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Variation Indicator: Indicates the absolute value of the percentage of deviation of the
-- Near Indicative Clearing Price to the nearest Current Reference Price

nasdaq_nsmequities_aggregated_itch_v2_0_2026.price_variation_indicator = {}

-- Size: Price Variation Indicator
nasdaq_nsmequities_aggregated_itch_v2_0_2026.price_variation_indicator.size = 1

-- Parse: Price Variation Indicator
nasdaq_nsmequities_aggregated_itch_v2_0_2026.price_variation_indicator.parse = TvbRange.string

-- Display: Price Variation Indicator
nasdaq_nsmequities_aggregated_itch_v2_0_2026.price_variation_indicator.display = function(value)
  if value == "L" then
    return "Price Variation Indicator: Less Than 1% (L)"
  end
  if value == "1" then
    return "Price Variation Indicator: One To One Point Nine Nine Percent (1)"
  end
  if value == "2" then
    return "Price Variation Indicator: Two To Two Point Nine Nine Percent (2)"
  end
  if value == "3" then
    return "Price Variation Indicator: Three To Three Point Nine Nine Percent (3)"
  end
  if value == "4" then
    return "Price Variation Indicator: Four To Four Point Nine Nine Percent (4)"
  end
  if value == "5" then
    return "Price Variation Indicator: Five To Five Point Nine Nine Percent (5)"
  end
  if value == "6" then
    return "Price Variation Indicator: Six To Six Point Nine Nine Percent (6)"
  end
  if value == "7" then
    return "Price Variation Indicator: Seven To Seven Point Nine Nine Percent (7)"
  end
  if value == "8" then
    return "Price Variation Indicator: Eight To Eight Point Nine Nine Percent (8)"
  end
  if value == "9" then
    return "Price Variation Indicator: Nine To Nine Point Nine Nine Percent (9)"
  end
  if value == "A" then
    return "Price Variation Indicator: Ten To Nineteen Point Nine Nine Percent (A)"
  end
  if value == "B" then
    return "Price Variation Indicator: Twenty To Twenty Nine Point Nine Nine Percent (B)"
  end
  if value == "C" then
    return "Price Variation Indicator: Thirty Percent Or Greater (C)"
  end
  if value == " " then
    return "Price Variation Indicator: Cannot Be Calculated (<whitespace>)"
  end

  return "Price Variation Indicator: Unknown("..value..")"
end

-- Dissect: Price Variation Indicator
nasdaq_nsmequities_aggregated_itch_v2_0_2026.price_variation_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.price_variation_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.price_variation_indicator.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.price_variation_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.price_variation_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Primary Market Maker: Indicates if the market participant firm qualifies as a Primary Market
-- Maker in accordance with Nasdaq marketplace rules

nasdaq_nsmequities_aggregated_itch_v2_0_2026.primary_market_maker = {}

-- Size: Primary Market Maker
nasdaq_nsmequities_aggregated_itch_v2_0_2026.primary_market_maker.size = 1

-- Parse: Primary Market Maker
nasdaq_nsmequities_aggregated_itch_v2_0_2026.primary_market_maker.parse = TvbRange.string

-- Display: Primary Market Maker
nasdaq_nsmequities_aggregated_itch_v2_0_2026.primary_market_maker.labels = {
  ["Y"] = "Primary Market Maker: Primary Market Maker (Y)",
  ["N"] = "Primary Market Maker: Non Primary Market Maker (N)",
}

nasdaq_nsmequities_aggregated_itch_v2_0_2026.primary_market_maker.display = function(value)
  return nasdaq_nsmequities_aggregated_itch_v2_0_2026.primary_market_maker.labels[value] or "Primary Market Maker: Unknown("..value..")"
end

-- Dissect: Primary Market Maker
nasdaq_nsmequities_aggregated_itch_v2_0_2026.primary_market_maker.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.primary_market_maker.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.primary_market_maker.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.primary_market_maker.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.primary_market_maker, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reason: Trading Action reason

nasdaq_nsmequities_aggregated_itch_v2_0_2026.reason = {}

-- Size: Reason
nasdaq_nsmequities_aggregated_itch_v2_0_2026.reason.size = 4

-- Display: Reason
nasdaq_nsmequities_aggregated_itch_v2_0_2026.reason.display = function(value)
  if value == "T1" then
    return "Reason: Halt News Pending (T1)"
  end
  if value == "T2" then
    return "Reason: Halt News Disseminated (T2)"
  end
  if value == "T5" then
    return "Reason: Single Security Trading Pause In Effect (T5)"
  end
  if value == "T6" then
    return "Reason: Regulatory Halt— Extraordinary Market Activity (T6)"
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
  if value == "" then
    return "Reason: Reason Not Available (<whitespace>)"
  end
  if value == "T3" then
    return "Reason: News And Resumption Times (T3)"
  end
  if value == "T7" then
    return "Reason: Single Security Trading Pause Quotation Only Period (T7)"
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
    return "Reason: Ipo Security Released For Quotation (IPOQ)"
  end
  if value == "IPOE" then
    return "Reason: Ipo Security— Positioning Window Extension (IPOE)"
  end

  return "Reason: Unknown("..value..")"
end

-- Dissect: Reason
nasdaq_nsmequities_aggregated_itch_v2_0_2026.reason.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.reason.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reg Sho Action: Denotes the Reg SHO Short Sale Price Test Restriction status for the issue

nasdaq_nsmequities_aggregated_itch_v2_0_2026.reg_sho_action = {}

-- Size: Reg Sho Action
nasdaq_nsmequities_aggregated_itch_v2_0_2026.reg_sho_action.size = 1

-- Parse: Reg Sho Action
nasdaq_nsmequities_aggregated_itch_v2_0_2026.reg_sho_action.parse = TvbRange.string

-- Display: Reg Sho Action
nasdaq_nsmequities_aggregated_itch_v2_0_2026.reg_sho_action.labels = {
  ["0"] = "Reg Sho Action: No Price Test (0)",
  ["1"] = "Reg Sho Action: Restriction In Effect (1)",
  ["2"] = "Reg Sho Action: Restriction Remains In Effect (2)",
}

nasdaq_nsmequities_aggregated_itch_v2_0_2026.reg_sho_action.display = function(value)
  return nasdaq_nsmequities_aggregated_itch_v2_0_2026.reg_sho_action.labels[value] or "Reg Sho Action: Unknown("..value..")"
end

-- Dissect: Reg Sho Action
nasdaq_nsmequities_aggregated_itch_v2_0_2026.reg_sho_action.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.reg_sho_action.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.reg_sho_action.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.reg_sho_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.reg_sho_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Size: Denotes the number of shares that represent a round lot for the issue

nasdaq_nsmequities_aggregated_itch_v2_0_2026.round_lot_size = {}

-- Size: Round Lot Size
nasdaq_nsmequities_aggregated_itch_v2_0_2026.round_lot_size.size = 4

-- Parse: Round Lot Size
nasdaq_nsmequities_aggregated_itch_v2_0_2026.round_lot_size.parse = TvbRange.uint

-- Display: Round Lot Size
nasdaq_nsmequities_aggregated_itch_v2_0_2026.round_lot_size.display = function(value)
  return "Round Lot Size: "..value
end

-- Dissect: Round Lot Size
nasdaq_nsmequities_aggregated_itch_v2_0_2026.round_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.round_lot_size.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.round_lot_size.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.round_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.round_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lots Only: Indicates if Nasdaq system limits order entry for issue

nasdaq_nsmequities_aggregated_itch_v2_0_2026.round_lots_only = {}

-- Size: Round Lots Only
nasdaq_nsmequities_aggregated_itch_v2_0_2026.round_lots_only.size = 1

-- Parse: Round Lots Only
nasdaq_nsmequities_aggregated_itch_v2_0_2026.round_lots_only.parse = TvbRange.string

-- Display: Round Lots Only
nasdaq_nsmequities_aggregated_itch_v2_0_2026.round_lots_only.labels = {
  ["Y"] = "Round Lots Only: Round Lots Only (Y)",
  ["N"] = "Round Lots Only: No Restriction (N)",
}

nasdaq_nsmequities_aggregated_itch_v2_0_2026.round_lots_only.display = function(value)
  return nasdaq_nsmequities_aggregated_itch_v2_0_2026.round_lots_only.labels[value] or "Round Lots Only: Unknown("..value..")"
end

-- Dissect: Round Lots Only
nasdaq_nsmequities_aggregated_itch_v2_0_2026.round_lots_only.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.round_lots_only.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.round_lots_only.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.round_lots_only.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.round_lots_only, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of the first message to follow this header

nasdaq_nsmequities_aggregated_itch_v2_0_2026.sequence_number = {}

-- Size: Sequence Number
nasdaq_nsmequities_aggregated_itch_v2_0_2026.sequence_number.size = 8

-- Parse: Sequence Number
nasdaq_nsmequities_aggregated_itch_v2_0_2026.sequence_number.parse = TvbRange.uint64

-- Display: Sequence Number
nasdaq_nsmequities_aggregated_itch_v2_0_2026.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
nasdaq_nsmequities_aggregated_itch_v2_0_2026.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.sequence_number.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.sequence_number.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session: Identity of the multicast session

nasdaq_nsmequities_aggregated_itch_v2_0_2026.session = {}

-- Size: Session
nasdaq_nsmequities_aggregated_itch_v2_0_2026.session.size = 10

-- Display: Session
nasdaq_nsmequities_aggregated_itch_v2_0_2026.session.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Session: No Value"
  end

  return "Session: "..value
end

-- Dissect: Session
nasdaq_nsmequities_aggregated_itch_v2_0_2026.session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.session.size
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

  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Short Sale Threshold Indicator: Indicates if a security is subject to mandatory close-out of
-- short sales under SEC Rule 203(b)(3)

nasdaq_nsmequities_aggregated_itch_v2_0_2026.short_sale_threshold_indicator = {}

-- Size: Short Sale Threshold Indicator
nasdaq_nsmequities_aggregated_itch_v2_0_2026.short_sale_threshold_indicator.size = 1

-- Parse: Short Sale Threshold Indicator
nasdaq_nsmequities_aggregated_itch_v2_0_2026.short_sale_threshold_indicator.parse = TvbRange.string

-- Display: Short Sale Threshold Indicator
nasdaq_nsmequities_aggregated_itch_v2_0_2026.short_sale_threshold_indicator.display = function(value)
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
nasdaq_nsmequities_aggregated_itch_v2_0_2026.short_sale_threshold_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.short_sale_threshold_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.short_sale_threshold_indicator.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.short_sale_threshold_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.short_sale_threshold_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stock: Denotes the security symbol for the issue in the Nasdaq execution system

nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock = {}

-- Size: Stock
nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock.size = 8

-- Display: Stock
nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock.display = function(value)
  return "Stock: "..value
end

-- Dissect: Stock
nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.stock, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Nanoseconds since midnight

nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp = {}

-- Size: Timestamp
nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp.size = 6

-- Parse: Timestamp
nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp.parse = TvbRange.uint64

-- Display: Timestamp
nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp_format == 0 then
    return "Timestamp: "..value
  end

  -- Parse nanoseconds since midnight
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  -- Full datetime mode (the day the frame that carried it settled on)
  if nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Timestamp: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%09d", nanoseconds).." America/New York"
      end

      local format = nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", nanoseconds)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", nanoseconds)
end

-- Dissect: Timestamp
nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.timestamp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tracking Number: Nasdaq internal tracking number

nasdaq_nsmequities_aggregated_itch_v2_0_2026.tracking_number = {}

-- Size: Tracking Number
nasdaq_nsmequities_aggregated_itch_v2_0_2026.tracking_number.size = 2

-- Parse: Tracking Number
nasdaq_nsmequities_aggregated_itch_v2_0_2026.tracking_number.parse = TvbRange.uint

-- Display: Tracking Number
nasdaq_nsmequities_aggregated_itch_v2_0_2026.tracking_number.display = function(value)
  return "Tracking Number: "..value
end

-- Dissect: Tracking Number
nasdaq_nsmequities_aggregated_itch_v2_0_2026.tracking_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.tracking_number.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.tracking_number.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.tracking_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.tracking_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading State: Indicates the current trading state for the stock

nasdaq_nsmequities_aggregated_itch_v2_0_2026.trading_state = {}

-- Size: Trading State
nasdaq_nsmequities_aggregated_itch_v2_0_2026.trading_state.size = 1

-- Parse: Trading State
nasdaq_nsmequities_aggregated_itch_v2_0_2026.trading_state.parse = TvbRange.string

-- Display: Trading State
nasdaq_nsmequities_aggregated_itch_v2_0_2026.trading_state.labels = {
  ["H"] = "Trading State: Halted (H)",
  ["P"] = "Trading State: Paused (P)",
  ["Q"] = "Trading State: Quotation Only (Q)",
  ["T"] = "Trading State: Trading (T)",
}

nasdaq_nsmequities_aggregated_itch_v2_0_2026.trading_state.display = function(value)
  return nasdaq_nsmequities_aggregated_itch_v2_0_2026.trading_state.labels[value] or "Trading State: Unknown("..value..")"
end

-- Dissect: Trading State
nasdaq_nsmequities_aggregated_itch_v2_0_2026.trading_state.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.trading_state.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.trading_state.parse(range)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.trading_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.trading_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Upper Auction Collar Price: Indicates the price of the Upper Auction Collar Threshold

nasdaq_nsmequities_aggregated_itch_v2_0_2026.upper_auction_collar_price = {}

-- Size: Upper Auction Collar Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.upper_auction_collar_price.size = 4

-- Parse: Upper Auction Collar Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.upper_auction_collar_price.parse = TvbRange.uint

-- Display: Upper Auction Collar Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.upper_auction_collar_price.display = function(value)
  return "Upper Auction Collar Price: "..value
end

-- Translate: Upper Auction Collar Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.upper_auction_collar_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Upper Auction Collar Price
nasdaq_nsmequities_aggregated_itch_v2_0_2026.upper_auction_collar_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.upper_auction_collar_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_aggregated_itch_v2_0_2026.upper_auction_collar_price.parse(range)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.upper_auction_collar_price.translate(raw)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.upper_auction_collar_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.upper_auction_collar_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Upper Price Range Collar: Indicates the price of the Upper Auction Collar Threshold (10% above
-- the Near Execution Price)

nasdaq_nsmequities_aggregated_itch_v2_0_2026.upper_price_range_collar = {}

-- Size: Upper Price Range Collar
nasdaq_nsmequities_aggregated_itch_v2_0_2026.upper_price_range_collar.size = 4

-- Parse: Upper Price Range Collar
nasdaq_nsmequities_aggregated_itch_v2_0_2026.upper_price_range_collar.parse = TvbRange.uint

-- Display: Upper Price Range Collar
nasdaq_nsmequities_aggregated_itch_v2_0_2026.upper_price_range_collar.display = function(value)
  return "Upper Price Range Collar: "..value
end

-- Translate: Upper Price Range Collar
nasdaq_nsmequities_aggregated_itch_v2_0_2026.upper_price_range_collar.translate = function(raw)
  return raw/10000
end

-- Dissect: Upper Price Range Collar
nasdaq_nsmequities_aggregated_itch_v2_0_2026.upper_price_range_collar.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.upper_price_range_collar.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_aggregated_itch_v2_0_2026.upper_price_range_collar.parse(range)
  local value = nasdaq_nsmequities_aggregated_itch_v2_0_2026.upper_price_range_collar.translate(raw)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.upper_price_range_collar.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.upper_price_range_collar, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nasdaq NsmEquities Aggregated Itch 2.0.2026
-----------------------------------------------------------------------

-- ***********************************************************************
-- Direct Listing With Capital Raise Price Discovery Message: Disseminated only for Direct Listing
-- with Capital Raise securities once per second after the DLCR volatility test has successfully
-- passed

nasdaq_nsmequities_aggregated_itch_v2_0_2026.direct_listing_with_capital_raise_price_discovery_message = {}

-- Size: Direct Listing With Capital Raise Price Discovery Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.direct_listing_with_capital_raise_price_discovery_message.size =
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.tracking_number.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.open_eligibility_status.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.minimum_allowable_price.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.maximum_allowable_price.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.near_execution_price.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.near_execution_time.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.lower_price_range_collar.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.upper_price_range_collar.size

-- Display: Direct Listing With Capital Raise Price Discovery Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.direct_listing_with_capital_raise_price_discovery_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Direct Listing With Capital Raise Price Discovery Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.direct_listing_with_capital_raise_price_discovery_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_aggregated_itch_v2_0_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock.dissect(buffer, index, packet, parent)

  -- Open Eligibility Status: Alpha
  index, open_eligibility_status = nasdaq_nsmequities_aggregated_itch_v2_0_2026.open_eligibility_status.dissect(buffer, index, packet, parent)

  -- Minimum Allowable Price: Price (4)
  index, minimum_allowable_price = nasdaq_nsmequities_aggregated_itch_v2_0_2026.minimum_allowable_price.dissect(buffer, index, packet, parent)

  -- Maximum Allowable Price: Price (4)
  index, maximum_allowable_price = nasdaq_nsmequities_aggregated_itch_v2_0_2026.maximum_allowable_price.dissect(buffer, index, packet, parent)

  -- Near Execution Price: Price (4)
  index, near_execution_price = nasdaq_nsmequities_aggregated_itch_v2_0_2026.near_execution_price.dissect(buffer, index, packet, parent)

  -- Near Execution Time: Integer
  index, near_execution_time = nasdaq_nsmequities_aggregated_itch_v2_0_2026.near_execution_time.dissect(buffer, index, packet, parent)

  -- Lower Price Range Collar: Price (4)
  index, lower_price_range_collar = nasdaq_nsmequities_aggregated_itch_v2_0_2026.lower_price_range_collar.dissect(buffer, index, packet, parent)

  -- Upper Price Range Collar: Price (4)
  index, upper_price_range_collar = nasdaq_nsmequities_aggregated_itch_v2_0_2026.upper_price_range_collar.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Direct Listing With Capital Raise Price Discovery Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.direct_listing_with_capital_raise_price_discovery_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.direct_listing_with_capital_raise_price_discovery_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_aggregated_itch_v2_0_2026.direct_listing_with_capital_raise_price_discovery_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.direct_listing_with_capital_raise_price_discovery_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_aggregated_itch_v2_0_2026.direct_listing_with_capital_raise_price_discovery_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Retail Price Improvement Indicator Message: Identifies a retail interest indication of the Bid,
-- Ask or both for Nasdaq-listed securities

nasdaq_nsmequities_aggregated_itch_v2_0_2026.retail_price_improvement_indicator_message = {}

-- Size: Retail Price Improvement Indicator Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.retail_price_improvement_indicator_message.size =
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.tracking_number.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.interest_flag.size

-- Display: Retail Price Improvement Indicator Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.retail_price_improvement_indicator_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retail Price Improvement Indicator Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.retail_price_improvement_indicator_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_aggregated_itch_v2_0_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock.dissect(buffer, index, packet, parent)

  -- Interest Flag: Alpha
  index, interest_flag = nasdaq_nsmequities_aggregated_itch_v2_0_2026.interest_flag.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retail Price Improvement Indicator Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.retail_price_improvement_indicator_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.retail_price_improvement_indicator_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_aggregated_itch_v2_0_2026.retail_price_improvement_indicator_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.retail_price_improvement_indicator_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_aggregated_itch_v2_0_2026.retail_price_improvement_indicator_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Net Order Imbalance Indicator Message: Net Order Imbalance Indicator disseminated for Opening,
-- Closing, Halt/IPO/Pause, and Extended Trading Close crosses

nasdaq_nsmequities_aggregated_itch_v2_0_2026.net_order_imbalance_indicator_message = {}

-- Size: Net Order Imbalance Indicator Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.net_order_imbalance_indicator_message.size =
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.tracking_number.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.paired_shares.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.imbalance_shares.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.imbalance_direction.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.far_price.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.near_price.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.current_reference_price.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.cross_type.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.price_variation_indicator.size

-- Display: Net Order Imbalance Indicator Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.net_order_imbalance_indicator_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Net Order Imbalance Indicator Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.net_order_imbalance_indicator_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_aggregated_itch_v2_0_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Paired Shares: Integer
  index, paired_shares = nasdaq_nsmequities_aggregated_itch_v2_0_2026.paired_shares.dissect(buffer, index, packet, parent)

  -- Imbalance Shares: Integer
  index, imbalance_shares = nasdaq_nsmequities_aggregated_itch_v2_0_2026.imbalance_shares.dissect(buffer, index, packet, parent)

  -- Imbalance Direction: Alpha
  index, imbalance_direction = nasdaq_nsmequities_aggregated_itch_v2_0_2026.imbalance_direction.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock.dissect(buffer, index, packet, parent)

  -- Far Price: Price (4)
  index, far_price = nasdaq_nsmequities_aggregated_itch_v2_0_2026.far_price.dissect(buffer, index, packet, parent)

  -- Near Price: Price (4)
  index, near_price = nasdaq_nsmequities_aggregated_itch_v2_0_2026.near_price.dissect(buffer, index, packet, parent)

  -- Current Reference Price: Price (4)
  index, current_reference_price = nasdaq_nsmequities_aggregated_itch_v2_0_2026.current_reference_price.dissect(buffer, index, packet, parent)

  -- Cross Type: Alpha
  index, cross_type = nasdaq_nsmequities_aggregated_itch_v2_0_2026.cross_type.dissect(buffer, index, packet, parent)

  -- Price Variation Indicator: Alpha
  index, price_variation_indicator = nasdaq_nsmequities_aggregated_itch_v2_0_2026.price_variation_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Net Order Imbalance Indicator Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.net_order_imbalance_indicator_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.net_order_imbalance_indicator_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_aggregated_itch_v2_0_2026.net_order_imbalance_indicator_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.net_order_imbalance_indicator_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_aggregated_itch_v2_0_2026.net_order_imbalance_indicator_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Price Level Update Message: Disseminated whenever the aggregated position at a price level
-- changes

nasdaq_nsmequities_aggregated_itch_v2_0_2026.price_level_update_message = {}

-- Size: Price Level Update Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.price_level_update_message.size =
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.tracking_number.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_side.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.participant_shares.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.aggregate_shares.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.price.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.mpid.size

-- Display: Price Level Update Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.price_level_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Price Level Update Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.price_level_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_aggregated_itch_v2_0_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Market Side: Alpha
  index, market_side = nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_side.dissect(buffer, index, packet, parent)

  -- Participant Shares: Integer
  index, participant_shares = nasdaq_nsmequities_aggregated_itch_v2_0_2026.participant_shares.dissect(buffer, index, packet, parent)

  -- Aggregate Shares: Integer
  index, aggregate_shares = nasdaq_nsmequities_aggregated_itch_v2_0_2026.aggregate_shares.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock.dissect(buffer, index, packet, parent)

  -- Price: Price (4)
  index, price = nasdaq_nsmequities_aggregated_itch_v2_0_2026.price.dissect(buffer, index, packet, parent)

  -- Mpid: Alpha
  index, mpid = nasdaq_nsmequities_aggregated_itch_v2_0_2026.mpid.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Price Level Update Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.price_level_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.price_level_update_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_aggregated_itch_v2_0_2026.price_level_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.price_level_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_aggregated_itch_v2_0_2026.price_level_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Operational Halt Message: Indicates the current Operational Status of a security specific to the
-- designated Market Center

nasdaq_nsmequities_aggregated_itch_v2_0_2026.operational_halt_message = {}

-- Size: Operational Halt Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.operational_halt_message.size =
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.tracking_number.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_code.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.operational_halt_action.size

-- Display: Operational Halt Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.operational_halt_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Operational Halt Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.operational_halt_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_aggregated_itch_v2_0_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock.dissect(buffer, index, packet, parent)

  -- Market Code: Alpha
  index, market_code = nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_code.dissect(buffer, index, packet, parent)

  -- Operational Halt Action: Alpha
  index, operational_halt_action = nasdaq_nsmequities_aggregated_itch_v2_0_2026.operational_halt_action.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Operational Halt Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.operational_halt_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.operational_halt_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_aggregated_itch_v2_0_2026.operational_halt_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.operational_halt_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_aggregated_itch_v2_0_2026.operational_halt_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Luld Auction Collar Message: Indicates the auction collar thresholds within which a paused
-- security can reopen following a LULD Trading Pause

nasdaq_nsmequities_aggregated_itch_v2_0_2026.luld_auction_collar_message = {}

-- Size: Luld Auction Collar Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.luld_auction_collar_message.size =
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.tracking_number.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.auction_collar_reference_price.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.upper_auction_collar_price.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.lower_auction_collar_price.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.auction_collar_extension.size

-- Display: Luld Auction Collar Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.luld_auction_collar_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Luld Auction Collar Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.luld_auction_collar_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_aggregated_itch_v2_0_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock.dissect(buffer, index, packet, parent)

  -- Auction Collar Reference Price: Price (4)
  index, auction_collar_reference_price = nasdaq_nsmequities_aggregated_itch_v2_0_2026.auction_collar_reference_price.dissect(buffer, index, packet, parent)

  -- Upper Auction Collar Price: Price (4)
  index, upper_auction_collar_price = nasdaq_nsmequities_aggregated_itch_v2_0_2026.upper_auction_collar_price.dissect(buffer, index, packet, parent)

  -- Lower Auction Collar Price: Price (4)
  index, lower_auction_collar_price = nasdaq_nsmequities_aggregated_itch_v2_0_2026.lower_auction_collar_price.dissect(buffer, index, packet, parent)

  -- Auction Collar Extension: Integer
  index, auction_collar_extension = nasdaq_nsmequities_aggregated_itch_v2_0_2026.auction_collar_extension.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Luld Auction Collar Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.luld_auction_collar_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.luld_auction_collar_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_aggregated_itch_v2_0_2026.luld_auction_collar_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.luld_auction_collar_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_aggregated_itch_v2_0_2026.luld_auction_collar_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ipo Quoting Period Update Message: Indicates the anticipated IPO quotation release time of a
-- security

nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_quoting_period_update_message = {}

-- Size: Ipo Quoting Period Update Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_quoting_period_update_message.size =
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.tracking_number.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_quotation_release_time.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_quotation_release_qualifier.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_price.size

-- Display: Ipo Quoting Period Update Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_quoting_period_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ipo Quoting Period Update Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_quoting_period_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_aggregated_itch_v2_0_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock.dissect(buffer, index, packet, parent)

  -- Ipo Quotation Release Time: Integer
  index, ipo_quotation_release_time = nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_quotation_release_time.dissect(buffer, index, packet, parent)

  -- Ipo Quotation Release Qualifier: Alpha
  index, ipo_quotation_release_qualifier = nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_quotation_release_qualifier.dissect(buffer, index, packet, parent)

  -- Ipo Price: Price (4)
  index, ipo_price = nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ipo Quoting Period Update Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_quoting_period_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.ipo_quoting_period_update_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_quoting_period_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_quoting_period_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_quoting_period_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mwcb Status Message: Informs data recipients when a MWCB has breached one of the established
-- levels

nasdaq_nsmequities_aggregated_itch_v2_0_2026.mwcb_status_message = {}

-- Size: Mwcb Status Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.mwcb_status_message.size =
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.tracking_number.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.breached_level.size

-- Display: Mwcb Status Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.mwcb_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mwcb Status Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.mwcb_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_aggregated_itch_v2_0_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Breached Level: Alpha
  index, breached_level = nasdaq_nsmequities_aggregated_itch_v2_0_2026.breached_level.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mwcb Status Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.mwcb_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.mwcb_status_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_aggregated_itch_v2_0_2026.mwcb_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.mwcb_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_aggregated_itch_v2_0_2026.mwcb_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mwcb Decline Level Message: Informs data recipients what the daily MWCB breach points are set to
-- for the current trading day

nasdaq_nsmequities_aggregated_itch_v2_0_2026.mwcb_decline_level_message = {}

-- Size: Mwcb Decline Level Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.mwcb_decline_level_message.size =
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.tracking_number.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.level_1.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.level_2.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.level_3.size

-- Display: Mwcb Decline Level Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.mwcb_decline_level_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mwcb Decline Level Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.mwcb_decline_level_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_aggregated_itch_v2_0_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Level 1: Price (8)
  index, level_1 = nasdaq_nsmequities_aggregated_itch_v2_0_2026.level_1.dissect(buffer, index, packet, parent)

  -- Level 2: Price (8)
  index, level_2 = nasdaq_nsmequities_aggregated_itch_v2_0_2026.level_2.dissect(buffer, index, packet, parent)

  -- Level 3: Price (8)
  index, level_3 = nasdaq_nsmequities_aggregated_itch_v2_0_2026.level_3.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mwcb Decline Level Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.mwcb_decline_level_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.mwcb_decline_level_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_aggregated_itch_v2_0_2026.mwcb_decline_level_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.mwcb_decline_level_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_aggregated_itch_v2_0_2026.mwcb_decline_level_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Participant Position Message: Provides the Primary Market Maker status, Market Maker mode
-- and Market Participant state for each Nasdaq market participant firm registered in an issue

nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_participant_position_message = {}

-- Size: Market Participant Position Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_participant_position_message.size =
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.tracking_number.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.mpid.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.primary_market_maker.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_maker_mode.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_participant_state.size

-- Display: Market Participant Position Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_participant_position_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Participant Position Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_participant_position_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_aggregated_itch_v2_0_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Mpid: Alpha
  index, mpid = nasdaq_nsmequities_aggregated_itch_v2_0_2026.mpid.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock.dissect(buffer, index, packet, parent)

  -- Primary Market Maker: Alpha
  index, primary_market_maker = nasdaq_nsmequities_aggregated_itch_v2_0_2026.primary_market_maker.dissect(buffer, index, packet, parent)

  -- Market Maker Mode: Alpha
  index, market_maker_mode = nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_maker_mode.dissect(buffer, index, packet, parent)

  -- Market Participant State: Alpha
  index, market_participant_state = nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_participant_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Participant Position Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_participant_position_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.market_participant_position_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_participant_position_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_participant_position_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_participant_position_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reg Sho Short Sale Price Test Restricted Indicator Message: Indicates the Reg SHO Short Sale
-- Price Test Restriction status for a security

nasdaq_nsmequities_aggregated_itch_v2_0_2026.reg_sho_short_sale_price_test_restricted_indicator_message = {}

-- Size: Reg Sho Short Sale Price Test Restricted Indicator Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.reg_sho_short_sale_price_test_restricted_indicator_message.size =
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.tracking_number.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.reg_sho_action.size

-- Display: Reg Sho Short Sale Price Test Restricted Indicator Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.reg_sho_short_sale_price_test_restricted_indicator_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reg Sho Short Sale Price Test Restricted Indicator Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.reg_sho_short_sale_price_test_restricted_indicator_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_aggregated_itch_v2_0_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock.dissect(buffer, index, packet, parent)

  -- Reg Sho Action: Alpha
  index, reg_sho_action = nasdaq_nsmequities_aggregated_itch_v2_0_2026.reg_sho_action.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reg Sho Short Sale Price Test Restricted Indicator Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.reg_sho_short_sale_price_test_restricted_indicator_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.reg_sho_short_sale_price_test_restricted_indicator_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_aggregated_itch_v2_0_2026.reg_sho_short_sale_price_test_restricted_indicator_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.reg_sho_short_sale_price_test_restricted_indicator_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_aggregated_itch_v2_0_2026.reg_sho_short_sale_price_test_restricted_indicator_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Stock Trading Action Message: Indicates the current trading status of a security to the trading
-- community

nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock_trading_action_message = {}

-- Size: Stock Trading Action Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock_trading_action_message.size =
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.tracking_number.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.trading_state.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.reason.size

-- Display: Stock Trading Action Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock_trading_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stock Trading Action Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock_trading_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_aggregated_itch_v2_0_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock.dissect(buffer, index, packet, parent)

  -- Trading State: Alpha
  index, trading_state = nasdaq_nsmequities_aggregated_itch_v2_0_2026.trading_state.dissect(buffer, index, packet, parent)

  -- Reason: Alpha
  index, reason = nasdaq_nsmequities_aggregated_itch_v2_0_2026.reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stock Trading Action Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock_trading_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.stock_trading_action_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock_trading_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock_trading_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock_trading_action_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Stock Directory Message: Disseminates stock directory information for all active symbols in the
-- Nasdaq execution system

nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock_directory_message = {}

-- Size: Stock Directory Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock_directory_message.size =
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.tracking_number.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_category.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.financial_status_indicator.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.round_lot_size.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.round_lots_only.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.issue_classification.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.issue_sub_type.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.authenticity.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.short_sale_threshold_indicator.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_flag.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.luld_reference_price_tier.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.etp_flag.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.etp_leverage_factor.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.inverse_indicator.size

-- Display: Stock Directory Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stock Directory Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_aggregated_itch_v2_0_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock.dissect(buffer, index, packet, parent)

  -- Market Category: Alpha
  index, market_category = nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_category.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Alpha
  index, financial_status_indicator = nasdaq_nsmequities_aggregated_itch_v2_0_2026.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Round Lot Size: Integer
  index, round_lot_size = nasdaq_nsmequities_aggregated_itch_v2_0_2026.round_lot_size.dissect(buffer, index, packet, parent)

  -- Round Lots Only: Alpha
  index, round_lots_only = nasdaq_nsmequities_aggregated_itch_v2_0_2026.round_lots_only.dissect(buffer, index, packet, parent)

  -- Issue Classification: Alpha
  index, issue_classification = nasdaq_nsmequities_aggregated_itch_v2_0_2026.issue_classification.dissect(buffer, index, packet, parent)

  -- Issue Sub Type: Alpha
  index, issue_sub_type = nasdaq_nsmequities_aggregated_itch_v2_0_2026.issue_sub_type.dissect(buffer, index, packet, parent)

  -- Authenticity: Alpha
  index, authenticity = nasdaq_nsmequities_aggregated_itch_v2_0_2026.authenticity.dissect(buffer, index, packet, parent)

  -- Short Sale Threshold Indicator: Alpha
  index, short_sale_threshold_indicator = nasdaq_nsmequities_aggregated_itch_v2_0_2026.short_sale_threshold_indicator.dissect(buffer, index, packet, parent)

  -- Ipo Flag: Alpha
  index, ipo_flag = nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_flag.dissect(buffer, index, packet, parent)

  -- Luld Reference Price Tier: Alpha
  index, luld_reference_price_tier = nasdaq_nsmequities_aggregated_itch_v2_0_2026.luld_reference_price_tier.dissect(buffer, index, packet, parent)

  -- Etp Flag: Alpha
  index, etp_flag = nasdaq_nsmequities_aggregated_itch_v2_0_2026.etp_flag.dissect(buffer, index, packet, parent)

  -- Etp Leverage Factor: Integer
  index, etp_leverage_factor = nasdaq_nsmequities_aggregated_itch_v2_0_2026.etp_leverage_factor.dissect(buffer, index, packet, parent)

  -- Inverse Indicator: Alpha
  index, inverse_indicator = nasdaq_nsmequities_aggregated_itch_v2_0_2026.inverse_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stock Directory Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.stock_directory_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: Signal a market or data feed handler event

nasdaq_nsmequities_aggregated_itch_v2_0_2026.system_event_message = {}

-- Size: System Event Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.system_event_message.size =
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.tracking_number.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.event_code.size

-- Display: System Event Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_aggregated_itch_v2_0_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_nsmequities_aggregated_itch_v2_0_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Event Code: Alpha
  index, event_code = nasdaq_nsmequities_aggregated_itch_v2_0_2026.event_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.system_event_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_aggregated_itch_v2_0_2026.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_aggregated_itch_v2_0_2026.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

nasdaq_nsmequities_aggregated_itch_v2_0_2026.payload = {}

-- Dispatch: Payload
nasdaq_nsmequities_aggregated_itch_v2_0_2026.payload.dispatch = {
  ["S"] = nasdaq_nsmequities_aggregated_itch_v2_0_2026.system_event_message.dissect,
  ["R"] = nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock_directory_message.dissect,
  ["H"] = nasdaq_nsmequities_aggregated_itch_v2_0_2026.stock_trading_action_message.dissect,
  ["Y"] = nasdaq_nsmequities_aggregated_itch_v2_0_2026.reg_sho_short_sale_price_test_restricted_indicator_message.dissect,
  ["P"] = nasdaq_nsmequities_aggregated_itch_v2_0_2026.market_participant_position_message.dissect,
  ["V"] = nasdaq_nsmequities_aggregated_itch_v2_0_2026.mwcb_decline_level_message.dissect,
  ["W"] = nasdaq_nsmequities_aggregated_itch_v2_0_2026.mwcb_status_message.dissect,
  ["K"] = nasdaq_nsmequities_aggregated_itch_v2_0_2026.ipo_quoting_period_update_message.dissect,
  ["J"] = nasdaq_nsmequities_aggregated_itch_v2_0_2026.luld_auction_collar_message.dissect,
  ["h"] = nasdaq_nsmequities_aggregated_itch_v2_0_2026.operational_halt_message.dissect,
  ["U"] = nasdaq_nsmequities_aggregated_itch_v2_0_2026.price_level_update_message.dissect,
  ["I"] = nasdaq_nsmequities_aggregated_itch_v2_0_2026.net_order_imbalance_indicator_message.dissect,
  ["N"] = nasdaq_nsmequities_aggregated_itch_v2_0_2026.retail_price_improvement_indicator_message.dissect,
  ["O"] = nasdaq_nsmequities_aggregated_itch_v2_0_2026.direct_listing_with_capital_raise_price_discovery_message.dissect,
}

-- Dissect: Payload
nasdaq_nsmequities_aggregated_itch_v2_0_2026.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nasdaq_nsmequities_aggregated_itch_v2_0_2026.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Mold Udp 64 Message Header

nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_header = {}

-- Size: Message Header
nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_header.size =
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_length.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_type.size

-- Display: Message Header
nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 14 values
  index, message_type = nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.message_header, buffer(offset, 0))
    local index = nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Mold Udp64 Message

nasdaq_nsmequities_aggregated_itch_v2_0_2026.message = {}

-- Read runtime size of: Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 2):uint()

  return message_length + 2
end

-- Display: Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and nasdaq_nsmequities_aggregated_itch_v2_0_2026.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.message_sequence_number, UInt64.new(nasdaq_nsmequities_aggregated_itch_v2_0_2026.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Payload: Runtime Type with 14 branches
  index = nasdaq_nsmequities_aggregated_itch_v2_0_2026.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
nasdaq_nsmequities_aggregated_itch_v2_0_2026.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = nasdaq_nsmequities_aggregated_itch_v2_0_2026.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.message, buffer(offset, 0))
    local current = nasdaq_nsmequities_aggregated_itch_v2_0_2026.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_nsmequities_aggregated_itch_v2_0_2026.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- End Of Session: Mold Udp64 end of session

nasdaq_nsmequities_aggregated_itch_v2_0_2026.end_of_session = {}

-- Display: End Of Session
nasdaq_nsmequities_aggregated_itch_v2_0_2026.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
nasdaq_nsmequities_aggregated_itch_v2_0_2026.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Heartbeat: Mold Udp64 heartbeat

nasdaq_nsmequities_aggregated_itch_v2_0_2026.heartbeat = {}

-- Display: Heartbeat
nasdaq_nsmequities_aggregated_itch_v2_0_2026.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
nasdaq_nsmequities_aggregated_itch_v2_0_2026.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

nasdaq_nsmequities_aggregated_itch_v2_0_2026.messages = {}

-- Dispatch: Messages
nasdaq_nsmequities_aggregated_itch_v2_0_2026.messages.dispatch = {
  [0] = nasdaq_nsmequities_aggregated_itch_v2_0_2026.heartbeat.dissect,
  [65535] = nasdaq_nsmequities_aggregated_itch_v2_0_2026.end_of_session.dissect,
}

-- Dissect: Messages
nasdaq_nsmequities_aggregated_itch_v2_0_2026.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = nasdaq_nsmequities_aggregated_itch_v2_0_2026.messages.dispatch[message_count]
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
    offset = nasdaq_nsmequities_aggregated_itch_v2_0_2026.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header: Itch Mold Udp 64 Packet Header

nasdaq_nsmequities_aggregated_itch_v2_0_2026.packet_header = {}

-- Size: Packet Header
nasdaq_nsmequities_aggregated_itch_v2_0_2026.packet_header.size =
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.session.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.sequence_number.size + 
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_count.size

-- Display: Packet Header
nasdaq_nsmequities_aggregated_itch_v2_0_2026.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nasdaq_nsmequities_aggregated_itch_v2_0_2026.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session: 10 Byte Ascii String
  index, session = nasdaq_nsmequities_aggregated_itch_v2_0_2026.session.dissect(buffer, index, packet, parent)

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = nasdaq_nsmequities_aggregated_itch_v2_0_2026.sequence_number.dissect(buffer, index, packet, parent)

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = nasdaq_nsmequities_aggregated_itch_v2_0_2026.message_count.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  nasdaq_nsmequities_aggregated_itch_v2_0_2026.packet_sequence = sequence_number

  return index
end

-- Dissect: Packet Header
nasdaq_nsmequities_aggregated_itch_v2_0_2026.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.fields.packet_header, buffer(offset, 0))
    local index = nasdaq_nsmequities_aggregated_itch_v2_0_2026.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_aggregated_itch_v2_0_2026.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_aggregated_itch_v2_0_2026.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Itch Mold Udp 64 Packet

nasdaq_nsmequities_aggregated_itch_v2_0_2026.packet = {}

-- Verify required size of Udp packet
nasdaq_nsmequities_aggregated_itch_v2_0_2026.packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_nsmequities_aggregated_itch_v2_0_2026.packet_header.size
end

-- Dissect Packet
nasdaq_nsmequities_aggregated_itch_v2_0_2026.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 3 fields
  index, packet_header = nasdaq_nsmequities_aggregated_itch_v2_0_2026.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 2, 2):uint()

  -- Messages: Runtime Type with 3 branches
  index = nasdaq_nsmequities_aggregated_itch_v2_0_2026.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.init()
end

-- Dissector for Nasdaq NsmEquities Aggregated Itch 2.0.2026
function omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026, buffer(), omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.description, "("..buffer:len().." Bytes)")
  return nasdaq_nsmequities_aggregated_itch_v2_0_2026.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nasdaq NsmEquities Aggregated Itch 2.0.2026 (Udp)
local function omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_nsmequities_aggregated_itch_v2_0_2026.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026
  omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Nasdaq NsmEquities Aggregated Itch 2.0.2026
omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026:register_heuristic("udp", omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026_udp_heuristic)

-- Register Nasdaq NsmEquities Aggregated Itch 2.0.2026 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nasdaq_nsmequities_aggregated_itch_v2_0_2026)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
--   Version: 2.0.2026
--   Date: Thursday, June 11, 2026
--   Specification: 9-14-26 TVAggSpecification.pdf
--   Specification: 6-11-26_TVAggSpecification_1.pdf
--   Specification: Nasdaq TotalView Aggregated (2.0 - 2017).pdf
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
