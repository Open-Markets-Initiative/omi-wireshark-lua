-----------------------------------------------------------------------
-- Lseg Turquoise Recovery Gtp v26.3 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: London Stock Exchange
--   Version: 26.3
--   Publication: Tuesday, March 3, 2026
--   Model: Lseg.Turquoise.Recovery.Gtp.v26.3
--   Specification: gtp-002-technical-guide-turquoise-issue-26-3.pdf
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

-- Lseg Turquoise Recovery Gtp 26.3 Protocol
local omi_lseg_turquoise_recovery_gtp_v26_3 = Proto("Omi.Lseg.Turquoise.Recovery.Gtp.v26.3", "Lseg Turquoise Recovery Gtp 26.3")

-- Protocol table
local lseg_turquoise_recovery_gtp_v26_3 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Lseg Turquoise Recovery Gtp 26.3 Fields
omi_lseg_turquoise_recovery_gtp_v26_3.fields.agency_cross_indicator = ProtoField.new("Agency Cross Indicator", "lseg.turquoise.recovery.gtp.v26.3.agencycrossindicator", ftypes.STRING)
omi_lseg_turquoise_recovery_gtp_v26_3.fields.aggregated_no_of_orders_and_quotes = ProtoField.new("Aggregated No Of Orders And Quotes", "lseg.turquoise.recovery.gtp.v26.3.aggregatednoofordersandquotes", ftypes.DOUBLE, nil, nil, nil, "For continuous trading, the number of orders aggregated at a given price level. For periodic auction and empty side during continuous trading, this will be set to 0 (zero)")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.algorithmic_indicator = ProtoField.new("Algorithmic Indicator", "lseg.turquoise.recovery.gtp.v26.3.algorithmicindicator", ftypes.STRING)
omi_lseg_turquoise_recovery_gtp_v26_3.fields.allowed_book_types = ProtoField.new("Allowed Book Types", "lseg.turquoise.recovery.gtp.v26.3.allowedbooktypes", ftypes.STRING, nil, nil, nil, "Allowed Book Types Flags")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.auction_type = ProtoField.new("Auction Type", "lseg.turquoise.recovery.gtp.v26.3.auctiontype", ftypes.STRING, nil, nil, nil, "Not Applicable to Turquoise")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.best_closing_ask_price = ProtoField.new("Best Closing Ask Price", "lseg.turquoise.recovery.gtp.v26.3.bestclosingaskprice", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to Turquoise")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.best_closing_ask_size = ProtoField.new("Best Closing Ask Size", "lseg.turquoise.recovery.gtp.v26.3.bestclosingasksize", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to Turquoise")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.best_closing_bid_price = ProtoField.new("Best Closing Bid Price", "lseg.turquoise.recovery.gtp.v26.3.bestclosingbidprice", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to Turquoise")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.best_closing_bid_size = ProtoField.new("Best Closing Bid Size", "lseg.turquoise.recovery.gtp.v26.3.bestclosingbidsize", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to Turquoise")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.bid_depth = ProtoField.new("Bid Depth", "lseg.turquoise.recovery.gtp.v26.3.biddepth", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_lseg_turquoise_recovery_gtp_v26_3.fields.bid_limit_price = ProtoField.new("Bid Limit Price", "lseg.turquoise.recovery.gtp.v26.3.bidlimitprice", ftypes.DOUBLE, nil, nil, nil, "Price of the best buy limit order")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.bid_limit_size = ProtoField.new("Bid Limit Size", "lseg.turquoise.recovery.gtp.v26.3.bidlimitsize", ftypes.DOUBLE, nil, nil, nil, "Aggregated size of all orders at the best buy limit price.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.bid_market_size = ProtoField.new("Bid Market Size", "lseg.turquoise.recovery.gtp.v26.3.bidmarketsize", ftypes.DOUBLE, nil, nil, nil, "Aggregated size of all bid market orders. Value will be 0 if there are no market orders.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.clearing_type = ProtoField.new("Clearing Type", "lseg.turquoise.recovery.gtp.v26.3.clearingtype", ftypes.UINT8, nil, nil, nil, "Indicates the settlement mode of the security.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.closing_price_indicator = ProtoField.new("Closing Price Indicator", "lseg.turquoise.recovery.gtp.v26.3.closingpriceindicator", ftypes.STRING, nil, nil, nil, "Not Applicable to Turquoise")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.count = ProtoField.new("Count", "lseg.turquoise.recovery.gtp.v26.3.count", ftypes.UINT32, nil, nil, nil, "Number of messages to follow, not including any Replay and Recovery Complete messages. This will be zero if Status is not 'A'.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.country_of_register = ProtoField.new("Country Of Register", "lseg.turquoise.recovery.gtp.v26.3.countryofregister", ftypes.STRING, nil, nil, nil, "Not Applicable to Turquoise")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.cross_id = ProtoField.new("Cross Id", "lseg.turquoise.recovery.gtp.v26.3.crossid", ftypes.STRING, nil, nil, nil, "The unique ID of the BTF Order.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.cross_type = ProtoField.new("Cross Type", "lseg.turquoise.recovery.gtp.v26.3.crosstype", ftypes.UINT8, nil, nil, nil, "The type of the BTF Order:")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.currency = ProtoField.new("Currency", "lseg.turquoise.recovery.gtp.v26.3.currency", ftypes.STRING, nil, nil, nil, "Currency code as per ISO 4217.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.deferral_enrichment_type = ProtoField.new("Deferral Enrichment Type", "lseg.turquoise.recovery.gtp.v26.3.deferralenrichmenttype", ftypes.STRING, nil, nil, nil, "Deferral/ Enrichment Type")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.description = ProtoField.new("Description", "lseg.turquoise.recovery.gtp.v26.3.description", ftypes.STRING, nil, nil, nil, "Description of the instrument.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.duplicative_indicator = ProtoField.new("Duplicative Indicator", "lseg.turquoise.recovery.gtp.v26.3.duplicativeindicator", ftypes.STRING)
omi_lseg_turquoise_recovery_gtp_v26_3.fields.dynamic_circuit_breaker_tolerances = ProtoField.new("Dynamic Circuit Breaker Tolerances", "lseg.turquoise.recovery.gtp.v26.3.dynamiccircuitbreakertolerances", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to Turquoise")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.dynamic_reference_price = ProtoField.new("Dynamic Reference Price", "lseg.turquoise.recovery.gtp.v26.3.dynamicreferenceprice", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to Turquoise")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.electronic_order_book = ProtoField.new("Electronic Order Book", "lseg.turquoise.recovery.gtp.v26.3.electronicorderbook", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_lseg_turquoise_recovery_gtp_v26_3.fields.event_code = ProtoField.new("Event Code", "lseg.turquoise.recovery.gtp.v26.3.eventcode", ftypes.STRING)
omi_lseg_turquoise_recovery_gtp_v26_3.fields.ex_marker_code = ProtoField.new("Ex Marker Code", "lseg.turquoise.recovery.gtp.v26.3.exmarkercode", ftypes.STRING, nil, nil, nil, "Not Applicable to Turquoise")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.exchange_market_size = ProtoField.new("Exchange Market Size", "lseg.turquoise.recovery.gtp.v26.3.exchangemarketsize", ftypes.UINT64, nil, nil, nil, "Not Applicable to Turquoise")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.executed_size = ProtoField.new("Executed Size", "lseg.turquoise.recovery.gtp.v26.3.executedsize", ftypes.DOUBLE, nil, nil, nil, "Total executed quantity.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.expiration_date = ProtoField.new("Expiration Date", "lseg.turquoise.recovery.gtp.v26.3.expirationdate", ftypes.STRING, nil, nil, nil, "Not Applicable to Turquoise")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.fifth_reserved_8 = ProtoField.new("Fifth Reserved 8", "lseg.turquoise.recovery.gtp.v26.3.fifthreserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use. Any value in this field should be ignored.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.fifty_two_week_trade_high = ProtoField.new("Fifty Two Week Trade High", "lseg.turquoise.recovery.gtp.v26.3.fiftytwoweektradehigh", ftypes.DOUBLE, nil, nil, nil, "52-week high price of all trades.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.fifty_two_week_trade_low = ProtoField.new("Fifty Two Week Trade Low", "lseg.turquoise.recovery.gtp.v26.3.fiftytwoweektradelow", ftypes.DOUBLE, nil, nil, nil, "52-week low price of all trades.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.first_reserved_1 = ProtoField.new("First Reserved 1", "lseg.turquoise.recovery.gtp.v26.3.firstreserved1", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.fourth_reserved_1 = ProtoField.new("Fourth Reserved 1", "lseg.turquoise.recovery.gtp.v26.3.fourthreserved1", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.fourth_reserved_8 = ProtoField.new("Fourth Reserved 8", "lseg.turquoise.recovery.gtp.v26.3.fourthreserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use. Any value in this field should be ignored.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.group_id = ProtoField.new("Group Id", "lseg.turquoise.recovery.gtp.v26.3.groupid", ftypes.STRING, nil, nil, nil, "Group/Segment ID if Request Level is 1. Blank if not.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.hidden_execution_indicator = ProtoField.new("Hidden Execution Indicator", "lseg.turquoise.recovery.gtp.v26.3.hiddenexecutionindicator", ftypes.UINT8, nil, nil, nil, "For Turquoise Lit Order Book, 1[2] will be sent for execution of visible[hidden] quantities. For Turquoise Plato Order Book, it will always be set to 2 (Hidden).")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.iau_paired_size = ProtoField.new("Iau Paired Size", "lseg.turquoise.recovery.gtp.v26.3.iaupairedsize", ftypes.DOUBLE, nil, nil, nil, "Quantity to be matched at the last reported indicative price.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.iau_price = ProtoField.new("Iau Price", "lseg.turquoise.recovery.gtp.v26.3.iauprice", ftypes.DOUBLE, nil, nil, nil, "Contains the last reported Indicative Auction Crossing Price.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.imbalance_direction = ProtoField.new("Imbalance Direction", "lseg.turquoise.recovery.gtp.v26.3.imbalancedirection", ftypes.STRING, nil, nil, nil, "Not Applicable to Turquoise")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.imbalance_quantity = ProtoField.new("Imbalance Quantity", "lseg.turquoise.recovery.gtp.v26.3.imbalancequantity", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to Turquoise")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.instrument = ProtoField.new("Instrument", "lseg.turquoise.recovery.gtp.v26.3.instrument", ftypes.UINT64, nil, nil, nil, "GTP Instrument identifier if Request Level is 0. Blank if not.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.instrument_identification_code = ProtoField.new("Instrument Identification Code", "lseg.turquoise.recovery.gtp.v26.3.instrumentidentificationcode", ftypes.STRING, nil, nil, nil, "Instrument identification number (ISIN code).")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.instrument_identification_code_type = ProtoField.new("Instrument Identification Code Type", "lseg.turquoise.recovery.gtp.v26.3.instrumentidentificationcodetype", ftypes.STRING)
omi_lseg_turquoise_recovery_gtp_v26_3.fields.isin = ProtoField.new("Isin", "lseg.turquoise.recovery.gtp.v26.3.isin", ftypes.STRING, nil, nil, nil, "ISIN code of the instrument.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.last_price_in_preceding_session = ProtoField.new("Last Price In Preceding Session", "lseg.turquoise.recovery.gtp.v26.3.lastpriceinprecedingsession", ftypes.DOUBLE, nil, nil, nil, "Last execution price in a session prior to the current trading day.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.last_price_in_preceding_session_date = ProtoField.new("Last Price In Preceding Session Date", "lseg.turquoise.recovery.gtp.v26.3.lastpriceinprecedingsessiondate", ftypes.STRING, nil, nil, nil, "Last execution date in a session prior to the current trading day.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.last_price_level = ProtoField.new("Last Price Level", "lseg.turquoise.recovery.gtp.v26.3.lastpricelevel", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Set if the current price level is the last level in the top five price points")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.last_trade_price = ProtoField.new("Last Trade Price", "lseg.turquoise.recovery.gtp.v26.3.lasttradeprice", ftypes.DOUBLE, nil, nil, nil, "Executed price at which the instrument was last traded. If no relevant trades have taken place the value '0' will be populated.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.last_trade_quantity = ProtoField.new("Last Trade Quantity", "lseg.turquoise.recovery.gtp.v26.3.lasttradequantity", ftypes.DOUBLE, nil, nil, nil, "Executed quantity of the trade which set the Last Trade Price. If no relevant trades have taken place the value '0' will be populated.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.last_trade_time_utc = ProtoField.new("Last Trade Time", "lseg.turquoise.recovery.gtp.v26.3.lasttradetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Transaction time of the trade which set the Last Trade Price. If no relevant trades have taken place the value '0' will be populated.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.last_trade_time = ProtoField.new("Last Trade Time", "lseg.turquoise.recovery.gtp.v26.3.lasttradetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Transaction time of the trade which set the Last Trade Price. If no relevant trades have taken place the value '0' will be populated.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.length = ProtoField.new("Length", "lseg.turquoise.recovery.gtp.v26.3.length", ftypes.UINT16, nil, nil, nil, "Length of the message block including the header and all payload messages")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.level_identifier = ProtoField.new("Level Identifier", "lseg.turquoise.recovery.gtp.v26.3.levelidentifier", ftypes.UINT8, nil, nil, nil, "For continuous trading, position of the price point in the order book. For periodic auction, this will be set to the default value.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.listing_end_date = ProtoField.new("Listing End Date", "lseg.turquoise.recovery.gtp.v26.3.listingenddate", ftypes.STRING, nil, nil, nil, "Not Applicable to Turquoise")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.listing_start_date = ProtoField.new("Listing Start Date", "lseg.turquoise.recovery.gtp.v26.3.listingstartdate", ftypes.STRING, nil, nil, nil, "Not Applicable to Turquoise")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.login_status = ProtoField.new("Login Status", "lseg.turquoise.recovery.gtp.v26.3.loginstatus", ftypes.STRING, nil, nil, nil, "Status of the login request.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.market_closing_price_flag = ProtoField.new("Market Closing Price Flag", "lseg.turquoise.recovery.gtp.v26.3.marketclosingpriceflag", ftypes.STRING)
omi_lseg_turquoise_recovery_gtp_v26_3.fields.market_data_group = ProtoField.new("Market Data Group", "lseg.turquoise.recovery.gtp.v26.3.marketdatagroup", ftypes.STRING, nil, nil, nil, "Identity of the market data group the payload messages relate to")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.market_mechanism = ProtoField.new("Market Mechanism", "lseg.turquoise.recovery.gtp.v26.3.marketmechanism", ftypes.STRING)
omi_lseg_turquoise_recovery_gtp_v26_3.fields.message_count = ProtoField.new("Message Count", "lseg.turquoise.recovery.gtp.v26.3.messagecount", ftypes.UINT8, nil, nil, nil, "Number of payload messages that will follow the header")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.message_length = ProtoField.new("Message Length", "lseg.turquoise.recovery.gtp.v26.3.messagelength", ftypes.UINT16, nil, nil, nil, "Length of message including this field")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.message_type = ProtoField.new("Message Type", "lseg.turquoise.recovery.gtp.v26.3.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.mi_fid_price = ProtoField.new("Mi Fid Price", "lseg.turquoise.recovery.gtp.v26.3.mifidprice", ftypes.DOUBLE, nil, nil, nil, "MiFID compliant Price field populated using executed price.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.mi_fid_quantity = ProtoField.new("Mi Fid Quantity", "lseg.turquoise.recovery.gtp.v26.3.mifidquantity", ftypes.DOUBLE, nil, nil, nil, "Number of units of the financial instrument. {DECIMAL-18/17}")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.minimum_lot_minimum_execution_size = ProtoField.new("Minimum Lot Minimum Execution Size", "lseg.turquoise.recovery.gtp.v26.3.minimumlotminimumexecutionsize", ftypes.DOUBLE, nil, nil, nil, "Indicates the minimum quantity or nominal value tradable on the market for a security.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.minimum_peak_size_multiplier = ProtoField.new("Minimum Peak Size Multiplier", "lseg.turquoise.recovery.gtp.v26.3.minimumpeaksizemultiplier", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to Turquoise")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.modification_indicator = ProtoField.new("Modification Indicator", "lseg.turquoise.recovery.gtp.v26.3.modificationindicator", ftypes.STRING)
omi_lseg_turquoise_recovery_gtp_v26_3.fields.negotiation_indicator = ProtoField.new("Negotiation Indicator", "lseg.turquoise.recovery.gtp.v26.3.negotiationindicator", ftypes.STRING)
omi_lseg_turquoise_recovery_gtp_v26_3.fields.new_end_time = ProtoField.new("New End Time", "lseg.turquoise.recovery.gtp.v26.3.newendtime", ftypes.STRING, nil, nil, nil, "New time the session will end. The field will contain only spaces if Session Change Reason is \"0\" or the Session Change Reason is not present. New End Time will be in terms of the local time on the server (i.e., not UTC).")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.notional_amount = ProtoField.new("Notional Amount", "lseg.turquoise.recovery.gtp.v26.3.notionalamount", ftypes.DOUBLE, nil, nil, nil, "Notional value relevant to the security.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.notional_currency = ProtoField.new("Notional Currency", "lseg.turquoise.recovery.gtp.v26.3.notionalcurrency", ftypes.STRING, nil, nil, nil, "Major currency in which the notional amount is denominated.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.nt_pre_trade_waiver_flag = ProtoField.new("Nt Pre Trade Waiver Flag", "lseg.turquoise.recovery.gtp.v26.3.ntpretradewaiverflag", ftypes.STRING, nil, nil, nil, "NT Pre-Trade Waiver Flag")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.number_of_trades = ProtoField.new("Number Of Trades", "lseg.turquoise.recovery.gtp.v26.3.numberoftrades", ftypes.UINT32, nil, nil, nil, "Count of all trades for the day.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.number_of_trades_on_book_only = ProtoField.new("Number Of Trades On Book Only", "lseg.turquoise.recovery.gtp.v26.3.numberoftradesonbookonly", ftypes.UINT32, nil, nil, nil, "Count of trades for the day excluding off-book trades.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.off_book_automated_indicator = ProtoField.new("Off Book Automated Indicator", "lseg.turquoise.recovery.gtp.v26.3.offbookautomatedindicator", ftypes.STRING)
omi_lseg_turquoise_recovery_gtp_v26_3.fields.offer_depth = ProtoField.new("Offer Depth", "lseg.turquoise.recovery.gtp.v26.3.offerdepth", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_lseg_turquoise_recovery_gtp_v26_3.fields.offer_limit_price = ProtoField.new("Offer Limit Price", "lseg.turquoise.recovery.gtp.v26.3.offerlimitprice", ftypes.DOUBLE, nil, nil, nil, "Price of the best sell limit order")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.offer_limit_size = ProtoField.new("Offer Limit Size", "lseg.turquoise.recovery.gtp.v26.3.offerlimitsize", ftypes.DOUBLE, nil, nil, nil, "Aggregated size of all orders at the best sell limit price.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.offer_market_size = ProtoField.new("Offer Market Size", "lseg.turquoise.recovery.gtp.v26.3.offermarketsize", ftypes.DOUBLE, nil, nil, nil, "Aggregated size of all offer market orders. Value will be 0 if there are no market orders.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.official_closing_price = ProtoField.new("Official Closing Price", "lseg.turquoise.recovery.gtp.v26.3.officialclosingprice", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to Turquoise")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.official_opening_price = ProtoField.new("Official Opening Price", "lseg.turquoise.recovery.gtp.v26.3.officialopeningprice", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to Turquoise")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.opening_price_indicator = ProtoField.new("Opening Price Indicator", "lseg.turquoise.recovery.gtp.v26.3.openingpriceindicator", ftypes.STRING, nil, nil, nil, "Not Applicable to Turquoise")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.order_book_side = ProtoField.new("Order Book Side", "lseg.turquoise.recovery.gtp.v26.3.orderbookside", ftypes.STRING, nil, nil, nil, "For continuous trading, the side corresponding to the price level in the order book. For periodic auction trading system, this will be set to the default value.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.order_book_type = ProtoField.new("Order Book Type", "lseg.turquoise.recovery.gtp.v26.3.orderbooktype", ftypes.UINT8, nil, nil, nil, "Order book the status applies to.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.order_book_update = ProtoField.new("Order Book Update", "lseg.turquoise.recovery.gtp.v26.3.orderbookupdate", ftypes.STRING, nil, nil, nil, "Position of the price level within the order book")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.order_id = ProtoField.new("Order Id", "lseg.turquoise.recovery.gtp.v26.3.orderid", ftypes.UINT64, nil, nil, nil, "Unique identifier of the order.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.order_type = ProtoField.new("Order Type", "lseg.turquoise.recovery.gtp.v26.3.ordertype", ftypes.UINT8, nil, nil, nil, "Type of the order.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.participant = ProtoField.new("Participant", "lseg.turquoise.recovery.gtp.v26.3.participant", ftypes.STRING, nil, nil, nil, "Not Applicable to Turquoise")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.partition_id = ProtoField.new("Partition Id", "lseg.turquoise.recovery.gtp.v26.3.partitionid", ftypes.STRING, nil, nil, nil, "Trading System's partition in which the instrument is traded.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.post_trade_deferral_reason = ProtoField.new("Post Trade Deferral Reason", "lseg.turquoise.recovery.gtp.v26.3.posttradedeferralreason", ftypes.STRING, nil, nil, nil, "Post-Trade Deferral Reason")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.previous_days_closing_price = ProtoField.new("Previous Days Closing Price", "lseg.turquoise.recovery.gtp.v26.3.previousdaysclosingprice", ftypes.DOUBLE, nil, nil, nil, "Primary market's closing price reported for the previous trading day.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.price_currency = ProtoField.new("Price Currency", "lseg.turquoise.recovery.gtp.v26.3.pricecurrency", ftypes.STRING, nil, nil, nil, "Major currency unit in which the price is expressed")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.price_formation_indicator = ProtoField.new("Price Formation Indicator", "lseg.turquoise.recovery.gtp.v26.3.priceformationindicator", ftypes.STRING)
omi_lseg_turquoise_recovery_gtp_v26_3.fields.price_major_currency = ProtoField.new("Price Major Currency", "lseg.turquoise.recovery.gtp.v26.3.pricemajorcurrency", ftypes.STRING, nil, nil, nil, "Major currency in which the price is expressed (applicable if the price is expressed as monetary value).")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.price_mi_fid_decimal_20 = ProtoField.new("Price Mi Fid Decimal 20", "lseg.turquoise.recovery.gtp.v26.3.pricemifiddecimal20", ftypes.DOUBLE, nil, nil, nil, "For continuous trading, a price of orders aggregated at a given price level. For periodic auctions, the price at which the auction trading system would best satisfy its trading algorithm. Will be set to 0 (zero) when the order book is cleared or the indicative auction price is reset.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.price_notation = ProtoField.new("Price Notation", "lseg.turquoise.recovery.gtp.v26.3.pricenotation", ftypes.STRING)
omi_lseg_turquoise_recovery_gtp_v26_3.fields.price_price_8 = ProtoField.new("Price Price 8", "lseg.turquoise.recovery.gtp.v26.3.priceprice8", ftypes.DOUBLE, nil, nil, nil, "Limit price of the order")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.pt_algo_trade = ProtoField.new("Pt Algo Trade", "lseg.turquoise.recovery.gtp.v26.3.ptalgotrade", ftypes.STRING)
omi_lseg_turquoise_recovery_gtp_v26_3.fields.pt_amendment_flag = ProtoField.new("Pt Amendment Flag", "lseg.turquoise.recovery.gtp.v26.3.ptamendmentflag", ftypes.STRING)
omi_lseg_turquoise_recovery_gtp_v26_3.fields.pt_cancellation_flag = ProtoField.new("Pt Cancellation Flag", "lseg.turquoise.recovery.gtp.v26.3.ptcancellationflag", ftypes.STRING)
omi_lseg_turquoise_recovery_gtp_v26_3.fields.pt_ref_price_waiver_flag = ProtoField.new("Pt Ref Price Waiver Flag", "lseg.turquoise.recovery.gtp.v26.3.ptrefpricewaiverflag", ftypes.STRING)
omi_lseg_turquoise_recovery_gtp_v26_3.fields.publication_date_and_time_utc = ProtoField.new("Publication Date And Time", "lseg.turquoise.recovery.gtp.v26.3.publicationdateandtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date and time when the transaction was published.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.publication_date_and_time = ProtoField.new("Publication Date And Time", "lseg.turquoise.recovery.gtp.v26.3.publicationdateandtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date and time when the transaction was published.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.quantity = ProtoField.new("Quantity", "lseg.turquoise.recovery.gtp.v26.3.quantity", ftypes.DOUBLE, nil, nil, nil, "For continuous trading, number of units of the financial instruments aggregated on the price level. For periodic auction, the aggregated quantity attached to the price that would best satisfy the trading algorithm. Will be set to 0 (zero) when the order book is cleared or the indicative auction price is reset.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.recovery_status = ProtoField.new("Recovery Status", "lseg.turquoise.recovery.gtp.v26.3.recoverystatus", ftypes.STRING, nil, nil, nil, "Status of the recovery request.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.recovery_type = ProtoField.new("Recovery Type", "lseg.turquoise.recovery.gtp.v26.3.recoverytype", ftypes.UINT8, nil, nil, nil, "The type of messages to be replayed.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.reference_price_indicator = ProtoField.new("Reference Price Indicator", "lseg.turquoise.recovery.gtp.v26.3.referencepriceindicator", ftypes.STRING)
omi_lseg_turquoise_recovery_gtp_v26_3.fields.request_id = ProtoField.new("Request Id", "lseg.turquoise.recovery.gtp.v26.3.requestid", ftypes.UINT32, nil, nil, nil, "The value set in this will be echoed back in the corresponding Recovery Response and Recovery Complete. The system will not validate uniqueness of the set value.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.request_level = ProtoField.new("Request Level", "lseg.turquoise.recovery.gtp.v26.3.requestlevel", ftypes.UINT8, nil, nil, nil, "Defines the level of the request.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.request_order_book_type = ProtoField.new("Request Order Book Type", "lseg.turquoise.recovery.gtp.v26.3.requestorderbooktype", ftypes.UINT8, nil, nil, nil, "Only considered if the Request Level is 0. If specified, only data related to the specified order book type is provided. If not specified, data for all available book types for the instrument are provided. For Recovery Type = 3 (Statistics) this has to be set to '0' = All.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.reserved_1 = ProtoField.new("Reserved 1", "lseg.turquoise.recovery.gtp.v26.3.reserved1", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.reserved_12 = ProtoField.new("Reserved 12", "lseg.turquoise.recovery.gtp.v26.3.reserved12", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.reserved_2 = ProtoField.new("Reserved 2", "lseg.turquoise.recovery.gtp.v26.3.reserved2", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.reserved_20 = ProtoField.new("Reserved 20", "lseg.turquoise.recovery.gtp.v26.3.reserved20", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.reserved_3 = ProtoField.new("Reserved 3", "lseg.turquoise.recovery.gtp.v26.3.reserved3", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.reserved_4 = ProtoField.new("Reserved 4", "lseg.turquoise.recovery.gtp.v26.3.reserved4", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.reserved_8 = ProtoField.new("Reserved 8", "lseg.turquoise.recovery.gtp.v26.3.reserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use. Any value in this field should be ignored.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.retail_lp = ProtoField.new("Retail Lp", "lseg.turquoise.recovery.gtp.v26.3.retaillp", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_lseg_turquoise_recovery_gtp_v26_3.fields.rfq_id = ProtoField.new("Rfq Id", "lseg.turquoise.recovery.gtp.v26.3.rfqid", ftypes.STRING, nil, nil, nil, "Not Applicable to Turquoise.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.second_reserved_1 = ProtoField.new("Second Reserved 1", "lseg.turquoise.recovery.gtp.v26.3.secondreserved1", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.second_reserved_4 = ProtoField.new("Second Reserved 4", "lseg.turquoise.recovery.gtp.v26.3.secondreserved4", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.second_reserved_8 = ProtoField.new("Second Reserved 8", "lseg.turquoise.recovery.gtp.v26.3.secondreserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use. Any value in this field should be ignored.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.security_exchange = ProtoField.new("Security Exchange", "lseg.turquoise.recovery.gtp.v26.3.securityexchange", ftypes.STRING, nil, nil, nil, "Market Identifier Code.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.security_maximum_spread = ProtoField.new("Security Maximum Spread", "lseg.turquoise.recovery.gtp.v26.3.securitymaximumspread", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to Turquoise")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.security_type = ProtoField.new("Security Type", "lseg.turquoise.recovery.gtp.v26.3.securitytype", ftypes.UINT8, nil, nil, nil, "Type of security.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.sedol = ProtoField.new("Sedol", "lseg.turquoise.recovery.gtp.v26.3.sedol", ftypes.STRING, nil, nil, nil, "Not Applicable to Turquoise")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.segment = ProtoField.new("Segment", "lseg.turquoise.recovery.gtp.v26.3.segment", ftypes.STRING, nil, nil, nil, "Segment or instrument group ID as identified by the trading market.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.sequence_number = ProtoField.new("Sequence Number", "lseg.turquoise.recovery.gtp.v26.3.sequencenumber", ftypes.UINT32, nil, nil, nil, "Only valid if Recovery Type = 2 (Trades). If specified, the trades reported with an equal or higher sequence number will be sent.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.session_change_reason = ProtoField.new("Session Change Reason", "lseg.turquoise.recovery.gtp.v26.3.sessionchangereason", ftypes.UINT8, nil, nil, nil, "Reason the trading session changed.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.seventh_reserved_8 = ProtoField.new("Seventh Reserved 8", "lseg.turquoise.recovery.gtp.v26.3.seventhreserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use. Any value in this field should be ignored.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.side = ProtoField.new("Side", "lseg.turquoise.recovery.gtp.v26.3.side", ftypes.STRING)
omi_lseg_turquoise_recovery_gtp_v26_3.fields.sixth_reserved_8 = ProtoField.new("Sixth Reserved 8", "lseg.turquoise.recovery.gtp.v26.3.sixthreserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use. Any value in this field should be ignored.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.size = ProtoField.new("Size", "lseg.turquoise.recovery.gtp.v26.3.size", ftypes.DOUBLE, nil, nil, nil, "Displayed Size of the order.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.source_venue = ProtoField.new("Source Venue", "lseg.turquoise.recovery.gtp.v26.3.sourcevenue", ftypes.UINT16, nil, nil, nil, "Mandatory field if Request Level = 1. Not considered for other Request Levels.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.special_dividend_indicator = ProtoField.new("Special Dividend Indicator", "lseg.turquoise.recovery.gtp.v26.3.specialdividendindicator", ftypes.STRING)
omi_lseg_turquoise_recovery_gtp_v26_3.fields.static_circuit_breaker_tolerances = ProtoField.new("Static Circuit Breaker Tolerances", "lseg.turquoise.recovery.gtp.v26.3.staticcircuitbreakertolerances", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to Turquoise")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.static_reference_price = ProtoField.new("Static Reference Price", "lseg.turquoise.recovery.gtp.v26.3.staticreferenceprice", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to Turquoise")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.strike_price = ProtoField.new("Strike Price", "lseg.turquoise.recovery.gtp.v26.3.strikeprice", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to Turquoise")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.symbol = ProtoField.new("Symbol", "lseg.turquoise.recovery.gtp.v26.3.symbol", ftypes.STRING, nil, nil, nil, "MTF Common Symbol of the instrument.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.tcp_unit = ProtoField.new("Tcp Unit", "lseg.turquoise.recovery.gtp.v26.3.tcpunit", ftypes.STRING, nil, nil, nil, "One unit on the tcp stream: the unit header and its payload messages")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.third_reserved_1 = ProtoField.new("Third Reserved 1", "lseg.turquoise.recovery.gtp.v26.3.thirdreserved1", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.third_reserved_8 = ProtoField.new("Third Reserved 8", "lseg.turquoise.recovery.gtp.v26.3.thirdreserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use. Any value in this field should be ignored.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.tick_id = ProtoField.new("Tick Id", "lseg.turquoise.recovery.gtp.v26.3.tickid", ftypes.STRING, nil, nil, nil, "The tick structure applicable for the instrument.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.timestamp_utc = ProtoField.new("Timestamp", "lseg.turquoise.recovery.gtp.v26.3.timestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the message was generated.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.timestamp = ProtoField.new("Timestamp", "lseg.turquoise.recovery.gtp.v26.3.timestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the message was generated.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.top_of_book_flags = ProtoField.new("Top Of Book Flags", "lseg.turquoise.recovery.gtp.v26.3.topofbookflags", ftypes.STRING)
omi_lseg_turquoise_recovery_gtp_v26_3.fields.trade_cancellation = ProtoField.new("Trade Cancellation", "lseg.turquoise.recovery.gtp.v26.3.tradecancellation", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_lseg_turquoise_recovery_gtp_v26_3.fields.trade_flags = ProtoField.new("Trade Flags", "lseg.turquoise.recovery.gtp.v26.3.tradeflags", ftypes.STRING)
omi_lseg_turquoise_recovery_gtp_v26_3.fields.trade_high = ProtoField.new("Trade High", "lseg.turquoise.recovery.gtp.v26.3.tradehigh", ftypes.DOUBLE, nil, nil, nil, "Current trading day high price of all trades.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.trade_high_on_book_only = ProtoField.new("Trade High On Book Only", "lseg.turquoise.recovery.gtp.v26.3.tradehighonbookonly", ftypes.DOUBLE, nil, nil, nil, "Current trading day high price excluding off-book trades.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.trade_id = ProtoField.new("Trade Id", "lseg.turquoise.recovery.gtp.v26.3.tradeid", ftypes.UINT64, nil, nil, nil, "Unique identifier of the trade.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.trade_low = ProtoField.new("Trade Low", "lseg.turquoise.recovery.gtp.v26.3.tradelow", ftypes.DOUBLE, nil, nil, nil, "Current trading day low price of all trades.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.trade_low_on_book_only = ProtoField.new("Trade Low On Book Only", "lseg.turquoise.recovery.gtp.v26.3.tradelowonbookonly", ftypes.DOUBLE, nil, nil, nil, "Current trading day low price excluding off-book trades.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.trade_qualifier = ProtoField.new("Trade Qualifier", "lseg.turquoise.recovery.gtp.v26.3.tradequalifier", ftypes.STRING, nil, nil, nil, "Qualifier of the trade.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.trade_type = ProtoField.new("Trade Type", "lseg.turquoise.recovery.gtp.v26.3.tradetype", ftypes.UINT8, nil, nil, nil, "Type of the trade.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.trading_date_and_time_utc = ProtoField.new("Trading Date And Time", "lseg.turquoise.recovery.gtp.v26.3.tradingdateandtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date and time when the transaction was executed/agreed upon.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.trading_date_and_time = ProtoField.new("Trading Date And Time", "lseg.turquoise.recovery.gtp.v26.3.tradingdateandtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date and time when the transaction was executed/agreed upon.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.trading_mode = ProtoField.new("Trading Mode", "lseg.turquoise.recovery.gtp.v26.3.tradingmode", ftypes.STRING)
omi_lseg_turquoise_recovery_gtp_v26_3.fields.trading_status = ProtoField.new("Trading Status", "lseg.turquoise.recovery.gtp.v26.3.tradingstatus", ftypes.STRING, nil, nil, nil, "Current Trading status of the Instrument. Populated only when the message is sent at the end of individual order book snapshots during a trading session.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.trading_system = ProtoField.new("Trading System", "lseg.turquoise.recovery.gtp.v26.3.tradingsystem", ftypes.STRING, nil, nil, nil, "Type of trading system where the transaction was executed.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.trading_system_phase = ProtoField.new("Trading System Phase", "lseg.turquoise.recovery.gtp.v26.3.tradingsystemphase", ftypes.STRING, nil, nil, nil, "Type of trading system phase where the order is advertised")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.transaction_category = ProtoField.new("Transaction Category", "lseg.turquoise.recovery.gtp.v26.3.transactioncategory", ftypes.STRING)
omi_lseg_turquoise_recovery_gtp_v26_3.fields.transaction_identification_code = ProtoField.new("Transaction Identification Code", "lseg.turquoise.recovery.gtp.v26.3.transactionidentificationcode", ftypes.STRING, nil, nil, nil, "A unique trade identifier. The value will be right aligned.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.transaction_time_utc = ProtoField.new("Transaction Time", "lseg.turquoise.recovery.gtp.v26.3.transactiontime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Transaction execution timestamp as reported by the upstream system")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.transaction_time = ProtoField.new("Transaction Time", "lseg.turquoise.recovery.gtp.v26.3.transactiontime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Transaction execution timestamp as reported by the upstream system")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.turnover = ProtoField.new("Turnover", "lseg.turquoise.recovery.gtp.v26.3.turnover", ftypes.DOUBLE, nil, nil, nil, "Turnover of all trades for the day.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.turnover_on_book_only = ProtoField.new("Turnover On Book Only", "lseg.turquoise.recovery.gtp.v26.3.turnoveronbookonly", ftypes.DOUBLE, nil, nil, nil, "Turnover for the day excluding off-book trades.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.unused_3 = ProtoField.new("Unused 3", "lseg.turquoise.recovery.gtp.v26.3.unused3", ftypes.UINT8, nil, base.DEC, 0x07, "Unused")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.unused_4 = ProtoField.new("Unused 4", "lseg.turquoise.recovery.gtp.v26.3.unused4", ftypes.UINT8, nil, base.DEC, 0xF0, "Unused")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.unused_5 = ProtoField.new("Unused 5", "lseg.turquoise.recovery.gtp.v26.3.unused5", ftypes.UINT8, nil, base.DEC, 0xF8, "Reserved")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.unused_7 = ProtoField.new("Unused 7", "lseg.turquoise.recovery.gtp.v26.3.unused7", ftypes.UINT8, nil, base.DEC, 0xFE, "Unused")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.update_date_and_time_utc = ProtoField.new("Update Date And Time", "lseg.turquoise.recovery.gtp.v26.3.updatedateandtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "For continuous trading, the date and time when the aggregated bid or offer price or volume was calculated following the receipt of an order for execution, cancellation, or modification into the trading system. For periodic auction, the date and time at which the price would best satisfy the trading algorithm.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.update_date_and_time = ProtoField.new("Update Date And Time", "lseg.turquoise.recovery.gtp.v26.3.updatedateandtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "For continuous trading, the date and time when the aggregated bid or offer price or volume was calculated following the receipt of an order for execution, cancellation, or modification into the trading system. For periodic auction, the date and time at which the price would best satisfy the trading algorithm.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.username = ProtoField.new("Username", "lseg.turquoise.recovery.gtp.v26.3.username", ftypes.STRING, nil, nil, nil, "CompID assigned to the client.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.venue = ProtoField.new("Venue", "lseg.turquoise.recovery.gtp.v26.3.venue", ftypes.STRING, nil, nil, nil, "Identification of the trading venue through the system of which orders are advertised. In accordance with ISO 10383 segment MIC or, where the segment MIC does not exist, the operating MIC")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.venue_instrument_id = ProtoField.new("Venue Instrument Id", "lseg.turquoise.recovery.gtp.v26.3.venueinstrumentid", ftypes.STRING, nil, nil, nil, "Instrument identifier used by the source venue.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.venue_of_execution_alpha_4 = ProtoField.new("Venue Of Execution Alpha 4", "lseg.turquoise.recovery.gtp.v26.3.venueofexecutionalpha4", ftypes.STRING, nil, nil, nil, "Identification of the venue where the transaction was executed.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.venue_of_execution_u_int_81 = ProtoField.new("Venue Of Execution U Int 81", "lseg.turquoise.recovery.gtp.v26.3.venueofexecutionuint81", ftypes.UINT8, nil, nil, nil, "Not Applicable to Turquoise.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.volume = ProtoField.new("Volume", "lseg.turquoise.recovery.gtp.v26.3.volume", ftypes.DOUBLE, nil, nil, nil, "Cumulative volume of all trades for the trading day.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.volume_on_book_only = ProtoField.new("Volume On Book Only", "lseg.turquoise.recovery.gtp.v26.3.volumeonbookonly", ftypes.DOUBLE, nil, nil, nil, "Cumulative volume for the trading day excluding off-book trades.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.vwap = ProtoField.new("Vwap", "lseg.turquoise.recovery.gtp.v26.3.vwap", ftypes.DOUBLE, nil, nil, nil, "Volume weighted average price for the day for all trades.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.vwap_on_book_only = ProtoField.new("Vwap On Book Only", "lseg.turquoise.recovery.gtp.v26.3.vwaponbookonly", ftypes.DOUBLE, nil, nil, nil, "Volume weighted average price for the day excluding off-book trades.")

-- Lseg Turquoise Recovery Gtp 26.3 Framing
omi_lseg_turquoise_recovery_gtp_v26_3.fields.message = ProtoField.new("Message", "lseg.turquoise.recovery.gtp.v26.3.message", ftypes.STRING, nil, nil, nil, "Gtp Tcp Message")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.message_header = ProtoField.new("Message Header", "lseg.turquoise.recovery.gtp.v26.3.messageheader", ftypes.STRING, nil, nil, nil, "Gtp Tcp Message Header")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.packet = ProtoField.new("Packet", "lseg.turquoise.recovery.gtp.v26.3.packet", ftypes.STRING, nil, nil, nil, "Gtp Tcp Packet")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.unit_header = ProtoField.new("Unit Header", "lseg.turquoise.recovery.gtp.v26.3.unitheader", ftypes.STRING, nil, nil, nil, "Gtp Tcp Unit Header")

-- Lseg Turquoise Recovery 26.3 Application Messages
omi_lseg_turquoise_recovery_gtp_v26_3.fields.add_order_incremental_message = ProtoField.new("Add Order Incremental Message", "lseg.turquoise.recovery.gtp.v26.3.addorderincrementalmessage", ftypes.STRING, nil, nil, nil, "Sent to instruct recipients to add a new displayable order to the retrospective order book")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.instrument_directory_extended_message = ProtoField.new("Instrument Directory Extended Message", "lseg.turquoise.recovery.gtp.v26.3.instrumentdirectoryextendedmessage", ftypes.STRING, nil, nil, nil, "Reference data for equity instruments, published on the recovery channel in place of the real time Instrument Directory message")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.instrument_status_message = ProtoField.new("Instrument Status Message", "lseg.turquoise.recovery.gtp.v26.3.instrumentstatusmessage", ftypes.STRING, nil, nil, nil, "Used to communicate scheduled and unscheduled session changes")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.mifid_ii_order_book_update_message = ProtoField.new("Mifid Ii Order Book Update Message", "lseg.turquoise.recovery.gtp.v26.3.mifidiiorderbookupdatemessage", ftypes.STRING, nil, nil, nil, "Aggregated order book price level update published on the MiFID II Pre Trade service")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.mifid_ii_trade_cross_message = ProtoField.new("Mifid Ii Trade Cross Message", "lseg.turquoise.recovery.gtp.v26.3.mifidiitradecrossmessage", ftypes.STRING, nil, nil, nil, "Sent to indicate a MiFID compliant cross trade")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.mifid_ii_trade_message = ProtoField.new("Mifid Ii Trade Message", "lseg.turquoise.recovery.gtp.v26.3.mifidiitrademessage", ftypes.STRING, nil, nil, nil, "Sent to represent different types of MiFID compliant trades published by markets")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.order_book_clear_message = ProtoField.new("Order Book Clear Message", "lseg.turquoise.recovery.gtp.v26.3.orderbookclearmessage", ftypes.STRING, nil, nil, nil, "Sent to instruct recipients to remove all orders from the order book for the specified instrument")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.statistics_snapshot_message = ProtoField.new("Statistics Snapshot Message", "lseg.turquoise.recovery.gtp.v26.3.statisticssnapshotmessage", ftypes.STRING, nil, nil, nil, "A snapshot of an instrument's statistics that is used for recovery")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.system_event_message = ProtoField.new("System Event Message", "lseg.turquoise.recovery.gtp.v26.3.systemeventmessage", ftypes.STRING, nil, nil, nil, "Sent to indicate the start and end of the day.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.top_of_book_message = ProtoField.new("Top Of Book Message", "lseg.turquoise.recovery.gtp.v26.3.topofbookmessage", ftypes.STRING, nil, nil, nil, "Used to update the level 1 service following any change to the consolidated Best Bid and Offer")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.trade_cross_message = ProtoField.new("Trade Cross Message", "lseg.turquoise.recovery.gtp.v26.3.tradecrossmessage", ftypes.STRING, nil, nil, nil, "Sent to indicate a cross trade execution")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.trade_message = ProtoField.new("Trade Message", "lseg.turquoise.recovery.gtp.v26.3.trademessage", ftypes.STRING, nil, nil, nil, "Sent to indicate trades executed on supported markets")

-- Lseg Turquoise Recovery 26.3 Session Messages
omi_lseg_turquoise_recovery_gtp_v26_3.fields.login_request_message = ProtoField.new("Login Request Message", "lseg.turquoise.recovery.gtp.v26.3.loginrequestmessage", ftypes.STRING, nil, nil, nil, "Used by the client to log in to the replay or recovery channel.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.login_response_message = ProtoField.new("Login Response Message", "lseg.turquoise.recovery.gtp.v26.3.loginresponsemessage", ftypes.STRING, nil, nil, nil, "Used by the server to accept or reject a login request to the replay or recovery channel.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.recovery_request_message = ProtoField.new("Recovery Request Message", "lseg.turquoise.recovery.gtp.v26.3.recoveryrequestmessage", ftypes.STRING, nil, nil, nil, "Used by the client to request data on the recovery channel.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.recovery_response_message = ProtoField.new("Recovery Response Message", "lseg.turquoise.recovery.gtp.v26.3.recoveryresponsemessage", ftypes.STRING, nil, nil, nil, "Used by the server to respond to a snapshot request on the recovery channel.")
omi_lseg_turquoise_recovery_gtp_v26_3.fields.replay_and_recovery_complete_message = ProtoField.new("Replay And Recovery Complete Message", "lseg.turquoise.recovery.gtp.v26.3.replayandrecoverycompletemessage", ftypes.STRING, nil, nil, nil, "Used by the server to indicate the successful completion of servicing a message replay or a recovery request.")

-- Lseg Turquoise Recovery Gtp 26.3 Generated Fields
omi_lseg_turquoise_recovery_gtp_v26_3.fields.message_index = ProtoField.new("Message Index", "lseg.turquoise.recovery.gtp.v26.3.messageindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_lseg_turquoise_recovery_gtp_v26_3.experts.not_a_number = ProtoExpert.new("lseg.turquoise.recovery.gtp.v26.3.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_lseg_turquoise_recovery_gtp_v26_3.experts.undecoded = ProtoExpert.new("lseg.turquoise.recovery.gtp.v26.3.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_lseg_turquoise_recovery_gtp_v26_3.experts.trailing_bytes = ProtoExpert.new("lseg.turquoise.recovery.gtp.v26.3.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_lseg_turquoise_recovery_gtp_v26_3.experts.length_too_small = ProtoExpert.new("lseg.turquoise.recovery.gtp.v26.3.lengthtoosmall", "Length too small to reach the end of its Unit Header", expert.group.MALFORMED, expert.severity.ERROR)
omi_lseg_turquoise_recovery_gtp_v26_3.experts.message_length_too_small = ProtoExpert.new("lseg.turquoise.recovery.gtp.v26.3.messagelengthtoosmall", "Message Length too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)
omi_lseg_turquoise_recovery_gtp_v26_3.experts.uncounted = ProtoExpert.new("lseg.turquoise.recovery.gtp.v26.3.uncounted", "Bytes remain past the entries the count states", expert.group.PROTOCOL, expert.severity.WARN)

-----------------------------------------------------------------------
-- Lseg Turquoise Recovery Gtp 26.3 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
lseg_turquoise_recovery_gtp_v26_3.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Lseg Turquoise Recovery Gtp 26.3 Element Dissection Options
show.application_messages = true
show.structs = true
show.session_messages = true
show.headers = true
show.padding = false
show.indexes = true

-- Register Lseg Turquoise Recovery Gtp 26.3 Show Options
omi_lseg_turquoise_recovery_gtp_v26_3.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_lseg_turquoise_recovery_gtp_v26_3.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_lseg_turquoise_recovery_gtp_v26_3.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_lseg_turquoise_recovery_gtp_v26_3.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_lseg_turquoise_recovery_gtp_v26_3.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_lseg_turquoise_recovery_gtp_v26_3.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_lseg_turquoise_recovery_gtp_v26_3.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_lseg_turquoise_recovery_gtp_v26_3.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_lseg_turquoise_recovery_gtp_v26_3.prefs.show_application_messages then
    show.application_messages = omi_lseg_turquoise_recovery_gtp_v26_3.prefs.show_application_messages
  end
  if show.headers ~= omi_lseg_turquoise_recovery_gtp_v26_3.prefs.show_headers then
    show.headers = omi_lseg_turquoise_recovery_gtp_v26_3.prefs.show_headers
  end
  if show.padding ~= omi_lseg_turquoise_recovery_gtp_v26_3.prefs.show_padding then
    show.padding = omi_lseg_turquoise_recovery_gtp_v26_3.prefs.show_padding
  end
  if show.session_messages ~= omi_lseg_turquoise_recovery_gtp_v26_3.prefs.show_session_messages then
    show.session_messages = omi_lseg_turquoise_recovery_gtp_v26_3.prefs.show_session_messages
  end
  if show.structs ~= omi_lseg_turquoise_recovery_gtp_v26_3.prefs.show_structs then
    show.structs = omi_lseg_turquoise_recovery_gtp_v26_3.prefs.show_structs
  end
  if show.indexes ~= omi_lseg_turquoise_recovery_gtp_v26_3.prefs.show_indexes then
    show.indexes = omi_lseg_turquoise_recovery_gtp_v26_3.prefs.show_indexes
  end
  if lseg_turquoise_recovery_gtp_v26_3.timestamp_format ~= omi_lseg_turquoise_recovery_gtp_v26_3.prefs.timestamp_format then
    lseg_turquoise_recovery_gtp_v26_3.timestamp_format = omi_lseg_turquoise_recovery_gtp_v26_3.prefs.timestamp_format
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

-- trim leading spaces
trim_left_spaces = function(str)
  local start = 1

  while start <= str:len() and str:byte(start) == 0x20 do
    start = start + 1
  end

  return str:sub(start)
end

-- trim leading zeros
trim_left_zeros = function(str)
  local start = 1

  while start < str:len() and str:byte(start) == 0x30 do
    start = start + 1
  end

  return str:sub(start)
end

-- the number a decimal writing its own point spells
format_decimal_text = function(str)
  local text = trim_left_spaces(str)

  if text == "" then
    return nil
  end

  local sign = ""
  local first = text:sub(1, 1)

  if first == "-" or first == "+" then
    sign = first
    text = text:sub(2)
  end

  text = trim_left_zeros(text)

  if text:sub(1, 1) == "." then
    text = "0"..text
  end

  return sign..text
end

-- an integer whose top bit is its sign and the rest its magnitude
sign_magnitude = function(range, little)
  if range:len() > 4 then
    local bits = little and range:le_uint64() or range:uint64()
    local high = bits:higher()
    local top = ({ 0x80, 0x8000, 0x800000, 0x80000000 })[range:len() - 4]
    local magnitude = Int64.new(bits:lower(), high % top)
    if high >= top then
      return -magnitude
    end
    return magnitude
  end

  local bits = little and range:le_uint() or range:uint()
  local top = ({ 0x80, 0x8000, 0x800000, 0x80000000 })[range:len()]
  if bits >= top then
    return -(bits - top)
  end
  return bits
end


-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Lseg Turquoise Recovery Gtp 26.3 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Agency Cross Indicator

lseg_turquoise_recovery_gtp_v26_3.agency_cross_indicator = {}

-- Size: Agency Cross Indicator
lseg_turquoise_recovery_gtp_v26_3.agency_cross_indicator.size = 1

-- Display: Agency Cross Indicator
lseg_turquoise_recovery_gtp_v26_3.agency_cross_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Agency Cross Indicator: No Value"
  end

  if value == "-" then
    return "Agency Cross Indicator: No Agency Cross Trade (-)"
  end

  return "Agency Cross Indicator: Unknown("..value..")"
end

-- Dissect: Agency Cross Indicator
lseg_turquoise_recovery_gtp_v26_3.agency_cross_indicator.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.agency_cross_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_turquoise_recovery_gtp_v26_3.agency_cross_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Agency Cross Indicator: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.agency_cross_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Aggregated No Of Orders And Quotes: For continuous trading, the number of orders aggregated at a
-- given price level. For periodic auction and empty side during continuous trading, this will be
-- set to 0 (zero)

lseg_turquoise_recovery_gtp_v26_3.aggregated_no_of_orders_and_quotes = {}

-- Size: Aggregated No Of Orders And Quotes
lseg_turquoise_recovery_gtp_v26_3.aggregated_no_of_orders_and_quotes.size = 20

-- Display: Aggregated No Of Orders And Quotes
lseg_turquoise_recovery_gtp_v26_3.aggregated_no_of_orders_and_quotes.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, lseg_turquoise_recovery_gtp_v26_3.aggregated_no_of_orders_and_quotes.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Aggregated No Of Orders And Quotes: No Value"
  end

  return "Aggregated No Of Orders And Quotes: "..text
end

-- Dissect: Aggregated No Of Orders And Quotes
lseg_turquoise_recovery_gtp_v26_3.aggregated_no_of_orders_and_quotes.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.aggregated_no_of_orders_and_quotes.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    value = 0
    tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.aggregated_no_of_orders_and_quotes, range, value, "Aggregated No Of Orders And Quotes: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.aggregated_no_of_orders_and_quotes, range, value, "Aggregated No Of Orders And Quotes: Not Applicable")
    item:add_proto_expert_info(omi_lseg_turquoise_recovery_gtp_v26_3.experts.not_a_number, "Aggregated No Of Orders And Quotes is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = lseg_turquoise_recovery_gtp_v26_3.aggregated_no_of_orders_and_quotes.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.aggregated_no_of_orders_and_quotes, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Algorithmic Indicator

lseg_turquoise_recovery_gtp_v26_3.algorithmic_indicator = {}

-- Size: Algorithmic Indicator
lseg_turquoise_recovery_gtp_v26_3.algorithmic_indicator.size = 1

-- Display: Algorithmic Indicator
lseg_turquoise_recovery_gtp_v26_3.algorithmic_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Algorithmic Indicator: No Value"
  end

  if value == "H" then
    return "Algorithmic Indicator: Algorithmic Trade (H)"
  end
  if value == "-" then
    return "Algorithmic Indicator: Not An Algorithmic Trade (-)"
  end

  return "Algorithmic Indicator: Unknown("..value..")"
end

-- Dissect: Algorithmic Indicator
lseg_turquoise_recovery_gtp_v26_3.algorithmic_indicator.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.algorithmic_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_turquoise_recovery_gtp_v26_3.algorithmic_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Algorithmic Indicator: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.algorithmic_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Type: Not Applicable to Turquoise

lseg_turquoise_recovery_gtp_v26_3.auction_type = {}

-- Size: Auction Type
lseg_turquoise_recovery_gtp_v26_3.auction_type.size = 1

-- Display: Auction Type
lseg_turquoise_recovery_gtp_v26_3.auction_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Auction Type: No Value"
  end

  if value == "L" then
    return "Auction Type: Frequent Periodic Auctions (L)"
  end

  return "Auction Type: Unknown("..value..")"
end

-- Dissect: Auction Type
lseg_turquoise_recovery_gtp_v26_3.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.auction_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_turquoise_recovery_gtp_v26_3.auction_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Auction Type: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.auction_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Best Closing Ask Price: Not Applicable to Turquoise

lseg_turquoise_recovery_gtp_v26_3.best_closing_ask_price = {}

-- Size: Best Closing Ask Price
lseg_turquoise_recovery_gtp_v26_3.best_closing_ask_price.size = 8

-- Display: Best Closing Ask Price
lseg_turquoise_recovery_gtp_v26_3.best_closing_ask_price.display = function(value)
  return "Best Closing Ask Price: "..value
end

-- Translate: Best Closing Ask Price
lseg_turquoise_recovery_gtp_v26_3.best_closing_ask_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Best Closing Ask Price
lseg_turquoise_recovery_gtp_v26_3.best_closing_ask_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.best_closing_ask_price.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_turquoise_recovery_gtp_v26_3.best_closing_ask_price.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.best_closing_ask_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.best_closing_ask_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Best Closing Ask Size: Not Applicable to Turquoise

lseg_turquoise_recovery_gtp_v26_3.best_closing_ask_size = {}

-- Size: Best Closing Ask Size
lseg_turquoise_recovery_gtp_v26_3.best_closing_ask_size.size = 8

-- Parse: Best Closing Ask Size
lseg_turquoise_recovery_gtp_v26_3.best_closing_ask_size.parse = TvbRange.le_uint64

-- Display: Best Closing Ask Size
lseg_turquoise_recovery_gtp_v26_3.best_closing_ask_size.display = function(value)
  return "Best Closing Ask Size: "..value
end

-- Translate: Best Closing Ask Size
lseg_turquoise_recovery_gtp_v26_3.best_closing_ask_size.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Best Closing Ask Size
lseg_turquoise_recovery_gtp_v26_3.best_closing_ask_size.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.best_closing_ask_size.size
  local range = buffer(offset, length)
  local raw = lseg_turquoise_recovery_gtp_v26_3.best_closing_ask_size.parse(range)
  local value = lseg_turquoise_recovery_gtp_v26_3.best_closing_ask_size.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.best_closing_ask_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.best_closing_ask_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Best Closing Bid Price: Not Applicable to Turquoise

lseg_turquoise_recovery_gtp_v26_3.best_closing_bid_price = {}

-- Size: Best Closing Bid Price
lseg_turquoise_recovery_gtp_v26_3.best_closing_bid_price.size = 8

-- Display: Best Closing Bid Price
lseg_turquoise_recovery_gtp_v26_3.best_closing_bid_price.display = function(value)
  return "Best Closing Bid Price: "..value
end

-- Translate: Best Closing Bid Price
lseg_turquoise_recovery_gtp_v26_3.best_closing_bid_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Best Closing Bid Price
lseg_turquoise_recovery_gtp_v26_3.best_closing_bid_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.best_closing_bid_price.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_turquoise_recovery_gtp_v26_3.best_closing_bid_price.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.best_closing_bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.best_closing_bid_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Best Closing Bid Size: Not Applicable to Turquoise

lseg_turquoise_recovery_gtp_v26_3.best_closing_bid_size = {}

-- Size: Best Closing Bid Size
lseg_turquoise_recovery_gtp_v26_3.best_closing_bid_size.size = 8

-- Parse: Best Closing Bid Size
lseg_turquoise_recovery_gtp_v26_3.best_closing_bid_size.parse = TvbRange.le_uint64

-- Display: Best Closing Bid Size
lseg_turquoise_recovery_gtp_v26_3.best_closing_bid_size.display = function(value)
  return "Best Closing Bid Size: "..value
end

-- Translate: Best Closing Bid Size
lseg_turquoise_recovery_gtp_v26_3.best_closing_bid_size.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Best Closing Bid Size
lseg_turquoise_recovery_gtp_v26_3.best_closing_bid_size.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.best_closing_bid_size.size
  local range = buffer(offset, length)
  local raw = lseg_turquoise_recovery_gtp_v26_3.best_closing_bid_size.parse(range)
  local value = lseg_turquoise_recovery_gtp_v26_3.best_closing_bid_size.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.best_closing_bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.best_closing_bid_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Limit Price: Price of the best buy limit order

lseg_turquoise_recovery_gtp_v26_3.bid_limit_price = {}

-- Size: Bid Limit Price
lseg_turquoise_recovery_gtp_v26_3.bid_limit_price.size = 8

-- Display: Bid Limit Price
lseg_turquoise_recovery_gtp_v26_3.bid_limit_price.display = function(value)
  return "Bid Limit Price: "..value
end

-- Translate: Bid Limit Price
lseg_turquoise_recovery_gtp_v26_3.bid_limit_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Bid Limit Price
lseg_turquoise_recovery_gtp_v26_3.bid_limit_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.bid_limit_price.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_turquoise_recovery_gtp_v26_3.bid_limit_price.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.bid_limit_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.bid_limit_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Limit Size: Aggregated size of all orders at the best buy limit price.

lseg_turquoise_recovery_gtp_v26_3.bid_limit_size = {}

-- Size: Bid Limit Size
lseg_turquoise_recovery_gtp_v26_3.bid_limit_size.size = 8

-- Parse: Bid Limit Size
lseg_turquoise_recovery_gtp_v26_3.bid_limit_size.parse = TvbRange.le_uint64

-- Display: Bid Limit Size
lseg_turquoise_recovery_gtp_v26_3.bid_limit_size.display = function(value)
  return "Bid Limit Size: "..value
end

-- Translate: Bid Limit Size
lseg_turquoise_recovery_gtp_v26_3.bid_limit_size.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Bid Limit Size
lseg_turquoise_recovery_gtp_v26_3.bid_limit_size.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.bid_limit_size.size
  local range = buffer(offset, length)
  local raw = lseg_turquoise_recovery_gtp_v26_3.bid_limit_size.parse(range)
  local value = lseg_turquoise_recovery_gtp_v26_3.bid_limit_size.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.bid_limit_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.bid_limit_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Market Size: Aggregated size of all bid market orders. Value will be 0 if there are no market
-- orders.

lseg_turquoise_recovery_gtp_v26_3.bid_market_size = {}

-- Size: Bid Market Size
lseg_turquoise_recovery_gtp_v26_3.bid_market_size.size = 8

-- Parse: Bid Market Size
lseg_turquoise_recovery_gtp_v26_3.bid_market_size.parse = TvbRange.le_uint64

-- Display: Bid Market Size
lseg_turquoise_recovery_gtp_v26_3.bid_market_size.display = function(value)
  return "Bid Market Size: "..value
end

-- Translate: Bid Market Size
lseg_turquoise_recovery_gtp_v26_3.bid_market_size.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Bid Market Size
lseg_turquoise_recovery_gtp_v26_3.bid_market_size.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.bid_market_size.size
  local range = buffer(offset, length)
  local raw = lseg_turquoise_recovery_gtp_v26_3.bid_market_size.parse(range)
  local value = lseg_turquoise_recovery_gtp_v26_3.bid_market_size.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.bid_market_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.bid_market_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Clearing Type: Indicates the settlement mode of the security.

lseg_turquoise_recovery_gtp_v26_3.clearing_type = {}

-- Size: Clearing Type
lseg_turquoise_recovery_gtp_v26_3.clearing_type.size = 1

-- Parse: Clearing Type
lseg_turquoise_recovery_gtp_v26_3.clearing_type.parse = TvbRange.uint

-- Display: Clearing Type
lseg_turquoise_recovery_gtp_v26_3.clearing_type.labels = {
  [0] = "Clearing Type: Not Cleared (0)",
  [1] = "Clearing Type: Cleared (1)",
}

lseg_turquoise_recovery_gtp_v26_3.clearing_type.display = function(value)
  return lseg_turquoise_recovery_gtp_v26_3.clearing_type.labels[value] or "Clearing Type: Unknown("..value..")"
end

-- Dissect: Clearing Type
lseg_turquoise_recovery_gtp_v26_3.clearing_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.clearing_type.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.clearing_type.parse(range)
  local display = lseg_turquoise_recovery_gtp_v26_3.clearing_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.clearing_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Closing Price Indicator: Not Applicable to Turquoise

lseg_turquoise_recovery_gtp_v26_3.closing_price_indicator = {}

-- Size: Closing Price Indicator
lseg_turquoise_recovery_gtp_v26_3.closing_price_indicator.size = 1

-- Display: Closing Price Indicator
lseg_turquoise_recovery_gtp_v26_3.closing_price_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Closing Price Indicator: No Value"
  end

  return "Closing Price Indicator: "..value
end

-- Dissect: Closing Price Indicator
lseg_turquoise_recovery_gtp_v26_3.closing_price_indicator.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.closing_price_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_turquoise_recovery_gtp_v26_3.closing_price_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Closing Price Indicator: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.closing_price_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Count: Number of messages to follow, not including any Replay and Recovery Complete messages.
-- This will be zero if Status is not 'A'.

lseg_turquoise_recovery_gtp_v26_3.count = {}

-- Size: Count
lseg_turquoise_recovery_gtp_v26_3.count.size = 4

-- Parse: Count
lseg_turquoise_recovery_gtp_v26_3.count.parse = TvbRange.le_uint

-- Display: Count
lseg_turquoise_recovery_gtp_v26_3.count.display = function(value)
  return "Count: "..value
end

-- Dissect: Count
lseg_turquoise_recovery_gtp_v26_3.count.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.count.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.count.parse(range)
  local display = lseg_turquoise_recovery_gtp_v26_3.count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Country Of Register: Not Applicable to Turquoise

lseg_turquoise_recovery_gtp_v26_3.country_of_register = {}

-- Size: Country Of Register
lseg_turquoise_recovery_gtp_v26_3.country_of_register.size = 3

-- Display: Country Of Register
lseg_turquoise_recovery_gtp_v26_3.country_of_register.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Country Of Register: No Value"
  end

  return "Country Of Register: "..value
end

-- Dissect: Country Of Register
lseg_turquoise_recovery_gtp_v26_3.country_of_register.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.country_of_register.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_recovery_gtp_v26_3.country_of_register.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Country Of Register: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.country_of_register, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cross Id: The unique ID of the BTF Order.

lseg_turquoise_recovery_gtp_v26_3.cross_id = {}

-- Size: Cross Id
lseg_turquoise_recovery_gtp_v26_3.cross_id.size = 20

-- Display: Cross Id
lseg_turquoise_recovery_gtp_v26_3.cross_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Cross Id: No Value"
  end

  return "Cross Id: "..value
end

-- Dissect: Cross Id
lseg_turquoise_recovery_gtp_v26_3.cross_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.cross_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_recovery_gtp_v26_3.cross_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Cross Id: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.cross_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cross Type: The type of the BTF Order:

lseg_turquoise_recovery_gtp_v26_3.cross_type = {}

-- Size: Cross Type
lseg_turquoise_recovery_gtp_v26_3.cross_type.size = 1

-- Parse: Cross Type
lseg_turquoise_recovery_gtp_v26_3.cross_type.parse = TvbRange.uint

-- Display: Cross Type
lseg_turquoise_recovery_gtp_v26_3.cross_type.labels = {
  [6] = "Cross Type: Internal Btf (6)",
  [8] = "Cross Type: Committed Btf (8)",
}

lseg_turquoise_recovery_gtp_v26_3.cross_type.display = function(value)
  return lseg_turquoise_recovery_gtp_v26_3.cross_type.labels[value] or "Cross Type: Unknown("..value..")"
end

-- Dissect: Cross Type
lseg_turquoise_recovery_gtp_v26_3.cross_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.cross_type.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.cross_type.parse(range)
  local display = lseg_turquoise_recovery_gtp_v26_3.cross_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.cross_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Currency: Currency code as per ISO 4217.

lseg_turquoise_recovery_gtp_v26_3.currency = {}

-- Size: Currency
lseg_turquoise_recovery_gtp_v26_3.currency.size = 3

-- Display: Currency
lseg_turquoise_recovery_gtp_v26_3.currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Currency: No Value"
  end

  return "Currency: "..value
end

-- Dissect: Currency
lseg_turquoise_recovery_gtp_v26_3.currency.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_recovery_gtp_v26_3.currency.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Currency: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.currency, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Deferral Enrichment Type: Deferral/ Enrichment Type

lseg_turquoise_recovery_gtp_v26_3.deferral_enrichment_type = {}

-- Size: Deferral Enrichment Type
lseg_turquoise_recovery_gtp_v26_3.deferral_enrichment_type.size = 1

-- Display: Deferral Enrichment Type
lseg_turquoise_recovery_gtp_v26_3.deferral_enrichment_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Deferral Enrichment Type: No Value"
  end

  if value == "-" then
    return "Deferral Enrichment Type: Not Applicable (-)"
  end

  return "Deferral Enrichment Type: Unknown("..value..")"
end

-- Dissect: Deferral Enrichment Type
lseg_turquoise_recovery_gtp_v26_3.deferral_enrichment_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.deferral_enrichment_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_turquoise_recovery_gtp_v26_3.deferral_enrichment_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Deferral Enrichment Type: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.deferral_enrichment_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Description: Description of the instrument.

lseg_turquoise_recovery_gtp_v26_3.description = {}

-- Size: Description
lseg_turquoise_recovery_gtp_v26_3.description.size = 40

-- Display: Description
lseg_turquoise_recovery_gtp_v26_3.description.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Description: No Value"
  end

  return "Description: "..value
end

-- Dissect: Description
lseg_turquoise_recovery_gtp_v26_3.description.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.description.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_recovery_gtp_v26_3.description.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Description: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.description, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Duplicative Indicator

lseg_turquoise_recovery_gtp_v26_3.duplicative_indicator = {}

-- Size: Duplicative Indicator
lseg_turquoise_recovery_gtp_v26_3.duplicative_indicator.size = 1

-- Display: Duplicative Indicator
lseg_turquoise_recovery_gtp_v26_3.duplicative_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Duplicative Indicator: No Value"
  end

  if value == "-" then
    return "Duplicative Indicator: Unique Trade Report (-)"
  end

  return "Duplicative Indicator: Unknown("..value..")"
end

-- Dissect: Duplicative Indicator
lseg_turquoise_recovery_gtp_v26_3.duplicative_indicator.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.duplicative_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_turquoise_recovery_gtp_v26_3.duplicative_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Duplicative Indicator: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.duplicative_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Dynamic Circuit Breaker Tolerances: Not Applicable to Turquoise

lseg_turquoise_recovery_gtp_v26_3.dynamic_circuit_breaker_tolerances = {}

-- Size: Dynamic Circuit Breaker Tolerances
lseg_turquoise_recovery_gtp_v26_3.dynamic_circuit_breaker_tolerances.size = 8

-- Display: Dynamic Circuit Breaker Tolerances
lseg_turquoise_recovery_gtp_v26_3.dynamic_circuit_breaker_tolerances.display = function(value)
  return "Dynamic Circuit Breaker Tolerances: "..value
end

-- Translate: Dynamic Circuit Breaker Tolerances
lseg_turquoise_recovery_gtp_v26_3.dynamic_circuit_breaker_tolerances.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Dynamic Circuit Breaker Tolerances
lseg_turquoise_recovery_gtp_v26_3.dynamic_circuit_breaker_tolerances.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.dynamic_circuit_breaker_tolerances.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_turquoise_recovery_gtp_v26_3.dynamic_circuit_breaker_tolerances.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.dynamic_circuit_breaker_tolerances.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.dynamic_circuit_breaker_tolerances, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Dynamic Reference Price: Not Applicable to Turquoise

lseg_turquoise_recovery_gtp_v26_3.dynamic_reference_price = {}

-- Size: Dynamic Reference Price
lseg_turquoise_recovery_gtp_v26_3.dynamic_reference_price.size = 8

-- Display: Dynamic Reference Price
lseg_turquoise_recovery_gtp_v26_3.dynamic_reference_price.display = function(value)
  return "Dynamic Reference Price: "..value
end

-- Translate: Dynamic Reference Price
lseg_turquoise_recovery_gtp_v26_3.dynamic_reference_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Dynamic Reference Price
lseg_turquoise_recovery_gtp_v26_3.dynamic_reference_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.dynamic_reference_price.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_turquoise_recovery_gtp_v26_3.dynamic_reference_price.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.dynamic_reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.dynamic_reference_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Event Code

lseg_turquoise_recovery_gtp_v26_3.event_code = {}

-- Size: Event Code
lseg_turquoise_recovery_gtp_v26_3.event_code.size = 1

-- Display: Event Code
lseg_turquoise_recovery_gtp_v26_3.event_code.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Event Code: No Value"
  end

  if value == "C" then
    return "Event Code: End Of Day (C)"
  end
  if value == "O" then
    return "Event Code: Start Of Day (O)"
  end

  return "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
lseg_turquoise_recovery_gtp_v26_3.event_code.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.event_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_turquoise_recovery_gtp_v26_3.event_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Event Code: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.event_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ex Marker Code: Not Applicable to Turquoise

lseg_turquoise_recovery_gtp_v26_3.ex_marker_code = {}

-- Size: Ex Marker Code
lseg_turquoise_recovery_gtp_v26_3.ex_marker_code.size = 2

-- Display: Ex Marker Code
lseg_turquoise_recovery_gtp_v26_3.ex_marker_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Ex Marker Code: No Value"
  end

  return "Ex Marker Code: "..value
end

-- Dissect: Ex Marker Code
lseg_turquoise_recovery_gtp_v26_3.ex_marker_code.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.ex_marker_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_recovery_gtp_v26_3.ex_marker_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Ex Marker Code: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.ex_marker_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exchange Market Size: Not Applicable to Turquoise

lseg_turquoise_recovery_gtp_v26_3.exchange_market_size = {}

-- Size: Exchange Market Size
lseg_turquoise_recovery_gtp_v26_3.exchange_market_size.size = 8

-- Parse: Exchange Market Size
lseg_turquoise_recovery_gtp_v26_3.exchange_market_size.parse = TvbRange.le_uint64

-- Display: Exchange Market Size
lseg_turquoise_recovery_gtp_v26_3.exchange_market_size.display = function(value)
  return "Exchange Market Size: "..value
end

-- Dissect: Exchange Market Size
lseg_turquoise_recovery_gtp_v26_3.exchange_market_size.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.exchange_market_size.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.exchange_market_size.parse(range)
  local display = lseg_turquoise_recovery_gtp_v26_3.exchange_market_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.exchange_market_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Executed Size: Total executed quantity.

lseg_turquoise_recovery_gtp_v26_3.executed_size = {}

-- Size: Executed Size
lseg_turquoise_recovery_gtp_v26_3.executed_size.size = 8

-- Parse: Executed Size
lseg_turquoise_recovery_gtp_v26_3.executed_size.parse = TvbRange.le_uint64

-- Display: Executed Size
lseg_turquoise_recovery_gtp_v26_3.executed_size.display = function(value)
  return "Executed Size: "..value
end

-- Translate: Executed Size
lseg_turquoise_recovery_gtp_v26_3.executed_size.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Executed Size
lseg_turquoise_recovery_gtp_v26_3.executed_size.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.executed_size.size
  local range = buffer(offset, length)
  local raw = lseg_turquoise_recovery_gtp_v26_3.executed_size.parse(range)
  local value = lseg_turquoise_recovery_gtp_v26_3.executed_size.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.executed_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.executed_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expiration Date: Not Applicable to Turquoise

lseg_turquoise_recovery_gtp_v26_3.expiration_date = {}

-- Size: Expiration Date
lseg_turquoise_recovery_gtp_v26_3.expiration_date.size = 8

-- Display: Expiration Date
lseg_turquoise_recovery_gtp_v26_3.expiration_date.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Expiration Date: No Value"
  end

  if #value < 8 then
    return "Expiration Date: "..value
  end

  return "Expiration Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Expiration Date
lseg_turquoise_recovery_gtp_v26_3.expiration_date.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.expiration_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = lseg_turquoise_recovery_gtp_v26_3.expiration_date.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Expiration Date: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.expiration_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fifth Reserved 8: Reserved for future use. Any value in this field should be ignored.

lseg_turquoise_recovery_gtp_v26_3.fifth_reserved_8 = {}

-- Size: Fifth Reserved 8
lseg_turquoise_recovery_gtp_v26_3.fifth_reserved_8.size = 8

-- Parse: Fifth Reserved 8
lseg_turquoise_recovery_gtp_v26_3.fifth_reserved_8.parse = TvbRange.bytes

-- Display: Fifth Reserved 8
lseg_turquoise_recovery_gtp_v26_3.fifth_reserved_8.display = function(value)
  return "Fifth Reserved 8: "..value
end

-- Dissect: Fifth Reserved 8
lseg_turquoise_recovery_gtp_v26_3.fifth_reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.fifth_reserved_8.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.fifth_reserved_8.parse(range):tohex(false, " ")
  local display = lseg_turquoise_recovery_gtp_v26_3.fifth_reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.fifth_reserved_8, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fifty Two Week Trade High: 52-week high price of all trades.

lseg_turquoise_recovery_gtp_v26_3.fifty_two_week_trade_high = {}

-- Size: Fifty Two Week Trade High
lseg_turquoise_recovery_gtp_v26_3.fifty_two_week_trade_high.size = 8

-- Display: Fifty Two Week Trade High
lseg_turquoise_recovery_gtp_v26_3.fifty_two_week_trade_high.display = function(value)
  return "Fifty Two Week Trade High: "..value
end

-- Translate: Fifty Two Week Trade High
lseg_turquoise_recovery_gtp_v26_3.fifty_two_week_trade_high.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Fifty Two Week Trade High
lseg_turquoise_recovery_gtp_v26_3.fifty_two_week_trade_high.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.fifty_two_week_trade_high.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_turquoise_recovery_gtp_v26_3.fifty_two_week_trade_high.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.fifty_two_week_trade_high.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.fifty_two_week_trade_high, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fifty Two Week Trade Low: 52-week low price of all trades.

lseg_turquoise_recovery_gtp_v26_3.fifty_two_week_trade_low = {}

-- Size: Fifty Two Week Trade Low
lseg_turquoise_recovery_gtp_v26_3.fifty_two_week_trade_low.size = 8

-- Display: Fifty Two Week Trade Low
lseg_turquoise_recovery_gtp_v26_3.fifty_two_week_trade_low.display = function(value)
  return "Fifty Two Week Trade Low: "..value
end

-- Translate: Fifty Two Week Trade Low
lseg_turquoise_recovery_gtp_v26_3.fifty_two_week_trade_low.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Fifty Two Week Trade Low
lseg_turquoise_recovery_gtp_v26_3.fifty_two_week_trade_low.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.fifty_two_week_trade_low.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_turquoise_recovery_gtp_v26_3.fifty_two_week_trade_low.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.fifty_two_week_trade_low.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.fifty_two_week_trade_low, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- First Reserved 1: Reserved for future use.

lseg_turquoise_recovery_gtp_v26_3.first_reserved_1 = {}

-- Size: First Reserved 1
lseg_turquoise_recovery_gtp_v26_3.first_reserved_1.size = 1

-- Parse: First Reserved 1
lseg_turquoise_recovery_gtp_v26_3.first_reserved_1.parse = TvbRange.bytes

-- Display: First Reserved 1
lseg_turquoise_recovery_gtp_v26_3.first_reserved_1.display = function(value)
  return "First Reserved 1: "..value
end

-- Dissect: First Reserved 1
lseg_turquoise_recovery_gtp_v26_3.first_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.first_reserved_1.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.first_reserved_1.parse(range):tohex(false, " ")
  local display = lseg_turquoise_recovery_gtp_v26_3.first_reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.first_reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fourth Reserved 1: Reserved for future use.

lseg_turquoise_recovery_gtp_v26_3.fourth_reserved_1 = {}

-- Size: Fourth Reserved 1
lseg_turquoise_recovery_gtp_v26_3.fourth_reserved_1.size = 1

-- Parse: Fourth Reserved 1
lseg_turquoise_recovery_gtp_v26_3.fourth_reserved_1.parse = TvbRange.bytes

-- Display: Fourth Reserved 1
lseg_turquoise_recovery_gtp_v26_3.fourth_reserved_1.display = function(value)
  return "Fourth Reserved 1: "..value
end

-- Dissect: Fourth Reserved 1
lseg_turquoise_recovery_gtp_v26_3.fourth_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.fourth_reserved_1.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.fourth_reserved_1.parse(range):tohex(false, " ")
  local display = lseg_turquoise_recovery_gtp_v26_3.fourth_reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.fourth_reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fourth Reserved 8: Reserved for future use. Any value in this field should be ignored.

lseg_turquoise_recovery_gtp_v26_3.fourth_reserved_8 = {}

-- Size: Fourth Reserved 8
lseg_turquoise_recovery_gtp_v26_3.fourth_reserved_8.size = 8

-- Parse: Fourth Reserved 8
lseg_turquoise_recovery_gtp_v26_3.fourth_reserved_8.parse = TvbRange.bytes

-- Display: Fourth Reserved 8
lseg_turquoise_recovery_gtp_v26_3.fourth_reserved_8.display = function(value)
  return "Fourth Reserved 8: "..value
end

-- Dissect: Fourth Reserved 8
lseg_turquoise_recovery_gtp_v26_3.fourth_reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.fourth_reserved_8.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.fourth_reserved_8.parse(range):tohex(false, " ")
  local display = lseg_turquoise_recovery_gtp_v26_3.fourth_reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.fourth_reserved_8, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Group Id: Group/Segment ID if Request Level is 1. Blank if not.

lseg_turquoise_recovery_gtp_v26_3.group_id = {}

-- Size: Group Id
lseg_turquoise_recovery_gtp_v26_3.group_id.size = 6

-- Display: Group Id
lseg_turquoise_recovery_gtp_v26_3.group_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Group Id: No Value"
  end

  return "Group Id: "..value
end

-- Dissect: Group Id
lseg_turquoise_recovery_gtp_v26_3.group_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.group_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_recovery_gtp_v26_3.group_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Group Id: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.group_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Hidden Execution Indicator: For Turquoise Lit Order Book, 1[2] will be sent for execution of
-- visible[hidden] quantities. For Turquoise Plato Order Book, it will always be set to 2 (Hidden).

lseg_turquoise_recovery_gtp_v26_3.hidden_execution_indicator = {}

-- Size: Hidden Execution Indicator
lseg_turquoise_recovery_gtp_v26_3.hidden_execution_indicator.size = 1

-- Parse: Hidden Execution Indicator
lseg_turquoise_recovery_gtp_v26_3.hidden_execution_indicator.parse = TvbRange.uint

-- Display: Hidden Execution Indicator
lseg_turquoise_recovery_gtp_v26_3.hidden_execution_indicator.labels = {
  [0] = "Hidden Execution Indicator: Not Applicable (0)",
  [1] = "Hidden Execution Indicator: Visible (1)",
  [2] = "Hidden Execution Indicator: Hidden (2)",
}

lseg_turquoise_recovery_gtp_v26_3.hidden_execution_indicator.display = function(value)
  return lseg_turquoise_recovery_gtp_v26_3.hidden_execution_indicator.labels[value] or "Hidden Execution Indicator: Unknown("..value..")"
end

-- Dissect: Hidden Execution Indicator
lseg_turquoise_recovery_gtp_v26_3.hidden_execution_indicator.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.hidden_execution_indicator.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.hidden_execution_indicator.parse(range)
  local display = lseg_turquoise_recovery_gtp_v26_3.hidden_execution_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.hidden_execution_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Iau Paired Size: Quantity to be matched at the last reported indicative price.

lseg_turquoise_recovery_gtp_v26_3.iau_paired_size = {}

-- Size: Iau Paired Size
lseg_turquoise_recovery_gtp_v26_3.iau_paired_size.size = 8

-- Parse: Iau Paired Size
lseg_turquoise_recovery_gtp_v26_3.iau_paired_size.parse = TvbRange.le_uint64

-- Display: Iau Paired Size
lseg_turquoise_recovery_gtp_v26_3.iau_paired_size.display = function(value)
  return "Iau Paired Size: "..value
end

-- Translate: Iau Paired Size
lseg_turquoise_recovery_gtp_v26_3.iau_paired_size.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Iau Paired Size
lseg_turquoise_recovery_gtp_v26_3.iau_paired_size.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.iau_paired_size.size
  local range = buffer(offset, length)
  local raw = lseg_turquoise_recovery_gtp_v26_3.iau_paired_size.parse(range)
  local value = lseg_turquoise_recovery_gtp_v26_3.iau_paired_size.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.iau_paired_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.iau_paired_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Iau Price: Contains the last reported Indicative Auction Crossing Price.

lseg_turquoise_recovery_gtp_v26_3.iau_price = {}

-- Size: Iau Price
lseg_turquoise_recovery_gtp_v26_3.iau_price.size = 8

-- Display: Iau Price
lseg_turquoise_recovery_gtp_v26_3.iau_price.display = function(value)
  return "Iau Price: "..value
end

-- Translate: Iau Price
lseg_turquoise_recovery_gtp_v26_3.iau_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Iau Price
lseg_turquoise_recovery_gtp_v26_3.iau_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.iau_price.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_turquoise_recovery_gtp_v26_3.iau_price.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.iau_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.iau_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Imbalance Direction: Not Applicable to Turquoise

lseg_turquoise_recovery_gtp_v26_3.imbalance_direction = {}

-- Size: Imbalance Direction
lseg_turquoise_recovery_gtp_v26_3.imbalance_direction.size = 1

-- Display: Imbalance Direction
lseg_turquoise_recovery_gtp_v26_3.imbalance_direction.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Imbalance Direction: No Value"
  end

  return "Imbalance Direction: "..value
end

-- Dissect: Imbalance Direction
lseg_turquoise_recovery_gtp_v26_3.imbalance_direction.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.imbalance_direction.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_turquoise_recovery_gtp_v26_3.imbalance_direction.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Imbalance Direction: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.imbalance_direction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Imbalance Quantity: Not Applicable to Turquoise

lseg_turquoise_recovery_gtp_v26_3.imbalance_quantity = {}

-- Size: Imbalance Quantity
lseg_turquoise_recovery_gtp_v26_3.imbalance_quantity.size = 8

-- Parse: Imbalance Quantity
lseg_turquoise_recovery_gtp_v26_3.imbalance_quantity.parse = TvbRange.le_uint64

-- Display: Imbalance Quantity
lseg_turquoise_recovery_gtp_v26_3.imbalance_quantity.display = function(value)
  return "Imbalance Quantity: "..value
end

-- Translate: Imbalance Quantity
lseg_turquoise_recovery_gtp_v26_3.imbalance_quantity.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Imbalance Quantity
lseg_turquoise_recovery_gtp_v26_3.imbalance_quantity.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.imbalance_quantity.size
  local range = buffer(offset, length)
  local raw = lseg_turquoise_recovery_gtp_v26_3.imbalance_quantity.parse(range)
  local value = lseg_turquoise_recovery_gtp_v26_3.imbalance_quantity.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.imbalance_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.imbalance_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument: GTP Instrument identifier if Request Level is 0. Blank if not.

lseg_turquoise_recovery_gtp_v26_3.instrument = {}

-- Size: Instrument
lseg_turquoise_recovery_gtp_v26_3.instrument.size = 8

-- Parse: Instrument
lseg_turquoise_recovery_gtp_v26_3.instrument.parse = TvbRange.le_uint64

-- Display: Instrument
lseg_turquoise_recovery_gtp_v26_3.instrument.display = function(value)
  return "Instrument: "..value
end

-- Dissect: Instrument
lseg_turquoise_recovery_gtp_v26_3.instrument.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.instrument.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.instrument.parse(range)
  local display = lseg_turquoise_recovery_gtp_v26_3.instrument.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.instrument, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Identification Code: Instrument identification number (ISIN code).

lseg_turquoise_recovery_gtp_v26_3.instrument_identification_code = {}

-- Size: Instrument Identification Code
lseg_turquoise_recovery_gtp_v26_3.instrument_identification_code.size = 12

-- Display: Instrument Identification Code
lseg_turquoise_recovery_gtp_v26_3.instrument_identification_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Instrument Identification Code: No Value"
  end

  return "Instrument Identification Code: "..value
end

-- Dissect: Instrument Identification Code
lseg_turquoise_recovery_gtp_v26_3.instrument_identification_code.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.instrument_identification_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_recovery_gtp_v26_3.instrument_identification_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Instrument Identification Code: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.instrument_identification_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Identification Code Type

lseg_turquoise_recovery_gtp_v26_3.instrument_identification_code_type = {}

-- Size: Instrument Identification Code Type
lseg_turquoise_recovery_gtp_v26_3.instrument_identification_code_type.size = 4

-- Display: Instrument Identification Code Type
lseg_turquoise_recovery_gtp_v26_3.instrument_identification_code_type.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Instrument Identification Code Type: No Value"
  end

  return "Instrument Identification Code Type: "..value
end

-- Dissect: Instrument Identification Code Type
lseg_turquoise_recovery_gtp_v26_3.instrument_identification_code_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.instrument_identification_code_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_recovery_gtp_v26_3.instrument_identification_code_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Instrument Identification Code Type: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.instrument_identification_code_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Isin: ISIN code of the instrument.

lseg_turquoise_recovery_gtp_v26_3.isin = {}

-- Size: Isin
lseg_turquoise_recovery_gtp_v26_3.isin.size = 12

-- Display: Isin
lseg_turquoise_recovery_gtp_v26_3.isin.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Isin: No Value"
  end

  return "Isin: "..value
end

-- Dissect: Isin
lseg_turquoise_recovery_gtp_v26_3.isin.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.isin.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_recovery_gtp_v26_3.isin.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Isin: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.isin, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Price In Preceding Session: Last execution price in a session prior to the current trading
-- day.

lseg_turquoise_recovery_gtp_v26_3.last_price_in_preceding_session = {}

-- Size: Last Price In Preceding Session
lseg_turquoise_recovery_gtp_v26_3.last_price_in_preceding_session.size = 8

-- Display: Last Price In Preceding Session
lseg_turquoise_recovery_gtp_v26_3.last_price_in_preceding_session.display = function(value)
  return "Last Price In Preceding Session: "..value
end

-- Translate: Last Price In Preceding Session
lseg_turquoise_recovery_gtp_v26_3.last_price_in_preceding_session.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Last Price In Preceding Session
lseg_turquoise_recovery_gtp_v26_3.last_price_in_preceding_session.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.last_price_in_preceding_session.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_turquoise_recovery_gtp_v26_3.last_price_in_preceding_session.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.last_price_in_preceding_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.last_price_in_preceding_session, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Price In Preceding Session Date: Last execution date in a session prior to the current
-- trading day.

lseg_turquoise_recovery_gtp_v26_3.last_price_in_preceding_session_date = {}

-- Size: Last Price In Preceding Session Date
lseg_turquoise_recovery_gtp_v26_3.last_price_in_preceding_session_date.size = 8

-- Display: Last Price In Preceding Session Date
lseg_turquoise_recovery_gtp_v26_3.last_price_in_preceding_session_date.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Last Price In Preceding Session Date: No Value"
  end

  if #value < 8 then
    return "Last Price In Preceding Session Date: "..value
  end

  return "Last Price In Preceding Session Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Last Price In Preceding Session Date
lseg_turquoise_recovery_gtp_v26_3.last_price_in_preceding_session_date.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.last_price_in_preceding_session_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = lseg_turquoise_recovery_gtp_v26_3.last_price_in_preceding_session_date.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Last Price In Preceding Session Date: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.last_price_in_preceding_session_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Trade Price: Executed price at which the instrument was last traded. If no relevant trades
-- have taken place the value '0' will be populated.

lseg_turquoise_recovery_gtp_v26_3.last_trade_price = {}

-- Size: Last Trade Price
lseg_turquoise_recovery_gtp_v26_3.last_trade_price.size = 8

-- Display: Last Trade Price
lseg_turquoise_recovery_gtp_v26_3.last_trade_price.display = function(value)
  return "Last Trade Price: "..value
end

-- Translate: Last Trade Price
lseg_turquoise_recovery_gtp_v26_3.last_trade_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Last Trade Price
lseg_turquoise_recovery_gtp_v26_3.last_trade_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.last_trade_price.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_turquoise_recovery_gtp_v26_3.last_trade_price.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.last_trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.last_trade_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Trade Quantity: Executed quantity of the trade which set the Last Trade Price. If no
-- relevant trades have taken place the value '0' will be populated.

lseg_turquoise_recovery_gtp_v26_3.last_trade_quantity = {}

-- Size: Last Trade Quantity
lseg_turquoise_recovery_gtp_v26_3.last_trade_quantity.size = 8

-- Parse: Last Trade Quantity
lseg_turquoise_recovery_gtp_v26_3.last_trade_quantity.parse = TvbRange.le_uint64

-- Display: Last Trade Quantity
lseg_turquoise_recovery_gtp_v26_3.last_trade_quantity.display = function(value)
  return "Last Trade Quantity: "..value
end

-- Translate: Last Trade Quantity
lseg_turquoise_recovery_gtp_v26_3.last_trade_quantity.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Last Trade Quantity
lseg_turquoise_recovery_gtp_v26_3.last_trade_quantity.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.last_trade_quantity.size
  local range = buffer(offset, length)
  local raw = lseg_turquoise_recovery_gtp_v26_3.last_trade_quantity.parse(range)
  local value = lseg_turquoise_recovery_gtp_v26_3.last_trade_quantity.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.last_trade_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.last_trade_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Trade Time: Transaction time of the trade which set the Last Trade Price. If no relevant
-- trades have taken place the value '0' will be populated.

lseg_turquoise_recovery_gtp_v26_3.last_trade_time = {}

-- Size: Last Trade Time
lseg_turquoise_recovery_gtp_v26_3.last_trade_time.size = 8

-- Parse: Last Trade Time
lseg_turquoise_recovery_gtp_v26_3.last_trade_time.parse = TvbRange.le_uint64

-- Dissect: Last Trade Time
lseg_turquoise_recovery_gtp_v26_3.last_trade_time.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.last_trade_time.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.last_trade_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_lseg_turquoise_recovery_gtp_v26_3.fields.last_trade_time
  if lseg_turquoise_recovery_gtp_v26_3.timestamp_format == 3 then field = omi_lseg_turquoise_recovery_gtp_v26_3.fields.last_trade_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Length: Length of the message block including the header and all payload messages

lseg_turquoise_recovery_gtp_v26_3.length = {}

-- Size: Length
lseg_turquoise_recovery_gtp_v26_3.length.size = 2

-- Parse: Length
lseg_turquoise_recovery_gtp_v26_3.length.parse = TvbRange.le_uint

-- Display: Length
lseg_turquoise_recovery_gtp_v26_3.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
lseg_turquoise_recovery_gtp_v26_3.length.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.length.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.length.parse(range)
  local display = lseg_turquoise_recovery_gtp_v26_3.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Level Identifier: For continuous trading, position of the price point in the order book. For
-- periodic auction, this will be set to the default value.

lseg_turquoise_recovery_gtp_v26_3.level_identifier = {}

-- Size: Level Identifier
lseg_turquoise_recovery_gtp_v26_3.level_identifier.size = 1

-- Parse: Level Identifier
lseg_turquoise_recovery_gtp_v26_3.level_identifier.parse = TvbRange.uint

-- Display: Level Identifier
lseg_turquoise_recovery_gtp_v26_3.level_identifier.display = function(value)
  return "Level Identifier: "..value
end

-- Dissect: Level Identifier
lseg_turquoise_recovery_gtp_v26_3.level_identifier.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.level_identifier.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.level_identifier.parse(range)
  local display = lseg_turquoise_recovery_gtp_v26_3.level_identifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.level_identifier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Listing End Date: Not Applicable to Turquoise

lseg_turquoise_recovery_gtp_v26_3.listing_end_date = {}

-- Size: Listing End Date
lseg_turquoise_recovery_gtp_v26_3.listing_end_date.size = 8

-- Display: Listing End Date
lseg_turquoise_recovery_gtp_v26_3.listing_end_date.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Listing End Date: No Value"
  end

  if #value < 8 then
    return "Listing End Date: "..value
  end

  return "Listing End Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Listing End Date
lseg_turquoise_recovery_gtp_v26_3.listing_end_date.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.listing_end_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = lseg_turquoise_recovery_gtp_v26_3.listing_end_date.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Listing End Date: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.listing_end_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Listing Start Date: Not Applicable to Turquoise

lseg_turquoise_recovery_gtp_v26_3.listing_start_date = {}

-- Size: Listing Start Date
lseg_turquoise_recovery_gtp_v26_3.listing_start_date.size = 8

-- Display: Listing Start Date
lseg_turquoise_recovery_gtp_v26_3.listing_start_date.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Listing Start Date: No Value"
  end

  if #value < 8 then
    return "Listing Start Date: "..value
  end

  return "Listing Start Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Listing Start Date
lseg_turquoise_recovery_gtp_v26_3.listing_start_date.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.listing_start_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = lseg_turquoise_recovery_gtp_v26_3.listing_start_date.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Listing Start Date: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.listing_start_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Login Status: Status of the login request.

lseg_turquoise_recovery_gtp_v26_3.login_status = {}

-- Size: Login Status
lseg_turquoise_recovery_gtp_v26_3.login_status.size = 1

-- Display: Login Status
lseg_turquoise_recovery_gtp_v26_3.login_status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Login Status: No Value"
  end

  if value == "A" then
    return "Login Status: Login Accepted (A)"
  end
  if value == "a" then
    return "Login Status: Comp Id Inactive Suspended (a)"
  end
  if value == "b" then
    return "Login Status: Login Limit Reached (b)"
  end
  if value == "c" then
    return "Login Status: Service Unavailable (c)"
  end
  if value == "d" then
    return "Login Status: Maximum Connections Limit Reached (d)"
  end
  if value == "e" then
    return "Login Status: Failed Other (e)"
  end
  if value == "f" then
    return "Login Status: Invalid Comp Id Or Ip Address (f)"
  end

  return "Login Status: Unknown("..value..")"
end

-- Dissect: Login Status
lseg_turquoise_recovery_gtp_v26_3.login_status.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.login_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_turquoise_recovery_gtp_v26_3.login_status.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Login Status: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.login_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Closing Price Flag

lseg_turquoise_recovery_gtp_v26_3.market_closing_price_flag = {}

-- Size: Market Closing Price Flag
lseg_turquoise_recovery_gtp_v26_3.market_closing_price_flag.size = 4

-- Display: Market Closing Price Flag
lseg_turquoise_recovery_gtp_v26_3.market_closing_price_flag.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Market Closing Price Flag: No Value"
  end

  return "Market Closing Price Flag: "..value
end

-- Dissect: Market Closing Price Flag
lseg_turquoise_recovery_gtp_v26_3.market_closing_price_flag.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.market_closing_price_flag.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_recovery_gtp_v26_3.market_closing_price_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Market Closing Price Flag: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.market_closing_price_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Data Group: Identity of the market data group the payload messages relate to

lseg_turquoise_recovery_gtp_v26_3.market_data_group = {}

-- Size: Market Data Group
lseg_turquoise_recovery_gtp_v26_3.market_data_group.size = 1

-- Parse: Market Data Group
lseg_turquoise_recovery_gtp_v26_3.market_data_group.parse = TvbRange.string

-- Display: Market Data Group
lseg_turquoise_recovery_gtp_v26_3.market_data_group.display = function(value)
  return "Market Data Group: "..value
end

-- Dissect: Market Data Group
lseg_turquoise_recovery_gtp_v26_3.market_data_group.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.market_data_group.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.market_data_group.parse(range)
  local display = lseg_turquoise_recovery_gtp_v26_3.market_data_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.market_data_group, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Mechanism

lseg_turquoise_recovery_gtp_v26_3.market_mechanism = {}

-- Size: Market Mechanism
lseg_turquoise_recovery_gtp_v26_3.market_mechanism.size = 1

-- Display: Market Mechanism
lseg_turquoise_recovery_gtp_v26_3.market_mechanism.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Market Mechanism: No Value"
  end

  if value == "1" then
    return "Market Mechanism: Central Limit Order Book (1)"
  end
  if value == "3" then
    return "Market Mechanism: Dark Order Book (3)"
  end
  if value == "5" then
    return "Market Mechanism: Periodic Auction (5)"
  end

  return "Market Mechanism: Unknown("..value..")"
end

-- Dissect: Market Mechanism
lseg_turquoise_recovery_gtp_v26_3.market_mechanism.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.market_mechanism.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_turquoise_recovery_gtp_v26_3.market_mechanism.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Market Mechanism: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.market_mechanism, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Count: Number of payload messages that will follow the header

lseg_turquoise_recovery_gtp_v26_3.message_count = {}

-- Size: Message Count
lseg_turquoise_recovery_gtp_v26_3.message_count.size = 1

-- Parse: Message Count
lseg_turquoise_recovery_gtp_v26_3.message_count.parse = TvbRange.uint

-- Display: Message Count
lseg_turquoise_recovery_gtp_v26_3.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
lseg_turquoise_recovery_gtp_v26_3.message_count.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.message_count.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.message_count.parse(range)
  local display = lseg_turquoise_recovery_gtp_v26_3.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.message_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Length: Length of message including this field

lseg_turquoise_recovery_gtp_v26_3.message_length = {}

-- Size: Message Length
lseg_turquoise_recovery_gtp_v26_3.message_length.size = 2

-- Parse: Message Length
lseg_turquoise_recovery_gtp_v26_3.message_length.parse = TvbRange.le_uint

-- Display: Message Length
lseg_turquoise_recovery_gtp_v26_3.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
lseg_turquoise_recovery_gtp_v26_3.message_length.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.message_length.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.message_length.parse(range)
  local display = lseg_turquoise_recovery_gtp_v26_3.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.message_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Type: Code identifying this message type

lseg_turquoise_recovery_gtp_v26_3.message_type = {}

-- Size: Message Type
lseg_turquoise_recovery_gtp_v26_3.message_type.size = 1

-- Parse: Message Type
lseg_turquoise_recovery_gtp_v26_3.message_type.parse = TvbRange.uint

-- Display: Message Type
lseg_turquoise_recovery_gtp_v26_3.message_type.display = function(value)
  if value == 0x01 then
    return "Message Type: Login Request Message (0x01)"
  end
  if value == 0x81 then
    return "Message Type: Recovery Request Message (0x81)"
  end
  if value == 0x02 then
    return "Message Type: Login Response Message (0x02)"
  end
  if value == 0x82 then
    return "Message Type: Recovery Response Message (0x82)"
  end
  if value == 0x83 then
    return "Message Type: Replay And Recovery Complete Message (0x83)"
  end
  if value == 0x53 then
    return "Message Type: System Event Message (0x53)"
  end
  if value == 0x52 then
    return "Message Type: Instrument Directory Extended Message (0x52)"
  end
  if value == 0x48 then
    return "Message Type: Instrument Status Message (0x48)"
  end
  if value == 0x46 then
    return "Message Type: Add Order Incremental Message (0x46)"
  end
  if value == 0x69 then
    return "Message Type: Top Of Book Message (0x69)"
  end
  if value == 0x79 then
    return "Message Type: Order Book Clear Message (0x79)"
  end
  if value == 0x50 then
    return "Message Type: Trade Message (0x50)"
  end
  if value == 0x71 then
    return "Message Type: Trade Cross Message (0x71)"
  end
  if value == 0x6B then
    return "Message Type: Statistics Snapshot Message (0x6B)"
  end
  if value == 0x51 then
    return "Message Type: Mifid Ii Trade Message (0x51)"
  end
  if value == 0x56 then
    return "Message Type: Mifid Ii Trade Cross Message (0x56)"
  end
  if value == 0x62 then
    return "Message Type: Mifid Ii Order Book Update Message (0x62)"
  end

  return "Message Type: Unknown("..string.format("0x%02X", value)..")"
end

-- Dissect: Message Type
lseg_turquoise_recovery_gtp_v26_3.message_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.message_type.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.message_type.parse(range)
  local display = lseg_turquoise_recovery_gtp_v26_3.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mi Fid Price: MiFID compliant Price field populated using executed price.

lseg_turquoise_recovery_gtp_v26_3.mi_fid_price = {}

-- Size: Mi Fid Price
lseg_turquoise_recovery_gtp_v26_3.mi_fid_price.size = 20

-- Display: Mi Fid Price
lseg_turquoise_recovery_gtp_v26_3.mi_fid_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, lseg_turquoise_recovery_gtp_v26_3.mi_fid_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Mi Fid Price: No Value"
  end

  return "Mi Fid Price: "..text
end

-- Dissect: Mi Fid Price
lseg_turquoise_recovery_gtp_v26_3.mi_fid_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.mi_fid_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    value = 0
    tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.mi_fid_price, range, value, "Mi Fid Price: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.mi_fid_price, range, value, "Mi Fid Price: Not Applicable")
    item:add_proto_expert_info(omi_lseg_turquoise_recovery_gtp_v26_3.experts.not_a_number, "Mi Fid Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = lseg_turquoise_recovery_gtp_v26_3.mi_fid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.mi_fid_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mi Fid Quantity: Number of units of the financial instrument. {DECIMAL-18/17}

lseg_turquoise_recovery_gtp_v26_3.mi_fid_quantity = {}

-- Size: Mi Fid Quantity
lseg_turquoise_recovery_gtp_v26_3.mi_fid_quantity.size = 20

-- Display: Mi Fid Quantity
lseg_turquoise_recovery_gtp_v26_3.mi_fid_quantity.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, lseg_turquoise_recovery_gtp_v26_3.mi_fid_quantity.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Mi Fid Quantity: No Value"
  end

  return "Mi Fid Quantity: "..text
end

-- Dissect: Mi Fid Quantity
lseg_turquoise_recovery_gtp_v26_3.mi_fid_quantity.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.mi_fid_quantity.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    value = 0
    tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.mi_fid_quantity, range, value, "Mi Fid Quantity: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.mi_fid_quantity, range, value, "Mi Fid Quantity: Not Applicable")
    item:add_proto_expert_info(omi_lseg_turquoise_recovery_gtp_v26_3.experts.not_a_number, "Mi Fid Quantity is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = lseg_turquoise_recovery_gtp_v26_3.mi_fid_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.mi_fid_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Minimum Lot Minimum Execution Size: Indicates the minimum quantity or nominal value tradable on
-- the market for a security.

lseg_turquoise_recovery_gtp_v26_3.minimum_lot_minimum_execution_size = {}

-- Size: Minimum Lot Minimum Execution Size
lseg_turquoise_recovery_gtp_v26_3.minimum_lot_minimum_execution_size.size = 8

-- Parse: Minimum Lot Minimum Execution Size
lseg_turquoise_recovery_gtp_v26_3.minimum_lot_minimum_execution_size.parse = TvbRange.le_uint64

-- Display: Minimum Lot Minimum Execution Size
lseg_turquoise_recovery_gtp_v26_3.minimum_lot_minimum_execution_size.display = function(value)
  return "Minimum Lot Minimum Execution Size: "..value
end

-- Translate: Minimum Lot Minimum Execution Size
lseg_turquoise_recovery_gtp_v26_3.minimum_lot_minimum_execution_size.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Minimum Lot Minimum Execution Size
lseg_turquoise_recovery_gtp_v26_3.minimum_lot_minimum_execution_size.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.minimum_lot_minimum_execution_size.size
  local range = buffer(offset, length)
  local raw = lseg_turquoise_recovery_gtp_v26_3.minimum_lot_minimum_execution_size.parse(range)
  local value = lseg_turquoise_recovery_gtp_v26_3.minimum_lot_minimum_execution_size.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.minimum_lot_minimum_execution_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.minimum_lot_minimum_execution_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Minimum Peak Size Multiplier: Not Applicable to Turquoise

lseg_turquoise_recovery_gtp_v26_3.minimum_peak_size_multiplier = {}

-- Size: Minimum Peak Size Multiplier
lseg_turquoise_recovery_gtp_v26_3.minimum_peak_size_multiplier.size = 8

-- Parse: Minimum Peak Size Multiplier
lseg_turquoise_recovery_gtp_v26_3.minimum_peak_size_multiplier.parse = TvbRange.le_uint64

-- Display: Minimum Peak Size Multiplier
lseg_turquoise_recovery_gtp_v26_3.minimum_peak_size_multiplier.display = function(value)
  return "Minimum Peak Size Multiplier: "..value
end

-- Translate: Minimum Peak Size Multiplier
lseg_turquoise_recovery_gtp_v26_3.minimum_peak_size_multiplier.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Minimum Peak Size Multiplier
lseg_turquoise_recovery_gtp_v26_3.minimum_peak_size_multiplier.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.minimum_peak_size_multiplier.size
  local range = buffer(offset, length)
  local raw = lseg_turquoise_recovery_gtp_v26_3.minimum_peak_size_multiplier.parse(range)
  local value = lseg_turquoise_recovery_gtp_v26_3.minimum_peak_size_multiplier.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.minimum_peak_size_multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.minimum_peak_size_multiplier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Modification Indicator

lseg_turquoise_recovery_gtp_v26_3.modification_indicator = {}

-- Size: Modification Indicator
lseg_turquoise_recovery_gtp_v26_3.modification_indicator.size = 1

-- Display: Modification Indicator
lseg_turquoise_recovery_gtp_v26_3.modification_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Modification Indicator: No Value"
  end

  if value == "C" then
    return "Modification Indicator: Trade Cancellation (C)"
  end
  if value == "-" then
    return "Modification Indicator: New Trade (-)"
  end

  return "Modification Indicator: Unknown("..value..")"
end

-- Dissect: Modification Indicator
lseg_turquoise_recovery_gtp_v26_3.modification_indicator.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.modification_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_turquoise_recovery_gtp_v26_3.modification_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Modification Indicator: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.modification_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Negotiation Indicator

lseg_turquoise_recovery_gtp_v26_3.negotiation_indicator = {}

-- Size: Negotiation Indicator
lseg_turquoise_recovery_gtp_v26_3.negotiation_indicator.size = 1

-- Display: Negotiation Indicator
lseg_turquoise_recovery_gtp_v26_3.negotiation_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Negotiation Indicator: No Value"
  end

  if value == "8" then
    return "Negotiation Indicator: Negotiated Trade With Pre Trade Transparency Waiver (8)"
  end
  if value == "-" then
    return "Negotiation Indicator: Not A Negotiated Trade (-)"
  end

  return "Negotiation Indicator: Unknown("..value..")"
end

-- Dissect: Negotiation Indicator
lseg_turquoise_recovery_gtp_v26_3.negotiation_indicator.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.negotiation_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_turquoise_recovery_gtp_v26_3.negotiation_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Negotiation Indicator: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.negotiation_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- New End Time: New time the session will end. The field will contain only spaces if Session Change
-- Reason is "0" or the Session Change Reason is not present. New End Time will be in terms of the
-- local time on the server (i.e., not UTC).

lseg_turquoise_recovery_gtp_v26_3.new_end_time = {}

-- Size: New End Time
lseg_turquoise_recovery_gtp_v26_3.new_end_time.size = 6

-- Display: New End Time
lseg_turquoise_recovery_gtp_v26_3.new_end_time.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "New End Time: No Value"
  end

  if #value < 6 then
    return "New End Time: "..value
  end

  return "New End Time: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6)
end

-- Dissect: New End Time
lseg_turquoise_recovery_gtp_v26_3.new_end_time.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.new_end_time.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = lseg_turquoise_recovery_gtp_v26_3.new_end_time.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "New End Time: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.new_end_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Notional Amount: Notional value relevant to the security.

lseg_turquoise_recovery_gtp_v26_3.notional_amount = {}

-- Size: Notional Amount
lseg_turquoise_recovery_gtp_v26_3.notional_amount.size = 20

-- Display: Notional Amount
lseg_turquoise_recovery_gtp_v26_3.notional_amount.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, lseg_turquoise_recovery_gtp_v26_3.notional_amount.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Notional Amount: No Value"
  end

  return "Notional Amount: "..text
end

-- Dissect: Notional Amount
lseg_turquoise_recovery_gtp_v26_3.notional_amount.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.notional_amount.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    value = 0
    tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.notional_amount, range, value, "Notional Amount: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.notional_amount, range, value, "Notional Amount: Not Applicable")
    item:add_proto_expert_info(omi_lseg_turquoise_recovery_gtp_v26_3.experts.not_a_number, "Notional Amount is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = lseg_turquoise_recovery_gtp_v26_3.notional_amount.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.notional_amount, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Notional Currency: Major currency in which the notional amount is denominated.

lseg_turquoise_recovery_gtp_v26_3.notional_currency = {}

-- Size: Notional Currency
lseg_turquoise_recovery_gtp_v26_3.notional_currency.size = 3

-- Display: Notional Currency
lseg_turquoise_recovery_gtp_v26_3.notional_currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Notional Currency: No Value"
  end

  return "Notional Currency: "..value
end

-- Dissect: Notional Currency
lseg_turquoise_recovery_gtp_v26_3.notional_currency.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.notional_currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_recovery_gtp_v26_3.notional_currency.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Notional Currency: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.notional_currency, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Nt Pre Trade Waiver Flag: NT Pre-Trade Waiver Flag

lseg_turquoise_recovery_gtp_v26_3.nt_pre_trade_waiver_flag = {}

-- Size: Nt Pre Trade Waiver Flag
lseg_turquoise_recovery_gtp_v26_3.nt_pre_trade_waiver_flag.size = 4

-- Display: Nt Pre Trade Waiver Flag
lseg_turquoise_recovery_gtp_v26_3.nt_pre_trade_waiver_flag.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Nt Pre Trade Waiver Flag: No Value"
  end

  return "Nt Pre Trade Waiver Flag: "..value
end

-- Dissect: Nt Pre Trade Waiver Flag
lseg_turquoise_recovery_gtp_v26_3.nt_pre_trade_waiver_flag.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.nt_pre_trade_waiver_flag.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_recovery_gtp_v26_3.nt_pre_trade_waiver_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Nt Pre Trade Waiver Flag: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.nt_pre_trade_waiver_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Trades: Count of all trades for the day.

lseg_turquoise_recovery_gtp_v26_3.number_of_trades = {}

-- Size: Number Of Trades
lseg_turquoise_recovery_gtp_v26_3.number_of_trades.size = 4

-- Parse: Number Of Trades
lseg_turquoise_recovery_gtp_v26_3.number_of_trades.parse = TvbRange.le_uint

-- Display: Number Of Trades
lseg_turquoise_recovery_gtp_v26_3.number_of_trades.display = function(value)
  return "Number Of Trades: "..value
end

-- Dissect: Number Of Trades
lseg_turquoise_recovery_gtp_v26_3.number_of_trades.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.number_of_trades.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.number_of_trades.parse(range)
  local display = lseg_turquoise_recovery_gtp_v26_3.number_of_trades.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.number_of_trades, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Trades On Book Only: Count of trades for the day excluding off-book trades.

lseg_turquoise_recovery_gtp_v26_3.number_of_trades_on_book_only = {}

-- Size: Number Of Trades On Book Only
lseg_turquoise_recovery_gtp_v26_3.number_of_trades_on_book_only.size = 4

-- Parse: Number Of Trades On Book Only
lseg_turquoise_recovery_gtp_v26_3.number_of_trades_on_book_only.parse = TvbRange.le_uint

-- Display: Number Of Trades On Book Only
lseg_turquoise_recovery_gtp_v26_3.number_of_trades_on_book_only.display = function(value)
  return "Number Of Trades On Book Only: "..value
end

-- Dissect: Number Of Trades On Book Only
lseg_turquoise_recovery_gtp_v26_3.number_of_trades_on_book_only.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.number_of_trades_on_book_only.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.number_of_trades_on_book_only.parse(range)
  local display = lseg_turquoise_recovery_gtp_v26_3.number_of_trades_on_book_only.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.number_of_trades_on_book_only, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Off Book Automated Indicator

lseg_turquoise_recovery_gtp_v26_3.off_book_automated_indicator = {}

-- Size: Off Book Automated Indicator
lseg_turquoise_recovery_gtp_v26_3.off_book_automated_indicator.size = 1

-- Display: Off Book Automated Indicator
lseg_turquoise_recovery_gtp_v26_3.off_book_automated_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Off Book Automated Indicator: No Value"
  end

  if value == "-" then
    return "Off Book Automated Indicator: Unspecified Or Does Not Apply (-)"
  end

  return "Off Book Automated Indicator: Unknown("..value..")"
end

-- Dissect: Off Book Automated Indicator
lseg_turquoise_recovery_gtp_v26_3.off_book_automated_indicator.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.off_book_automated_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_turquoise_recovery_gtp_v26_3.off_book_automated_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Off Book Automated Indicator: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.off_book_automated_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Offer Limit Price: Price of the best sell limit order

lseg_turquoise_recovery_gtp_v26_3.offer_limit_price = {}

-- Size: Offer Limit Price
lseg_turquoise_recovery_gtp_v26_3.offer_limit_price.size = 8

-- Display: Offer Limit Price
lseg_turquoise_recovery_gtp_v26_3.offer_limit_price.display = function(value)
  return "Offer Limit Price: "..value
end

-- Translate: Offer Limit Price
lseg_turquoise_recovery_gtp_v26_3.offer_limit_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Offer Limit Price
lseg_turquoise_recovery_gtp_v26_3.offer_limit_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.offer_limit_price.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_turquoise_recovery_gtp_v26_3.offer_limit_price.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.offer_limit_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.offer_limit_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Offer Limit Size: Aggregated size of all orders at the best sell limit price.

lseg_turquoise_recovery_gtp_v26_3.offer_limit_size = {}

-- Size: Offer Limit Size
lseg_turquoise_recovery_gtp_v26_3.offer_limit_size.size = 8

-- Parse: Offer Limit Size
lseg_turquoise_recovery_gtp_v26_3.offer_limit_size.parse = TvbRange.le_uint64

-- Display: Offer Limit Size
lseg_turquoise_recovery_gtp_v26_3.offer_limit_size.display = function(value)
  return "Offer Limit Size: "..value
end

-- Translate: Offer Limit Size
lseg_turquoise_recovery_gtp_v26_3.offer_limit_size.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Offer Limit Size
lseg_turquoise_recovery_gtp_v26_3.offer_limit_size.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.offer_limit_size.size
  local range = buffer(offset, length)
  local raw = lseg_turquoise_recovery_gtp_v26_3.offer_limit_size.parse(range)
  local value = lseg_turquoise_recovery_gtp_v26_3.offer_limit_size.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.offer_limit_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.offer_limit_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Offer Market Size: Aggregated size of all offer market orders. Value will be 0 if there are no
-- market orders.

lseg_turquoise_recovery_gtp_v26_3.offer_market_size = {}

-- Size: Offer Market Size
lseg_turquoise_recovery_gtp_v26_3.offer_market_size.size = 8

-- Parse: Offer Market Size
lseg_turquoise_recovery_gtp_v26_3.offer_market_size.parse = TvbRange.le_uint64

-- Display: Offer Market Size
lseg_turquoise_recovery_gtp_v26_3.offer_market_size.display = function(value)
  return "Offer Market Size: "..value
end

-- Translate: Offer Market Size
lseg_turquoise_recovery_gtp_v26_3.offer_market_size.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Offer Market Size
lseg_turquoise_recovery_gtp_v26_3.offer_market_size.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.offer_market_size.size
  local range = buffer(offset, length)
  local raw = lseg_turquoise_recovery_gtp_v26_3.offer_market_size.parse(range)
  local value = lseg_turquoise_recovery_gtp_v26_3.offer_market_size.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.offer_market_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.offer_market_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Official Closing Price: Not Applicable to Turquoise

lseg_turquoise_recovery_gtp_v26_3.official_closing_price = {}

-- Size: Official Closing Price
lseg_turquoise_recovery_gtp_v26_3.official_closing_price.size = 8

-- Display: Official Closing Price
lseg_turquoise_recovery_gtp_v26_3.official_closing_price.display = function(value)
  return "Official Closing Price: "..value
end

-- Translate: Official Closing Price
lseg_turquoise_recovery_gtp_v26_3.official_closing_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Official Closing Price
lseg_turquoise_recovery_gtp_v26_3.official_closing_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.official_closing_price.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_turquoise_recovery_gtp_v26_3.official_closing_price.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.official_closing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.official_closing_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Official Opening Price: Not Applicable to Turquoise

lseg_turquoise_recovery_gtp_v26_3.official_opening_price = {}

-- Size: Official Opening Price
lseg_turquoise_recovery_gtp_v26_3.official_opening_price.size = 8

-- Display: Official Opening Price
lseg_turquoise_recovery_gtp_v26_3.official_opening_price.display = function(value)
  return "Official Opening Price: "..value
end

-- Translate: Official Opening Price
lseg_turquoise_recovery_gtp_v26_3.official_opening_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Official Opening Price
lseg_turquoise_recovery_gtp_v26_3.official_opening_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.official_opening_price.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_turquoise_recovery_gtp_v26_3.official_opening_price.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.official_opening_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.official_opening_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Opening Price Indicator: Not Applicable to Turquoise

lseg_turquoise_recovery_gtp_v26_3.opening_price_indicator = {}

-- Size: Opening Price Indicator
lseg_turquoise_recovery_gtp_v26_3.opening_price_indicator.size = 1

-- Display: Opening Price Indicator
lseg_turquoise_recovery_gtp_v26_3.opening_price_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Opening Price Indicator: No Value"
  end

  return "Opening Price Indicator: "..value
end

-- Dissect: Opening Price Indicator
lseg_turquoise_recovery_gtp_v26_3.opening_price_indicator.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.opening_price_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_turquoise_recovery_gtp_v26_3.opening_price_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Opening Price Indicator: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.opening_price_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Book Side: For continuous trading, the side corresponding to the price level in the order
-- book. For periodic auction trading system, this will be set to the default value.

lseg_turquoise_recovery_gtp_v26_3.order_book_side = {}

-- Size: Order Book Side
lseg_turquoise_recovery_gtp_v26_3.order_book_side.size = 4

-- Display: Order Book Side
lseg_turquoise_recovery_gtp_v26_3.order_book_side.display = function(value)
  if value == "BUYI" then
    return "Order Book Side: Buy Side (BUYI)"
  end
  if value == "SELL" then
    return "Order Book Side: Sell Side (SELL)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Order Book Side: No Value"
  end

  return "Order Book Side: Unknown("..value..")"
end

-- Dissect: Order Book Side
lseg_turquoise_recovery_gtp_v26_3.order_book_side.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.order_book_side.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_recovery_gtp_v26_3.order_book_side.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Order Book Side: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.order_book_side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Book Type: Order book the status applies to.

lseg_turquoise_recovery_gtp_v26_3.order_book_type = {}

-- Size: Order Book Type
lseg_turquoise_recovery_gtp_v26_3.order_book_type.size = 1

-- Parse: Order Book Type
lseg_turquoise_recovery_gtp_v26_3.order_book_type.parse = TvbRange.uint

-- Display: Order Book Type
lseg_turquoise_recovery_gtp_v26_3.order_book_type.labels = {
  [3] = "Order Book Type: Electronic (3)",
}

lseg_turquoise_recovery_gtp_v26_3.order_book_type.display = function(value)
  return lseg_turquoise_recovery_gtp_v26_3.order_book_type.labels[value] or "Order Book Type: Unknown("..value..")"
end

-- Dissect: Order Book Type
lseg_turquoise_recovery_gtp_v26_3.order_book_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.order_book_type.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.order_book_type.parse(range)
  local display = lseg_turquoise_recovery_gtp_v26_3.order_book_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.order_book_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Id: Unique identifier of the order.

lseg_turquoise_recovery_gtp_v26_3.order_id = {}

-- Size: Order Id
lseg_turquoise_recovery_gtp_v26_3.order_id.size = 8

-- Parse: Order Id
lseg_turquoise_recovery_gtp_v26_3.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
lseg_turquoise_recovery_gtp_v26_3.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
lseg_turquoise_recovery_gtp_v26_3.order_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.order_id.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.order_id.parse(range)
  local display = lseg_turquoise_recovery_gtp_v26_3.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Type: Type of the order.

lseg_turquoise_recovery_gtp_v26_3.order_type = {}

-- Size: Order Type
lseg_turquoise_recovery_gtp_v26_3.order_type.size = 1

-- Parse: Order Type
lseg_turquoise_recovery_gtp_v26_3.order_type.parse = TvbRange.uint

-- Display: Order Type
lseg_turquoise_recovery_gtp_v26_3.order_type.display = function(value)
  return "Order Type: "..value
end

-- Dissect: Order Type
lseg_turquoise_recovery_gtp_v26_3.order_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.order_type.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.order_type.parse(range)
  local display = lseg_turquoise_recovery_gtp_v26_3.order_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.order_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Participant: Not Applicable to Turquoise

lseg_turquoise_recovery_gtp_v26_3.participant = {}

-- Size: Participant
lseg_turquoise_recovery_gtp_v26_3.participant.size = 11

-- Display: Participant
lseg_turquoise_recovery_gtp_v26_3.participant.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Participant: No Value"
  end

  return "Participant: "..value
end

-- Dissect: Participant
lseg_turquoise_recovery_gtp_v26_3.participant.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.participant.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_recovery_gtp_v26_3.participant.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Participant: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.participant, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Partition Id: Trading System's partition in which the instrument is traded.

lseg_turquoise_recovery_gtp_v26_3.partition_id = {}

-- Size: Partition Id
lseg_turquoise_recovery_gtp_v26_3.partition_id.size = 1

-- Display: Partition Id
lseg_turquoise_recovery_gtp_v26_3.partition_id.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Partition Id: No Value"
  end

  return "Partition Id: "..value
end

-- Dissect: Partition Id
lseg_turquoise_recovery_gtp_v26_3.partition_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.partition_id.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_turquoise_recovery_gtp_v26_3.partition_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Partition Id: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.partition_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Post Trade Deferral Reason: Post-Trade Deferral Reason

lseg_turquoise_recovery_gtp_v26_3.post_trade_deferral_reason = {}

-- Size: Post Trade Deferral Reason
lseg_turquoise_recovery_gtp_v26_3.post_trade_deferral_reason.size = 1

-- Display: Post Trade Deferral Reason
lseg_turquoise_recovery_gtp_v26_3.post_trade_deferral_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Post Trade Deferral Reason: No Value"
  end

  if value == "-" then
    return "Post Trade Deferral Reason: Immediate Publication (-)"
  end

  return "Post Trade Deferral Reason: Unknown("..value..")"
end

-- Dissect: Post Trade Deferral Reason
lseg_turquoise_recovery_gtp_v26_3.post_trade_deferral_reason.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.post_trade_deferral_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_turquoise_recovery_gtp_v26_3.post_trade_deferral_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Post Trade Deferral Reason: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.post_trade_deferral_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Previous Days Closing Price: Primary market's closing price reported for the previous trading
-- day.

lseg_turquoise_recovery_gtp_v26_3.previous_days_closing_price = {}

-- Size: Previous Days Closing Price
lseg_turquoise_recovery_gtp_v26_3.previous_days_closing_price.size = 8

-- Display: Previous Days Closing Price
lseg_turquoise_recovery_gtp_v26_3.previous_days_closing_price.display = function(value)
  return "Previous Days Closing Price: "..value
end

-- Translate: Previous Days Closing Price
lseg_turquoise_recovery_gtp_v26_3.previous_days_closing_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Previous Days Closing Price
lseg_turquoise_recovery_gtp_v26_3.previous_days_closing_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.previous_days_closing_price.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_turquoise_recovery_gtp_v26_3.previous_days_closing_price.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.previous_days_closing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.previous_days_closing_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Currency: Major currency unit in which the price is expressed

lseg_turquoise_recovery_gtp_v26_3.price_currency = {}

-- Size: Price Currency
lseg_turquoise_recovery_gtp_v26_3.price_currency.size = 3

-- Display: Price Currency
lseg_turquoise_recovery_gtp_v26_3.price_currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Price Currency: No Value"
  end

  return "Price Currency: "..value
end

-- Dissect: Price Currency
lseg_turquoise_recovery_gtp_v26_3.price_currency.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.price_currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_recovery_gtp_v26_3.price_currency.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Price Currency: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.price_currency, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Formation Indicator

lseg_turquoise_recovery_gtp_v26_3.price_formation_indicator = {}

-- Size: Price Formation Indicator
lseg_turquoise_recovery_gtp_v26_3.price_formation_indicator.size = 1

-- Display: Price Formation Indicator
lseg_turquoise_recovery_gtp_v26_3.price_formation_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Price Formation Indicator: No Value"
  end

  if value == "P" then
    return "Price Formation Indicator: Plain Vanilla Trade (P)"
  end

  return "Price Formation Indicator: Unknown("..value..")"
end

-- Dissect: Price Formation Indicator
lseg_turquoise_recovery_gtp_v26_3.price_formation_indicator.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.price_formation_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_turquoise_recovery_gtp_v26_3.price_formation_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Price Formation Indicator: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.price_formation_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Major Currency: Major currency in which the price is expressed (applicable if the price is
-- expressed as monetary value).

lseg_turquoise_recovery_gtp_v26_3.price_major_currency = {}

-- Size: Price Major Currency
lseg_turquoise_recovery_gtp_v26_3.price_major_currency.size = 3

-- Display: Price Major Currency
lseg_turquoise_recovery_gtp_v26_3.price_major_currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Price Major Currency: No Value"
  end

  return "Price Major Currency: "..value
end

-- Dissect: Price Major Currency
lseg_turquoise_recovery_gtp_v26_3.price_major_currency.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.price_major_currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_recovery_gtp_v26_3.price_major_currency.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Price Major Currency: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.price_major_currency, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Mi Fid Decimal 20: For continuous trading, a price of orders aggregated at a given price
-- level. For periodic auctions, the price at which the auction trading system would best satisfy
-- its trading algorithm. Will be set to 0 (zero) when the order book is cleared or the indicative
-- auction price is reset.

lseg_turquoise_recovery_gtp_v26_3.price_mi_fid_decimal_20 = {}

-- Size: Price Mi Fid Decimal 20
lseg_turquoise_recovery_gtp_v26_3.price_mi_fid_decimal_20.size = 20

-- Display: Price Mi Fid Decimal 20
lseg_turquoise_recovery_gtp_v26_3.price_mi_fid_decimal_20.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, lseg_turquoise_recovery_gtp_v26_3.price_mi_fid_decimal_20.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Price Mi Fid Decimal 20: No Value"
  end

  return "Price Mi Fid Decimal 20: "..text
end

-- Dissect: Price Mi Fid Decimal 20
lseg_turquoise_recovery_gtp_v26_3.price_mi_fid_decimal_20.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.price_mi_fid_decimal_20.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    value = 0
    tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.price_mi_fid_decimal_20, range, value, "Price Mi Fid Decimal 20: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.price_mi_fid_decimal_20, range, value, "Price Mi Fid Decimal 20: Not Applicable")
    item:add_proto_expert_info(omi_lseg_turquoise_recovery_gtp_v26_3.experts.not_a_number, "Price Mi Fid Decimal 20 is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = lseg_turquoise_recovery_gtp_v26_3.price_mi_fid_decimal_20.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.price_mi_fid_decimal_20, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Notation

lseg_turquoise_recovery_gtp_v26_3.price_notation = {}

-- Size: Price Notation
lseg_turquoise_recovery_gtp_v26_3.price_notation.size = 4

-- Display: Price Notation
lseg_turquoise_recovery_gtp_v26_3.price_notation.display = function(value)
  if value == "MONE" then
    return "Price Notation: Monetary Value (MONE)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Price Notation: No Value"
  end

  return "Price Notation: Unknown("..value..")"
end

-- Dissect: Price Notation
lseg_turquoise_recovery_gtp_v26_3.price_notation.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.price_notation.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_recovery_gtp_v26_3.price_notation.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Price Notation: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.price_notation, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Price 8: Limit price of the order

lseg_turquoise_recovery_gtp_v26_3.price_price_8 = {}

-- Size: Price Price 8
lseg_turquoise_recovery_gtp_v26_3.price_price_8.size = 8

-- Display: Price Price 8
lseg_turquoise_recovery_gtp_v26_3.price_price_8.display = function(value)
  return "Price Price 8: "..value
end

-- Translate: Price Price 8
lseg_turquoise_recovery_gtp_v26_3.price_price_8.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Price Price 8
lseg_turquoise_recovery_gtp_v26_3.price_price_8.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.price_price_8.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_turquoise_recovery_gtp_v26_3.price_price_8.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.price_price_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.price_price_8, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pt Algo Trade

lseg_turquoise_recovery_gtp_v26_3.pt_algo_trade = {}

-- Size: Pt Algo Trade
lseg_turquoise_recovery_gtp_v26_3.pt_algo_trade.size = 4

-- Display: Pt Algo Trade
lseg_turquoise_recovery_gtp_v26_3.pt_algo_trade.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Pt Algo Trade: No Value"
  end

  return "Pt Algo Trade: "..value
end

-- Dissect: Pt Algo Trade
lseg_turquoise_recovery_gtp_v26_3.pt_algo_trade.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.pt_algo_trade.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_recovery_gtp_v26_3.pt_algo_trade.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Pt Algo Trade: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.pt_algo_trade, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pt Amendment Flag

lseg_turquoise_recovery_gtp_v26_3.pt_amendment_flag = {}

-- Size: Pt Amendment Flag
lseg_turquoise_recovery_gtp_v26_3.pt_amendment_flag.size = 4

-- Display: Pt Amendment Flag
lseg_turquoise_recovery_gtp_v26_3.pt_amendment_flag.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Pt Amendment Flag: No Value"
  end

  return "Pt Amendment Flag: "..value
end

-- Dissect: Pt Amendment Flag
lseg_turquoise_recovery_gtp_v26_3.pt_amendment_flag.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.pt_amendment_flag.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_recovery_gtp_v26_3.pt_amendment_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Pt Amendment Flag: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.pt_amendment_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pt Cancellation Flag

lseg_turquoise_recovery_gtp_v26_3.pt_cancellation_flag = {}

-- Size: Pt Cancellation Flag
lseg_turquoise_recovery_gtp_v26_3.pt_cancellation_flag.size = 4

-- Display: Pt Cancellation Flag
lseg_turquoise_recovery_gtp_v26_3.pt_cancellation_flag.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Pt Cancellation Flag: No Value"
  end

  return "Pt Cancellation Flag: "..value
end

-- Dissect: Pt Cancellation Flag
lseg_turquoise_recovery_gtp_v26_3.pt_cancellation_flag.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.pt_cancellation_flag.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_recovery_gtp_v26_3.pt_cancellation_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Pt Cancellation Flag: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.pt_cancellation_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pt Ref Price Waiver Flag

lseg_turquoise_recovery_gtp_v26_3.pt_ref_price_waiver_flag = {}

-- Size: Pt Ref Price Waiver Flag
lseg_turquoise_recovery_gtp_v26_3.pt_ref_price_waiver_flag.size = 4

-- Display: Pt Ref Price Waiver Flag
lseg_turquoise_recovery_gtp_v26_3.pt_ref_price_waiver_flag.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Pt Ref Price Waiver Flag: No Value"
  end

  return "Pt Ref Price Waiver Flag: "..value
end

-- Dissect: Pt Ref Price Waiver Flag
lseg_turquoise_recovery_gtp_v26_3.pt_ref_price_waiver_flag.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.pt_ref_price_waiver_flag.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_recovery_gtp_v26_3.pt_ref_price_waiver_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Pt Ref Price Waiver Flag: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.pt_ref_price_waiver_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Publication Date And Time: Date and time when the transaction was published.

lseg_turquoise_recovery_gtp_v26_3.publication_date_and_time = {}

-- Size: Publication Date And Time
lseg_turquoise_recovery_gtp_v26_3.publication_date_and_time.size = 30

-- Dissect: Publication Date And Time
lseg_turquoise_recovery_gtp_v26_3.publication_date_and_time.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.publication_date_and_time.size
  local range = buffer(offset, length)
  local text = range:string():gsub("[%z ]+$", "")

  -- The preference picks the field declared in its time base
  local field = omi_lseg_turquoise_recovery_gtp_v26_3.fields.publication_date_and_time_utc
  if lseg_turquoise_recovery_gtp_v26_3.timestamp_format == 2 then field = omi_lseg_turquoise_recovery_gtp_v26_3.fields.publication_date_and_time end

  -- The text read as a date; anything else leaves the parts nil, and fill alone is no value
  local year, month, day, hour, minute, second, fraction = text:match("^(%d%d%d%d)%-(%d%d)%-(%d%d)T(%d%d):(%d%d):(%d%d)%.(%d%d%d%d%d%d%d%d%d)Z$")
  year, month, day = tonumber(year), tonumber(month), tonumber(day)

  if year == nil or month < 1 or month > 12 or day < 1 or day > 31 then
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Publication Date And Time: " .. (text == "" and "No Value" or text))
    return offset + length, text
  end

  -- Days since the Unix epoch, by civil date arithmetic, in Utc
  local y = year - (month <= 2 and 1 or 0)
  local era = math.floor((y >= 0 and y or y - 399) / 400)
  local yoe = y - era * 400
  local doy = math.floor((153 * (month + (month > 2 and -3 or 9)) + 2) / 5) + day - 1
  local doe = yoe * 365 + math.floor(yoe / 4) - math.floor(yoe / 100) + doy
  local days = era * 146097 + doe - 719468

  local seconds = days * 86400 + tonumber(hour) * 3600 + tonumber(minute) * 60 + tonumber(second)
  local nanos = tonumber(fraction)
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, text
end

-----------------------------------------------------------------------
-- Quantity: For continuous trading, number of units of the financial instruments aggregated on the
-- price level. For periodic auction, the aggregated quantity attached to the price that would best
-- satisfy the trading algorithm. Will be set to 0 (zero) when the order book is cleared or the
-- indicative auction price is reset.

lseg_turquoise_recovery_gtp_v26_3.quantity = {}

-- Size: Quantity
lseg_turquoise_recovery_gtp_v26_3.quantity.size = 20

-- Display: Quantity
lseg_turquoise_recovery_gtp_v26_3.quantity.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, lseg_turquoise_recovery_gtp_v26_3.quantity.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Quantity: No Value"
  end

  return "Quantity: "..text
end

-- Dissect: Quantity
lseg_turquoise_recovery_gtp_v26_3.quantity.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.quantity.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    value = 0
    tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.quantity, range, value, "Quantity: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.quantity, range, value, "Quantity: Not Applicable")
    item:add_proto_expert_info(omi_lseg_turquoise_recovery_gtp_v26_3.experts.not_a_number, "Quantity is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = lseg_turquoise_recovery_gtp_v26_3.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Recovery Status: Status of the recovery request.

lseg_turquoise_recovery_gtp_v26_3.recovery_status = {}

-- Size: Recovery Status
lseg_turquoise_recovery_gtp_v26_3.recovery_status.size = 1

-- Display: Recovery Status
lseg_turquoise_recovery_gtp_v26_3.recovery_status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Recovery Status: No Value"
  end

  if value == "A" then
    return "Recovery Status: Request Accepted (A)"
  end
  if value == "O" then
    return "Recovery Status: Out Of Range (O)"
  end
  if value == "a" then
    return "Recovery Status: Invalid Group Or Instrument (a)"
  end
  if value == "b" then
    return "Recovery Status: Request Limit Reached (b)"
  end
  if value == "c" then
    return "Recovery Status: Concurrent Limit Reached (c)"
  end
  if value == "d" then
    return "Recovery Status: Invalid Recovery Type Or Request Level (d)"
  end
  if value == "e" then
    return "Recovery Status: Failed Other (e)"
  end

  return "Recovery Status: Unknown("..value..")"
end

-- Dissect: Recovery Status
lseg_turquoise_recovery_gtp_v26_3.recovery_status.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.recovery_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_turquoise_recovery_gtp_v26_3.recovery_status.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Recovery Status: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.recovery_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Recovery Type: The type of messages to be replayed.

lseg_turquoise_recovery_gtp_v26_3.recovery_type = {}

-- Size: Recovery Type
lseg_turquoise_recovery_gtp_v26_3.recovery_type.size = 1

-- Parse: Recovery Type
lseg_turquoise_recovery_gtp_v26_3.recovery_type.parse = TvbRange.uint

-- Display: Recovery Type
lseg_turquoise_recovery_gtp_v26_3.recovery_type.labels = {
  [0] = "Recovery Type: Instrument Directory (0)",
  [1] = "Recovery Type: Order Book (1)",
  [2] = "Recovery Type: All Trades (2)",
  [3] = "Recovery Type: Statistics (3)",
  [4] = "Recovery Type: Instrument Status (4)",
  [5] = "Recovery Type: Reserved (5)",
  [6] = "Recovery Type: System Event (6)",
}

lseg_turquoise_recovery_gtp_v26_3.recovery_type.display = function(value)
  return lseg_turquoise_recovery_gtp_v26_3.recovery_type.labels[value] or "Recovery Type: Unknown("..value..")"
end

-- Dissect: Recovery Type
lseg_turquoise_recovery_gtp_v26_3.recovery_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.recovery_type.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.recovery_type.parse(range)
  local display = lseg_turquoise_recovery_gtp_v26_3.recovery_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.recovery_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reference Price Indicator

lseg_turquoise_recovery_gtp_v26_3.reference_price_indicator = {}

-- Size: Reference Price Indicator
lseg_turquoise_recovery_gtp_v26_3.reference_price_indicator.size = 1

-- Display: Reference Price Indicator
lseg_turquoise_recovery_gtp_v26_3.reference_price_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Reference Price Indicator: No Value"
  end

  if value == "S" then
    return "Reference Price Indicator: Reference Price Trade (S)"
  end
  if value == "1" then
    return "Reference Price Indicator: Market Closing Price Trade (1)"
  end
  if value == "-" then
    return "Reference Price Indicator: Not A Reference Price Trade (-)"
  end
  if value == "6" then
    return "Reference Price Indicator: Reference Price Trade And Market Closing Price Trade (6)"
  end

  return "Reference Price Indicator: Unknown("..value..")"
end

-- Dissect: Reference Price Indicator
lseg_turquoise_recovery_gtp_v26_3.reference_price_indicator.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.reference_price_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_turquoise_recovery_gtp_v26_3.reference_price_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Reference Price Indicator: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.reference_price_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Request Id: The value set in this will be echoed back in the corresponding Recovery Response and
-- Recovery Complete. The system will not validate uniqueness of the set value.

lseg_turquoise_recovery_gtp_v26_3.request_id = {}

-- Size: Request Id
lseg_turquoise_recovery_gtp_v26_3.request_id.size = 4

-- Parse: Request Id
lseg_turquoise_recovery_gtp_v26_3.request_id.parse = TvbRange.le_uint

-- Display: Request Id
lseg_turquoise_recovery_gtp_v26_3.request_id.display = function(value)
  return "Request Id: "..value
end

-- Dissect: Request Id
lseg_turquoise_recovery_gtp_v26_3.request_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.request_id.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.request_id.parse(range)
  local display = lseg_turquoise_recovery_gtp_v26_3.request_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.request_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Request Level: Defines the level of the request.

lseg_turquoise_recovery_gtp_v26_3.request_level = {}

-- Size: Request Level
lseg_turquoise_recovery_gtp_v26_3.request_level.size = 1

-- Parse: Request Level
lseg_turquoise_recovery_gtp_v26_3.request_level.parse = TvbRange.uint

-- Display: Request Level
lseg_turquoise_recovery_gtp_v26_3.request_level.labels = {
  [0] = "Request Level: Instrument (0)",
  [1] = "Request Level: Group Segment (1)",
  [2] = "Request Level: Multicast Channel (2)",
}

lseg_turquoise_recovery_gtp_v26_3.request_level.display = function(value)
  return lseg_turquoise_recovery_gtp_v26_3.request_level.labels[value] or "Request Level: Unknown("..value..")"
end

-- Dissect: Request Level
lseg_turquoise_recovery_gtp_v26_3.request_level.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.request_level.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.request_level.parse(range)
  local display = lseg_turquoise_recovery_gtp_v26_3.request_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.request_level, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Request Order Book Type: Only considered if the Request Level is 0. If specified, only data
-- related to the specified order book type is provided. If not specified, data for all available
-- book types for the instrument are provided. For Recovery Type = 3 (Statistics) this has to be set
-- to '0' = All.

lseg_turquoise_recovery_gtp_v26_3.request_order_book_type = {}

-- Size: Request Order Book Type
lseg_turquoise_recovery_gtp_v26_3.request_order_book_type.size = 1

-- Parse: Request Order Book Type
lseg_turquoise_recovery_gtp_v26_3.request_order_book_type.parse = TvbRange.uint

-- Display: Request Order Book Type
lseg_turquoise_recovery_gtp_v26_3.request_order_book_type.labels = {
  [0] = "Request Order Book Type: All Books (0)",
  [3] = "Request Order Book Type: Electronic (3)",
}

lseg_turquoise_recovery_gtp_v26_3.request_order_book_type.display = function(value)
  return lseg_turquoise_recovery_gtp_v26_3.request_order_book_type.labels[value] or "Request Order Book Type: Unknown("..value..")"
end

-- Dissect: Request Order Book Type
lseg_turquoise_recovery_gtp_v26_3.request_order_book_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.request_order_book_type.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.request_order_book_type.parse(range)
  local display = lseg_turquoise_recovery_gtp_v26_3.request_order_book_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.request_order_book_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 1: Reserved for future use.

lseg_turquoise_recovery_gtp_v26_3.reserved_1 = {}

-- Size: Reserved 1
lseg_turquoise_recovery_gtp_v26_3.reserved_1.size = 1

-- Parse: Reserved 1
lseg_turquoise_recovery_gtp_v26_3.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
lseg_turquoise_recovery_gtp_v26_3.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
lseg_turquoise_recovery_gtp_v26_3.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.reserved_1.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.reserved_1.parse(range):tohex(false, " ")
  local display = lseg_turquoise_recovery_gtp_v26_3.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 12: Reserved for future use.

lseg_turquoise_recovery_gtp_v26_3.reserved_12 = {}

-- Size: Reserved 12
lseg_turquoise_recovery_gtp_v26_3.reserved_12.size = 12

-- Parse: Reserved 12
lseg_turquoise_recovery_gtp_v26_3.reserved_12.parse = TvbRange.bytes

-- Display: Reserved 12
lseg_turquoise_recovery_gtp_v26_3.reserved_12.display = function(value)
  return "Reserved 12: "..value
end

-- Dissect: Reserved 12
lseg_turquoise_recovery_gtp_v26_3.reserved_12.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.reserved_12.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.reserved_12.parse(range):tohex(false, " ")
  local display = lseg_turquoise_recovery_gtp_v26_3.reserved_12.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.reserved_12, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 2: Reserved for future use.

lseg_turquoise_recovery_gtp_v26_3.reserved_2 = {}

-- Size: Reserved 2
lseg_turquoise_recovery_gtp_v26_3.reserved_2.size = 2

-- Parse: Reserved 2
lseg_turquoise_recovery_gtp_v26_3.reserved_2.parse = TvbRange.bytes

-- Display: Reserved 2
lseg_turquoise_recovery_gtp_v26_3.reserved_2.display = function(value)
  return "Reserved 2: "..value
end

-- Dissect: Reserved 2
lseg_turquoise_recovery_gtp_v26_3.reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.reserved_2.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.reserved_2.parse(range):tohex(false, " ")
  local display = lseg_turquoise_recovery_gtp_v26_3.reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.reserved_2, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 20: Reserved for future use.

lseg_turquoise_recovery_gtp_v26_3.reserved_20 = {}

-- Size: Reserved 20
lseg_turquoise_recovery_gtp_v26_3.reserved_20.size = 20

-- Parse: Reserved 20
lseg_turquoise_recovery_gtp_v26_3.reserved_20.parse = TvbRange.bytes

-- Display: Reserved 20
lseg_turquoise_recovery_gtp_v26_3.reserved_20.display = function(value)
  return "Reserved 20: "..value
end

-- Dissect: Reserved 20
lseg_turquoise_recovery_gtp_v26_3.reserved_20.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.reserved_20.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.reserved_20.parse(range):tohex(false, " ")
  local display = lseg_turquoise_recovery_gtp_v26_3.reserved_20.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.reserved_20, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 3: Reserved for future use.

lseg_turquoise_recovery_gtp_v26_3.reserved_3 = {}

-- Size: Reserved 3
lseg_turquoise_recovery_gtp_v26_3.reserved_3.size = 3

-- Parse: Reserved 3
lseg_turquoise_recovery_gtp_v26_3.reserved_3.parse = TvbRange.bytes

-- Display: Reserved 3
lseg_turquoise_recovery_gtp_v26_3.reserved_3.display = function(value)
  return "Reserved 3: "..value
end

-- Dissect: Reserved 3
lseg_turquoise_recovery_gtp_v26_3.reserved_3.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.reserved_3.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.reserved_3.parse(range):tohex(false, " ")
  local display = lseg_turquoise_recovery_gtp_v26_3.reserved_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.reserved_3, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 4: Reserved for future use.

lseg_turquoise_recovery_gtp_v26_3.reserved_4 = {}

-- Size: Reserved 4
lseg_turquoise_recovery_gtp_v26_3.reserved_4.size = 4

-- Parse: Reserved 4
lseg_turquoise_recovery_gtp_v26_3.reserved_4.parse = TvbRange.bytes

-- Display: Reserved 4
lseg_turquoise_recovery_gtp_v26_3.reserved_4.display = function(value)
  return "Reserved 4: "..value
end

-- Dissect: Reserved 4
lseg_turquoise_recovery_gtp_v26_3.reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.reserved_4.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.reserved_4.parse(range):tohex(false, " ")
  local display = lseg_turquoise_recovery_gtp_v26_3.reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.reserved_4, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 8: Reserved for future use. Any value in this field should be ignored.

lseg_turquoise_recovery_gtp_v26_3.reserved_8 = {}

-- Size: Reserved 8
lseg_turquoise_recovery_gtp_v26_3.reserved_8.size = 8

-- Parse: Reserved 8
lseg_turquoise_recovery_gtp_v26_3.reserved_8.parse = TvbRange.bytes

-- Display: Reserved 8
lseg_turquoise_recovery_gtp_v26_3.reserved_8.display = function(value)
  return "Reserved 8: "..value
end

-- Dissect: Reserved 8
lseg_turquoise_recovery_gtp_v26_3.reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.reserved_8.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.reserved_8.parse(range):tohex(false, " ")
  local display = lseg_turquoise_recovery_gtp_v26_3.reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.reserved_8, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Rfq Id: Not Applicable to Turquoise.

lseg_turquoise_recovery_gtp_v26_3.rfq_id = {}

-- Size: Rfq Id
lseg_turquoise_recovery_gtp_v26_3.rfq_id.size = 10

-- Display: Rfq Id
lseg_turquoise_recovery_gtp_v26_3.rfq_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Rfq Id: No Value"
  end

  return "Rfq Id: "..value
end

-- Dissect: Rfq Id
lseg_turquoise_recovery_gtp_v26_3.rfq_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.rfq_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_recovery_gtp_v26_3.rfq_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Rfq Id: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.rfq_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Second Reserved 1: Reserved for future use.

lseg_turquoise_recovery_gtp_v26_3.second_reserved_1 = {}

-- Size: Second Reserved 1
lseg_turquoise_recovery_gtp_v26_3.second_reserved_1.size = 1

-- Parse: Second Reserved 1
lseg_turquoise_recovery_gtp_v26_3.second_reserved_1.parse = TvbRange.bytes

-- Display: Second Reserved 1
lseg_turquoise_recovery_gtp_v26_3.second_reserved_1.display = function(value)
  return "Second Reserved 1: "..value
end

-- Dissect: Second Reserved 1
lseg_turquoise_recovery_gtp_v26_3.second_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.second_reserved_1.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.second_reserved_1.parse(range):tohex(false, " ")
  local display = lseg_turquoise_recovery_gtp_v26_3.second_reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.second_reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Second Reserved 4: Reserved for future use.

lseg_turquoise_recovery_gtp_v26_3.second_reserved_4 = {}

-- Size: Second Reserved 4
lseg_turquoise_recovery_gtp_v26_3.second_reserved_4.size = 4

-- Parse: Second Reserved 4
lseg_turquoise_recovery_gtp_v26_3.second_reserved_4.parse = TvbRange.bytes

-- Display: Second Reserved 4
lseg_turquoise_recovery_gtp_v26_3.second_reserved_4.display = function(value)
  return "Second Reserved 4: "..value
end

-- Dissect: Second Reserved 4
lseg_turquoise_recovery_gtp_v26_3.second_reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.second_reserved_4.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.second_reserved_4.parse(range):tohex(false, " ")
  local display = lseg_turquoise_recovery_gtp_v26_3.second_reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.second_reserved_4, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Second Reserved 8: Reserved for future use. Any value in this field should be ignored.

lseg_turquoise_recovery_gtp_v26_3.second_reserved_8 = {}

-- Size: Second Reserved 8
lseg_turquoise_recovery_gtp_v26_3.second_reserved_8.size = 8

-- Parse: Second Reserved 8
lseg_turquoise_recovery_gtp_v26_3.second_reserved_8.parse = TvbRange.bytes

-- Display: Second Reserved 8
lseg_turquoise_recovery_gtp_v26_3.second_reserved_8.display = function(value)
  return "Second Reserved 8: "..value
end

-- Dissect: Second Reserved 8
lseg_turquoise_recovery_gtp_v26_3.second_reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.second_reserved_8.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.second_reserved_8.parse(range):tohex(false, " ")
  local display = lseg_turquoise_recovery_gtp_v26_3.second_reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.second_reserved_8, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Exchange: Market Identifier Code.

lseg_turquoise_recovery_gtp_v26_3.security_exchange = {}

-- Size: Security Exchange
lseg_turquoise_recovery_gtp_v26_3.security_exchange.size = 11

-- Display: Security Exchange
lseg_turquoise_recovery_gtp_v26_3.security_exchange.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Exchange: No Value"
  end

  return "Security Exchange: "..value
end

-- Dissect: Security Exchange
lseg_turquoise_recovery_gtp_v26_3.security_exchange.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.security_exchange.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_recovery_gtp_v26_3.security_exchange.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Security Exchange: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.security_exchange, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Maximum Spread: Not Applicable to Turquoise

lseg_turquoise_recovery_gtp_v26_3.security_maximum_spread = {}

-- Size: Security Maximum Spread
lseg_turquoise_recovery_gtp_v26_3.security_maximum_spread.size = 8

-- Display: Security Maximum Spread
lseg_turquoise_recovery_gtp_v26_3.security_maximum_spread.display = function(value)
  return "Security Maximum Spread: "..value
end

-- Translate: Security Maximum Spread
lseg_turquoise_recovery_gtp_v26_3.security_maximum_spread.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Security Maximum Spread
lseg_turquoise_recovery_gtp_v26_3.security_maximum_spread.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.security_maximum_spread.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_turquoise_recovery_gtp_v26_3.security_maximum_spread.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.security_maximum_spread.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.security_maximum_spread, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Type: Type of security.

lseg_turquoise_recovery_gtp_v26_3.security_type = {}

-- Size: Security Type
lseg_turquoise_recovery_gtp_v26_3.security_type.size = 1

-- Parse: Security Type
lseg_turquoise_recovery_gtp_v26_3.security_type.parse = TvbRange.uint

-- Display: Security Type
lseg_turquoise_recovery_gtp_v26_3.security_type.display = function(value)
  return "Security Type: "..value
end

-- Dissect: Security Type
lseg_turquoise_recovery_gtp_v26_3.security_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.security_type.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.security_type.parse(range)
  local display = lseg_turquoise_recovery_gtp_v26_3.security_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.security_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sedol: Not Applicable to Turquoise

lseg_turquoise_recovery_gtp_v26_3.sedol = {}

-- Size: Sedol
lseg_turquoise_recovery_gtp_v26_3.sedol.size = 8

-- Display: Sedol
lseg_turquoise_recovery_gtp_v26_3.sedol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Sedol: No Value"
  end

  return "Sedol: "..value
end

-- Dissect: Sedol
lseg_turquoise_recovery_gtp_v26_3.sedol.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.sedol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_recovery_gtp_v26_3.sedol.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Sedol: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.sedol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Segment: Segment or instrument group ID as identified by the trading market.

lseg_turquoise_recovery_gtp_v26_3.segment = {}

-- Size: Segment
lseg_turquoise_recovery_gtp_v26_3.segment.size = 6

-- Display: Segment
lseg_turquoise_recovery_gtp_v26_3.segment.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Segment: No Value"
  end

  return "Segment: "..value
end

-- Dissect: Segment
lseg_turquoise_recovery_gtp_v26_3.segment.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.segment.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_recovery_gtp_v26_3.segment.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Segment: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.segment, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequence Number: Only valid if Recovery Type = 2 (Trades). If specified, the trades reported with
-- an equal or higher sequence number will be sent.

lseg_turquoise_recovery_gtp_v26_3.sequence_number = {}

-- Size: Sequence Number
lseg_turquoise_recovery_gtp_v26_3.sequence_number.size = 4

-- Parse: Sequence Number
lseg_turquoise_recovery_gtp_v26_3.sequence_number.parse = TvbRange.le_uint

-- Display: Sequence Number
lseg_turquoise_recovery_gtp_v26_3.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
lseg_turquoise_recovery_gtp_v26_3.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.sequence_number.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.sequence_number.parse(range)
  local display = lseg_turquoise_recovery_gtp_v26_3.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Change Reason: Reason the trading session changed.

lseg_turquoise_recovery_gtp_v26_3.session_change_reason = {}

-- Size: Session Change Reason
lseg_turquoise_recovery_gtp_v26_3.session_change_reason.size = 1

-- Parse: Session Change Reason
lseg_turquoise_recovery_gtp_v26_3.session_change_reason.parse = TvbRange.uint

-- Display: Session Change Reason
lseg_turquoise_recovery_gtp_v26_3.session_change_reason.labels = {
  [0] = "Session Change Reason: Scheduled Transition (0)",
  [1] = "Session Change Reason: Extended By Market Ops (1)",
  [2] = "Session Change Reason: Shortened By Market Ops (2)",
  [3] = "Session Change Reason: Market Order Imbalance (3)",
  [4] = "Session Change Reason: Price Outside Range (4)",
  [5] = "Session Change Reason: Aesp Circuit Breaker Tripped (5)",
  [9] = "Session Change Reason: Unavailable (9)",
}

lseg_turquoise_recovery_gtp_v26_3.session_change_reason.display = function(value)
  return lseg_turquoise_recovery_gtp_v26_3.session_change_reason.labels[value] or "Session Change Reason: Unknown("..value..")"
end

-- Dissect: Session Change Reason
lseg_turquoise_recovery_gtp_v26_3.session_change_reason.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.session_change_reason.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.session_change_reason.parse(range)
  local display = lseg_turquoise_recovery_gtp_v26_3.session_change_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.session_change_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Seventh Reserved 8: Reserved for future use. Any value in this field should be ignored.

lseg_turquoise_recovery_gtp_v26_3.seventh_reserved_8 = {}

-- Size: Seventh Reserved 8
lseg_turquoise_recovery_gtp_v26_3.seventh_reserved_8.size = 8

-- Parse: Seventh Reserved 8
lseg_turquoise_recovery_gtp_v26_3.seventh_reserved_8.parse = TvbRange.bytes

-- Display: Seventh Reserved 8
lseg_turquoise_recovery_gtp_v26_3.seventh_reserved_8.display = function(value)
  return "Seventh Reserved 8: "..value
end

-- Dissect: Seventh Reserved 8
lseg_turquoise_recovery_gtp_v26_3.seventh_reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.seventh_reserved_8.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.seventh_reserved_8.parse(range):tohex(false, " ")
  local display = lseg_turquoise_recovery_gtp_v26_3.seventh_reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.seventh_reserved_8, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side

lseg_turquoise_recovery_gtp_v26_3.side = {}

-- Size: Side
lseg_turquoise_recovery_gtp_v26_3.side.size = 1

-- Display: Side
lseg_turquoise_recovery_gtp_v26_3.side.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Side: No Value"
  end

  return "Side: "..value
end

-- Dissect: Side
lseg_turquoise_recovery_gtp_v26_3.side.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_turquoise_recovery_gtp_v26_3.side.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Side: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sixth Reserved 8: Reserved for future use. Any value in this field should be ignored.

lseg_turquoise_recovery_gtp_v26_3.sixth_reserved_8 = {}

-- Size: Sixth Reserved 8
lseg_turquoise_recovery_gtp_v26_3.sixth_reserved_8.size = 8

-- Parse: Sixth Reserved 8
lseg_turquoise_recovery_gtp_v26_3.sixth_reserved_8.parse = TvbRange.bytes

-- Display: Sixth Reserved 8
lseg_turquoise_recovery_gtp_v26_3.sixth_reserved_8.display = function(value)
  return "Sixth Reserved 8: "..value
end

-- Dissect: Sixth Reserved 8
lseg_turquoise_recovery_gtp_v26_3.sixth_reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.sixth_reserved_8.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.sixth_reserved_8.parse(range):tohex(false, " ")
  local display = lseg_turquoise_recovery_gtp_v26_3.sixth_reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.sixth_reserved_8, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Size: Displayed Size of the order.

lseg_turquoise_recovery_gtp_v26_3.size = {}

-- Size: Size
lseg_turquoise_recovery_gtp_v26_3.size.size = 8

-- Parse: Size
lseg_turquoise_recovery_gtp_v26_3.size.parse = TvbRange.le_uint64

-- Display: Size
lseg_turquoise_recovery_gtp_v26_3.size.display = function(value)
  return "Size: "..value
end

-- Translate: Size
lseg_turquoise_recovery_gtp_v26_3.size.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Size
lseg_turquoise_recovery_gtp_v26_3.size.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.size.size
  local range = buffer(offset, length)
  local raw = lseg_turquoise_recovery_gtp_v26_3.size.parse(range)
  local value = lseg_turquoise_recovery_gtp_v26_3.size.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source Venue: Mandatory field if Request Level = 1. Not considered for other Request Levels.

lseg_turquoise_recovery_gtp_v26_3.source_venue = {}

-- Size: Source Venue
lseg_turquoise_recovery_gtp_v26_3.source_venue.size = 2

-- Parse: Source Venue
lseg_turquoise_recovery_gtp_v26_3.source_venue.parse = TvbRange.le_uint

-- Display: Source Venue
lseg_turquoise_recovery_gtp_v26_3.source_venue.labels = {
  [5] = "Source Venue: Turquoise Lit Order Book TGHL (5)",
  [6] = "Source Venue: Turquoise Dark Order Book TGHL (6)",
  [12] = "Source Venue: Turquoise Periodic Auctions Order Book TGHL (12)",
  [14] = "Source Venue: Turquoise Lit Order Book TGHE (14)",
  [15] = "Source Venue: Turquoise Dark Order Book TGHE (15)",
  [16] = "Source Venue: Turquoise Periodic Auctions Order Book TGHE (16)",
}

lseg_turquoise_recovery_gtp_v26_3.source_venue.display = function(value)
  return lseg_turquoise_recovery_gtp_v26_3.source_venue.labels[value] or "Source Venue: Unknown("..value..")"
end

-- Dissect: Source Venue
lseg_turquoise_recovery_gtp_v26_3.source_venue.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.source_venue.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.source_venue.parse(range)
  local display = lseg_turquoise_recovery_gtp_v26_3.source_venue.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.source_venue, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Special Dividend Indicator

lseg_turquoise_recovery_gtp_v26_3.special_dividend_indicator = {}

-- Size: Special Dividend Indicator
lseg_turquoise_recovery_gtp_v26_3.special_dividend_indicator.size = 1

-- Display: Special Dividend Indicator
lseg_turquoise_recovery_gtp_v26_3.special_dividend_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Special Dividend Indicator: No Value"
  end

  if value == "-" then
    return "Special Dividend Indicator: No Special Dividend Trade (-)"
  end

  return "Special Dividend Indicator: Unknown("..value..")"
end

-- Dissect: Special Dividend Indicator
lseg_turquoise_recovery_gtp_v26_3.special_dividend_indicator.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.special_dividend_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_turquoise_recovery_gtp_v26_3.special_dividend_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Special Dividend Indicator: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.special_dividend_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Static Circuit Breaker Tolerances: Not Applicable to Turquoise

lseg_turquoise_recovery_gtp_v26_3.static_circuit_breaker_tolerances = {}

-- Size: Static Circuit Breaker Tolerances
lseg_turquoise_recovery_gtp_v26_3.static_circuit_breaker_tolerances.size = 8

-- Display: Static Circuit Breaker Tolerances
lseg_turquoise_recovery_gtp_v26_3.static_circuit_breaker_tolerances.display = function(value)
  return "Static Circuit Breaker Tolerances: "..value
end

-- Translate: Static Circuit Breaker Tolerances
lseg_turquoise_recovery_gtp_v26_3.static_circuit_breaker_tolerances.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Static Circuit Breaker Tolerances
lseg_turquoise_recovery_gtp_v26_3.static_circuit_breaker_tolerances.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.static_circuit_breaker_tolerances.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_turquoise_recovery_gtp_v26_3.static_circuit_breaker_tolerances.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.static_circuit_breaker_tolerances.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.static_circuit_breaker_tolerances, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Static Reference Price: Not Applicable to Turquoise

lseg_turquoise_recovery_gtp_v26_3.static_reference_price = {}

-- Size: Static Reference Price
lseg_turquoise_recovery_gtp_v26_3.static_reference_price.size = 8

-- Display: Static Reference Price
lseg_turquoise_recovery_gtp_v26_3.static_reference_price.display = function(value)
  return "Static Reference Price: "..value
end

-- Translate: Static Reference Price
lseg_turquoise_recovery_gtp_v26_3.static_reference_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Static Reference Price
lseg_turquoise_recovery_gtp_v26_3.static_reference_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.static_reference_price.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_turquoise_recovery_gtp_v26_3.static_reference_price.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.static_reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.static_reference_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Strike Price: Not Applicable to Turquoise

lseg_turquoise_recovery_gtp_v26_3.strike_price = {}

-- Size: Strike Price
lseg_turquoise_recovery_gtp_v26_3.strike_price.size = 8

-- Display: Strike Price
lseg_turquoise_recovery_gtp_v26_3.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Translate: Strike Price
lseg_turquoise_recovery_gtp_v26_3.strike_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Strike Price
lseg_turquoise_recovery_gtp_v26_3.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.strike_price.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_turquoise_recovery_gtp_v26_3.strike_price.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.strike_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol: MTF Common Symbol of the instrument.

lseg_turquoise_recovery_gtp_v26_3.symbol = {}

-- Size: Symbol
lseg_turquoise_recovery_gtp_v26_3.symbol.size = 8

-- Display: Symbol
lseg_turquoise_recovery_gtp_v26_3.symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol: No Value"
  end

  return "Symbol: "..value
end

-- Dissect: Symbol
lseg_turquoise_recovery_gtp_v26_3.symbol.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_recovery_gtp_v26_3.symbol.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Symbol: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Third Reserved 1: Reserved for future use.

lseg_turquoise_recovery_gtp_v26_3.third_reserved_1 = {}

-- Size: Third Reserved 1
lseg_turquoise_recovery_gtp_v26_3.third_reserved_1.size = 1

-- Parse: Third Reserved 1
lseg_turquoise_recovery_gtp_v26_3.third_reserved_1.parse = TvbRange.bytes

-- Display: Third Reserved 1
lseg_turquoise_recovery_gtp_v26_3.third_reserved_1.display = function(value)
  return "Third Reserved 1: "..value
end

-- Dissect: Third Reserved 1
lseg_turquoise_recovery_gtp_v26_3.third_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.third_reserved_1.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.third_reserved_1.parse(range):tohex(false, " ")
  local display = lseg_turquoise_recovery_gtp_v26_3.third_reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.third_reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Third Reserved 8: Reserved for future use. Any value in this field should be ignored.

lseg_turquoise_recovery_gtp_v26_3.third_reserved_8 = {}

-- Size: Third Reserved 8
lseg_turquoise_recovery_gtp_v26_3.third_reserved_8.size = 8

-- Parse: Third Reserved 8
lseg_turquoise_recovery_gtp_v26_3.third_reserved_8.parse = TvbRange.bytes

-- Display: Third Reserved 8
lseg_turquoise_recovery_gtp_v26_3.third_reserved_8.display = function(value)
  return "Third Reserved 8: "..value
end

-- Dissect: Third Reserved 8
lseg_turquoise_recovery_gtp_v26_3.third_reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.third_reserved_8.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.third_reserved_8.parse(range):tohex(false, " ")
  local display = lseg_turquoise_recovery_gtp_v26_3.third_reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.third_reserved_8, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Tick Id: The tick structure applicable for the instrument.

lseg_turquoise_recovery_gtp_v26_3.tick_id = {}

-- Size: Tick Id
lseg_turquoise_recovery_gtp_v26_3.tick_id.size = 2

-- Display: Tick Id
lseg_turquoise_recovery_gtp_v26_3.tick_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Tick Id: No Value"
  end

  return "Tick Id: "..value
end

-- Dissect: Tick Id
lseg_turquoise_recovery_gtp_v26_3.tick_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.tick_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_recovery_gtp_v26_3.tick_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Tick Id: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.tick_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Timestamp: Time the message was generated.

lseg_turquoise_recovery_gtp_v26_3.timestamp = {}

-- Size: Timestamp
lseg_turquoise_recovery_gtp_v26_3.timestamp.size = 8

-- Parse: Timestamp
lseg_turquoise_recovery_gtp_v26_3.timestamp.parse = TvbRange.le_uint64

-- Dissect: Timestamp
lseg_turquoise_recovery_gtp_v26_3.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.timestamp.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_lseg_turquoise_recovery_gtp_v26_3.fields.timestamp
  if lseg_turquoise_recovery_gtp_v26_3.timestamp_format == 3 then field = omi_lseg_turquoise_recovery_gtp_v26_3.fields.timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade High: Current trading day high price of all trades.

lseg_turquoise_recovery_gtp_v26_3.trade_high = {}

-- Size: Trade High
lseg_turquoise_recovery_gtp_v26_3.trade_high.size = 8

-- Display: Trade High
lseg_turquoise_recovery_gtp_v26_3.trade_high.display = function(value)
  return "Trade High: "..value
end

-- Translate: Trade High
lseg_turquoise_recovery_gtp_v26_3.trade_high.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Trade High
lseg_turquoise_recovery_gtp_v26_3.trade_high.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.trade_high.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_turquoise_recovery_gtp_v26_3.trade_high.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.trade_high.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.trade_high, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade High On Book Only: Current trading day high price excluding off-book trades.

lseg_turquoise_recovery_gtp_v26_3.trade_high_on_book_only = {}

-- Size: Trade High On Book Only
lseg_turquoise_recovery_gtp_v26_3.trade_high_on_book_only.size = 8

-- Display: Trade High On Book Only
lseg_turquoise_recovery_gtp_v26_3.trade_high_on_book_only.display = function(value)
  return "Trade High On Book Only: "..value
end

-- Translate: Trade High On Book Only
lseg_turquoise_recovery_gtp_v26_3.trade_high_on_book_only.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Trade High On Book Only
lseg_turquoise_recovery_gtp_v26_3.trade_high_on_book_only.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.trade_high_on_book_only.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_turquoise_recovery_gtp_v26_3.trade_high_on_book_only.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.trade_high_on_book_only.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.trade_high_on_book_only, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Id: Unique identifier of the trade.

lseg_turquoise_recovery_gtp_v26_3.trade_id = {}

-- Size: Trade Id
lseg_turquoise_recovery_gtp_v26_3.trade_id.size = 8

-- Parse: Trade Id
lseg_turquoise_recovery_gtp_v26_3.trade_id.parse = TvbRange.le_uint64

-- Display: Trade Id
lseg_turquoise_recovery_gtp_v26_3.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
lseg_turquoise_recovery_gtp_v26_3.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.trade_id.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.trade_id.parse(range)
  local display = lseg_turquoise_recovery_gtp_v26_3.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.trade_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Low: Current trading day low price of all trades.

lseg_turquoise_recovery_gtp_v26_3.trade_low = {}

-- Size: Trade Low
lseg_turquoise_recovery_gtp_v26_3.trade_low.size = 8

-- Display: Trade Low
lseg_turquoise_recovery_gtp_v26_3.trade_low.display = function(value)
  return "Trade Low: "..value
end

-- Translate: Trade Low
lseg_turquoise_recovery_gtp_v26_3.trade_low.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Trade Low
lseg_turquoise_recovery_gtp_v26_3.trade_low.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.trade_low.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_turquoise_recovery_gtp_v26_3.trade_low.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.trade_low.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.trade_low, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Low On Book Only: Current trading day low price excluding off-book trades.

lseg_turquoise_recovery_gtp_v26_3.trade_low_on_book_only = {}

-- Size: Trade Low On Book Only
lseg_turquoise_recovery_gtp_v26_3.trade_low_on_book_only.size = 8

-- Display: Trade Low On Book Only
lseg_turquoise_recovery_gtp_v26_3.trade_low_on_book_only.display = function(value)
  return "Trade Low On Book Only: "..value
end

-- Translate: Trade Low On Book Only
lseg_turquoise_recovery_gtp_v26_3.trade_low_on_book_only.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Trade Low On Book Only
lseg_turquoise_recovery_gtp_v26_3.trade_low_on_book_only.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.trade_low_on_book_only.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_turquoise_recovery_gtp_v26_3.trade_low_on_book_only.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.trade_low_on_book_only.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.trade_low_on_book_only, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Qualifier: Qualifier of the trade.

lseg_turquoise_recovery_gtp_v26_3.trade_qualifier = {}

-- Size: Trade Qualifier
lseg_turquoise_recovery_gtp_v26_3.trade_qualifier.size = 1

-- Display: Trade Qualifier
lseg_turquoise_recovery_gtp_v26_3.trade_qualifier.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trade Qualifier: No Value"
  end

  if value == " " then
    return "Trade Qualifier: Not Applicable (<whitespace>)"
  end
  if value == "T" then
    return "Trade Qualifier: Trade At Last (T)"
  end

  return "Trade Qualifier: Unknown("..value..")"
end

-- Dissect: Trade Qualifier
lseg_turquoise_recovery_gtp_v26_3.trade_qualifier.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.trade_qualifier.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_turquoise_recovery_gtp_v26_3.trade_qualifier.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 and range:raw() ~= "\32" then
    display = "Trade Qualifier: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.trade_qualifier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Type: Type of the trade.

lseg_turquoise_recovery_gtp_v26_3.trade_type = {}

-- Size: Trade Type
lseg_turquoise_recovery_gtp_v26_3.trade_type.size = 1

-- Parse: Trade Type
lseg_turquoise_recovery_gtp_v26_3.trade_type.parse = TvbRange.uint

-- Display: Trade Type
lseg_turquoise_recovery_gtp_v26_3.trade_type.labels = {
  [0] = "Trade Type: Regular (0)",
  [2] = "Trade Type: Auction Trade (2)",
  [9] = "Trade Type: Trade Cancellation (9)",
}

lseg_turquoise_recovery_gtp_v26_3.trade_type.display = function(value)
  return lseg_turquoise_recovery_gtp_v26_3.trade_type.labels[value] or "Trade Type: Unknown("..value..")"
end

-- Dissect: Trade Type
lseg_turquoise_recovery_gtp_v26_3.trade_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.trade_type.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.trade_type.parse(range)
  local display = lseg_turquoise_recovery_gtp_v26_3.trade_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.trade_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Date And Time: Date and time when the transaction was executed/agreed upon.

lseg_turquoise_recovery_gtp_v26_3.trading_date_and_time = {}

-- Size: Trading Date And Time
lseg_turquoise_recovery_gtp_v26_3.trading_date_and_time.size = 30

-- Dissect: Trading Date And Time
lseg_turquoise_recovery_gtp_v26_3.trading_date_and_time.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.trading_date_and_time.size
  local range = buffer(offset, length)
  local text = range:string():gsub("[%z ]+$", "")

  -- The preference picks the field declared in its time base
  local field = omi_lseg_turquoise_recovery_gtp_v26_3.fields.trading_date_and_time_utc
  if lseg_turquoise_recovery_gtp_v26_3.timestamp_format == 2 then field = omi_lseg_turquoise_recovery_gtp_v26_3.fields.trading_date_and_time end

  -- The text read as a date; anything else leaves the parts nil, and fill alone is no value
  local year, month, day, hour, minute, second, fraction = text:match("^(%d%d%d%d)%-(%d%d)%-(%d%d)T(%d%d):(%d%d):(%d%d)%.(%d%d%d%d%d%d%d%d%d)Z$")
  year, month, day = tonumber(year), tonumber(month), tonumber(day)

  if year == nil or month < 1 or month > 12 or day < 1 or day > 31 then
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Trading Date And Time: " .. (text == "" and "No Value" or text))
    return offset + length, text
  end

  -- Days since the Unix epoch, by civil date arithmetic, in Utc
  local y = year - (month <= 2 and 1 or 0)
  local era = math.floor((y >= 0 and y or y - 399) / 400)
  local yoe = y - era * 400
  local doy = math.floor((153 * (month + (month > 2 and -3 or 9)) + 2) / 5) + day - 1
  local doe = yoe * 365 + math.floor(yoe / 4) - math.floor(yoe / 100) + doy
  local days = era * 146097 + doe - 719468

  local seconds = days * 86400 + tonumber(hour) * 3600 + tonumber(minute) * 60 + tonumber(second)
  local nanos = tonumber(fraction)
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, text
end

-----------------------------------------------------------------------
-- Trading Mode

lseg_turquoise_recovery_gtp_v26_3.trading_mode = {}

-- Size: Trading Mode
lseg_turquoise_recovery_gtp_v26_3.trading_mode.size = 1

-- Display: Trading Mode
lseg_turquoise_recovery_gtp_v26_3.trading_mode.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trading Mode: No Value"
  end

  if value == "U" then
    return "Trading Mode: Unscheduled Auction (U)"
  end
  if value == "P" then
    return "Trading Mode: On Demand Auction (P)"
  end
  if value == "2" then
    return "Trading Mode: Continuous Trading (2)"
  end
  if value == "3" then
    return "Trading Mode: At Market Close Trading (3)"
  end

  return "Trading Mode: Unknown("..value..")"
end

-- Dissect: Trading Mode
lseg_turquoise_recovery_gtp_v26_3.trading_mode.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.trading_mode.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_turquoise_recovery_gtp_v26_3.trading_mode.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Trading Mode: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.trading_mode, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Status: Current Trading status of the Instrument. Populated only when the message is sent
-- at the end of individual order book snapshots during a trading session.

lseg_turquoise_recovery_gtp_v26_3.trading_status = {}

-- Size: Trading Status
lseg_turquoise_recovery_gtp_v26_3.trading_status.size = 1

-- Display: Trading Status
lseg_turquoise_recovery_gtp_v26_3.trading_status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trading Status: No Value"
  end

  if value == "H" then
    return "Trading Status: Halted (H)"
  end
  if value == "J" then
    return "Trading Status: Halted Matching Partition Suspended (J)"
  end
  if value == "K" then
    return "Trading Status: Halted System Suspended (K)"
  end
  if value == "P" then
    return "Trading Status: Halted Regulatory Halt (P)"
  end
  if value == "T" then
    return "Trading Status: Regular Trading (T)"
  end
  if value == "t" then
    return "Trading Status: End Of Regular Trading (t)"
  end
  if value == "c" then
    return "Trading Status: Closed (c)"
  end
  if value == "2" then
    return "Trading Status: Suspended (2)"
  end
  if value == "w" then
    return "Trading Status: No Active Session (w)"
  end

  return "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
lseg_turquoise_recovery_gtp_v26_3.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.trading_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_turquoise_recovery_gtp_v26_3.trading_status.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Trading Status: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.trading_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading System: Type of trading system where the transaction was executed.

lseg_turquoise_recovery_gtp_v26_3.trading_system = {}

-- Size: Trading System
lseg_turquoise_recovery_gtp_v26_3.trading_system.size = 4

-- Display: Trading System
lseg_turquoise_recovery_gtp_v26_3.trading_system.display = function(value)
  if value == "CLOB" then
    return "Trading System: Central Limit Order Book (CLOB)"
  end
  if value == "PATS" then
    return "Trading System: Periodic Auction (PATS)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Trading System: No Value"
  end

  return "Trading System: Unknown("..value..")"
end

-- Dissect: Trading System
lseg_turquoise_recovery_gtp_v26_3.trading_system.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.trading_system.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_recovery_gtp_v26_3.trading_system.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Trading System: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.trading_system, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading System Phase: Type of trading system phase where the order is advertised

lseg_turquoise_recovery_gtp_v26_3.trading_system_phase = {}

-- Size: Trading System Phase
lseg_turquoise_recovery_gtp_v26_3.trading_system_phase.size = 4

-- Display: Trading System Phase
lseg_turquoise_recovery_gtp_v26_3.trading_system_phase.display = function(value)
  if value == "COTR" then
    return "Trading System Phase: Continuous Trading (COTR)"
  end
  if value == "ODAU" then
    return "Trading System Phase: On Demand Auction Frequent Batch Auction (ODAU)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Trading System Phase: No Value"
  end

  return "Trading System Phase: Unknown("..value..")"
end

-- Dissect: Trading System Phase
lseg_turquoise_recovery_gtp_v26_3.trading_system_phase.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.trading_system_phase.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_recovery_gtp_v26_3.trading_system_phase.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Trading System Phase: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.trading_system_phase, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Transaction Category

lseg_turquoise_recovery_gtp_v26_3.transaction_category = {}

-- Size: Transaction Category
lseg_turquoise_recovery_gtp_v26_3.transaction_category.size = 1

-- Display: Transaction Category
lseg_turquoise_recovery_gtp_v26_3.transaction_category.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Transaction Category: No Value"
  end

  if value == "D" then
    return "Transaction Category: Dark Trade (D)"
  end
  if value == "-" then
    return "Transaction Category: None (-)"
  end

  return "Transaction Category: Unknown("..value..")"
end

-- Dissect: Transaction Category
lseg_turquoise_recovery_gtp_v26_3.transaction_category.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.transaction_category.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_turquoise_recovery_gtp_v26_3.transaction_category.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Transaction Category: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.transaction_category, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Transaction Identification Code: A unique trade identifier. The value will be right aligned.

lseg_turquoise_recovery_gtp_v26_3.transaction_identification_code = {}

-- Size: Transaction Identification Code
lseg_turquoise_recovery_gtp_v26_3.transaction_identification_code.size = 52

-- Display: Transaction Identification Code
lseg_turquoise_recovery_gtp_v26_3.transaction_identification_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Transaction Identification Code: No Value"
  end

  return "Transaction Identification Code: "..value
end

-- Dissect: Transaction Identification Code
lseg_turquoise_recovery_gtp_v26_3.transaction_identification_code.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.transaction_identification_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_recovery_gtp_v26_3.transaction_identification_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Transaction Identification Code: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.transaction_identification_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Transaction Time: Transaction execution timestamp as reported by the upstream system

lseg_turquoise_recovery_gtp_v26_3.transaction_time = {}

-- Size: Transaction Time
lseg_turquoise_recovery_gtp_v26_3.transaction_time.size = 8

-- Parse: Transaction Time
lseg_turquoise_recovery_gtp_v26_3.transaction_time.parse = TvbRange.le_uint64

-- Dissect: Transaction Time
lseg_turquoise_recovery_gtp_v26_3.transaction_time.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.transaction_time.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.transaction_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_lseg_turquoise_recovery_gtp_v26_3.fields.transaction_time
  if lseg_turquoise_recovery_gtp_v26_3.timestamp_format == 3 then field = omi_lseg_turquoise_recovery_gtp_v26_3.fields.transaction_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Turnover: Turnover of all trades for the day.

lseg_turquoise_recovery_gtp_v26_3.turnover = {}

-- Size: Turnover
lseg_turquoise_recovery_gtp_v26_3.turnover.size = 8

-- Display: Turnover
lseg_turquoise_recovery_gtp_v26_3.turnover.display = function(value)
  return "Turnover: "..value
end

-- Translate: Turnover
lseg_turquoise_recovery_gtp_v26_3.turnover.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Turnover
lseg_turquoise_recovery_gtp_v26_3.turnover.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.turnover.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_turquoise_recovery_gtp_v26_3.turnover.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.turnover.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.turnover, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Turnover On Book Only: Turnover for the day excluding off-book trades.

lseg_turquoise_recovery_gtp_v26_3.turnover_on_book_only = {}

-- Size: Turnover On Book Only
lseg_turquoise_recovery_gtp_v26_3.turnover_on_book_only.size = 8

-- Display: Turnover On Book Only
lseg_turquoise_recovery_gtp_v26_3.turnover_on_book_only.display = function(value)
  return "Turnover On Book Only: "..value
end

-- Translate: Turnover On Book Only
lseg_turquoise_recovery_gtp_v26_3.turnover_on_book_only.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Turnover On Book Only
lseg_turquoise_recovery_gtp_v26_3.turnover_on_book_only.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.turnover_on_book_only.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_turquoise_recovery_gtp_v26_3.turnover_on_book_only.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.turnover_on_book_only.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.turnover_on_book_only, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Update Date And Time: For continuous trading, the date and time when the aggregated bid or offer
-- price or volume was calculated following the receipt of an order for execution, cancellation, or
-- modification into the trading system. For periodic auction, the date and time at which the price
-- would best satisfy the trading algorithm.

lseg_turquoise_recovery_gtp_v26_3.update_date_and_time = {}

-- Size: Update Date And Time
lseg_turquoise_recovery_gtp_v26_3.update_date_and_time.size = 30

-- Dissect: Update Date And Time
lseg_turquoise_recovery_gtp_v26_3.update_date_and_time.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.update_date_and_time.size
  local range = buffer(offset, length)
  local text = range:string():gsub("[%z ]+$", "")

  -- The preference picks the field declared in its time base
  local field = omi_lseg_turquoise_recovery_gtp_v26_3.fields.update_date_and_time_utc
  if lseg_turquoise_recovery_gtp_v26_3.timestamp_format == 2 then field = omi_lseg_turquoise_recovery_gtp_v26_3.fields.update_date_and_time end

  -- The text read as a date; anything else leaves the parts nil, and fill alone is no value
  local year, month, day, hour, minute, second, fraction = text:match("^(%d%d%d%d)%-(%d%d)%-(%d%d)T(%d%d):(%d%d):(%d%d)%.(%d%d%d%d%d%d%d%d%d)Z$")
  year, month, day = tonumber(year), tonumber(month), tonumber(day)

  if year == nil or month < 1 or month > 12 or day < 1 or day > 31 then
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Update Date And Time: " .. (text == "" and "No Value" or text))
    return offset + length, text
  end

  -- Days since the Unix epoch, by civil date arithmetic, in Utc
  local y = year - (month <= 2 and 1 or 0)
  local era = math.floor((y >= 0 and y or y - 399) / 400)
  local yoe = y - era * 400
  local doy = math.floor((153 * (month + (month > 2 and -3 or 9)) + 2) / 5) + day - 1
  local doe = yoe * 365 + math.floor(yoe / 4) - math.floor(yoe / 100) + doy
  local days = era * 146097 + doe - 719468

  local seconds = days * 86400 + tonumber(hour) * 3600 + tonumber(minute) * 60 + tonumber(second)
  local nanos = tonumber(fraction)
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, text
end

-----------------------------------------------------------------------
-- Username: CompID assigned to the client.

lseg_turquoise_recovery_gtp_v26_3.username = {}

-- Size: Username
lseg_turquoise_recovery_gtp_v26_3.username.size = 8

-- Display: Username
lseg_turquoise_recovery_gtp_v26_3.username.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Username: No Value"
  end

  return "Username: "..value
end

-- Dissect: Username
lseg_turquoise_recovery_gtp_v26_3.username.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_recovery_gtp_v26_3.username.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Username: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.username, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Venue: Identification of the trading venue through the system of which orders are advertised. In
-- accordance with ISO 10383 segment MIC or, where the segment MIC does not exist, the operating MIC

lseg_turquoise_recovery_gtp_v26_3.venue = {}

-- Size: Venue
lseg_turquoise_recovery_gtp_v26_3.venue.size = 4

-- Display: Venue
lseg_turquoise_recovery_gtp_v26_3.venue.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Venue: No Value"
  end

  return "Venue: "..value
end

-- Dissect: Venue
lseg_turquoise_recovery_gtp_v26_3.venue.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.venue.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_recovery_gtp_v26_3.venue.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Venue: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.venue, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Venue Instrument Id: Instrument identifier used by the source venue.

lseg_turquoise_recovery_gtp_v26_3.venue_instrument_id = {}

-- Size: Venue Instrument Id
lseg_turquoise_recovery_gtp_v26_3.venue_instrument_id.size = 11

-- Display: Venue Instrument Id
lseg_turquoise_recovery_gtp_v26_3.venue_instrument_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Venue Instrument Id: No Value"
  end

  return "Venue Instrument Id: "..value
end

-- Dissect: Venue Instrument Id
lseg_turquoise_recovery_gtp_v26_3.venue_instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.venue_instrument_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_recovery_gtp_v26_3.venue_instrument_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Venue Instrument Id: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.venue_instrument_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Venue Of Execution Alpha 4: Identification of the venue where the transaction was executed.

lseg_turquoise_recovery_gtp_v26_3.venue_of_execution_alpha_4 = {}

-- Size: Venue Of Execution Alpha 4
lseg_turquoise_recovery_gtp_v26_3.venue_of_execution_alpha_4.size = 4

-- Display: Venue Of Execution Alpha 4
lseg_turquoise_recovery_gtp_v26_3.venue_of_execution_alpha_4.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Venue Of Execution Alpha 4: No Value"
  end

  return "Venue Of Execution Alpha 4: "..value
end

-- Dissect: Venue Of Execution Alpha 4
lseg_turquoise_recovery_gtp_v26_3.venue_of_execution_alpha_4.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.venue_of_execution_alpha_4.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_recovery_gtp_v26_3.venue_of_execution_alpha_4.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Venue Of Execution Alpha 4: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.venue_of_execution_alpha_4, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Venue Of Execution U Int 81: Not Applicable to Turquoise.

lseg_turquoise_recovery_gtp_v26_3.venue_of_execution_u_int_81 = {}

-- Size: Venue Of Execution U Int 81
lseg_turquoise_recovery_gtp_v26_3.venue_of_execution_u_int_81.size = 1

-- Parse: Venue Of Execution U Int 81
lseg_turquoise_recovery_gtp_v26_3.venue_of_execution_u_int_81.parse = TvbRange.uint

-- Display: Venue Of Execution U Int 81
lseg_turquoise_recovery_gtp_v26_3.venue_of_execution_u_int_81.display = function(value)
  return "Venue Of Execution U Int 81: "..value
end

-- Dissect: Venue Of Execution U Int 81
lseg_turquoise_recovery_gtp_v26_3.venue_of_execution_u_int_81.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.venue_of_execution_u_int_81.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_recovery_gtp_v26_3.venue_of_execution_u_int_81.parse(range)
  local display = lseg_turquoise_recovery_gtp_v26_3.venue_of_execution_u_int_81.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.venue_of_execution_u_int_81, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Volume: Cumulative volume of all trades for the trading day.

lseg_turquoise_recovery_gtp_v26_3.volume = {}

-- Size: Volume
lseg_turquoise_recovery_gtp_v26_3.volume.size = 8

-- Parse: Volume
lseg_turquoise_recovery_gtp_v26_3.volume.parse = TvbRange.le_uint64

-- Display: Volume
lseg_turquoise_recovery_gtp_v26_3.volume.display = function(value)
  return "Volume: "..value
end

-- Translate: Volume
lseg_turquoise_recovery_gtp_v26_3.volume.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Volume
lseg_turquoise_recovery_gtp_v26_3.volume.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.volume.size
  local range = buffer(offset, length)
  local raw = lseg_turquoise_recovery_gtp_v26_3.volume.parse(range)
  local value = lseg_turquoise_recovery_gtp_v26_3.volume.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Volume On Book Only: Cumulative volume for the trading day excluding off-book trades.

lseg_turquoise_recovery_gtp_v26_3.volume_on_book_only = {}

-- Size: Volume On Book Only
lseg_turquoise_recovery_gtp_v26_3.volume_on_book_only.size = 8

-- Parse: Volume On Book Only
lseg_turquoise_recovery_gtp_v26_3.volume_on_book_only.parse = TvbRange.le_uint64

-- Display: Volume On Book Only
lseg_turquoise_recovery_gtp_v26_3.volume_on_book_only.display = function(value)
  return "Volume On Book Only: "..value
end

-- Translate: Volume On Book Only
lseg_turquoise_recovery_gtp_v26_3.volume_on_book_only.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Volume On Book Only
lseg_turquoise_recovery_gtp_v26_3.volume_on_book_only.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.volume_on_book_only.size
  local range = buffer(offset, length)
  local raw = lseg_turquoise_recovery_gtp_v26_3.volume_on_book_only.parse(range)
  local value = lseg_turquoise_recovery_gtp_v26_3.volume_on_book_only.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.volume_on_book_only.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.volume_on_book_only, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Vwap: Volume weighted average price for the day for all trades.

lseg_turquoise_recovery_gtp_v26_3.vwap = {}

-- Size: Vwap
lseg_turquoise_recovery_gtp_v26_3.vwap.size = 8

-- Display: Vwap
lseg_turquoise_recovery_gtp_v26_3.vwap.display = function(value)
  return "Vwap: "..value
end

-- Translate: Vwap
lseg_turquoise_recovery_gtp_v26_3.vwap.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Vwap
lseg_turquoise_recovery_gtp_v26_3.vwap.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.vwap.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_turquoise_recovery_gtp_v26_3.vwap.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.vwap.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.vwap, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Vwap On Book Only: Volume weighted average price for the day excluding off-book trades.

lseg_turquoise_recovery_gtp_v26_3.vwap_on_book_only = {}

-- Size: Vwap On Book Only
lseg_turquoise_recovery_gtp_v26_3.vwap_on_book_only.size = 8

-- Display: Vwap On Book Only
lseg_turquoise_recovery_gtp_v26_3.vwap_on_book_only.display = function(value)
  return "Vwap On Book Only: "..value
end

-- Translate: Vwap On Book Only
lseg_turquoise_recovery_gtp_v26_3.vwap_on_book_only.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Vwap On Book Only
lseg_turquoise_recovery_gtp_v26_3.vwap_on_book_only.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_recovery_gtp_v26_3.vwap_on_book_only.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_turquoise_recovery_gtp_v26_3.vwap_on_book_only.translate(raw)
  local display = lseg_turquoise_recovery_gtp_v26_3.vwap_on_book_only.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.vwap_on_book_only, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Lseg Turquoise Recovery Gtp 26.3
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Order Book Update: Position of the price level within the order book

lseg_turquoise_recovery_gtp_v26_3.order_book_update = {}

-- Size: Order Book Update
lseg_turquoise_recovery_gtp_v26_3.order_book_update.size = 1

-- Parse: Order Book Update
lseg_turquoise_recovery_gtp_v26_3.order_book_update.parse = TvbRange.le_uint

-- Display: Order Book Update
lseg_turquoise_recovery_gtp_v26_3.order_book_update.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Last Price Level flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Last Price Level"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Order Book Update
lseg_turquoise_recovery_gtp_v26_3.order_book_update.bits = function(range, value, packet, parent)

  -- Last Price Level: 1 Bit
  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.last_price_level, range, value)

  -- Unused 7: 7 Bit
  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.unused_7, range, value)
end

-- Dissect: Order Book Update
lseg_turquoise_recovery_gtp_v26_3.order_book_update.dissect = function(buffer, offset, packet, parent)
  local size = lseg_turquoise_recovery_gtp_v26_3.order_book_update.size
  local range = buffer(offset, size)
  local value = lseg_turquoise_recovery_gtp_v26_3.order_book_update.parse(range)
  local display = lseg_turquoise_recovery_gtp_v26_3.order_book_update.display(range, value, packet, parent)
  local element = tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.order_book_update, range, display)

  if show.structs then
    lseg_turquoise_recovery_gtp_v26_3.order_book_update.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Mifid Ii Order Book Update Message: Aggregated order book price level update published on the
-- MiFID II Pre Trade service

lseg_turquoise_recovery_gtp_v26_3.mifid_ii_order_book_update_message = {}

-- Size: Mifid Ii Order Book Update Message
lseg_turquoise_recovery_gtp_v26_3.mifid_ii_order_book_update_message.size =
  lseg_turquoise_recovery_gtp_v26_3.timestamp.size + 
  lseg_turquoise_recovery_gtp_v26_3.instrument.size + 
  lseg_turquoise_recovery_gtp_v26_3.source_venue.size + 
  lseg_turquoise_recovery_gtp_v26_3.level_identifier.size + 
  lseg_turquoise_recovery_gtp_v26_3.update_date_and_time.size + 
  lseg_turquoise_recovery_gtp_v26_3.instrument_identification_code.size + 
  lseg_turquoise_recovery_gtp_v26_3.order_book_side.size + 
  lseg_turquoise_recovery_gtp_v26_3.price_mi_fid_decimal_20.size + 
  lseg_turquoise_recovery_gtp_v26_3.price_currency.size + 
  lseg_turquoise_recovery_gtp_v26_3.price_notation.size + 
  lseg_turquoise_recovery_gtp_v26_3.quantity.size + 
  lseg_turquoise_recovery_gtp_v26_3.aggregated_no_of_orders_and_quotes.size + 
  lseg_turquoise_recovery_gtp_v26_3.venue.size + 
  lseg_turquoise_recovery_gtp_v26_3.trading_system.size + 
  lseg_turquoise_recovery_gtp_v26_3.trading_system_phase.size + 
  lseg_turquoise_recovery_gtp_v26_3.publication_date_and_time.size + 
  lseg_turquoise_recovery_gtp_v26_3.order_book_update.size

-- Display: Mifid Ii Order Book Update Message
lseg_turquoise_recovery_gtp_v26_3.mifid_ii_order_book_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mifid Ii Order Book Update Message
lseg_turquoise_recovery_gtp_v26_3.mifid_ii_order_book_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_turquoise_recovery_gtp_v26_3.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_turquoise_recovery_gtp_v26_3.instrument.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_turquoise_recovery_gtp_v26_3.source_venue.dissect(buffer, index, packet, parent)

  -- Level Identifier: UInt8
  index, level_identifier = lseg_turquoise_recovery_gtp_v26_3.level_identifier.dissect(buffer, index, packet, parent)

  -- Update Date And Time: MiFID Date and Time
  index, update_date_and_time = lseg_turquoise_recovery_gtp_v26_3.update_date_and_time.dissect(buffer, index, packet, parent)

  -- Instrument Identification Code: Alpha
  index, instrument_identification_code = lseg_turquoise_recovery_gtp_v26_3.instrument_identification_code.dissect(buffer, index, packet, parent)

  -- Order Book Side: Alpha
  index, order_book_side = lseg_turquoise_recovery_gtp_v26_3.order_book_side.dissect(buffer, index, packet, parent)

  -- Price Mi Fid Decimal 20: MiFID Decimal
  index, price_mi_fid_decimal_20 = lseg_turquoise_recovery_gtp_v26_3.price_mi_fid_decimal_20.dissect(buffer, index, packet, parent)

  -- Price Currency: Alpha
  index, price_currency = lseg_turquoise_recovery_gtp_v26_3.price_currency.dissect(buffer, index, packet, parent)

  -- Price Notation: Alpha
  index, price_notation = lseg_turquoise_recovery_gtp_v26_3.price_notation.dissect(buffer, index, packet, parent)

  -- Quantity: MiFID Decimal
  index, quantity = lseg_turquoise_recovery_gtp_v26_3.quantity.dissect(buffer, index, packet, parent)

  -- Aggregated No Of Orders And Quotes: MiFID Decimal
  index, aggregated_no_of_orders_and_quotes = lseg_turquoise_recovery_gtp_v26_3.aggregated_no_of_orders_and_quotes.dissect(buffer, index, packet, parent)

  -- Venue: Alpha
  index, venue = lseg_turquoise_recovery_gtp_v26_3.venue.dissect(buffer, index, packet, parent)

  -- Trading System: Alpha
  index, trading_system = lseg_turquoise_recovery_gtp_v26_3.trading_system.dissect(buffer, index, packet, parent)

  -- Trading System Phase: Alpha
  index, trading_system_phase = lseg_turquoise_recovery_gtp_v26_3.trading_system_phase.dissect(buffer, index, packet, parent)

  -- Publication Date And Time: MiFID Date and Time
  index, publication_date_and_time = lseg_turquoise_recovery_gtp_v26_3.publication_date_and_time.dissect(buffer, index, packet, parent)

  -- Order Book Update: Struct of 2 fields
  index, order_book_update = lseg_turquoise_recovery_gtp_v26_3.order_book_update.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mifid Ii Order Book Update Message
lseg_turquoise_recovery_gtp_v26_3.mifid_ii_order_book_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.mifid_ii_order_book_update_message, buffer(offset, 0))
    local index = lseg_turquoise_recovery_gtp_v26_3.mifid_ii_order_book_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_turquoise_recovery_gtp_v26_3.mifid_ii_order_book_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_turquoise_recovery_gtp_v26_3.mifid_ii_order_book_update_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mifid Ii Trade Cross Message: Sent to indicate a MiFID compliant cross trade

lseg_turquoise_recovery_gtp_v26_3.mifid_ii_trade_cross_message = {}

-- Size: Mifid Ii Trade Cross Message
lseg_turquoise_recovery_gtp_v26_3.mifid_ii_trade_cross_message.size =
  lseg_turquoise_recovery_gtp_v26_3.timestamp.size + 
  lseg_turquoise_recovery_gtp_v26_3.source_venue.size + 
  lseg_turquoise_recovery_gtp_v26_3.instrument.size + 
  lseg_turquoise_recovery_gtp_v26_3.transaction_identification_code.size + 
  lseg_turquoise_recovery_gtp_v26_3.cross_id.size + 
  lseg_turquoise_recovery_gtp_v26_3.cross_type.size + 
  lseg_turquoise_recovery_gtp_v26_3.mi_fid_price.size + 
  lseg_turquoise_recovery_gtp_v26_3.mi_fid_quantity.size + 
  lseg_turquoise_recovery_gtp_v26_3.trading_date_and_time.size + 
  lseg_turquoise_recovery_gtp_v26_3.instrument_identification_code_type.size + 
  lseg_turquoise_recovery_gtp_v26_3.instrument_identification_code.size + 
  lseg_turquoise_recovery_gtp_v26_3.price_notation.size + 
  lseg_turquoise_recovery_gtp_v26_3.price_major_currency.size + 
  lseg_turquoise_recovery_gtp_v26_3.notional_amount.size + 
  lseg_turquoise_recovery_gtp_v26_3.notional_currency.size + 
  lseg_turquoise_recovery_gtp_v26_3.venue_of_execution_alpha_4.size + 
  lseg_turquoise_recovery_gtp_v26_3.publication_date_and_time.size + 
  lseg_turquoise_recovery_gtp_v26_3.reserved_4.size + 
  lseg_turquoise_recovery_gtp_v26_3.nt_pre_trade_waiver_flag.size + 
  lseg_turquoise_recovery_gtp_v26_3.pt_algo_trade.size + 
  lseg_turquoise_recovery_gtp_v26_3.second_reserved_4.size + 
  lseg_turquoise_recovery_gtp_v26_3.pt_cancellation_flag.size + 
  lseg_turquoise_recovery_gtp_v26_3.pt_amendment_flag.size + 
  lseg_turquoise_recovery_gtp_v26_3.reserved_1.size + 
  lseg_turquoise_recovery_gtp_v26_3.reserved_3.size + 
  lseg_turquoise_recovery_gtp_v26_3.reserved_20.size + 
  lseg_turquoise_recovery_gtp_v26_3.trading_system.size + 
  lseg_turquoise_recovery_gtp_v26_3.market_mechanism.size + 
  lseg_turquoise_recovery_gtp_v26_3.trading_mode.size + 
  lseg_turquoise_recovery_gtp_v26_3.transaction_category.size + 
  lseg_turquoise_recovery_gtp_v26_3.negotiation_indicator.size + 
  lseg_turquoise_recovery_gtp_v26_3.agency_cross_indicator.size + 
  lseg_turquoise_recovery_gtp_v26_3.modification_indicator.size + 
  lseg_turquoise_recovery_gtp_v26_3.reference_price_indicator.size + 
  lseg_turquoise_recovery_gtp_v26_3.special_dividend_indicator.size + 
  lseg_turquoise_recovery_gtp_v26_3.off_book_automated_indicator.size + 
  lseg_turquoise_recovery_gtp_v26_3.price_formation_indicator.size + 
  lseg_turquoise_recovery_gtp_v26_3.algorithmic_indicator.size + 
  lseg_turquoise_recovery_gtp_v26_3.post_trade_deferral_reason.size + 
  lseg_turquoise_recovery_gtp_v26_3.deferral_enrichment_type.size + 
  lseg_turquoise_recovery_gtp_v26_3.duplicative_indicator.size

-- Display: Mifid Ii Trade Cross Message
lseg_turquoise_recovery_gtp_v26_3.mifid_ii_trade_cross_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mifid Ii Trade Cross Message
lseg_turquoise_recovery_gtp_v26_3.mifid_ii_trade_cross_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_turquoise_recovery_gtp_v26_3.timestamp.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_turquoise_recovery_gtp_v26_3.source_venue.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_turquoise_recovery_gtp_v26_3.instrument.dissect(buffer, index, packet, parent)

  -- Transaction Identification Code: Alpha
  index, transaction_identification_code = lseg_turquoise_recovery_gtp_v26_3.transaction_identification_code.dissect(buffer, index, packet, parent)

  -- Cross Id: Alpha
  index, cross_id = lseg_turquoise_recovery_gtp_v26_3.cross_id.dissect(buffer, index, packet, parent)

  -- Cross Type: UInt8
  index, cross_type = lseg_turquoise_recovery_gtp_v26_3.cross_type.dissect(buffer, index, packet, parent)

  -- Mi Fid Price: MiFID Decimal
  index, mi_fid_price = lseg_turquoise_recovery_gtp_v26_3.mi_fid_price.dissect(buffer, index, packet, parent)

  -- Mi Fid Quantity: MiFID Decimal
  index, mi_fid_quantity = lseg_turquoise_recovery_gtp_v26_3.mi_fid_quantity.dissect(buffer, index, packet, parent)

  -- Trading Date And Time: MiFID Date and Time
  index, trading_date_and_time = lseg_turquoise_recovery_gtp_v26_3.trading_date_and_time.dissect(buffer, index, packet, parent)

  -- Instrument Identification Code Type: Alpha
  index, instrument_identification_code_type = lseg_turquoise_recovery_gtp_v26_3.instrument_identification_code_type.dissect(buffer, index, packet, parent)

  -- Instrument Identification Code: Alpha
  index, instrument_identification_code = lseg_turquoise_recovery_gtp_v26_3.instrument_identification_code.dissect(buffer, index, packet, parent)

  -- Price Notation: Alpha
  index, price_notation = lseg_turquoise_recovery_gtp_v26_3.price_notation.dissect(buffer, index, packet, parent)

  -- Price Major Currency: Alpha
  index, price_major_currency = lseg_turquoise_recovery_gtp_v26_3.price_major_currency.dissect(buffer, index, packet, parent)

  -- Notional Amount: MiFID Decimal
  index, notional_amount = lseg_turquoise_recovery_gtp_v26_3.notional_amount.dissect(buffer, index, packet, parent)

  -- Notional Currency: Alpha
  index, notional_currency = lseg_turquoise_recovery_gtp_v26_3.notional_currency.dissect(buffer, index, packet, parent)

  -- Venue Of Execution Alpha 4: Alpha
  index, venue_of_execution_alpha_4 = lseg_turquoise_recovery_gtp_v26_3.venue_of_execution_alpha_4.dissect(buffer, index, packet, parent)

  -- Publication Date And Time: MiFID Date and Time
  index, publication_date_and_time = lseg_turquoise_recovery_gtp_v26_3.publication_date_and_time.dissect(buffer, index, packet, parent)

  -- Reserved 4: UInt32
  if show.padding then
    index, reserved_4 = lseg_turquoise_recovery_gtp_v26_3.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_recovery_gtp_v26_3.reserved_4.size
  end

  -- Nt Pre Trade Waiver Flag: Alpha
  index, nt_pre_trade_waiver_flag = lseg_turquoise_recovery_gtp_v26_3.nt_pre_trade_waiver_flag.dissect(buffer, index, packet, parent)

  -- Pt Algo Trade: Alpha
  index, pt_algo_trade = lseg_turquoise_recovery_gtp_v26_3.pt_algo_trade.dissect(buffer, index, packet, parent)

  -- Second Reserved 4: UInt32
  if show.padding then
    index, second_reserved_4 = lseg_turquoise_recovery_gtp_v26_3.second_reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_recovery_gtp_v26_3.second_reserved_4.size
  end

  -- Pt Cancellation Flag: Alpha
  index, pt_cancellation_flag = lseg_turquoise_recovery_gtp_v26_3.pt_cancellation_flag.dissect(buffer, index, packet, parent)

  -- Pt Amendment Flag: Alpha
  index, pt_amendment_flag = lseg_turquoise_recovery_gtp_v26_3.pt_amendment_flag.dissect(buffer, index, packet, parent)

  -- Reserved 1: UInt8
  if show.padding then
    index, reserved_1 = lseg_turquoise_recovery_gtp_v26_3.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_recovery_gtp_v26_3.reserved_1.size
  end

  -- Reserved 3: Alpha
  if show.padding then
    index, reserved_3 = lseg_turquoise_recovery_gtp_v26_3.reserved_3.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_recovery_gtp_v26_3.reserved_3.size
  end

  -- Reserved 20: MiFID Decimal
  if show.padding then
    index, reserved_20 = lseg_turquoise_recovery_gtp_v26_3.reserved_20.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_recovery_gtp_v26_3.reserved_20.size
  end

  -- Trading System: Alpha
  index, trading_system = lseg_turquoise_recovery_gtp_v26_3.trading_system.dissect(buffer, index, packet, parent)

  -- Market Mechanism: Byte
  index, market_mechanism = lseg_turquoise_recovery_gtp_v26_3.market_mechanism.dissect(buffer, index, packet, parent)

  -- Trading Mode: Byte
  index, trading_mode = lseg_turquoise_recovery_gtp_v26_3.trading_mode.dissect(buffer, index, packet, parent)

  -- Transaction Category: Byte
  index, transaction_category = lseg_turquoise_recovery_gtp_v26_3.transaction_category.dissect(buffer, index, packet, parent)

  -- Negotiation Indicator: Byte
  index, negotiation_indicator = lseg_turquoise_recovery_gtp_v26_3.negotiation_indicator.dissect(buffer, index, packet, parent)

  -- Agency Cross Indicator: Byte
  index, agency_cross_indicator = lseg_turquoise_recovery_gtp_v26_3.agency_cross_indicator.dissect(buffer, index, packet, parent)

  -- Modification Indicator: Byte
  index, modification_indicator = lseg_turquoise_recovery_gtp_v26_3.modification_indicator.dissect(buffer, index, packet, parent)

  -- Reference Price Indicator: Byte
  index, reference_price_indicator = lseg_turquoise_recovery_gtp_v26_3.reference_price_indicator.dissect(buffer, index, packet, parent)

  -- Special Dividend Indicator: Byte
  index, special_dividend_indicator = lseg_turquoise_recovery_gtp_v26_3.special_dividend_indicator.dissect(buffer, index, packet, parent)

  -- Off Book Automated Indicator: Byte
  index, off_book_automated_indicator = lseg_turquoise_recovery_gtp_v26_3.off_book_automated_indicator.dissect(buffer, index, packet, parent)

  -- Price Formation Indicator: Byte
  index, price_formation_indicator = lseg_turquoise_recovery_gtp_v26_3.price_formation_indicator.dissect(buffer, index, packet, parent)

  -- Algorithmic Indicator: Byte
  index, algorithmic_indicator = lseg_turquoise_recovery_gtp_v26_3.algorithmic_indicator.dissect(buffer, index, packet, parent)

  -- Post Trade Deferral Reason: Byte
  index, post_trade_deferral_reason = lseg_turquoise_recovery_gtp_v26_3.post_trade_deferral_reason.dissect(buffer, index, packet, parent)

  -- Deferral Enrichment Type: Byte
  index, deferral_enrichment_type = lseg_turquoise_recovery_gtp_v26_3.deferral_enrichment_type.dissect(buffer, index, packet, parent)

  -- Duplicative Indicator: Byte
  index, duplicative_indicator = lseg_turquoise_recovery_gtp_v26_3.duplicative_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mifid Ii Trade Cross Message
lseg_turquoise_recovery_gtp_v26_3.mifid_ii_trade_cross_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.mifid_ii_trade_cross_message, buffer(offset, 0))
    local index = lseg_turquoise_recovery_gtp_v26_3.mifid_ii_trade_cross_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_turquoise_recovery_gtp_v26_3.mifid_ii_trade_cross_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_turquoise_recovery_gtp_v26_3.mifid_ii_trade_cross_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mifid Ii Trade Message: Sent to represent different types of MiFID compliant trades published by
-- markets

lseg_turquoise_recovery_gtp_v26_3.mifid_ii_trade_message = {}

-- Size: Mifid Ii Trade Message
lseg_turquoise_recovery_gtp_v26_3.mifid_ii_trade_message.size =
  lseg_turquoise_recovery_gtp_v26_3.timestamp.size + 
  lseg_turquoise_recovery_gtp_v26_3.source_venue.size + 
  lseg_turquoise_recovery_gtp_v26_3.instrument.size + 
  lseg_turquoise_recovery_gtp_v26_3.transaction_identification_code.size + 
  lseg_turquoise_recovery_gtp_v26_3.trade_type.size + 
  lseg_turquoise_recovery_gtp_v26_3.auction_type.size + 
  lseg_turquoise_recovery_gtp_v26_3.mi_fid_price.size + 
  lseg_turquoise_recovery_gtp_v26_3.mi_fid_quantity.size + 
  lseg_turquoise_recovery_gtp_v26_3.trading_date_and_time.size + 
  lseg_turquoise_recovery_gtp_v26_3.instrument_identification_code_type.size + 
  lseg_turquoise_recovery_gtp_v26_3.instrument_identification_code.size + 
  lseg_turquoise_recovery_gtp_v26_3.price_notation.size + 
  lseg_turquoise_recovery_gtp_v26_3.price_major_currency.size + 
  lseg_turquoise_recovery_gtp_v26_3.notional_amount.size + 
  lseg_turquoise_recovery_gtp_v26_3.notional_currency.size + 
  lseg_turquoise_recovery_gtp_v26_3.venue_of_execution_alpha_4.size + 
  lseg_turquoise_recovery_gtp_v26_3.publication_date_and_time.size + 
  lseg_turquoise_recovery_gtp_v26_3.pt_ref_price_waiver_flag.size + 
  lseg_turquoise_recovery_gtp_v26_3.trading_system.size + 
  lseg_turquoise_recovery_gtp_v26_3.market_closing_price_flag.size + 
  lseg_turquoise_recovery_gtp_v26_3.pt_algo_trade.size + 
  lseg_turquoise_recovery_gtp_v26_3.pt_cancellation_flag.size + 
  lseg_turquoise_recovery_gtp_v26_3.pt_amendment_flag.size + 
  lseg_turquoise_recovery_gtp_v26_3.reserved_1.size + 
  lseg_turquoise_recovery_gtp_v26_3.reserved_3.size + 
  lseg_turquoise_recovery_gtp_v26_3.reserved_20.size + 
  lseg_turquoise_recovery_gtp_v26_3.reserved_4.size + 
  lseg_turquoise_recovery_gtp_v26_3.trade_qualifier.size + 
  lseg_turquoise_recovery_gtp_v26_3.market_mechanism.size + 
  lseg_turquoise_recovery_gtp_v26_3.trading_mode.size + 
  lseg_turquoise_recovery_gtp_v26_3.transaction_category.size + 
  lseg_turquoise_recovery_gtp_v26_3.negotiation_indicator.size + 
  lseg_turquoise_recovery_gtp_v26_3.agency_cross_indicator.size + 
  lseg_turquoise_recovery_gtp_v26_3.modification_indicator.size + 
  lseg_turquoise_recovery_gtp_v26_3.reference_price_indicator.size + 
  lseg_turquoise_recovery_gtp_v26_3.special_dividend_indicator.size + 
  lseg_turquoise_recovery_gtp_v26_3.off_book_automated_indicator.size + 
  lseg_turquoise_recovery_gtp_v26_3.price_formation_indicator.size + 
  lseg_turquoise_recovery_gtp_v26_3.algorithmic_indicator.size + 
  lseg_turquoise_recovery_gtp_v26_3.post_trade_deferral_reason.size + 
  lseg_turquoise_recovery_gtp_v26_3.deferral_enrichment_type.size + 
  lseg_turquoise_recovery_gtp_v26_3.duplicative_indicator.size

-- Display: Mifid Ii Trade Message
lseg_turquoise_recovery_gtp_v26_3.mifid_ii_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mifid Ii Trade Message
lseg_turquoise_recovery_gtp_v26_3.mifid_ii_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_turquoise_recovery_gtp_v26_3.timestamp.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_turquoise_recovery_gtp_v26_3.source_venue.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_turquoise_recovery_gtp_v26_3.instrument.dissect(buffer, index, packet, parent)

  -- Transaction Identification Code: Alpha
  index, transaction_identification_code = lseg_turquoise_recovery_gtp_v26_3.transaction_identification_code.dissect(buffer, index, packet, parent)

  -- Trade Type: UInt8
  index, trade_type = lseg_turquoise_recovery_gtp_v26_3.trade_type.dissect(buffer, index, packet, parent)

  -- Auction Type: Byte
  index, auction_type = lseg_turquoise_recovery_gtp_v26_3.auction_type.dissect(buffer, index, packet, parent)

  -- Mi Fid Price: MiFID Decimal
  index, mi_fid_price = lseg_turquoise_recovery_gtp_v26_3.mi_fid_price.dissect(buffer, index, packet, parent)

  -- Mi Fid Quantity: MiFID Decimal
  index, mi_fid_quantity = lseg_turquoise_recovery_gtp_v26_3.mi_fid_quantity.dissect(buffer, index, packet, parent)

  -- Trading Date And Time: MiFID Date and Time
  index, trading_date_and_time = lseg_turquoise_recovery_gtp_v26_3.trading_date_and_time.dissect(buffer, index, packet, parent)

  -- Instrument Identification Code Type: Alpha
  index, instrument_identification_code_type = lseg_turquoise_recovery_gtp_v26_3.instrument_identification_code_type.dissect(buffer, index, packet, parent)

  -- Instrument Identification Code: Alpha
  index, instrument_identification_code = lseg_turquoise_recovery_gtp_v26_3.instrument_identification_code.dissect(buffer, index, packet, parent)

  -- Price Notation: Alpha
  index, price_notation = lseg_turquoise_recovery_gtp_v26_3.price_notation.dissect(buffer, index, packet, parent)

  -- Price Major Currency: Alpha
  index, price_major_currency = lseg_turquoise_recovery_gtp_v26_3.price_major_currency.dissect(buffer, index, packet, parent)

  -- Notional Amount: MiFID Decimal
  index, notional_amount = lseg_turquoise_recovery_gtp_v26_3.notional_amount.dissect(buffer, index, packet, parent)

  -- Notional Currency: Alpha
  index, notional_currency = lseg_turquoise_recovery_gtp_v26_3.notional_currency.dissect(buffer, index, packet, parent)

  -- Venue Of Execution Alpha 4: Alpha
  index, venue_of_execution_alpha_4 = lseg_turquoise_recovery_gtp_v26_3.venue_of_execution_alpha_4.dissect(buffer, index, packet, parent)

  -- Publication Date And Time: MiFID Date and Time
  index, publication_date_and_time = lseg_turquoise_recovery_gtp_v26_3.publication_date_and_time.dissect(buffer, index, packet, parent)

  -- Pt Ref Price Waiver Flag: Alpha
  index, pt_ref_price_waiver_flag = lseg_turquoise_recovery_gtp_v26_3.pt_ref_price_waiver_flag.dissect(buffer, index, packet, parent)

  -- Trading System: Alpha
  index, trading_system = lseg_turquoise_recovery_gtp_v26_3.trading_system.dissect(buffer, index, packet, parent)

  -- Market Closing Price Flag: Alpha
  index, market_closing_price_flag = lseg_turquoise_recovery_gtp_v26_3.market_closing_price_flag.dissect(buffer, index, packet, parent)

  -- Pt Algo Trade: Alpha
  index, pt_algo_trade = lseg_turquoise_recovery_gtp_v26_3.pt_algo_trade.dissect(buffer, index, packet, parent)

  -- Pt Cancellation Flag: Alpha
  index, pt_cancellation_flag = lseg_turquoise_recovery_gtp_v26_3.pt_cancellation_flag.dissect(buffer, index, packet, parent)

  -- Pt Amendment Flag: Alpha
  index, pt_amendment_flag = lseg_turquoise_recovery_gtp_v26_3.pt_amendment_flag.dissect(buffer, index, packet, parent)

  -- Reserved 1: UInt8
  if show.padding then
    index, reserved_1 = lseg_turquoise_recovery_gtp_v26_3.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_recovery_gtp_v26_3.reserved_1.size
  end

  -- Reserved 3: Alpha
  if show.padding then
    index, reserved_3 = lseg_turquoise_recovery_gtp_v26_3.reserved_3.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_recovery_gtp_v26_3.reserved_3.size
  end

  -- Reserved 20: MiFID Decimal
  if show.padding then
    index, reserved_20 = lseg_turquoise_recovery_gtp_v26_3.reserved_20.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_recovery_gtp_v26_3.reserved_20.size
  end

  -- Reserved 4: UInt32
  if show.padding then
    index, reserved_4 = lseg_turquoise_recovery_gtp_v26_3.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_recovery_gtp_v26_3.reserved_4.size
  end

  -- Trade Qualifier: Byte
  index, trade_qualifier = lseg_turquoise_recovery_gtp_v26_3.trade_qualifier.dissect(buffer, index, packet, parent)

  -- Market Mechanism: Byte
  index, market_mechanism = lseg_turquoise_recovery_gtp_v26_3.market_mechanism.dissect(buffer, index, packet, parent)

  -- Trading Mode: Byte
  index, trading_mode = lseg_turquoise_recovery_gtp_v26_3.trading_mode.dissect(buffer, index, packet, parent)

  -- Transaction Category: Byte
  index, transaction_category = lseg_turquoise_recovery_gtp_v26_3.transaction_category.dissect(buffer, index, packet, parent)

  -- Negotiation Indicator: Byte
  index, negotiation_indicator = lseg_turquoise_recovery_gtp_v26_3.negotiation_indicator.dissect(buffer, index, packet, parent)

  -- Agency Cross Indicator: Byte
  index, agency_cross_indicator = lseg_turquoise_recovery_gtp_v26_3.agency_cross_indicator.dissect(buffer, index, packet, parent)

  -- Modification Indicator: Byte
  index, modification_indicator = lseg_turquoise_recovery_gtp_v26_3.modification_indicator.dissect(buffer, index, packet, parent)

  -- Reference Price Indicator: Byte
  index, reference_price_indicator = lseg_turquoise_recovery_gtp_v26_3.reference_price_indicator.dissect(buffer, index, packet, parent)

  -- Special Dividend Indicator: Byte
  index, special_dividend_indicator = lseg_turquoise_recovery_gtp_v26_3.special_dividend_indicator.dissect(buffer, index, packet, parent)

  -- Off Book Automated Indicator: Byte
  index, off_book_automated_indicator = lseg_turquoise_recovery_gtp_v26_3.off_book_automated_indicator.dissect(buffer, index, packet, parent)

  -- Price Formation Indicator: Byte
  index, price_formation_indicator = lseg_turquoise_recovery_gtp_v26_3.price_formation_indicator.dissect(buffer, index, packet, parent)

  -- Algorithmic Indicator: Byte
  index, algorithmic_indicator = lseg_turquoise_recovery_gtp_v26_3.algorithmic_indicator.dissect(buffer, index, packet, parent)

  -- Post Trade Deferral Reason: Byte
  index, post_trade_deferral_reason = lseg_turquoise_recovery_gtp_v26_3.post_trade_deferral_reason.dissect(buffer, index, packet, parent)

  -- Deferral Enrichment Type: Byte
  index, deferral_enrichment_type = lseg_turquoise_recovery_gtp_v26_3.deferral_enrichment_type.dissect(buffer, index, packet, parent)

  -- Duplicative Indicator: Byte
  index, duplicative_indicator = lseg_turquoise_recovery_gtp_v26_3.duplicative_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mifid Ii Trade Message
lseg_turquoise_recovery_gtp_v26_3.mifid_ii_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.mifid_ii_trade_message, buffer(offset, 0))
    local index = lseg_turquoise_recovery_gtp_v26_3.mifid_ii_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_turquoise_recovery_gtp_v26_3.mifid_ii_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_turquoise_recovery_gtp_v26_3.mifid_ii_trade_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Statistics Snapshot Message: A snapshot of an instrument's statistics that is used for recovery

lseg_turquoise_recovery_gtp_v26_3.statistics_snapshot_message = {}

-- Size: Statistics Snapshot Message
lseg_turquoise_recovery_gtp_v26_3.statistics_snapshot_message.size =
  lseg_turquoise_recovery_gtp_v26_3.timestamp.size + 
  lseg_turquoise_recovery_gtp_v26_3.instrument.size + 
  lseg_turquoise_recovery_gtp_v26_3.source_venue.size + 
  lseg_turquoise_recovery_gtp_v26_3.volume.size + 
  lseg_turquoise_recovery_gtp_v26_3.volume_on_book_only.size + 
  lseg_turquoise_recovery_gtp_v26_3.vwap.size + 
  lseg_turquoise_recovery_gtp_v26_3.vwap_on_book_only.size + 
  lseg_turquoise_recovery_gtp_v26_3.number_of_trades.size + 
  lseg_turquoise_recovery_gtp_v26_3.number_of_trades_on_book_only.size + 
  lseg_turquoise_recovery_gtp_v26_3.turnover.size + 
  lseg_turquoise_recovery_gtp_v26_3.turnover_on_book_only.size + 
  lseg_turquoise_recovery_gtp_v26_3.official_opening_price.size + 
  lseg_turquoise_recovery_gtp_v26_3.official_closing_price.size + 
  lseg_turquoise_recovery_gtp_v26_3.trade_high_on_book_only.size + 
  lseg_turquoise_recovery_gtp_v26_3.trade_low_on_book_only.size + 
  lseg_turquoise_recovery_gtp_v26_3.trade_high.size + 
  lseg_turquoise_recovery_gtp_v26_3.trade_low.size + 
  lseg_turquoise_recovery_gtp_v26_3.fifty_two_week_trade_high.size + 
  lseg_turquoise_recovery_gtp_v26_3.fifty_two_week_trade_low.size + 
  lseg_turquoise_recovery_gtp_v26_3.opening_price_indicator.size + 
  lseg_turquoise_recovery_gtp_v26_3.closing_price_indicator.size + 
  lseg_turquoise_recovery_gtp_v26_3.iau_price.size + 
  lseg_turquoise_recovery_gtp_v26_3.iau_paired_size.size + 
  lseg_turquoise_recovery_gtp_v26_3.imbalance_quantity.size + 
  lseg_turquoise_recovery_gtp_v26_3.imbalance_direction.size + 
  lseg_turquoise_recovery_gtp_v26_3.best_closing_bid_price.size + 
  lseg_turquoise_recovery_gtp_v26_3.best_closing_ask_price.size + 
  lseg_turquoise_recovery_gtp_v26_3.best_closing_bid_size.size + 
  lseg_turquoise_recovery_gtp_v26_3.best_closing_ask_size.size + 
  lseg_turquoise_recovery_gtp_v26_3.reserved_8.size + 
  lseg_turquoise_recovery_gtp_v26_3.second_reserved_8.size + 
  lseg_turquoise_recovery_gtp_v26_3.third_reserved_8.size + 
  lseg_turquoise_recovery_gtp_v26_3.fourth_reserved_8.size + 
  lseg_turquoise_recovery_gtp_v26_3.auction_type.size + 
  lseg_turquoise_recovery_gtp_v26_3.last_trade_price.size + 
  lseg_turquoise_recovery_gtp_v26_3.last_trade_quantity.size + 
  lseg_turquoise_recovery_gtp_v26_3.last_trade_time.size + 
  lseg_turquoise_recovery_gtp_v26_3.static_reference_price.size + 
  lseg_turquoise_recovery_gtp_v26_3.dynamic_reference_price.size

-- Display: Statistics Snapshot Message
lseg_turquoise_recovery_gtp_v26_3.statistics_snapshot_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Statistics Snapshot Message
lseg_turquoise_recovery_gtp_v26_3.statistics_snapshot_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_turquoise_recovery_gtp_v26_3.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_turquoise_recovery_gtp_v26_3.instrument.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_turquoise_recovery_gtp_v26_3.source_venue.dissect(buffer, index, packet, parent)

  -- Volume: Size4
  index, volume = lseg_turquoise_recovery_gtp_v26_3.volume.dissect(buffer, index, packet, parent)

  -- Volume On Book Only: Size4
  index, volume_on_book_only = lseg_turquoise_recovery_gtp_v26_3.volume_on_book_only.dissect(buffer, index, packet, parent)

  -- Vwap: Price4
  index, vwap = lseg_turquoise_recovery_gtp_v26_3.vwap.dissect(buffer, index, packet, parent)

  -- Vwap On Book Only: Price4
  index, vwap_on_book_only = lseg_turquoise_recovery_gtp_v26_3.vwap_on_book_only.dissect(buffer, index, packet, parent)

  -- Number Of Trades: UInt32
  index, number_of_trades = lseg_turquoise_recovery_gtp_v26_3.number_of_trades.dissect(buffer, index, packet, parent)

  -- Number Of Trades On Book Only: UInt32
  index, number_of_trades_on_book_only = lseg_turquoise_recovery_gtp_v26_3.number_of_trades_on_book_only.dissect(buffer, index, packet, parent)

  -- Turnover: Price4
  index, turnover = lseg_turquoise_recovery_gtp_v26_3.turnover.dissect(buffer, index, packet, parent)

  -- Turnover On Book Only: Price4
  index, turnover_on_book_only = lseg_turquoise_recovery_gtp_v26_3.turnover_on_book_only.dissect(buffer, index, packet, parent)

  -- Official Opening Price: Price
  index, official_opening_price = lseg_turquoise_recovery_gtp_v26_3.official_opening_price.dissect(buffer, index, packet, parent)

  -- Official Closing Price: Price
  index, official_closing_price = lseg_turquoise_recovery_gtp_v26_3.official_closing_price.dissect(buffer, index, packet, parent)

  -- Trade High On Book Only: Price
  index, trade_high_on_book_only = lseg_turquoise_recovery_gtp_v26_3.trade_high_on_book_only.dissect(buffer, index, packet, parent)

  -- Trade Low On Book Only: Price
  index, trade_low_on_book_only = lseg_turquoise_recovery_gtp_v26_3.trade_low_on_book_only.dissect(buffer, index, packet, parent)

  -- Trade High: Price
  index, trade_high = lseg_turquoise_recovery_gtp_v26_3.trade_high.dissect(buffer, index, packet, parent)

  -- Trade Low: Price
  index, trade_low = lseg_turquoise_recovery_gtp_v26_3.trade_low.dissect(buffer, index, packet, parent)

  -- Fifty Two Week Trade High: Price
  index, fifty_two_week_trade_high = lseg_turquoise_recovery_gtp_v26_3.fifty_two_week_trade_high.dissect(buffer, index, packet, parent)

  -- Fifty Two Week Trade Low: Price
  index, fifty_two_week_trade_low = lseg_turquoise_recovery_gtp_v26_3.fifty_two_week_trade_low.dissect(buffer, index, packet, parent)

  -- Opening Price Indicator: Byte
  index, opening_price_indicator = lseg_turquoise_recovery_gtp_v26_3.opening_price_indicator.dissect(buffer, index, packet, parent)

  -- Closing Price Indicator: Byte
  index, closing_price_indicator = lseg_turquoise_recovery_gtp_v26_3.closing_price_indicator.dissect(buffer, index, packet, parent)

  -- Iau Price: Price
  index, iau_price = lseg_turquoise_recovery_gtp_v26_3.iau_price.dissect(buffer, index, packet, parent)

  -- Iau Paired Size: Size
  index, iau_paired_size = lseg_turquoise_recovery_gtp_v26_3.iau_paired_size.dissect(buffer, index, packet, parent)

  -- Imbalance Quantity: Size
  index, imbalance_quantity = lseg_turquoise_recovery_gtp_v26_3.imbalance_quantity.dissect(buffer, index, packet, parent)

  -- Imbalance Direction: Byte
  index, imbalance_direction = lseg_turquoise_recovery_gtp_v26_3.imbalance_direction.dissect(buffer, index, packet, parent)

  -- Best Closing Bid Price: Price
  index, best_closing_bid_price = lseg_turquoise_recovery_gtp_v26_3.best_closing_bid_price.dissect(buffer, index, packet, parent)

  -- Best Closing Ask Price: Price
  index, best_closing_ask_price = lseg_turquoise_recovery_gtp_v26_3.best_closing_ask_price.dissect(buffer, index, packet, parent)

  -- Best Closing Bid Size: Size
  index, best_closing_bid_size = lseg_turquoise_recovery_gtp_v26_3.best_closing_bid_size.dissect(buffer, index, packet, parent)

  -- Best Closing Ask Size: Size
  index, best_closing_ask_size = lseg_turquoise_recovery_gtp_v26_3.best_closing_ask_size.dissect(buffer, index, packet, parent)

  -- Reserved 8: Price
  if show.padding then
    index, reserved_8 = lseg_turquoise_recovery_gtp_v26_3.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_recovery_gtp_v26_3.reserved_8.size
  end

  -- Second Reserved 8: Price
  if show.padding then
    index, second_reserved_8 = lseg_turquoise_recovery_gtp_v26_3.second_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_recovery_gtp_v26_3.second_reserved_8.size
  end

  -- Third Reserved 8: Price
  if show.padding then
    index, third_reserved_8 = lseg_turquoise_recovery_gtp_v26_3.third_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_recovery_gtp_v26_3.third_reserved_8.size
  end

  -- Fourth Reserved 8: Price
  if show.padding then
    index, fourth_reserved_8 = lseg_turquoise_recovery_gtp_v26_3.fourth_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_recovery_gtp_v26_3.fourth_reserved_8.size
  end

  -- Auction Type: Byte
  index, auction_type = lseg_turquoise_recovery_gtp_v26_3.auction_type.dissect(buffer, index, packet, parent)

  -- Last Trade Price: Price
  index, last_trade_price = lseg_turquoise_recovery_gtp_v26_3.last_trade_price.dissect(buffer, index, packet, parent)

  -- Last Trade Quantity: Size
  index, last_trade_quantity = lseg_turquoise_recovery_gtp_v26_3.last_trade_quantity.dissect(buffer, index, packet, parent)

  -- Last Trade Time: UDT
  index, last_trade_time = lseg_turquoise_recovery_gtp_v26_3.last_trade_time.dissect(buffer, index, packet, parent)

  -- Static Reference Price: Price
  index, static_reference_price = lseg_turquoise_recovery_gtp_v26_3.static_reference_price.dissect(buffer, index, packet, parent)

  -- Dynamic Reference Price: Price
  index, dynamic_reference_price = lseg_turquoise_recovery_gtp_v26_3.dynamic_reference_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Statistics Snapshot Message
lseg_turquoise_recovery_gtp_v26_3.statistics_snapshot_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.statistics_snapshot_message, buffer(offset, 0))
    local index = lseg_turquoise_recovery_gtp_v26_3.statistics_snapshot_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_turquoise_recovery_gtp_v26_3.statistics_snapshot_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_turquoise_recovery_gtp_v26_3.statistics_snapshot_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Flags

lseg_turquoise_recovery_gtp_v26_3.trade_flags = {}

-- Size: Trade Flags
lseg_turquoise_recovery_gtp_v26_3.trade_flags.size = 1

-- Parse: Trade Flags
lseg_turquoise_recovery_gtp_v26_3.trade_flags.parse = TvbRange.le_uint

-- Display: Trade Flags
lseg_turquoise_recovery_gtp_v26_3.trade_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Trade Cancellation flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Trade Cancellation"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Trade Flags
lseg_turquoise_recovery_gtp_v26_3.trade_flags.bits = function(range, value, packet, parent)

  -- Trade Cancellation: 1 Bit
  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.trade_cancellation, range, value)

  -- Unused 7: 7 Bit
  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.unused_7, range, value)
end

-- Dissect: Trade Flags
lseg_turquoise_recovery_gtp_v26_3.trade_flags.dissect = function(buffer, offset, packet, parent)
  local size = lseg_turquoise_recovery_gtp_v26_3.trade_flags.size
  local range = buffer(offset, size)
  local value = lseg_turquoise_recovery_gtp_v26_3.trade_flags.parse(range)
  local display = lseg_turquoise_recovery_gtp_v26_3.trade_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.trade_flags, range, display)

  if show.structs then
    lseg_turquoise_recovery_gtp_v26_3.trade_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Trade Cross Message: Sent to indicate a cross trade execution

lseg_turquoise_recovery_gtp_v26_3.trade_cross_message = {}

-- Size: Trade Cross Message
lseg_turquoise_recovery_gtp_v26_3.trade_cross_message.size =
  lseg_turquoise_recovery_gtp_v26_3.timestamp.size + 
  lseg_turquoise_recovery_gtp_v26_3.transaction_time.size + 
  lseg_turquoise_recovery_gtp_v26_3.source_venue.size + 
  lseg_turquoise_recovery_gtp_v26_3.executed_size.size + 
  lseg_turquoise_recovery_gtp_v26_3.instrument.size + 
  lseg_turquoise_recovery_gtp_v26_3.price_price_8.size + 
  lseg_turquoise_recovery_gtp_v26_3.reserved_8.size + 
  lseg_turquoise_recovery_gtp_v26_3.trade_id.size + 
  lseg_turquoise_recovery_gtp_v26_3.cross_id.size + 
  lseg_turquoise_recovery_gtp_v26_3.cross_type.size + 
  lseg_turquoise_recovery_gtp_v26_3.trade_flags.size

-- Display: Trade Cross Message
lseg_turquoise_recovery_gtp_v26_3.trade_cross_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Cross Message
lseg_turquoise_recovery_gtp_v26_3.trade_cross_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_turquoise_recovery_gtp_v26_3.timestamp.dissect(buffer, index, packet, parent)

  -- Transaction Time: UDT
  index, transaction_time = lseg_turquoise_recovery_gtp_v26_3.transaction_time.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_turquoise_recovery_gtp_v26_3.source_venue.dissect(buffer, index, packet, parent)

  -- Executed Size: Size
  index, executed_size = lseg_turquoise_recovery_gtp_v26_3.executed_size.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_turquoise_recovery_gtp_v26_3.instrument.dissect(buffer, index, packet, parent)

  -- Price Price 8: Price
  index, price_price_8 = lseg_turquoise_recovery_gtp_v26_3.price_price_8.dissect(buffer, index, packet, parent)

  -- Reserved 8: Price
  if show.padding then
    index, reserved_8 = lseg_turquoise_recovery_gtp_v26_3.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_recovery_gtp_v26_3.reserved_8.size
  end

  -- Trade Id: UInt64
  index, trade_id = lseg_turquoise_recovery_gtp_v26_3.trade_id.dissect(buffer, index, packet, parent)

  -- Cross Id: Alpha
  index, cross_id = lseg_turquoise_recovery_gtp_v26_3.cross_id.dissect(buffer, index, packet, parent)

  -- Cross Type: UInt8
  index, cross_type = lseg_turquoise_recovery_gtp_v26_3.cross_type.dissect(buffer, index, packet, parent)

  -- Trade Flags: Struct of 2 fields
  index, trade_flags = lseg_turquoise_recovery_gtp_v26_3.trade_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Cross Message
lseg_turquoise_recovery_gtp_v26_3.trade_cross_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.trade_cross_message, buffer(offset, 0))
    local index = lseg_turquoise_recovery_gtp_v26_3.trade_cross_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_turquoise_recovery_gtp_v26_3.trade_cross_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_turquoise_recovery_gtp_v26_3.trade_cross_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Message: Sent to indicate trades executed on supported markets

lseg_turquoise_recovery_gtp_v26_3.trade_message = {}

-- Size: Trade Message
lseg_turquoise_recovery_gtp_v26_3.trade_message.size =
  lseg_turquoise_recovery_gtp_v26_3.timestamp.size + 
  lseg_turquoise_recovery_gtp_v26_3.transaction_time.size + 
  lseg_turquoise_recovery_gtp_v26_3.source_venue.size + 
  lseg_turquoise_recovery_gtp_v26_3.executed_size.size + 
  lseg_turquoise_recovery_gtp_v26_3.instrument.size + 
  lseg_turquoise_recovery_gtp_v26_3.price_price_8.size + 
  lseg_turquoise_recovery_gtp_v26_3.venue_of_execution_u_int_81.size + 
  lseg_turquoise_recovery_gtp_v26_3.reserved_1.size + 
  lseg_turquoise_recovery_gtp_v26_3.reserved_2.size + 
  lseg_turquoise_recovery_gtp_v26_3.reserved_4.size + 
  lseg_turquoise_recovery_gtp_v26_3.trade_id.size + 
  lseg_turquoise_recovery_gtp_v26_3.trade_type.size + 
  lseg_turquoise_recovery_gtp_v26_3.auction_type.size + 
  lseg_turquoise_recovery_gtp_v26_3.trade_flags.size + 
  lseg_turquoise_recovery_gtp_v26_3.hidden_execution_indicator.size + 
  lseg_turquoise_recovery_gtp_v26_3.trade_qualifier.size

-- Display: Trade Message
lseg_turquoise_recovery_gtp_v26_3.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
lseg_turquoise_recovery_gtp_v26_3.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_turquoise_recovery_gtp_v26_3.timestamp.dissect(buffer, index, packet, parent)

  -- Transaction Time: UDT
  index, transaction_time = lseg_turquoise_recovery_gtp_v26_3.transaction_time.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_turquoise_recovery_gtp_v26_3.source_venue.dissect(buffer, index, packet, parent)

  -- Executed Size: Size
  index, executed_size = lseg_turquoise_recovery_gtp_v26_3.executed_size.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_turquoise_recovery_gtp_v26_3.instrument.dissect(buffer, index, packet, parent)

  -- Price Price 8: Price
  index, price_price_8 = lseg_turquoise_recovery_gtp_v26_3.price_price_8.dissect(buffer, index, packet, parent)

  -- Venue Of Execution U Int 81: UInt8
  index, venue_of_execution_u_int_81 = lseg_turquoise_recovery_gtp_v26_3.venue_of_execution_u_int_81.dissect(buffer, index, packet, parent)

  -- Reserved 1: UInt8
  if show.padding then
    index, reserved_1 = lseg_turquoise_recovery_gtp_v26_3.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_recovery_gtp_v26_3.reserved_1.size
  end

  -- Reserved 2: UInt16
  if show.padding then
    index, reserved_2 = lseg_turquoise_recovery_gtp_v26_3.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_recovery_gtp_v26_3.reserved_2.size
  end

  -- Reserved 4: UInt32
  if show.padding then
    index, reserved_4 = lseg_turquoise_recovery_gtp_v26_3.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_recovery_gtp_v26_3.reserved_4.size
  end

  -- Trade Id: UInt64
  index, trade_id = lseg_turquoise_recovery_gtp_v26_3.trade_id.dissect(buffer, index, packet, parent)

  -- Trade Type: UInt8
  index, trade_type = lseg_turquoise_recovery_gtp_v26_3.trade_type.dissect(buffer, index, packet, parent)

  -- Auction Type: Byte
  index, auction_type = lseg_turquoise_recovery_gtp_v26_3.auction_type.dissect(buffer, index, packet, parent)

  -- Trade Flags: Struct of 2 fields
  index, trade_flags = lseg_turquoise_recovery_gtp_v26_3.trade_flags.dissect(buffer, index, packet, parent)

  -- Hidden Execution Indicator: UInt8
  index, hidden_execution_indicator = lseg_turquoise_recovery_gtp_v26_3.hidden_execution_indicator.dissect(buffer, index, packet, parent)

  -- Trade Qualifier: Byte
  index, trade_qualifier = lseg_turquoise_recovery_gtp_v26_3.trade_qualifier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Message
lseg_turquoise_recovery_gtp_v26_3.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.trade_message, buffer(offset, 0))
    local index = lseg_turquoise_recovery_gtp_v26_3.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_turquoise_recovery_gtp_v26_3.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_turquoise_recovery_gtp_v26_3.trade_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Book Clear Message: Sent to instruct recipients to remove all orders from the order book
-- for the specified instrument

lseg_turquoise_recovery_gtp_v26_3.order_book_clear_message = {}

-- Size: Order Book Clear Message
lseg_turquoise_recovery_gtp_v26_3.order_book_clear_message.size =
  lseg_turquoise_recovery_gtp_v26_3.timestamp.size + 
  lseg_turquoise_recovery_gtp_v26_3.source_venue.size + 
  lseg_turquoise_recovery_gtp_v26_3.instrument.size + 
  lseg_turquoise_recovery_gtp_v26_3.order_book_type.size

-- Display: Order Book Clear Message
lseg_turquoise_recovery_gtp_v26_3.order_book_clear_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Book Clear Message
lseg_turquoise_recovery_gtp_v26_3.order_book_clear_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_turquoise_recovery_gtp_v26_3.timestamp.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_turquoise_recovery_gtp_v26_3.source_venue.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_turquoise_recovery_gtp_v26_3.instrument.dissect(buffer, index, packet, parent)

  -- Order Book Type: UInt8
  index, order_book_type = lseg_turquoise_recovery_gtp_v26_3.order_book_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Book Clear Message
lseg_turquoise_recovery_gtp_v26_3.order_book_clear_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.order_book_clear_message, buffer(offset, 0))
    local index = lseg_turquoise_recovery_gtp_v26_3.order_book_clear_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_turquoise_recovery_gtp_v26_3.order_book_clear_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_turquoise_recovery_gtp_v26_3.order_book_clear_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Top Of Book Flags

lseg_turquoise_recovery_gtp_v26_3.top_of_book_flags = {}

-- Size: Top Of Book Flags
lseg_turquoise_recovery_gtp_v26_3.top_of_book_flags.size = 1

-- Parse: Top Of Book Flags
lseg_turquoise_recovery_gtp_v26_3.top_of_book_flags.parse = TvbRange.le_uint

-- Display: Top Of Book Flags
lseg_turquoise_recovery_gtp_v26_3.top_of_book_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Bid Depth flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Bid Depth"
  end
  -- Is Offer Depth flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Offer Depth"
  end
  -- Is Retail Lp flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Retail Lp"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Top Of Book Flags
lseg_turquoise_recovery_gtp_v26_3.top_of_book_flags.bits = function(range, value, packet, parent)

  -- Bid Depth: 1 Bit
  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.bid_depth, range, value)

  -- Offer Depth: 1 Bit
  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.offer_depth, range, value)

  -- Retail Lp: 1 Bit
  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.retail_lp, range, value)

  -- Unused 5: 5 Bit
  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.unused_5, range, value)
end

-- Dissect: Top Of Book Flags
lseg_turquoise_recovery_gtp_v26_3.top_of_book_flags.dissect = function(buffer, offset, packet, parent)
  local size = lseg_turquoise_recovery_gtp_v26_3.top_of_book_flags.size
  local range = buffer(offset, size)
  local value = lseg_turquoise_recovery_gtp_v26_3.top_of_book_flags.parse(range)
  local display = lseg_turquoise_recovery_gtp_v26_3.top_of_book_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.top_of_book_flags, range, display)

  if show.structs then
    lseg_turquoise_recovery_gtp_v26_3.top_of_book_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Top Of Book Message: Used to update the level 1 service following any change to the consolidated
-- Best Bid and Offer

lseg_turquoise_recovery_gtp_v26_3.top_of_book_message = {}

-- Size: Top Of Book Message
lseg_turquoise_recovery_gtp_v26_3.top_of_book_message.size =
  lseg_turquoise_recovery_gtp_v26_3.timestamp.size + 
  lseg_turquoise_recovery_gtp_v26_3.instrument.size + 
  lseg_turquoise_recovery_gtp_v26_3.source_venue.size + 
  lseg_turquoise_recovery_gtp_v26_3.bid_market_size.size + 
  lseg_turquoise_recovery_gtp_v26_3.bid_limit_price.size + 
  lseg_turquoise_recovery_gtp_v26_3.reserved_8.size + 
  lseg_turquoise_recovery_gtp_v26_3.bid_limit_size.size + 
  lseg_turquoise_recovery_gtp_v26_3.offer_market_size.size + 
  lseg_turquoise_recovery_gtp_v26_3.offer_limit_price.size + 
  lseg_turquoise_recovery_gtp_v26_3.second_reserved_8.size + 
  lseg_turquoise_recovery_gtp_v26_3.offer_limit_size.size + 
  lseg_turquoise_recovery_gtp_v26_3.order_book_type.size + 
  lseg_turquoise_recovery_gtp_v26_3.top_of_book_flags.size

-- Display: Top Of Book Message
lseg_turquoise_recovery_gtp_v26_3.top_of_book_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Top Of Book Message
lseg_turquoise_recovery_gtp_v26_3.top_of_book_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_turquoise_recovery_gtp_v26_3.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_turquoise_recovery_gtp_v26_3.instrument.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_turquoise_recovery_gtp_v26_3.source_venue.dissect(buffer, index, packet, parent)

  -- Bid Market Size: Size
  index, bid_market_size = lseg_turquoise_recovery_gtp_v26_3.bid_market_size.dissect(buffer, index, packet, parent)

  -- Bid Limit Price: Price
  index, bid_limit_price = lseg_turquoise_recovery_gtp_v26_3.bid_limit_price.dissect(buffer, index, packet, parent)

  -- Reserved 8: Price
  if show.padding then
    index, reserved_8 = lseg_turquoise_recovery_gtp_v26_3.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_recovery_gtp_v26_3.reserved_8.size
  end

  -- Bid Limit Size: Size
  index, bid_limit_size = lseg_turquoise_recovery_gtp_v26_3.bid_limit_size.dissect(buffer, index, packet, parent)

  -- Offer Market Size: Size
  index, offer_market_size = lseg_turquoise_recovery_gtp_v26_3.offer_market_size.dissect(buffer, index, packet, parent)

  -- Offer Limit Price: Price
  index, offer_limit_price = lseg_turquoise_recovery_gtp_v26_3.offer_limit_price.dissect(buffer, index, packet, parent)

  -- Second Reserved 8: Price
  if show.padding then
    index, second_reserved_8 = lseg_turquoise_recovery_gtp_v26_3.second_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_recovery_gtp_v26_3.second_reserved_8.size
  end

  -- Offer Limit Size: Size
  index, offer_limit_size = lseg_turquoise_recovery_gtp_v26_3.offer_limit_size.dissect(buffer, index, packet, parent)

  -- Order Book Type: UInt8
  index, order_book_type = lseg_turquoise_recovery_gtp_v26_3.order_book_type.dissect(buffer, index, packet, parent)

  -- Top Of Book Flags: Struct of 4 fields
  index, top_of_book_flags = lseg_turquoise_recovery_gtp_v26_3.top_of_book_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Top Of Book Message
lseg_turquoise_recovery_gtp_v26_3.top_of_book_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.top_of_book_message, buffer(offset, 0))
    local index = lseg_turquoise_recovery_gtp_v26_3.top_of_book_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_turquoise_recovery_gtp_v26_3.top_of_book_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_turquoise_recovery_gtp_v26_3.top_of_book_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Add Order Incremental Message: Sent to instruct recipients to add a new displayable order to the
-- retrospective order book

lseg_turquoise_recovery_gtp_v26_3.add_order_incremental_message = {}

-- Size: Add Order Incremental Message
lseg_turquoise_recovery_gtp_v26_3.add_order_incremental_message.size =
  lseg_turquoise_recovery_gtp_v26_3.timestamp.size + 
  lseg_turquoise_recovery_gtp_v26_3.order_id.size + 
  lseg_turquoise_recovery_gtp_v26_3.side.size + 
  lseg_turquoise_recovery_gtp_v26_3.size.size + 
  lseg_turquoise_recovery_gtp_v26_3.instrument.size + 
  lseg_turquoise_recovery_gtp_v26_3.price_price_8.size + 
  lseg_turquoise_recovery_gtp_v26_3.transaction_time.size + 
  lseg_turquoise_recovery_gtp_v26_3.source_venue.size + 
  lseg_turquoise_recovery_gtp_v26_3.order_book_type.size + 
  lseg_turquoise_recovery_gtp_v26_3.participant.size + 
  lseg_turquoise_recovery_gtp_v26_3.order_type.size + 
  lseg_turquoise_recovery_gtp_v26_3.rfq_id.size

-- Display: Add Order Incremental Message
lseg_turquoise_recovery_gtp_v26_3.add_order_incremental_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Incremental Message
lseg_turquoise_recovery_gtp_v26_3.add_order_incremental_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_turquoise_recovery_gtp_v26_3.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: UInt64
  index, order_id = lseg_turquoise_recovery_gtp_v26_3.order_id.dissect(buffer, index, packet, parent)

  -- Side: Byte
  index, side = lseg_turquoise_recovery_gtp_v26_3.side.dissect(buffer, index, packet, parent)

  -- Size: Size
  index, size = lseg_turquoise_recovery_gtp_v26_3.size.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_turquoise_recovery_gtp_v26_3.instrument.dissect(buffer, index, packet, parent)

  -- Price Price 8: Price
  index, price_price_8 = lseg_turquoise_recovery_gtp_v26_3.price_price_8.dissect(buffer, index, packet, parent)

  -- Transaction Time: UDT
  index, transaction_time = lseg_turquoise_recovery_gtp_v26_3.transaction_time.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_turquoise_recovery_gtp_v26_3.source_venue.dissect(buffer, index, packet, parent)

  -- Order Book Type: UInt8
  index, order_book_type = lseg_turquoise_recovery_gtp_v26_3.order_book_type.dissect(buffer, index, packet, parent)

  -- Participant: Alpha
  index, participant = lseg_turquoise_recovery_gtp_v26_3.participant.dissect(buffer, index, packet, parent)

  -- Order Type: UInt8
  index, order_type = lseg_turquoise_recovery_gtp_v26_3.order_type.dissect(buffer, index, packet, parent)

  -- Rfq Id: Alpha
  index, rfq_id = lseg_turquoise_recovery_gtp_v26_3.rfq_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Incremental Message
lseg_turquoise_recovery_gtp_v26_3.add_order_incremental_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.add_order_incremental_message, buffer(offset, 0))
    local index = lseg_turquoise_recovery_gtp_v26_3.add_order_incremental_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_turquoise_recovery_gtp_v26_3.add_order_incremental_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_turquoise_recovery_gtp_v26_3.add_order_incremental_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Instrument Status Message: Used to communicate scheduled and unscheduled session changes

lseg_turquoise_recovery_gtp_v26_3.instrument_status_message = {}

-- Size: Instrument Status Message
lseg_turquoise_recovery_gtp_v26_3.instrument_status_message.size =
  lseg_turquoise_recovery_gtp_v26_3.timestamp.size + 
  lseg_turquoise_recovery_gtp_v26_3.instrument.size + 
  lseg_turquoise_recovery_gtp_v26_3.source_venue.size + 
  lseg_turquoise_recovery_gtp_v26_3.trading_status.size + 
  lseg_turquoise_recovery_gtp_v26_3.session_change_reason.size + 
  lseg_turquoise_recovery_gtp_v26_3.new_end_time.size + 
  lseg_turquoise_recovery_gtp_v26_3.order_book_type.size

-- Display: Instrument Status Message
lseg_turquoise_recovery_gtp_v26_3.instrument_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Status Message
lseg_turquoise_recovery_gtp_v26_3.instrument_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_turquoise_recovery_gtp_v26_3.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_turquoise_recovery_gtp_v26_3.instrument.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_turquoise_recovery_gtp_v26_3.source_venue.dissect(buffer, index, packet, parent)

  -- Trading Status: Byte
  index, trading_status = lseg_turquoise_recovery_gtp_v26_3.trading_status.dissect(buffer, index, packet, parent)

  -- Session Change Reason: UInt8
  index, session_change_reason = lseg_turquoise_recovery_gtp_v26_3.session_change_reason.dissect(buffer, index, packet, parent)

  -- New End Time: Time
  index, new_end_time = lseg_turquoise_recovery_gtp_v26_3.new_end_time.dissect(buffer, index, packet, parent)

  -- Order Book Type: UInt8
  index, order_book_type = lseg_turquoise_recovery_gtp_v26_3.order_book_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Status Message
lseg_turquoise_recovery_gtp_v26_3.instrument_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.instrument_status_message, buffer(offset, 0))
    local index = lseg_turquoise_recovery_gtp_v26_3.instrument_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_turquoise_recovery_gtp_v26_3.instrument_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_turquoise_recovery_gtp_v26_3.instrument_status_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Allowed Book Types: Allowed Book Types Flags

lseg_turquoise_recovery_gtp_v26_3.allowed_book_types = {}

-- Size: Allowed Book Types
lseg_turquoise_recovery_gtp_v26_3.allowed_book_types.size = 1

-- Parse: Allowed Book Types
lseg_turquoise_recovery_gtp_v26_3.allowed_book_types.parse = TvbRange.le_uint

-- Display: Allowed Book Types
lseg_turquoise_recovery_gtp_v26_3.allowed_book_types.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Electronic Order Book flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Electronic Order Book"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Allowed Book Types
lseg_turquoise_recovery_gtp_v26_3.allowed_book_types.bits = function(range, value, packet, parent)

  -- Unused 3: 3 Bit
  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.unused_3, range, value)

  -- Electronic Order Book: 1 Bit
  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.electronic_order_book, range, value)

  -- Unused 4: 4 Bit
  tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.unused_4, range, value)
end

-- Dissect: Allowed Book Types
lseg_turquoise_recovery_gtp_v26_3.allowed_book_types.dissect = function(buffer, offset, packet, parent)
  local size = lseg_turquoise_recovery_gtp_v26_3.allowed_book_types.size
  local range = buffer(offset, size)
  local value = lseg_turquoise_recovery_gtp_v26_3.allowed_book_types.parse(range)
  local display = lseg_turquoise_recovery_gtp_v26_3.allowed_book_types.display(range, value, packet, parent)
  local element = tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.allowed_book_types, range, display)

  if show.structs then
    lseg_turquoise_recovery_gtp_v26_3.allowed_book_types.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Instrument Directory Extended Message: Reference data for equity instruments, published on the
-- recovery channel in place of the real time Instrument Directory message

lseg_turquoise_recovery_gtp_v26_3.instrument_directory_extended_message = {}

-- Size: Instrument Directory Extended Message
lseg_turquoise_recovery_gtp_v26_3.instrument_directory_extended_message.size =
  lseg_turquoise_recovery_gtp_v26_3.timestamp.size + 
  lseg_turquoise_recovery_gtp_v26_3.instrument.size + 
  lseg_turquoise_recovery_gtp_v26_3.isin.size + 
  lseg_turquoise_recovery_gtp_v26_3.sedol.size + 
  lseg_turquoise_recovery_gtp_v26_3.allowed_book_types.size + 
  lseg_turquoise_recovery_gtp_v26_3.source_venue.size + 
  lseg_turquoise_recovery_gtp_v26_3.venue_instrument_id.size + 
  lseg_turquoise_recovery_gtp_v26_3.segment.size + 
  lseg_turquoise_recovery_gtp_v26_3.currency.size + 
  lseg_turquoise_recovery_gtp_v26_3.tick_id.size + 
  lseg_turquoise_recovery_gtp_v26_3.previous_days_closing_price.size + 
  lseg_turquoise_recovery_gtp_v26_3.reserved_8.size + 
  lseg_turquoise_recovery_gtp_v26_3.dynamic_circuit_breaker_tolerances.size + 
  lseg_turquoise_recovery_gtp_v26_3.static_circuit_breaker_tolerances.size + 
  lseg_turquoise_recovery_gtp_v26_3.first_reserved_1.size + 
  lseg_turquoise_recovery_gtp_v26_3.second_reserved_1.size + 
  lseg_turquoise_recovery_gtp_v26_3.expiration_date.size + 
  lseg_turquoise_recovery_gtp_v26_3.listing_start_date.size + 
  lseg_turquoise_recovery_gtp_v26_3.listing_end_date.size + 
  lseg_turquoise_recovery_gtp_v26_3.minimum_lot_minimum_execution_size.size + 
  lseg_turquoise_recovery_gtp_v26_3.last_price_in_preceding_session.size + 
  lseg_turquoise_recovery_gtp_v26_3.last_price_in_preceding_session_date.size + 
  lseg_turquoise_recovery_gtp_v26_3.third_reserved_1.size + 
  lseg_turquoise_recovery_gtp_v26_3.second_reserved_8.size + 
  lseg_turquoise_recovery_gtp_v26_3.third_reserved_8.size + 
  lseg_turquoise_recovery_gtp_v26_3.ex_marker_code.size + 
  lseg_turquoise_recovery_gtp_v26_3.security_type.size + 
  lseg_turquoise_recovery_gtp_v26_3.country_of_register.size + 
  lseg_turquoise_recovery_gtp_v26_3.exchange_market_size.size + 
  lseg_turquoise_recovery_gtp_v26_3.minimum_peak_size_multiplier.size + 
  lseg_turquoise_recovery_gtp_v26_3.security_maximum_spread.size + 
  lseg_turquoise_recovery_gtp_v26_3.clearing_type.size + 
  lseg_turquoise_recovery_gtp_v26_3.strike_price.size + 
  lseg_turquoise_recovery_gtp_v26_3.security_exchange.size + 
  lseg_turquoise_recovery_gtp_v26_3.reserved_12.size + 
  lseg_turquoise_recovery_gtp_v26_3.fourth_reserved_1.size + 
  lseg_turquoise_recovery_gtp_v26_3.fourth_reserved_8.size + 
  lseg_turquoise_recovery_gtp_v26_3.fifth_reserved_8.size + 
  lseg_turquoise_recovery_gtp_v26_3.partition_id.size + 
  lseg_turquoise_recovery_gtp_v26_3.sixth_reserved_8.size + 
  lseg_turquoise_recovery_gtp_v26_3.seventh_reserved_8.size + 
  lseg_turquoise_recovery_gtp_v26_3.reserved_4.size + 
  lseg_turquoise_recovery_gtp_v26_3.reserved_2.size + 
  lseg_turquoise_recovery_gtp_v26_3.symbol.size + 
  lseg_turquoise_recovery_gtp_v26_3.description.size

-- Display: Instrument Directory Extended Message
lseg_turquoise_recovery_gtp_v26_3.instrument_directory_extended_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Directory Extended Message
lseg_turquoise_recovery_gtp_v26_3.instrument_directory_extended_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_turquoise_recovery_gtp_v26_3.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_turquoise_recovery_gtp_v26_3.instrument.dissect(buffer, index, packet, parent)

  -- Isin: Alpha
  index, isin = lseg_turquoise_recovery_gtp_v26_3.isin.dissect(buffer, index, packet, parent)

  -- Sedol: Alpha
  index, sedol = lseg_turquoise_recovery_gtp_v26_3.sedol.dissect(buffer, index, packet, parent)

  -- Allowed Book Types: Struct of 3 fields
  index, allowed_book_types = lseg_turquoise_recovery_gtp_v26_3.allowed_book_types.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_turquoise_recovery_gtp_v26_3.source_venue.dissect(buffer, index, packet, parent)

  -- Venue Instrument Id: Alpha
  index, venue_instrument_id = lseg_turquoise_recovery_gtp_v26_3.venue_instrument_id.dissect(buffer, index, packet, parent)

  -- Segment: Alpha
  index, segment = lseg_turquoise_recovery_gtp_v26_3.segment.dissect(buffer, index, packet, parent)

  -- Currency: Alpha
  index, currency = lseg_turquoise_recovery_gtp_v26_3.currency.dissect(buffer, index, packet, parent)

  -- Tick Id: Alpha
  index, tick_id = lseg_turquoise_recovery_gtp_v26_3.tick_id.dissect(buffer, index, packet, parent)

  -- Previous Days Closing Price: Price
  index, previous_days_closing_price = lseg_turquoise_recovery_gtp_v26_3.previous_days_closing_price.dissect(buffer, index, packet, parent)

  -- Reserved 8: Price
  if show.padding then
    index, reserved_8 = lseg_turquoise_recovery_gtp_v26_3.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_recovery_gtp_v26_3.reserved_8.size
  end

  -- Dynamic Circuit Breaker Tolerances: Price
  index, dynamic_circuit_breaker_tolerances = lseg_turquoise_recovery_gtp_v26_3.dynamic_circuit_breaker_tolerances.dissect(buffer, index, packet, parent)

  -- Static Circuit Breaker Tolerances: Price
  index, static_circuit_breaker_tolerances = lseg_turquoise_recovery_gtp_v26_3.static_circuit_breaker_tolerances.dissect(buffer, index, packet, parent)

  -- First Reserved 1: UInt8
  if show.padding then
    index, first_reserved_1 = lseg_turquoise_recovery_gtp_v26_3.first_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_recovery_gtp_v26_3.first_reserved_1.size
  end

  -- Second Reserved 1: UInt8
  if show.padding then
    index, second_reserved_1 = lseg_turquoise_recovery_gtp_v26_3.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_recovery_gtp_v26_3.second_reserved_1.size
  end

  -- Expiration Date: Date
  index, expiration_date = lseg_turquoise_recovery_gtp_v26_3.expiration_date.dissect(buffer, index, packet, parent)

  -- Listing Start Date: Date
  index, listing_start_date = lseg_turquoise_recovery_gtp_v26_3.listing_start_date.dissect(buffer, index, packet, parent)

  -- Listing End Date: Date
  index, listing_end_date = lseg_turquoise_recovery_gtp_v26_3.listing_end_date.dissect(buffer, index, packet, parent)

  -- Minimum Lot Minimum Execution Size: Size
  index, minimum_lot_minimum_execution_size = lseg_turquoise_recovery_gtp_v26_3.minimum_lot_minimum_execution_size.dissect(buffer, index, packet, parent)

  -- Last Price In Preceding Session: Price
  index, last_price_in_preceding_session = lseg_turquoise_recovery_gtp_v26_3.last_price_in_preceding_session.dissect(buffer, index, packet, parent)

  -- Last Price In Preceding Session Date: Date
  index, last_price_in_preceding_session_date = lseg_turquoise_recovery_gtp_v26_3.last_price_in_preceding_session_date.dissect(buffer, index, packet, parent)

  -- Third Reserved 1: UInt8
  if show.padding then
    index, third_reserved_1 = lseg_turquoise_recovery_gtp_v26_3.third_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_recovery_gtp_v26_3.third_reserved_1.size
  end

  -- Second Reserved 8: Price
  if show.padding then
    index, second_reserved_8 = lseg_turquoise_recovery_gtp_v26_3.second_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_recovery_gtp_v26_3.second_reserved_8.size
  end

  -- Third Reserved 8: Price
  if show.padding then
    index, third_reserved_8 = lseg_turquoise_recovery_gtp_v26_3.third_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_recovery_gtp_v26_3.third_reserved_8.size
  end

  -- Ex Marker Code: Alpha
  index, ex_marker_code = lseg_turquoise_recovery_gtp_v26_3.ex_marker_code.dissect(buffer, index, packet, parent)

  -- Security Type: UInt8
  index, security_type = lseg_turquoise_recovery_gtp_v26_3.security_type.dissect(buffer, index, packet, parent)

  -- Country Of Register: Alpha
  index, country_of_register = lseg_turquoise_recovery_gtp_v26_3.country_of_register.dissect(buffer, index, packet, parent)

  -- Exchange Market Size: UInt64
  index, exchange_market_size = lseg_turquoise_recovery_gtp_v26_3.exchange_market_size.dissect(buffer, index, packet, parent)

  -- Minimum Peak Size Multiplier: Size
  index, minimum_peak_size_multiplier = lseg_turquoise_recovery_gtp_v26_3.minimum_peak_size_multiplier.dissect(buffer, index, packet, parent)

  -- Security Maximum Spread: Price
  index, security_maximum_spread = lseg_turquoise_recovery_gtp_v26_3.security_maximum_spread.dissect(buffer, index, packet, parent)

  -- Clearing Type: UInt8
  index, clearing_type = lseg_turquoise_recovery_gtp_v26_3.clearing_type.dissect(buffer, index, packet, parent)

  -- Strike Price: Price
  index, strike_price = lseg_turquoise_recovery_gtp_v26_3.strike_price.dissect(buffer, index, packet, parent)

  -- Security Exchange: Alpha
  index, security_exchange = lseg_turquoise_recovery_gtp_v26_3.security_exchange.dissect(buffer, index, packet, parent)

  -- Reserved 12: Alpha
  if show.padding then
    index, reserved_12 = lseg_turquoise_recovery_gtp_v26_3.reserved_12.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_recovery_gtp_v26_3.reserved_12.size
  end

  -- Fourth Reserved 1: UInt8
  if show.padding then
    index, fourth_reserved_1 = lseg_turquoise_recovery_gtp_v26_3.fourth_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_recovery_gtp_v26_3.fourth_reserved_1.size
  end

  -- Fourth Reserved 8: Price
  if show.padding then
    index, fourth_reserved_8 = lseg_turquoise_recovery_gtp_v26_3.fourth_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_recovery_gtp_v26_3.fourth_reserved_8.size
  end

  -- Fifth Reserved 8: Price
  if show.padding then
    index, fifth_reserved_8 = lseg_turquoise_recovery_gtp_v26_3.fifth_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_recovery_gtp_v26_3.fifth_reserved_8.size
  end

  -- Partition Id: Byte
  index, partition_id = lseg_turquoise_recovery_gtp_v26_3.partition_id.dissect(buffer, index, packet, parent)

  -- Sixth Reserved 8: Price
  if show.padding then
    index, sixth_reserved_8 = lseg_turquoise_recovery_gtp_v26_3.sixth_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_recovery_gtp_v26_3.sixth_reserved_8.size
  end

  -- Seventh Reserved 8: Price
  if show.padding then
    index, seventh_reserved_8 = lseg_turquoise_recovery_gtp_v26_3.seventh_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_recovery_gtp_v26_3.seventh_reserved_8.size
  end

  -- Reserved 4: UInt32
  if show.padding then
    index, reserved_4 = lseg_turquoise_recovery_gtp_v26_3.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_recovery_gtp_v26_3.reserved_4.size
  end

  -- Reserved 2: UInt16
  if show.padding then
    index, reserved_2 = lseg_turquoise_recovery_gtp_v26_3.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_recovery_gtp_v26_3.reserved_2.size
  end

  -- Symbol: Alpha
  index, symbol = lseg_turquoise_recovery_gtp_v26_3.symbol.dissect(buffer, index, packet, parent)

  -- Description: Alpha
  index, description = lseg_turquoise_recovery_gtp_v26_3.description.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Directory Extended Message
lseg_turquoise_recovery_gtp_v26_3.instrument_directory_extended_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.instrument_directory_extended_message, buffer(offset, 0))
    local index = lseg_turquoise_recovery_gtp_v26_3.instrument_directory_extended_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_turquoise_recovery_gtp_v26_3.instrument_directory_extended_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_turquoise_recovery_gtp_v26_3.instrument_directory_extended_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- System Event Message: Sent to indicate the start and end of the day.

lseg_turquoise_recovery_gtp_v26_3.system_event_message = {}

-- Size: System Event Message
lseg_turquoise_recovery_gtp_v26_3.system_event_message.size =
  lseg_turquoise_recovery_gtp_v26_3.timestamp.size + 
  lseg_turquoise_recovery_gtp_v26_3.event_code.size + 
  lseg_turquoise_recovery_gtp_v26_3.source_venue.size

-- Display: System Event Message
lseg_turquoise_recovery_gtp_v26_3.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
lseg_turquoise_recovery_gtp_v26_3.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_turquoise_recovery_gtp_v26_3.timestamp.dissect(buffer, index, packet, parent)

  -- Event Code: Byte
  index, event_code = lseg_turquoise_recovery_gtp_v26_3.event_code.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_turquoise_recovery_gtp_v26_3.source_venue.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
lseg_turquoise_recovery_gtp_v26_3.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.system_event_message, buffer(offset, 0))
    local index = lseg_turquoise_recovery_gtp_v26_3.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_turquoise_recovery_gtp_v26_3.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_turquoise_recovery_gtp_v26_3.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Replay And Recovery Complete Message: Used by the server to indicate the successful completion of
-- servicing a message replay or a recovery request.

lseg_turquoise_recovery_gtp_v26_3.replay_and_recovery_complete_message = {}

-- Size: Replay And Recovery Complete Message
lseg_turquoise_recovery_gtp_v26_3.replay_and_recovery_complete_message.size =
  lseg_turquoise_recovery_gtp_v26_3.request_id.size + 
  lseg_turquoise_recovery_gtp_v26_3.trading_status.size

-- Display: Replay And Recovery Complete Message
lseg_turquoise_recovery_gtp_v26_3.replay_and_recovery_complete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replay And Recovery Complete Message
lseg_turquoise_recovery_gtp_v26_3.replay_and_recovery_complete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Request Id: UInt32
  index, request_id = lseg_turquoise_recovery_gtp_v26_3.request_id.dissect(buffer, index, packet, parent)

  -- Trading Status: Byte
  index, trading_status = lseg_turquoise_recovery_gtp_v26_3.trading_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replay And Recovery Complete Message
lseg_turquoise_recovery_gtp_v26_3.replay_and_recovery_complete_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.replay_and_recovery_complete_message, buffer(offset, 0))
    local index = lseg_turquoise_recovery_gtp_v26_3.replay_and_recovery_complete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_turquoise_recovery_gtp_v26_3.replay_and_recovery_complete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_turquoise_recovery_gtp_v26_3.replay_and_recovery_complete_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Recovery Response Message: Used by the server to respond to a snapshot request on the recovery
-- channel.

lseg_turquoise_recovery_gtp_v26_3.recovery_response_message = {}

-- Size: Recovery Response Message
lseg_turquoise_recovery_gtp_v26_3.recovery_response_message.size =
  lseg_turquoise_recovery_gtp_v26_3.sequence_number.size + 
  lseg_turquoise_recovery_gtp_v26_3.count.size + 
  lseg_turquoise_recovery_gtp_v26_3.recovery_status.size + 
  lseg_turquoise_recovery_gtp_v26_3.request_id.size

-- Display: Recovery Response Message
lseg_turquoise_recovery_gtp_v26_3.recovery_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Recovery Response Message
lseg_turquoise_recovery_gtp_v26_3.recovery_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: UInt32
  index, sequence_number = lseg_turquoise_recovery_gtp_v26_3.sequence_number.dissect(buffer, index, packet, parent)

  -- Count: UInt32
  index, count = lseg_turquoise_recovery_gtp_v26_3.count.dissect(buffer, index, packet, parent)

  -- Recovery Status: Byte
  index, recovery_status = lseg_turquoise_recovery_gtp_v26_3.recovery_status.dissect(buffer, index, packet, parent)

  -- Request Id: UInt32
  index, request_id = lseg_turquoise_recovery_gtp_v26_3.request_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Recovery Response Message
lseg_turquoise_recovery_gtp_v26_3.recovery_response_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.recovery_response_message, buffer(offset, 0))
    local index = lseg_turquoise_recovery_gtp_v26_3.recovery_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_turquoise_recovery_gtp_v26_3.recovery_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_turquoise_recovery_gtp_v26_3.recovery_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Login Response Message: Used by the server to accept or reject a login request to the replay or
-- recovery channel.

lseg_turquoise_recovery_gtp_v26_3.login_response_message = {}

-- Size: Login Response Message
lseg_turquoise_recovery_gtp_v26_3.login_response_message.size =
  lseg_turquoise_recovery_gtp_v26_3.login_status.size

-- Display: Login Response Message
lseg_turquoise_recovery_gtp_v26_3.login_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Response Message
lseg_turquoise_recovery_gtp_v26_3.login_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Login Status: Byte
  index, login_status = lseg_turquoise_recovery_gtp_v26_3.login_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Response Message
lseg_turquoise_recovery_gtp_v26_3.login_response_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.login_response_message, buffer(offset, 0))
    local index = lseg_turquoise_recovery_gtp_v26_3.login_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_turquoise_recovery_gtp_v26_3.login_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_turquoise_recovery_gtp_v26_3.login_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Recovery Request Message: Used by the client to request data on the recovery channel.

lseg_turquoise_recovery_gtp_v26_3.recovery_request_message = {}

-- Size: Recovery Request Message
lseg_turquoise_recovery_gtp_v26_3.recovery_request_message.size =
  lseg_turquoise_recovery_gtp_v26_3.request_level.size + 
  lseg_turquoise_recovery_gtp_v26_3.instrument.size + 
  lseg_turquoise_recovery_gtp_v26_3.group_id.size + 
  lseg_turquoise_recovery_gtp_v26_3.request_order_book_type.size + 
  lseg_turquoise_recovery_gtp_v26_3.source_venue.size + 
  lseg_turquoise_recovery_gtp_v26_3.recovery_type.size + 
  lseg_turquoise_recovery_gtp_v26_3.sequence_number.size + 
  lseg_turquoise_recovery_gtp_v26_3.request_id.size

-- Display: Recovery Request Message
lseg_turquoise_recovery_gtp_v26_3.recovery_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Recovery Request Message
lseg_turquoise_recovery_gtp_v26_3.recovery_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Request Level: UInt8
  index, request_level = lseg_turquoise_recovery_gtp_v26_3.request_level.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_turquoise_recovery_gtp_v26_3.instrument.dissect(buffer, index, packet, parent)

  -- Group Id: Alpha
  index, group_id = lseg_turquoise_recovery_gtp_v26_3.group_id.dissect(buffer, index, packet, parent)

  -- Request Order Book Type: UInt8
  index, request_order_book_type = lseg_turquoise_recovery_gtp_v26_3.request_order_book_type.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_turquoise_recovery_gtp_v26_3.source_venue.dissect(buffer, index, packet, parent)

  -- Recovery Type: UInt8
  index, recovery_type = lseg_turquoise_recovery_gtp_v26_3.recovery_type.dissect(buffer, index, packet, parent)

  -- Sequence Number: UInt32
  index, sequence_number = lseg_turquoise_recovery_gtp_v26_3.sequence_number.dissect(buffer, index, packet, parent)

  -- Request Id: UInt32
  index, request_id = lseg_turquoise_recovery_gtp_v26_3.request_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Recovery Request Message
lseg_turquoise_recovery_gtp_v26_3.recovery_request_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.recovery_request_message, buffer(offset, 0))
    local index = lseg_turquoise_recovery_gtp_v26_3.recovery_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_turquoise_recovery_gtp_v26_3.recovery_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_turquoise_recovery_gtp_v26_3.recovery_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Login Request Message: Used by the client to log in to the replay or recovery channel.

lseg_turquoise_recovery_gtp_v26_3.login_request_message = {}

-- Size: Login Request Message
lseg_turquoise_recovery_gtp_v26_3.login_request_message.size =
  lseg_turquoise_recovery_gtp_v26_3.username.size

-- Display: Login Request Message
lseg_turquoise_recovery_gtp_v26_3.login_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Message
lseg_turquoise_recovery_gtp_v26_3.login_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: Alpha
  index, username = lseg_turquoise_recovery_gtp_v26_3.username.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Message
lseg_turquoise_recovery_gtp_v26_3.login_request_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.login_request_message, buffer(offset, 0))
    local index = lseg_turquoise_recovery_gtp_v26_3.login_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_turquoise_recovery_gtp_v26_3.login_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_turquoise_recovery_gtp_v26_3.login_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Payload: Branch

lseg_turquoise_recovery_gtp_v26_3.payload = {}

-- Dissect: Payload
lseg_turquoise_recovery_gtp_v26_3.payload.dissect = function(buffer, offset, packet, parent, message_type)
  -- Dissect Login Request Message
  if message_type == 0x01 then
    return lseg_turquoise_recovery_gtp_v26_3.login_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Recovery Request Message
  if message_type == 0x81 then
    return lseg_turquoise_recovery_gtp_v26_3.recovery_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Login Response Message
  if message_type == 0x02 then
    return lseg_turquoise_recovery_gtp_v26_3.login_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Recovery Response Message
  if message_type == 0x82 then
    return lseg_turquoise_recovery_gtp_v26_3.recovery_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Replay And Recovery Complete Message
  if message_type == 0x83 then
    return lseg_turquoise_recovery_gtp_v26_3.replay_and_recovery_complete_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect System Event Message
  if message_type == 0x53 then
    return lseg_turquoise_recovery_gtp_v26_3.system_event_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Instrument Directory Extended Message
  if message_type == 0x52 then
    return lseg_turquoise_recovery_gtp_v26_3.instrument_directory_extended_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Instrument Status Message
  if message_type == 0x48 then
    return lseg_turquoise_recovery_gtp_v26_3.instrument_status_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Add Order Incremental Message
  if message_type == 0x46 then
    return lseg_turquoise_recovery_gtp_v26_3.add_order_incremental_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Top Of Book Message
  if message_type == 0x69 then
    return lseg_turquoise_recovery_gtp_v26_3.top_of_book_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Book Clear Message
  if message_type == 0x79 then
    return lseg_turquoise_recovery_gtp_v26_3.order_book_clear_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Message
  if message_type == 0x50 then
    return lseg_turquoise_recovery_gtp_v26_3.trade_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Cross Message
  if message_type == 0x71 then
    return lseg_turquoise_recovery_gtp_v26_3.trade_cross_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Statistics Snapshot Message
  if message_type == 0x6B then
    return lseg_turquoise_recovery_gtp_v26_3.statistics_snapshot_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Mifid Ii Trade Message
  if message_type == 0x51 then
    return lseg_turquoise_recovery_gtp_v26_3.mifid_ii_trade_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Mifid Ii Trade Cross Message
  if message_type == 0x56 then
    return lseg_turquoise_recovery_gtp_v26_3.mifid_ii_trade_cross_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Mifid Ii Order Book Update Message
  if message_type == 0x62 then
    return lseg_turquoise_recovery_gtp_v26_3.mifid_ii_order_book_update_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Message Header: Gtp Tcp Message Header

lseg_turquoise_recovery_gtp_v26_3.message_header = {}

-- Size: Message Header
lseg_turquoise_recovery_gtp_v26_3.message_header.size =
  lseg_turquoise_recovery_gtp_v26_3.message_length.size + 
  lseg_turquoise_recovery_gtp_v26_3.message_type.size

-- Display: Message Header
lseg_turquoise_recovery_gtp_v26_3.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
lseg_turquoise_recovery_gtp_v26_3.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = lseg_turquoise_recovery_gtp_v26_3.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 17 values
  index, message_type = lseg_turquoise_recovery_gtp_v26_3.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
lseg_turquoise_recovery_gtp_v26_3.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.message_header, buffer(offset, 0))
    local index = lseg_turquoise_recovery_gtp_v26_3.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_turquoise_recovery_gtp_v26_3.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_turquoise_recovery_gtp_v26_3.message_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message: Gtp Tcp Message

lseg_turquoise_recovery_gtp_v26_3.message = {}

-- Display: Message
lseg_turquoise_recovery_gtp_v26_3.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
lseg_turquoise_recovery_gtp_v26_3.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = lseg_turquoise_recovery_gtp_v26_3.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):uint()

  -- Payload: Runtime Type with 17 branches
  index = lseg_turquoise_recovery_gtp_v26_3.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
lseg_turquoise_recovery_gtp_v26_3.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(lseg_turquoise_recovery_gtp_v26_3.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_lseg_turquoise_recovery_gtp_v26_3.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_lseg_turquoise_recovery_gtp_v26_3.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = lseg_turquoise_recovery_gtp_v26_3.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(lseg_turquoise_recovery_gtp_v26_3.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_lseg_turquoise_recovery_gtp_v26_3.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_lseg_turquoise_recovery_gtp_v26_3.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-----------------------------------------------------------------------
-- Unit Header: Gtp Tcp Unit Header

lseg_turquoise_recovery_gtp_v26_3.unit_header = {}

-- Size: Unit Header
lseg_turquoise_recovery_gtp_v26_3.unit_header.size =
  lseg_turquoise_recovery_gtp_v26_3.length.size + 
  lseg_turquoise_recovery_gtp_v26_3.message_count.size + 
  lseg_turquoise_recovery_gtp_v26_3.market_data_group.size + 
  lseg_turquoise_recovery_gtp_v26_3.sequence_number.size

-- Display: Unit Header
lseg_turquoise_recovery_gtp_v26_3.unit_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unit Header
lseg_turquoise_recovery_gtp_v26_3.unit_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Length: 2 Byte Unsigned Fixed Width Integer
  index, length = lseg_turquoise_recovery_gtp_v26_3.length.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = lseg_turquoise_recovery_gtp_v26_3.message_count.dissect(buffer, index, packet, parent)

  -- Market Data Group: 1 Byte Ascii String
  index, market_data_group = lseg_turquoise_recovery_gtp_v26_3.market_data_group.dissect(buffer, index, packet, parent)

  -- Sequence Number: UInt32
  index, sequence_number = lseg_turquoise_recovery_gtp_v26_3.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Unit Header
lseg_turquoise_recovery_gtp_v26_3.unit_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.unit_header, buffer(offset, 0))
    local index = lseg_turquoise_recovery_gtp_v26_3.unit_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_turquoise_recovery_gtp_v26_3.unit_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_turquoise_recovery_gtp_v26_3.unit_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Tcp Unit: One unit on the tcp stream: the unit header and its payload messages

lseg_turquoise_recovery_gtp_v26_3.tcp_unit = {}

-- Display: Tcp Unit
lseg_turquoise_recovery_gtp_v26_3.tcp_unit.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Tcp Unit
lseg_turquoise_recovery_gtp_v26_3.tcp_unit.fields = function(buffer, offset, packet, parent, size_of_tcp_unit)
  local index = offset

  -- Unit Header: Struct of 4 fields
  index, unit_header = lseg_turquoise_recovery_gtp_v26_3.unit_header.dissect(buffer, index, packet, parent)

  -- Dependency for Message
  local end_of_payload = offset + size_of_tcp_unit

  -- Message: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload and message_index < message_count do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 2 > end_of_payload then
      parent:add_proto_expert_info(omi_lseg_turquoise_recovery_gtp_v26_3.experts.undecoded, "Message Length runs past the end of the payload")
      break
    end

    -- Dependency element: Message Length
    local message_length = buffer(index, 2):le_uint()

    -- Stop where the size cannot hold what it is read from
    if message_length < 3 then
      parent:add_proto_expert_info(omi_lseg_turquoise_recovery_gtp_v26_3.experts.message_length_too_small, "Message of "..message_length.." bytes ends inside its Message Header")
      break
    end

    -- Runtime Size Of: Message
    index, message = lseg_turquoise_recovery_gtp_v26_3.message.dissect(buffer, index, packet, parent, message_length, message_index)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  -- Bytes the count leaves are no entry it states
  if message_index >= message_count and index < end_of_payload then
    parent:add_proto_expert_info(omi_lseg_turquoise_recovery_gtp_v26_3.experts.uncounted, "Bytes remain past the "..message_count.." Message the count states")
  end

  return index
end

-- Dissect: Tcp Unit
lseg_turquoise_recovery_gtp_v26_3.tcp_unit.dissect = function(buffer, offset, packet, parent, size_of_tcp_unit)
  local index = offset + size_of_tcp_unit

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3.fields.tcp_unit, buffer(offset, 0))
    local decoded, failure = pcall(lseg_turquoise_recovery_gtp_v26_3.tcp_unit.fields, bounded, offset, packet, parent, size_of_tcp_unit)
    if not decoded then
      undecoded(failure, parent, omi_lseg_turquoise_recovery_gtp_v26_3.experts.undecoded, "Tcp Unit does not decode within its "..size_of_tcp_unit.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_lseg_turquoise_recovery_gtp_v26_3.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Tcp Unit reads "..(failure - offset).." of its "..size_of_tcp_unit.." bytes")
    end
    tree.set_len(parent, size_of_tcp_unit)
    local display = lseg_turquoise_recovery_gtp_v26_3.tcp_unit.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(lseg_turquoise_recovery_gtp_v26_3.tcp_unit.fields, bounded, offset, packet, parent, size_of_tcp_unit)
    if not decoded then
      undecoded(failure, parent, omi_lseg_turquoise_recovery_gtp_v26_3.experts.undecoded, "Tcp Unit does not decode within its "..size_of_tcp_unit.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_lseg_turquoise_recovery_gtp_v26_3.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Tcp Unit reads "..(failure - offset).." of its "..size_of_tcp_unit.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Tcp Unit
local tcp_unit_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < lseg_turquoise_recovery_gtp_v26_3.unit_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index, 2):le_uint()

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-----------------------------------------------------------------------
-- Packet: Gtp Tcp Packet

lseg_turquoise_recovery_gtp_v26_3.packet = {}

-- Verify required size of Tcp packet
lseg_turquoise_recovery_gtp_v26_3.packet.requiredsize = function(buffer)
  return buffer:len() >= lseg_turquoise_recovery_gtp_v26_3.unit_header.size
end

-- Dissect Packet
lseg_turquoise_recovery_gtp_v26_3.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Tcp Unit
  local end_of_payload = buffer:len()

  -- Tcp Unit: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_tcp_unit = tcp_unit_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_tcp_unit < 8 then
      parent:add_proto_expert_info(omi_lseg_turquoise_recovery_gtp_v26_3.experts.length_too_small, "Tcp Unit of "..size_of_tcp_unit.." bytes ends inside its Unit Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_tcp_unit):tvb()
      index = lseg_turquoise_recovery_gtp_v26_3.tcp_unit.dissect(frame, index, packet, parent, size_of_tcp_unit)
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
function omi_lseg_turquoise_recovery_gtp_v26_3.init()
end

-- Dissector for Lseg Turquoise Recovery Gtp 26.3
function omi_lseg_turquoise_recovery_gtp_v26_3.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_lseg_turquoise_recovery_gtp_v26_3.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_lseg_turquoise_recovery_gtp_v26_3, buffer(), omi_lseg_turquoise_recovery_gtp_v26_3.description, "("..buffer:len().." Bytes)")
  return lseg_turquoise_recovery_gtp_v26_3.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
lseg_turquoise_recovery_gtp_v26_3.packet.fingerprint = function(buffer)
  if buffer:len() < 11 then
    return false
  end

  local message_type = buffer(10, 1):uint()

  -- Login Request Message
  if message_type == 0x01 then
    return true
  end

  -- Recovery Request Message
  if message_type == 0x81 then
    return true
  end

  -- Login Response Message
  if message_type == 0x02 then
    return true
  end

  -- Recovery Response Message
  if message_type == 0x82 then
    return true
  end

  -- Replay And Recovery Complete Message
  if message_type == 0x83 then
    return true
  end

  -- System Event Message
  if message_type == 0x53 then
    return true
  end

  -- Instrument Directory Extended Message
  if message_type == 0x52 then
    return true
  end

  -- Instrument Status Message
  if message_type == 0x48 then
    return true
  end

  -- Add Order Incremental Message
  if message_type == 0x46 then
    return true
  end

  -- Top Of Book Message
  if message_type == 0x69 then
    return true
  end

  -- Order Book Clear Message
  if message_type == 0x79 then
    return true
  end

  -- Trade Message
  if message_type == 0x50 then
    return true
  end

  -- Trade Cross Message
  if message_type == 0x71 then
    return true
  end

  -- Statistics Snapshot Message
  if message_type == 0x6B then
    return true
  end

  -- Mifid Ii Trade Message
  if message_type == 0x51 then
    return true
  end

  -- Mifid Ii Trade Cross Message
  if message_type == 0x56 then
    return true
  end

  -- Mifid Ii Order Book Update Message
  if message_type == 0x62 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Lseg Turquoise Recovery Gtp 26.3 (Tcp)
local function omi_lseg_turquoise_recovery_gtp_v26_3_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not lseg_turquoise_recovery_gtp_v26_3.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp packet message dispatch
  if not lseg_turquoise_recovery_gtp_v26_3.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_lseg_turquoise_recovery_gtp_v26_3
  omi_lseg_turquoise_recovery_gtp_v26_3.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Lseg Turquoise Recovery Gtp 26.3
omi_lseg_turquoise_recovery_gtp_v26_3:register_heuristic("tcp", omi_lseg_turquoise_recovery_gtp_v26_3_tcp_heuristic)

-- Register Lseg Turquoise Recovery Gtp 26.3 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_lseg_turquoise_recovery_gtp_v26_3)
