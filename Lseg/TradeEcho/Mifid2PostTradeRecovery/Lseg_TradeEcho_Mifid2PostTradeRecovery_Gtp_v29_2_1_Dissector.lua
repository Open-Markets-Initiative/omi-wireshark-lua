-----------------------------------------------------------------------
-- Lseg TradeEcho Mifid2PostTradeRecovery Gtp v29.2.1 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: London Stock Exchange
--   Version: 29.2.1
--   Publication: Tuesday, December 1, 2026
--   Model: Lseg.TradeEcho.Mifid2PostTradeRecovery.Gtp.v29.2.1
--   Specification: gtp-002-technical-guide-tradecho-mifid-ii-post-trade-reporting-issue-29-2-1.pdf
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

-- Lseg TradeEcho Mifid2PostTradeRecovery Gtp 29.2.1 Protocol
local omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1 = Proto("Omi.Lseg.TradeEcho.Mifid2PostTradeRecovery.Gtp.v29.2.1", "Lseg TradeEcho Mifid2PostTradeRecovery Gtp 29.2.1")

-- Protocol table
local lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Lseg TradeEcho Mifid2PostTradeRecovery Gtp 29.2.1 Fields
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.agency_cross_indicator = ProtoField.new("Agency Cross Indicator", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.agencycrossindicator", ftypes.STRING, nil, nil, nil, "Agency cross indicator short code.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.algo_transaction_flag = ProtoField.new("Algo Transaction Flag", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.algotransactionflag", ftypes.STRING, nil, nil, nil, "ALGO when the trade is an algorithmic trade.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.algorithmic_indicator = ProtoField.new("Algorithmic Indicator", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.algorithmicindicator", ftypes.STRING, nil, nil, nil, "Algorithmic indicator short code.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.allowed_book_types = ProtoField.new("Allowed Book Types", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.allowedbooktypes", ftypes.STRING, nil, nil, nil, "Defines the order-book types that are allowed for the instrument")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.amendment_flag = ProtoField.new("Amendment Flag", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.amendmentflag", ftypes.STRING, nil, nil, nil, "AMND when the trade is an amendment.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.apa_received_date_and_time_utc = ProtoField.new("Apa Received Date And Time", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.apareceiveddateandtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date and time when the transaction was received by an APA.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.apa_received_date_and_time = ProtoField.new("Apa Received Date And Time", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.apareceiveddateandtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date and time when the transaction was received by an APA.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.asset_class = ProtoField.new("Asset Class", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.assetclass", ftypes.STRING, nil, nil, nil, "Indicates the asset class referenced by the OTC derivative. Blank if not applicable.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.auction_type = ProtoField.new("Auction Type", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.auctiontype", ftypes.STRING, nil, nil, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.average_daily_turnover_adt = ProtoField.new("Average Daily Turnover Adt", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.averagedailyturnoveradt", ftypes.DOUBLE, nil, nil, nil, "Average Daily Turnover as reported by the Source Venue.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.benchmark_transaction_flag = ProtoField.new("Benchmark Transaction Flag", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.benchmarktransactionflag", ftypes.STRING, nil, nil, nil, "BENC when the trade is a benchmark trade.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.best_closing_ask_price = ProtoField.new("Best Closing Ask Price", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.bestclosingaskprice", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.best_closing_ask_size = ProtoField.new("Best Closing Ask Size", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.bestclosingasksize", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.best_closing_bid_price = ProtoField.new("Best Closing Bid Price", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.bestclosingbidprice", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.best_closing_bid_size = ProtoField.new("Best Closing Bid Size", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.bestclosingbidsize", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.cancellation_flag = ProtoField.new("Cancellation Flag", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.cancellationflag", ftypes.STRING, nil, nil, nil, "CANC when the trade is a cancellation.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.closing_price_indicator = ProtoField.new("Closing Price Indicator", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.closingpriceindicator", ftypes.STRING, nil, nil, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.contingent_transaction_flag = ProtoField.new("Contingent Transaction Flag", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.contingenttransactionflag", ftypes.STRING, nil, nil, nil, "CONT when the trade is a contingent trade.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.contractual_term = ProtoField.new("Contractual Term", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.contractualterm", ftypes.STRING, nil, nil, nil, "Indicates the contractual term of an OTC interest rate swap as one of the full whole year term. Blank if not applicable.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.count = ProtoField.new("Count", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.count", ftypes.UINT32, nil, nil, nil, "Number of messages to follow, not including any Replay and Recovery Complete messages. This will be zero if Status is not 'A'.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.currency = ProtoField.new("Currency", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.currency", ftypes.STRING, nil, nil, nil, "Currency Code as per ISO 4217. For additional currencies supported refer to the Additional Field Values section of this document.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.da_full_details_flag = ProtoField.new("Da Full Details Flag", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.dafulldetailsflag", ftypes.STRING, nil, nil, nil, "FULA for full details of an earlier daily aggregated trade.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.daily_aggregated_transaction_flag = ProtoField.new("Daily Aggregated Transaction Flag", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.dailyaggregatedtransactionflag", ftypes.STRING, nil, nil, nil, "DATF when the trade is a daily aggregated trade.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.deferral_enrichment_type = ProtoField.new("Deferral Enrichment Type", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.deferralenrichmenttype", ftypes.STRING, nil, nil, nil, "Deferral or enrichment type short code.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.delivery_type = ProtoField.new("Delivery Type", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.deliverytype", ftypes.STRING, nil, nil, nil, "Indicates whether an OTC interest rate swap is deliverable (physical) or non-deliverable (cash). Blank if not applicable.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.duplicative_indicator = ProtoField.new("Duplicative Indicator", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.duplicativeindicator", ftypes.STRING, nil, nil, nil, "Duplicative indicator short code.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.dynamic_circuit_breaker_tolerances = ProtoField.new("Dynamic Circuit Breaker Tolerances", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.dynamiccircuitbreakertolerances", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.dynamic_reference_price = ProtoField.new("Dynamic Reference Price", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.dynamicreferenceprice", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.effective_date_of_the_contract = ProtoField.new("Effective Date Of The Contract", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.effectivedateofthecontract", ftypes.STRING, nil, nil, nil, "Start date of the contract. Blank if not applicable.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.effective_date_offset = ProtoField.new("Effective Date Offset", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.effectivedateoffset", ftypes.STRING, nil, nil, nil, "Indicates whether an OTC interest rate swap is spot (usually two business days after conclusion) or forward starting (any other agreed starting date). Blank if not applicable.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.emission_allowance_type = ProtoField.new("Emission Allowance Type", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.emissionallowancetype", ftypes.STRING, nil, nil, nil, "Emission Allowance Type. Blank if not applicable.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.esma_standard_deferral_flags = ProtoField.new("Esma Standard Deferral Flags", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.esmastandarddeferralflags", ftypes.STRING, nil, nil, nil, "ESMA standard deferral flag.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.esma_supplementary_deferral_flags = ProtoField.new("Esma Supplementary Deferral Flags", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.esmasupplementarydeferralflags", ftypes.STRING, nil, nil, nil, "ESMA supplementary deferral flag.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.event_code = ProtoField.new("Event Code", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.eventcode", ftypes.STRING, nil, nil, nil, "Session transition event.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.exchange_for_physicals_flag = ProtoField.new("Exchange For Physicals Flag", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.exchangeforphysicalsflag", ftypes.STRING, nil, nil, nil, "Package or exchange for physicals trade, TPAC or XFPH.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.fa_full_details_flag = ProtoField.new("Fa Full Details Flag", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.fafulldetailsflag", ftypes.STRING, nil, nil, nil, "FULJ for full details of an earlier four weeks aggregation trade.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.fifty_two_week_trade_high = ProtoField.new("Fifty Two Week Trade High", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.fiftytwoweektradehigh", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.fifty_two_week_trade_low = ProtoField.new("Fifty Two Week Trade Low", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.fiftytwoweektradelow", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.four_weeks_aggregation_flag = ProtoField.new("Four Weeks Aggregation Flag", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.fourweeksaggregationflag", ftypes.STRING, nil, nil, nil, "FWAF when the trade is a four weeks aggregation trade.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.group_id = ProtoField.new("Group Id", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.groupid", ftypes.STRING, nil, nil, nil, "Group/Segment ID if Request Level is 1. Blank if not.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.iau_paired_size = ProtoField.new("Iau Paired Size", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.iaupairedsize", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.iau_price = ProtoField.new("Iau Price", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.iauprice", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.imbalance_direction = ProtoField.new("Imbalance Direction", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.imbalancedirection", ftypes.STRING, nil, nil, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.imbalance_quantity = ProtoField.new("Imbalance Quantity", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.imbalancequantity", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.instrument = ProtoField.new("Instrument", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.instrument", ftypes.UINT64, nil, nil, nil, "GTP Instrument identifier if Request Level is 0. Blank if not.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.instrument_identification_code = ProtoField.new("Instrument Identification Code", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.instrumentidentificationcode", ftypes.STRING, nil, nil, nil, "Instrument identification number (UPI or ISIN code).")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.instrument_identification_code_type = ProtoField.new("Instrument Identification Code Type", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.instrumentidentificationcodetype", ftypes.STRING, nil, nil, nil, "Type of the instrument identification code.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.instrument_type = ProtoField.new("Instrument Type", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.instrumenttype", ftypes.STRING, nil, nil, nil, "Indicates whether an OTC derivative is a swap, an option, or a forward. Blank if not applicable.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.isin = ProtoField.new("Isin", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.isin", ftypes.STRING, nil, nil, nil, "ISIN Code of an instrument.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.last_trade_price = ProtoField.new("Last Trade Price", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.lasttradeprice", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.last_trade_quantity = ProtoField.new("Last Trade Quantity", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.lasttradequantity", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.last_trade_time_utc = ProtoField.new("Last Trade Time", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.lasttradetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.last_trade_time = ProtoField.new("Last Trade Time", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.lasttradetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.ld_full_details_flag = ProtoField.new("Ld Full Details Flag", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.ldfulldetailsflag", ftypes.STRING, nil, nil, nil, "FULF for full details of an earlier limited details trade.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.lei_of_clearing_house = ProtoField.new("Lei Of Clearing House", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.leiofclearinghouse", ftypes.STRING, nil, nil, nil, "Clearing house which the transaction will be cleared through. Blank if not applicable.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.length = ProtoField.new("Length", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.length", ftypes.UINT16, nil, nil, nil, "Length of the message block including the header and all payload messages")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.limited_details_flag = ProtoField.new("Limited Details Flag", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.limiteddetailsflag", ftypes.STRING, nil, nil, nil, "LMTF when the trade is a limited details trade.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.login_status = ProtoField.new("Login Status", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.loginstatus", ftypes.STRING, nil, nil, nil, "Status of the login request.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.market_closing_price_flag = ProtoField.new("Market Closing Price Flag", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.marketclosingpriceflag", ftypes.STRING, nil, nil, nil, "CLSE for a benchmark transaction executed at the market closing price.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.market_data_group = ProtoField.new("Market Data Group", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.marketdatagroup", ftypes.STRING, nil, nil, nil, "Identity of the market data group the payload messages relate to")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.market_mechanism = ProtoField.new("Market Mechanism", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.marketmechanism", ftypes.STRING, nil, nil, nil, "Market mechanism on which the transaction was executed.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.matched_principal_trade_flag = ProtoField.new("Matched Principal Trade Flag", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.matchedprincipaltradeflag", ftypes.STRING, nil, nil, nil, "MTCH when the trade is a matched principal trade.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.maturity_date_of_the_contract = ProtoField.new("Maturity Date Of The Contract", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.maturitydateofthecontract", ftypes.STRING, nil, nil, nil, "Termination date of the financial instrument's contract. Blank if not applicable.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.message_count = ProtoField.new("Message Count", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.messagecount", ftypes.UINT8, nil, nil, nil, "Number of payload messages that will follow the header")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.message_length = ProtoField.new("Message Length", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.messagelength", ftypes.UINT16, nil, nil, nil, "Length of message including this field")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.message_type = ProtoField.new("Message Type", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.missing_price_price_conditions = ProtoField.new("Missing Price Price Conditions", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.missingpricepriceconditions", ftypes.STRING, nil, nil, nil, "Missing Price (ESMA) / Price Conditions (FCA), PNDG or NOAP.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.modification_indicator = ProtoField.new("Modification Indicator", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.modificationindicator", ftypes.STRING, nil, nil, nil, "Modification indicator short code.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.negotiation_indicator = ProtoField.new("Negotiation Indicator", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.negotiationindicator", ftypes.STRING, nil, nil, nil, "Negotiation indicator short code.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.negotiation_trade_flag = ProtoField.new("Negotiation Trade Flag", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.negotiationtradeflag", ftypes.STRING, nil, nil, nil, "NEGO when the trade is a negotiation trade.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.new_end_time = ProtoField.new("New End Time", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.newendtime", ftypes.STRING, nil, nil, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.non_price_contribution_to_discovery = ProtoField.new("Non Price Contribution To Discovery", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.nonpricecontributiontodiscovery", ftypes.STRING, nil, nil, nil, "TNCP when the trade does not contribute to the price discovery process.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.non_price_forming_transactions_flag = ProtoField.new("Non Price Forming Transactions Flag", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.nonpriceformingtransactionsflag", ftypes.STRING, nil, nil, nil, "NPFT when the trade is a non-price forming trade.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.notation_of_the_quantity_in_measurement_unit = ProtoField.new("Notation Of The Quantity In Measurement Unit", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.notationofthequantityinmeasurementunit", ftypes.STRING, nil, nil, nil, "Indication of measurement units used to represent the value in the Quantity in Measurement Unit.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.notional_amount = ProtoField.new("Notional Amount", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.notionalamount", ftypes.DOUBLE, nil, nil, nil, "Notional value relevant to the security, limited to a precision of {DECIMAL-19/18}.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.notional_currency = ProtoField.new("Notional Currency", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.notionalcurrency", ftypes.STRING, nil, nil, nil, "Major currency in which the notional amount is denominated.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.notional_schedule = ProtoField.new("Notional Schedule", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.notionalschedule", ftypes.STRING, nil, nil, nil, "Indicates whether the swap has a constant, accreting, amortising or customised notional schedule. Blank if not applicable.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.nt_large_in_scale_flag = ProtoField.new("Nt Large In Scale Flag", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.ntlargeinscaleflag", ftypes.STRING, nil, nil, nil, "NTLS for a negotiated trade larger than LIS brought onto a venue.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.nt_liquidity_flag = ProtoField.new("Nt Liquidity Flag", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.ntliquidityflag", ftypes.STRING, nil, nil, nil, "Negotiated trade liquidity indication, NLIQ or OILQ.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.nt_pre_trade_transparency_flag = ProtoField.new("Nt Pre Trade Transparency Flag", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.ntpretradetransparencyflag", ftypes.STRING, nil, nil, nil, "NETW for a negotiated trade with a pre trade transparency waiver.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.nt_price_conditions_flag = ProtoField.new("Nt Price Conditions Flag", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.ntpriceconditionsflag", ftypes.STRING, nil, nil, nil, "PRIC when the negotiated trade is subject to conditions other than the current market price.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.number_of_trades = ProtoField.new("Number Of Trades", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.numberoftrades", ftypes.UINT32, nil, nil, nil, "Count of all trades for the day.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.number_of_trades_on_book_only = ProtoField.new("Number Of Trades On Book Only", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.numberoftradesonbookonly", ftypes.UINT32, nil, nil, nil, "Count of trades for the day excluding off-book trades.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.off_book = ProtoField.new("Off Book", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.offbook", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "Off-book trading is allowed for the instrument")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.off_book_automated_indicator = ProtoField.new("Off Book Automated Indicator", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.offbookautomatedindicator", ftypes.STRING, nil, nil, nil, "Off book automated indicator.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.official_closing_price = ProtoField.new("Official Closing Price", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.officialclosingprice", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.official_opening_price = ProtoField.new("Official Opening Price", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.officialopeningprice", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.opening_price_indicator = ProtoField.new("Opening Price Indicator", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.openingpriceindicator", ftypes.STRING, nil, nil, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.order_book_type = ProtoField.new("Order Book Type", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.orderbooktype", ftypes.UINT8, nil, nil, nil, "Order book type the status applies to.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.portfolio_transaction_flag = ProtoField.new("Portfolio Transaction Flag", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.portfoliotransactionflag", ftypes.STRING, nil, nil, nil, "PORT when the trade is a portfolio trade.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.post_trade_deferral_reason = ProtoField.new("Post Trade Deferral Reason", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.posttradedeferralreason", ftypes.STRING, nil, nil, nil, "Post trade deferral reason short code.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.price = ProtoField.new("Price", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.price", ftypes.DOUBLE, nil, nil, nil, "The trade price, limited to a precision of {DECIMAL-19/18}. Will be set to default value (20 spaces) if there is a pending price (PNDG). In case of transactions under ESMA jurisdiction, will be set to default value (20 spaces) if price is not available (NOAP).")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.price_band_tolerances = ProtoField.new("Price Band Tolerances", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.pricebandtolerances", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.price_formation_indicator = ProtoField.new("Price Formation Indicator", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.priceformationindicator", ftypes.STRING, nil, nil, nil, "Price formation indicator short code.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.price_major_currency_price_currency = ProtoField.new("Price Major Currency Price Currency", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.pricemajorcurrencypricecurrency", ftypes.STRING, nil, nil, nil, "Major currency in which the price is expressed (applicable if the price is expressed as monetary value). Currency Code as per ISO 4217. Price Major Currency (FCA 2017/587) / Price Currency (ESMA, FCA 2017/583).")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.price_notation = ProtoField.new("Price Notation", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.pricenotation", ftypes.STRING, nil, nil, nil, "Indicates if the price is expressed in monetary value, in percentage or yield. Will be set to default value (4 spaces) if not available.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.pt_deferral_reason_flag = ProtoField.new("Pt Deferral Reason Flag", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.ptdeferralreasonflag", ftypes.STRING, nil, nil, nil, "Post trade deferral reason, SIZE or LRGS.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.pt_illiquid_flag = ProtoField.new("Pt Illiquid Flag", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.ptilliquidflag", ftypes.STRING, nil, nil, nil, "ILQD when publication is deferred for an illiquid instrument.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.publication_date_and_time_utc = ProtoField.new("Publication Date And Time", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.publicationdateandtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date and time when the transaction was published.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.publication_date_and_time = ProtoField.new("Publication Date And Time", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.publicationdateandtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date and time when the transaction was published.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.quantity = ProtoField.new("Quantity", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.quantity", ftypes.DOUBLE, nil, nil, nil, "The number of units of the financial instrument or the number of derivative contracts in the trade, limited to a precision of {DECIMAL-19/18}. Will be set to default value (20 spaces) if quantity is not available. In case of transactions under FCA jurisdiction, will be set to default value (20 spaces) if the traded security is a bond.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.quantity_in_measurement_unit = ProtoField.new("Quantity In Measurement Unit", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.quantityinmeasurementunit", ftypes.DOUBLE, nil, nil, nil, "The Quantity in Measurement Unit, limited to a precision of IEEE 754 Double Standard.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.recovery_status = ProtoField.new("Recovery Status", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.recoverystatus", ftypes.STRING, nil, nil, nil, "Status of the recovery request.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.recovery_type = ProtoField.new("Recovery Type", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.recoverytype", ftypes.UINT8, nil, nil, nil, "The type of messages to be replayed.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.reference_price_indicator = ProtoField.new("Reference Price Indicator", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.referencepriceindicator", ftypes.STRING, nil, nil, nil, "Reference price indicator short code.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.reference_price_transaction_flag = ProtoField.new("Reference Price Transaction Flag", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.referencepricetransactionflag", ftypes.STRING, nil, nil, nil, "RFPT when the trade is a reference price trade.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.request_id = ProtoField.new("Request Id", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.requestid", ftypes.UINT32, nil, nil, nil, "The value set in this will be echoed back in the corresponding Recovery Response and Recovery Complete. The system will not validate uniqueness of the set value.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.request_level = ProtoField.new("Request Level", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.requestlevel", ftypes.UINT8, nil, nil, nil, "Defines the level of the request.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.request_order_book_type = ProtoField.new("Request Order Book Type", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.requestorderbooktype", ftypes.UINT8, nil, nil, nil, "Only considered if the Request Level is 0. If specified, only data related to the specified order book type is provided. If not specified, data for all available book types for the instrument are provided. For Recovery Type = 3 (Statistics) this has to be set to '0' = All.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.reserved_1 = ProtoField.new("Reserved 1", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.reserved1", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.reserved_12 = ProtoField.new("Reserved 12", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.reserved12", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.reserved_4 = ProtoField.new("Reserved 4", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.reserved4", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.reserved_8 = ProtoField.new("Reserved 8", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.reserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.roll_convention = ProtoField.new("Roll Convention", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.rollconvention", ftypes.STRING, nil, nil, nil, "Code used to determine whether an OTC interest derivative contract uses the calendar, the IMM or any other (non-standard) roll convention. Blank if not applicable.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.second_reserved_1 = ProtoField.new("Second Reserved 1", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.secondreserved1", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.second_reserved_8 = ProtoField.new("Second Reserved 8", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.secondreserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.security_exchange = ProtoField.new("Security Exchange", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.securityexchange", ftypes.STRING, nil, nil, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.segment = ProtoField.new("Segment", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.segment", ftypes.STRING, nil, nil, nil, "Segment the instrument is assigned to.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.sequence_number = ProtoField.new("Sequence Number", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.sequencenumber", ftypes.UINT32, nil, nil, nil, "Only valid if Recovery Type = 2 (Trades). If specified, the trades reported with an equal or higher sequence number will be sent.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.session_change_reason = ProtoField.new("Session Change Reason", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.sessionchangereason", ftypes.UINT8, nil, nil, nil, "Reason for the session change.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.source_venue = ProtoField.new("Source Venue", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.sourcevenue", ftypes.UINT16, nil, nil, nil, "Venue from which market data is received for the instrument.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.special_dividend_flag = ProtoField.new("Special Dividend Flag", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.specialdividendflag", ftypes.STRING, nil, nil, nil, "SDIV when the trade is a special dividend trade.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.special_dividend_indicator = ProtoField.new("Special Dividend Indicator", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.specialdividendindicator", ftypes.STRING, nil, nil, nil, "Special dividend indicator short code.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.spread = ProtoField.new("Spread", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.spread", ftypes.DOUBLE, nil, nil, nil, "The spread on the floating leg, limited to a precision of IEEE 754 Double Standard. Blank if not applicable.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.standard_business_terms = ProtoField.new("Standard Business Terms", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.standardbusinessterms", ftypes.STRING, nil, nil, nil, "Indicates whether the interest rate derivative contract conforms to the standard business terms associated with its underlying reference rate. Blank if not applicable.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.static_circuit_breaker_tolerances = ProtoField.new("Static Circuit Breaker Tolerances", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.staticcircuitbreakertolerances", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.static_reference_price = ProtoField.new("Static Reference Price", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.staticreferenceprice", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.tcp_unit = ProtoField.new("Tcp Unit", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.tcpunit", ftypes.STRING, nil, nil, nil, "One unit on the tcp stream: the unit header and its payload messages")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.term_of_underlying_reference_rate = ProtoField.new("Term Of Underlying Reference Rate", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.termofunderlyingreferencerate", ftypes.STRING, nil, nil, nil, "Indicates the term of the rate that the OTC interest rate swap references: an integer of up to 3 digits followed by the unit of term, DAYS, WEEK, MNTH or YEAR (for example 132DAYS). Blank if not applicable.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.third_country_trading_venue_of_execution = ProtoField.new("Third Country Trading Venue Of Execution", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.thirdcountrytradingvenueofexecution", ftypes.STRING, nil, nil, nil, "Identification of the third-country trading venue where the transaction was executed.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.third_reserved_8 = ProtoField.new("Third Reserved 8", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.thirdreserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.tick_id = ProtoField.new("Tick Id", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.tickid", ftypes.STRING, nil, nil, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.timestamp_utc = ProtoField.new("Timestamp", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.timestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the message was generated.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.timestamp = ProtoField.new("Timestamp", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.timestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the message was generated.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.total_number_of_transactions = ProtoField.new("Total Number Of Transactions", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.totalnumberoftransactions", ftypes.UINT32, nil, nil, nil, "Total Number of Transactions of aggregated trade.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.trade_high = ProtoField.new("Trade High", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.tradehigh", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.trade_high_off_book = ProtoField.new("Trade High Off Book", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.tradehighoffbook", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.trade_high_on_book_only = ProtoField.new("Trade High On Book Only", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.tradehighonbookonly", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.trade_low = ProtoField.new("Trade Low", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.tradelow", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.trade_low_off_book = ProtoField.new("Trade Low Off Book", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.tradelowoffbook", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.trade_low_on_book_only = ProtoField.new("Trade Low On Book Only", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.tradelowonbookonly", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.trade_report_id = ProtoField.new("Trade Report Id", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.tradereportid", ftypes.STRING, nil, nil, nil, "Unique Identifier generated for each trade report publication. A distinct identifier will be assigned for every life cycle events (new, amend and cancel).")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.trading_date_and_time_utc = ProtoField.new("Trading Date And Time", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.tradingdateandtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date and time when the transaction was executed or agreed upon. If a trade is cancelled or amended, this field will contain the trading date and time of the original trade. Blank for aggregated publications: DATF, FWAF, AGFW.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.trading_date_and_time = ProtoField.new("Trading Date And Time", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.tradingdateandtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date and time when the transaction was executed or agreed upon. If a trade is cancelled or amended, this field will contain the trading date and time of the original trade. Blank for aggregated publications: DATF, FWAF, AGFW.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.trading_mode = ProtoField.new("Trading Mode", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.tradingmode", ftypes.STRING, nil, nil, nil, "Trading mode in which the transaction was executed.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.trading_status = ProtoField.new("Trading Status", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.tradingstatus", ftypes.STRING, nil, nil, nil, "Current Trading status of the Instrument. Populated only when the message is sent at the end of individual order book snapshots during a trading session. Blank if not applicable.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.trading_system = ProtoField.new("Trading System", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.tradingsystem", ftypes.STRING, nil, nil, nil, "Type of trading system on which the transaction was executed. Blank if not specified in the underlying trade report or Venue of Execution is populated with SINT or XOFF.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.transaction_category = ProtoField.new("Transaction Category", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.transactioncategory", ftypes.STRING, nil, nil, nil, "Transaction category short code.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.transaction_identification_code = ProtoField.new("Transaction Identification Code", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.transactionidentificationcode", ftypes.STRING, nil, nil, nil, "A unique trade identifier. This identifier will be same across the trade life cycle (new, amend, cancel). The value will be right aligned.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.transaction_to_be_cleared = ProtoField.new("Transaction To Be Cleared", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.transactiontobecleared", ftypes.STRING, nil, nil, nil, "Identifies if the firm intends to clear the transaction. ESMA field for derivatives. Blank if not applicable.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.turnover = ProtoField.new("Turnover", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.turnover", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.turnover_on_book_only = ProtoField.new("Turnover On Book Only", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.turnoveronbookonly", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.underlying_asset_type = ProtoField.new("Underlying Asset Type", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.underlyingassettype", ftypes.STRING, nil, nil, nil, "Indicates whether an OTC interest rate swap is a fixed-to-floating, a fixed-to-fixed, or a floating-to-floating (basis) swap. Blank if not applicable.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.underlying_reference_rate = ProtoField.new("Underlying Reference Rate", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.underlyingreferencerate", ftypes.STRING, nil, nil, nil, "Indicates the rate that the OTC interest rate swap references.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.unused_2 = ProtoField.new("Unused 2", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.unused2", ftypes.UINT8, nil, base.DEC, 0x03, "Reserved for future use")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.unused_5 = ProtoField.new("Unused 5", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.unused5", ftypes.UINT8, nil, base.DEC, 0xF8, "Reserved for future use")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.upfront_payment = ProtoField.new("Upfront Payment", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.upfrontpayment", ftypes.DOUBLE, nil, nil, nil, "The upfront payment exchanged as part of CDS transactions, limited to a precision of {DECIMAL-19/18}. Blank if not applicable.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.username = ProtoField.new("Username", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.username", ftypes.STRING, nil, nil, nil, "CompID assigned to the client.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.venue_book_definition_id = ProtoField.new("Venue Book Definition Id", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.venuebookdefinitionid", ftypes.UINT8, nil, nil, nil, "Book Definition ID sent by the venue.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.venue_instrument_id = ProtoField.new("Venue Instrument Id", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.venueinstrumentid", ftypes.STRING, nil, nil, nil, "Instrument identifier used by the source venue.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.venue_of_execution = ProtoField.new("Venue Of Execution", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.venueofexecution", ftypes.STRING, nil, nil, nil, "Identification of the venue where the transaction was executed. XOFF = OTC, SINT = Systematic Internaliser, or the MIC corresponding to the relevant RM/MTF/OTF.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.venue_of_publication = ProtoField.new("Venue Of Publication", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.venueofpublication", ftypes.STRING, nil, nil, nil, "Identification of the regulatory regime under which the transaction was published. The value sent by the source venue is passed on. ECHO = UK APA Regulation, ECEU = EU APA Regulation, or the MIC corresponding to the relevant RM/MTF/OTF.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.venue_type = ProtoField.new("Venue Type", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.venuetype", ftypes.UINT8, nil, nil, nil, "Type sent by the venue.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.vo_full_details_flag = ProtoField.new("Vo Full Details Flag", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.vofulldetailsflag", ftypes.STRING, nil, nil, nil, "FULV for full details of an earlier volume omission trade.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.volume = ProtoField.new("Volume", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.volume", ftypes.DOUBLE, nil, nil, nil, "Cumulative volume of all trades for the trading day.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.volume_omission_flag = ProtoField.new("Volume Omission Flag", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.volumeomissionflag", ftypes.STRING, nil, nil, nil, "VOLO when the trade is a volume omission trade.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.volume_on_book_only = ProtoField.new("Volume On Book Only", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.volumeonbookonly", ftypes.DOUBLE, nil, nil, nil, "Cumulative volume for the trading day excluding off-book trades.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.vwap = ProtoField.new("Vwap", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.vwap", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to TRADEcho")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.vwap_on_book_only = ProtoField.new("Vwap On Book Only", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.vwaponbookonly", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to TRADEcho")

-- Lseg TradeEcho Mifid2PostTradeRecovery Gtp 29.2.1 Framing
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.message = ProtoField.new("Message", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.message", ftypes.STRING, nil, nil, nil, "Gtp Tcp Message")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.message_header = ProtoField.new("Message Header", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.messageheader", ftypes.STRING, nil, nil, nil, "Gtp Tcp Message Header")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.packet = ProtoField.new("Packet", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.packet", ftypes.STRING, nil, nil, nil, "Gtp Tcp Packet")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.unit_header = ProtoField.new("Unit Header", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.unitheader", ftypes.STRING, nil, nil, nil, "Gtp Tcp Unit Header")

-- Lseg TradeEcho Mifid2PostTradeRecovery 29.2.1 Application Messages
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.instrument_directory_message = ProtoField.new("Instrument Directory Message", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.instrumentdirectorymessage", ftypes.STRING, nil, nil, nil, "Used to disseminate a limited set of data for all configured instrument types on the real-time channels")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.instrument_status_message = ProtoField.new("Instrument Status Message", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.instrumentstatusmessage", ftypes.STRING, nil, nil, nil, "Should a specific instrument be subject to individual status change, such as suspension or halt, this will be communicated by the instrument status message")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.mifid_ii_trade_report_message = ProtoField.new("Mifid Ii Trade Report Message", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.mifidiitradereportmessage", ftypes.STRING, nil, nil, nil, "Sent to report the MiFID compliant details of a privately negotiated trade")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.statistics_snapshot_message = ProtoField.new("Statistics Snapshot Message", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.statisticssnapshotmessage", ftypes.STRING, nil, nil, nil, "A snapshot of an instrument's statistics that is used for recovery")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.system_event_message = ProtoField.new("System Event Message", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.systemeventmessage", ftypes.STRING, nil, nil, nil, "Broadcast at the start and end of day on TRADEcho. Session transition is advertised via one system event message for all instruments allocated to the same multicast channel")

-- Lseg TradeEcho Mifid2PostTradeRecovery 29.2.1 Session Messages
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.login_request_message = ProtoField.new("Login Request Message", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.loginrequestmessage", ftypes.STRING, nil, nil, nil, "Used by the client to log in to the replay or recovery channel.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.login_response_message = ProtoField.new("Login Response Message", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.loginresponsemessage", ftypes.STRING, nil, nil, nil, "Used by the server to accept or reject a login request to the replay or recovery channel.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.recovery_request_message = ProtoField.new("Recovery Request Message", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.recoveryrequestmessage", ftypes.STRING, nil, nil, nil, "Used by the client to request data on the recovery channel.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.recovery_response_message = ProtoField.new("Recovery Response Message", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.recoveryresponsemessage", ftypes.STRING, nil, nil, nil, "Used by the server to respond to a snapshot request on the recovery channel.")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.replay_and_recovery_complete_message = ProtoField.new("Replay And Recovery Complete Message", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.replayandrecoverycompletemessage", ftypes.STRING, nil, nil, nil, "Used by the server to indicate the successful completion of servicing a message replay or a recovery request.")

-- Lseg TradeEcho Mifid2PostTradeRecovery Gtp 29.2.1 Generated Fields
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.message_index = ProtoField.new("Message Index", "lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.messageindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.experts.not_a_number = ProtoExpert.new("lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.experts.undecoded = ProtoExpert.new("lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.experts.trailing_bytes = ProtoExpert.new("lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.experts.length_too_small = ProtoExpert.new("lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.lengthtoosmall", "Length too small to reach the end of its Unit Header", expert.group.MALFORMED, expert.severity.ERROR)
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.experts.message_length_too_small = ProtoExpert.new("lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.messagelengthtoosmall", "Message Length too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.experts.uncounted = ProtoExpert.new("lseg.tradeecho.mifid2posttraderecovery.gtp.v29.2.1.uncounted", "Bytes remain past the entries the count states", expert.group.PROTOCOL, expert.severity.WARN)

-----------------------------------------------------------------------
-- Lseg TradeEcho Mifid2PostTradeRecovery Gtp 29.2.1 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Lseg TradeEcho Mifid2PostTradeRecovery Gtp 29.2.1 Element Dissection Options
show.structs = true
show.application_messages = true
show.session_messages = true
show.headers = true
show.padding = false
show.indexes = true

-- Register Lseg TradeEcho Mifid2PostTradeRecovery Gtp 29.2.1 Show Options
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.prefs.show_application_messages then
    show.application_messages = omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.prefs.show_application_messages
  end
  if show.headers ~= omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.prefs.show_headers then
    show.headers = omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.prefs.show_headers
  end
  if show.padding ~= omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.prefs.show_padding then
    show.padding = omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.prefs.show_padding
  end
  if show.session_messages ~= omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.prefs.show_session_messages then
    show.session_messages = omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.prefs.show_session_messages
  end
  if show.structs ~= omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.prefs.show_structs then
    show.structs = omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.prefs.show_structs
  end
  if show.indexes ~= omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.prefs.show_indexes then
    show.indexes = omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.prefs.show_indexes
  end
  if lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.timestamp_format ~= omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.prefs.timestamp_format then
    lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.timestamp_format = omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.prefs.timestamp_format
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
-- Lseg TradeEcho Mifid2PostTradeRecovery Gtp 29.2.1 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Agency Cross Indicator: Agency cross indicator short code.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.agency_cross_indicator = {}

-- Size: Agency Cross Indicator
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.agency_cross_indicator.size = 1

-- Display: Agency Cross Indicator
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.agency_cross_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Agency Cross Indicator: No Value"
  end

  if value == "M" then
    return "Agency Cross Indicator: Matched Principal Trade (M)"
  end
  if value == "-" then
    return "Agency Cross Indicator: No Agency Cross Trade (-)"
  end

  return "Agency Cross Indicator: Unknown("..value..")"
end

-- Dissect: Agency Cross Indicator
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.agency_cross_indicator.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.agency_cross_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.agency_cross_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Agency Cross Indicator: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.agency_cross_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Algo Transaction Flag: ALGO when the trade is an algorithmic trade.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.algo_transaction_flag = {}

-- Size: Algo Transaction Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.algo_transaction_flag.size = 4

-- Display: Algo Transaction Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.algo_transaction_flag.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Algo Transaction Flag: No Value"
  end

  return "Algo Transaction Flag: "..value
end

-- Dissect: Algo Transaction Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.algo_transaction_flag.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.algo_transaction_flag.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.algo_transaction_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Algo Transaction Flag: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.algo_transaction_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Algorithmic Indicator: Algorithmic indicator short code.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.algorithmic_indicator = {}

-- Size: Algorithmic Indicator
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.algorithmic_indicator.size = 1

-- Display: Algorithmic Indicator
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.algorithmic_indicator.display = function(value)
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
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.algorithmic_indicator.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.algorithmic_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.algorithmic_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Algorithmic Indicator: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.algorithmic_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Amendment Flag: AMND when the trade is an amendment.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.amendment_flag = {}

-- Size: Amendment Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.amendment_flag.size = 4

-- Display: Amendment Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.amendment_flag.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Amendment Flag: No Value"
  end

  return "Amendment Flag: "..value
end

-- Dissect: Amendment Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.amendment_flag.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.amendment_flag.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.amendment_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Amendment Flag: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.amendment_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Apa Received Date And Time: Date and time when the transaction was received by an APA.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.apa_received_date_and_time = {}

-- Size: Apa Received Date And Time
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.apa_received_date_and_time.size = 27

-- Dissect: Apa Received Date And Time
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.apa_received_date_and_time.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.apa_received_date_and_time.size
  local range = buffer(offset, length)
  local text = range:string():gsub("[%z ]+$", "")

  -- The preference picks the field declared in its time base
  local field = omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.apa_received_date_and_time_utc
  if lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.timestamp_format == 2 then field = omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.apa_received_date_and_time end

  -- The text read as a date; anything else leaves the parts nil, and fill alone is no value
  local year, month, day, hour, minute, second, fraction = text:match("^(%d%d%d%d)%-(%d%d)%-(%d%d)T(%d%d):(%d%d):(%d%d)%.(%d%d%d%d%d%d)Z$")
  year, month, day = tonumber(year), tonumber(month), tonumber(day)

  if year == nil or month < 1 or month > 12 or day < 1 or day > 31 then
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Apa Received Date And Time: " .. (text == "" and "No Value" or text))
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
  local nanos = tonumber(fraction) * 1000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, text
end

-----------------------------------------------------------------------
-- Asset Class: Indicates the asset class referenced by the OTC derivative. Blank if not applicable.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.asset_class = {}

-- Size: Asset Class
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.asset_class.size = 4

-- Display: Asset Class
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.asset_class.display = function(value)
  if value == "INTR" then
    return "Asset Class: Interest Rate Derivative (INTR)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Asset Class: No Value"
  end

  return "Asset Class: Unknown("..value..")"
end

-- Dissect: Asset Class
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.asset_class.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.asset_class.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.asset_class.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Asset Class: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.asset_class, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Type: Not Applicable to TRADEcho

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.auction_type = {}

-- Size: Auction Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.auction_type.size = 1

-- Display: Auction Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.auction_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Auction Type: No Value"
  end

  return "Auction Type: "..value
end

-- Dissect: Auction Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.auction_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.auction_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Auction Type: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.auction_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Average Daily Turnover Adt: Average Daily Turnover as reported by the Source Venue.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.average_daily_turnover_adt = {}

-- Size: Average Daily Turnover Adt
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.average_daily_turnover_adt.size = 8

-- Display: Average Daily Turnover Adt
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.average_daily_turnover_adt.display = function(value)
  return "Average Daily Turnover Adt: "..value
end

-- Translate: Average Daily Turnover Adt
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.average_daily_turnover_adt.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Average Daily Turnover Adt
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.average_daily_turnover_adt.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.average_daily_turnover_adt.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.average_daily_turnover_adt.translate(raw)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.average_daily_turnover_adt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.average_daily_turnover_adt, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Benchmark Transaction Flag: BENC when the trade is a benchmark trade.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.benchmark_transaction_flag = {}

-- Size: Benchmark Transaction Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.benchmark_transaction_flag.size = 4

-- Display: Benchmark Transaction Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.benchmark_transaction_flag.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Benchmark Transaction Flag: No Value"
  end

  return "Benchmark Transaction Flag: "..value
end

-- Dissect: Benchmark Transaction Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.benchmark_transaction_flag.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.benchmark_transaction_flag.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.benchmark_transaction_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Benchmark Transaction Flag: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.benchmark_transaction_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Best Closing Ask Price: Not Applicable to TRADEcho

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_ask_price = {}

-- Size: Best Closing Ask Price
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_ask_price.size = 8

-- Display: Best Closing Ask Price
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_ask_price.display = function(value)
  return "Best Closing Ask Price: "..value
end

-- Translate: Best Closing Ask Price
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_ask_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Best Closing Ask Price
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_ask_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_ask_price.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_ask_price.translate(raw)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_ask_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.best_closing_ask_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Best Closing Ask Size: Not Applicable to TRADEcho

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_ask_size = {}

-- Size: Best Closing Ask Size
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_ask_size.size = 8

-- Parse: Best Closing Ask Size
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_ask_size.parse = TvbRange.le_uint64

-- Display: Best Closing Ask Size
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_ask_size.display = function(value)
  return "Best Closing Ask Size: "..value
end

-- Translate: Best Closing Ask Size
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_ask_size.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Best Closing Ask Size
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_ask_size.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_ask_size.size
  local range = buffer(offset, length)
  local raw = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_ask_size.parse(range)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_ask_size.translate(raw)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_ask_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.best_closing_ask_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Best Closing Bid Price: Not Applicable to TRADEcho

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_bid_price = {}

-- Size: Best Closing Bid Price
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_bid_price.size = 8

-- Display: Best Closing Bid Price
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_bid_price.display = function(value)
  return "Best Closing Bid Price: "..value
end

-- Translate: Best Closing Bid Price
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_bid_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Best Closing Bid Price
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_bid_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_bid_price.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_bid_price.translate(raw)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.best_closing_bid_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Best Closing Bid Size: Not Applicable to TRADEcho

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_bid_size = {}

-- Size: Best Closing Bid Size
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_bid_size.size = 8

-- Parse: Best Closing Bid Size
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_bid_size.parse = TvbRange.le_uint64

-- Display: Best Closing Bid Size
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_bid_size.display = function(value)
  return "Best Closing Bid Size: "..value
end

-- Translate: Best Closing Bid Size
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_bid_size.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Best Closing Bid Size
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_bid_size.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_bid_size.size
  local range = buffer(offset, length)
  local raw = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_bid_size.parse(range)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_bid_size.translate(raw)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.best_closing_bid_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cancellation Flag: CANC when the trade is a cancellation.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.cancellation_flag = {}

-- Size: Cancellation Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.cancellation_flag.size = 4

-- Display: Cancellation Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.cancellation_flag.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Cancellation Flag: No Value"
  end

  return "Cancellation Flag: "..value
end

-- Dissect: Cancellation Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.cancellation_flag.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.cancellation_flag.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.cancellation_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Cancellation Flag: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.cancellation_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Closing Price Indicator: Not Applicable to TRADEcho

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.closing_price_indicator = {}

-- Size: Closing Price Indicator
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.closing_price_indicator.size = 1

-- Display: Closing Price Indicator
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.closing_price_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Closing Price Indicator: No Value"
  end

  return "Closing Price Indicator: "..value
end

-- Dissect: Closing Price Indicator
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.closing_price_indicator.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.closing_price_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.closing_price_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Closing Price Indicator: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.closing_price_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Contingent Transaction Flag: CONT when the trade is a contingent trade.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.contingent_transaction_flag = {}

-- Size: Contingent Transaction Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.contingent_transaction_flag.size = 4

-- Display: Contingent Transaction Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.contingent_transaction_flag.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Contingent Transaction Flag: No Value"
  end

  return "Contingent Transaction Flag: "..value
end

-- Dissect: Contingent Transaction Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.contingent_transaction_flag.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.contingent_transaction_flag.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.contingent_transaction_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Contingent Transaction Flag: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.contingent_transaction_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Contractual Term: Indicates the contractual term of an OTC interest rate swap as one of the full
-- whole year term. Blank if not applicable.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.contractual_term = {}

-- Size: Contractual Term
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.contractual_term.size = 4

-- Display: Contractual Term
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.contractual_term.display = function(value)
  if value == "1Y" then
    return "Contractual Term: One Year Contractual Term (1Y)"
  end
  if value == "2Y" then
    return "Contractual Term: Two Year Contractual Term (2Y)"
  end
  if value == "3Y" then
    return "Contractual Term: Three Year Contractual Term (3Y)"
  end
  if value == "5Y" then
    return "Contractual Term: Five Year Contractual Term (5Y)"
  end
  if value == "7Y" then
    return "Contractual Term: Seven Year Contractual Term (7Y)"
  end
  if value == "10Y" then
    return "Contractual Term: Ten Year Contractual Term (10Y)"
  end
  if value == "12Y" then
    return "Contractual Term: Twelve Year Contractual Term (12Y)"
  end
  if value == "15Y" then
    return "Contractual Term: Fifteen Year Contractual Term (15Y)"
  end
  if value == "20Y" then
    return "Contractual Term: Twenty Year Contractual Term (20Y)"
  end
  if value == "25Y" then
    return "Contractual Term: Twenty Five Year Contractual Term (25Y)"
  end
  if value == "30Y" then
    return "Contractual Term: Thirty Year Contractual Term (30Y)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Contractual Term: No Value"
  end

  return "Contractual Term: Unknown("..value..")"
end

-- Dissect: Contractual Term
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.contractual_term.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.contractual_term.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.contractual_term.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Contractual Term: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.contractual_term, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Count: Number of messages to follow, not including any Replay and Recovery Complete messages.
-- This will be zero if Status is not 'A'.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.count = {}

-- Size: Count
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.count.size = 4

-- Parse: Count
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.count.parse = TvbRange.le_uint

-- Display: Count
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.count.display = function(value)
  return "Count: "..value
end

-- Dissect: Count
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.count.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.count.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.count.parse(range)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Currency: Currency Code as per ISO 4217. For additional currencies supported refer to the
-- Additional Field Values section of this document.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.currency = {}

-- Size: Currency
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.currency.size = 3

-- Display: Currency
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Currency: No Value"
  end

  return "Currency: "..value
end

-- Dissect: Currency
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.currency.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.currency.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Currency: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.currency, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Da Full Details Flag: FULA for full details of an earlier daily aggregated trade.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.da_full_details_flag = {}

-- Size: Da Full Details Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.da_full_details_flag.size = 4

-- Display: Da Full Details Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.da_full_details_flag.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Da Full Details Flag: No Value"
  end

  return "Da Full Details Flag: "..value
end

-- Dissect: Da Full Details Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.da_full_details_flag.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.da_full_details_flag.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.da_full_details_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Da Full Details Flag: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.da_full_details_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Daily Aggregated Transaction Flag: DATF when the trade is a daily aggregated trade.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.daily_aggregated_transaction_flag = {}

-- Size: Daily Aggregated Transaction Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.daily_aggregated_transaction_flag.size = 4

-- Display: Daily Aggregated Transaction Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.daily_aggregated_transaction_flag.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Daily Aggregated Transaction Flag: No Value"
  end

  return "Daily Aggregated Transaction Flag: "..value
end

-- Dissect: Daily Aggregated Transaction Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.daily_aggregated_transaction_flag.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.daily_aggregated_transaction_flag.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.daily_aggregated_transaction_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Daily Aggregated Transaction Flag: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.daily_aggregated_transaction_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Deferral Enrichment Type: Deferral or enrichment type short code.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.deferral_enrichment_type = {}

-- Size: Deferral Enrichment Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.deferral_enrichment_type.size = 1

-- Display: Deferral Enrichment Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.deferral_enrichment_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Deferral Enrichment Type: No Value"
  end

  if value == "1" then
    return "Deferral Enrichment Type: Limited Details Trade (1)"
  end
  if value == "2" then
    return "Deferral Enrichment Type: Daily Aggregated Trade (2)"
  end
  if value == "3" then
    return "Deferral Enrichment Type: Volume Omission Trade (3)"
  end
  if value == "4" then
    return "Deferral Enrichment Type: Four Weeks Aggregation Trade (4)"
  end
  if value == "7" then
    return "Deferral Enrichment Type: Full Details Of Earlier Limited Details Trade (7)"
  end
  if value == "8" then
    return "Deferral Enrichment Type: Full Details Of Earlier Daily Aggregated Trade (8)"
  end
  if value == "9" then
    return "Deferral Enrichment Type: Full Details Of Earlier Volume Omission Trade (9)"
  end
  if value == "V" then
    return "Deferral Enrichment Type: Full Details Of Earlier Four Weeks Aggregation Trade (V)"
  end
  if value == "J" then
    return "Deferral Enrichment Type: Volume Omission For Sovereign Bonds Trade (J)"
  end
  if value == "L" then
    return "Deferral Enrichment Type: Full Details Of Earlier Volume Omission Sovereign Bond Trade (L)"
  end
  if value == "K" then
    return "Deferral Enrichment Type: Four Weeks Aggregation For Sovereign Bonds Trade (K)"
  end
  if value == "M" then
    return "Deferral Enrichment Type: Full Details Of Earlier Aggregated Sovereign Bond Trade (M)"
  end
  if value == "-" then
    return "Deferral Enrichment Type: Not Applicable Or No Relevant Enrichment Type (-)"
  end

  return "Deferral Enrichment Type: Unknown("..value..")"
end

-- Dissect: Deferral Enrichment Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.deferral_enrichment_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.deferral_enrichment_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.deferral_enrichment_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Deferral Enrichment Type: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.deferral_enrichment_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Delivery Type: Indicates whether an OTC interest rate swap is deliverable (physical) or
-- non-deliverable (cash). Blank if not applicable.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.delivery_type = {}

-- Size: Delivery Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.delivery_type.size = 4

-- Display: Delivery Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.delivery_type.display = function(value)
  if value == "CASH" then
    return "Delivery Type: Cash Non Deliverable (CASH)"
  end
  if value == "PHYS" then
    return "Delivery Type: Physical Deliverable (PHYS)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Delivery Type: No Value"
  end

  return "Delivery Type: Unknown("..value..")"
end

-- Dissect: Delivery Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.delivery_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.delivery_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.delivery_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Delivery Type: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.delivery_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Duplicative Indicator: Duplicative indicator short code.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.duplicative_indicator = {}

-- Size: Duplicative Indicator
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.duplicative_indicator.size = 1

-- Display: Duplicative Indicator
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.duplicative_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Duplicative Indicator: No Value"
  end

  if value == "2" then
    return "Duplicative Indicator: Intra Group Trade (2)"
  end
  if value == "4" then
    return "Duplicative Indicator: Cross Border Duplicative Trade Report (4)"
  end
  if value == "7" then
    return "Duplicative Indicator: Intra Group Trade And Cross Border Duplicative Trade Report (7)"
  end
  if value == "-" then
    return "Duplicative Indicator: Unique Trade Report (-)"
  end

  return "Duplicative Indicator: Unknown("..value..")"
end

-- Dissect: Duplicative Indicator
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.duplicative_indicator.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.duplicative_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.duplicative_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Duplicative Indicator: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.duplicative_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Dynamic Circuit Breaker Tolerances: Not Applicable to TRADEcho

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.dynamic_circuit_breaker_tolerances = {}

-- Size: Dynamic Circuit Breaker Tolerances
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.dynamic_circuit_breaker_tolerances.size = 8

-- Display: Dynamic Circuit Breaker Tolerances
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.dynamic_circuit_breaker_tolerances.display = function(value)
  return "Dynamic Circuit Breaker Tolerances: "..value
end

-- Translate: Dynamic Circuit Breaker Tolerances
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.dynamic_circuit_breaker_tolerances.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Dynamic Circuit Breaker Tolerances
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.dynamic_circuit_breaker_tolerances.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.dynamic_circuit_breaker_tolerances.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.dynamic_circuit_breaker_tolerances.translate(raw)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.dynamic_circuit_breaker_tolerances.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.dynamic_circuit_breaker_tolerances, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Dynamic Reference Price: Not Applicable to TRADEcho

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.dynamic_reference_price = {}

-- Size: Dynamic Reference Price
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.dynamic_reference_price.size = 8

-- Display: Dynamic Reference Price
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.dynamic_reference_price.display = function(value)
  return "Dynamic Reference Price: "..value
end

-- Translate: Dynamic Reference Price
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.dynamic_reference_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Dynamic Reference Price
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.dynamic_reference_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.dynamic_reference_price.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.dynamic_reference_price.translate(raw)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.dynamic_reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.dynamic_reference_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Effective Date Of The Contract: Start date of the contract. Blank if not applicable.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.effective_date_of_the_contract = {}

-- Size: Effective Date Of The Contract
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.effective_date_of_the_contract.size = 10

-- Parse: Effective Date Of The Contract
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.effective_date_of_the_contract.parse = TvbRange.string

-- Display: Effective Date Of The Contract
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.effective_date_of_the_contract.display = function(value)
  -- Check if field has value
  if value == nil or value:match("^%s*$") ~= nil then
    return "Effective Date Of The Contract: No Value"
  end

  return "Effective Date Of The Contract: "..value
end

-- Dissect: Effective Date Of The Contract
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.effective_date_of_the_contract.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.effective_date_of_the_contract.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.effective_date_of_the_contract.parse(range)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.effective_date_of_the_contract.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Effective Date Of The Contract: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.effective_date_of_the_contract, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Effective Date Offset: Indicates whether an OTC interest rate swap is spot (usually two business
-- days after conclusion) or forward starting (any other agreed starting date). Blank if not
-- applicable.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.effective_date_offset = {}

-- Size: Effective Date Offset
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.effective_date_offset.size = 4

-- Display: Effective Date Offset
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.effective_date_offset.display = function(value)
  if value == "SPOT" then
    return "Effective Date Offset: Spot Starting (SPOT)"
  end
  if value == "FORW" then
    return "Effective Date Offset: Forward Starting (FORW)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Effective Date Offset: No Value"
  end

  return "Effective Date Offset: Unknown("..value..")"
end

-- Dissect: Effective Date Offset
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.effective_date_offset.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.effective_date_offset.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.effective_date_offset.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Effective Date Offset: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.effective_date_offset, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Emission Allowance Type: Emission Allowance Type. Blank if not applicable.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.emission_allowance_type = {}

-- Size: Emission Allowance Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.emission_allowance_type.size = 4

-- Display: Emission Allowance Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.emission_allowance_type.display = function(value)
  if value == "EUAE" then
    return "Emission Allowance Type: European Union Allowance (EUAE)"
  end
  if value == "CERE" then
    return "Emission Allowance Type: Certified Emission Reductions (CERE)"
  end
  if value == "ERUE" then
    return "Emission Allowance Type: Emission Reduction Units (ERUE)"
  end
  if value == "EUAA" then
    return "Emission Allowance Type: European Union Aviation Allowances (EUAA)"
  end
  if value == "OTHR" then
    return "Emission Allowance Type: Other (OTHR)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Emission Allowance Type: No Value"
  end

  return "Emission Allowance Type: Unknown("..value..")"
end

-- Dissect: Emission Allowance Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.emission_allowance_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.emission_allowance_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.emission_allowance_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Emission Allowance Type: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.emission_allowance_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Esma Standard Deferral Flags: ESMA standard deferral flag.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.esma_standard_deferral_flags = {}

-- Size: Esma Standard Deferral Flags
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.esma_standard_deferral_flags.size = 4

-- Display: Esma Standard Deferral Flags
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.esma_standard_deferral_flags.display = function(value)
  if value == "MLF1" then
    return "Esma Standard Deferral Flags: Non Immediate Publication Deferral For Medium Size Liquid Market (MLF1)"
  end
  if value == "MIF2" then
    return "Esma Standard Deferral Flags: Non Immediate Publication Deferral For Medium Size Illiquid Market (MIF2)"
  end
  if value == "LLF3" then
    return "Esma Standard Deferral Flags: Non Immediate Publication Deferral For Large Size Liquid Market (LLF3)"
  end
  if value == "LIF4" then
    return "Esma Standard Deferral Flags: Non Immediate Publication Deferral For Large Size Illiquid Market (LIF4)"
  end
  if value == "VLF5" then
    return "Esma Standard Deferral Flags: Non Immediate Publication Deferral For Very Large Size Liquid Market (VLF5)"
  end
  if value == "VIF5" then
    return "Esma Standard Deferral Flags: Non Immediate Publication Deferral For Very Large Size Illiquid Market (VIF5)"
  end
  if value == "DEFF" then
    return "Esma Standard Deferral Flags: Non Immediate Publication Deferral For Et Cs Et Ns Sf Ps Emission Allowances (DEFF)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Esma Standard Deferral Flags: No Value"
  end

  return "Esma Standard Deferral Flags: Unknown("..value..")"
end

-- Dissect: Esma Standard Deferral Flags
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.esma_standard_deferral_flags.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.esma_standard_deferral_flags.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.esma_standard_deferral_flags.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Esma Standard Deferral Flags: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.esma_standard_deferral_flags, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Esma Supplementary Deferral Flags: ESMA supplementary deferral flag.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.esma_supplementary_deferral_flags = {}

-- Size: Esma Supplementary Deferral Flags
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.esma_supplementary_deferral_flags.size = 4

-- Display: Esma Supplementary Deferral Flags
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.esma_supplementary_deferral_flags.display = function(value)
  if value == "OMIS" then
    return "Esma Supplementary Deferral Flags: Volume Omission For Sovereign Bonds Trade (OMIS)"
  end
  if value == "FULO" then
    return "Esma Supplementary Deferral Flags: Full Details Of Earlier Volume Omission Sovereign Bond Trade (FULO)"
  end
  if value == "AGFW" then
    return "Esma Supplementary Deferral Flags: Four Weeks Aggregation For Sovereign Bonds Trade (AGFW)"
  end
  if value == "FULG" then
    return "Esma Supplementary Deferral Flags: Full Details Of Earlier Aggregated Sovereign Bond Trade (FULG)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Esma Supplementary Deferral Flags: No Value"
  end

  return "Esma Supplementary Deferral Flags: Unknown("..value..")"
end

-- Dissect: Esma Supplementary Deferral Flags
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.esma_supplementary_deferral_flags.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.esma_supplementary_deferral_flags.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.esma_supplementary_deferral_flags.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Esma Supplementary Deferral Flags: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.esma_supplementary_deferral_flags, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Event Code: Session transition event.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.event_code = {}

-- Size: Event Code
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.event_code.size = 1

-- Display: Event Code
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.event_code.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Event Code: No Value"
  end

  if value == "O" then
    return "Event Code: Start Of Day (O)"
  end
  if value == "T" then
    return "Event Code: Start Of Open (T)"
  end
  if value == "P" then
    return "Event Code: Start Of Pre Close (P)"
  end
  if value == "C" then
    return "Event Code: End Of Day (C)"
  end

  return "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.event_code.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.event_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.event_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Event Code: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.event_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exchange For Physicals Flag: Package or exchange for physicals trade, TPAC or XFPH.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.exchange_for_physicals_flag = {}

-- Size: Exchange For Physicals Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.exchange_for_physicals_flag.size = 4

-- Display: Exchange For Physicals Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.exchange_for_physicals_flag.display = function(value)
  if value == "TPAC" then
    return "Exchange For Physicals Flag: Package Trade Excluding Exchange For Physicals (TPAC)"
  end
  if value == "XFPH" then
    return "Exchange For Physicals Flag: Exchange For Physicals Trade (XFPH)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Exchange For Physicals Flag: No Value"
  end

  return "Exchange For Physicals Flag: Unknown("..value..")"
end

-- Dissect: Exchange For Physicals Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.exchange_for_physicals_flag.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.exchange_for_physicals_flag.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.exchange_for_physicals_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Exchange For Physicals Flag: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.exchange_for_physicals_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fa Full Details Flag: FULJ for full details of an earlier four weeks aggregation trade.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fa_full_details_flag = {}

-- Size: Fa Full Details Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fa_full_details_flag.size = 4

-- Display: Fa Full Details Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fa_full_details_flag.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Fa Full Details Flag: No Value"
  end

  return "Fa Full Details Flag: "..value
end

-- Dissect: Fa Full Details Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fa_full_details_flag.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fa_full_details_flag.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fa_full_details_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Fa Full Details Flag: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.fa_full_details_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fifty Two Week Trade High: Not Applicable to TRADEcho

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fifty_two_week_trade_high = {}

-- Size: Fifty Two Week Trade High
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fifty_two_week_trade_high.size = 8

-- Display: Fifty Two Week Trade High
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fifty_two_week_trade_high.display = function(value)
  return "Fifty Two Week Trade High: "..value
end

-- Translate: Fifty Two Week Trade High
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fifty_two_week_trade_high.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Fifty Two Week Trade High
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fifty_two_week_trade_high.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fifty_two_week_trade_high.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fifty_two_week_trade_high.translate(raw)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fifty_two_week_trade_high.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.fifty_two_week_trade_high, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fifty Two Week Trade Low: Not Applicable to TRADEcho

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fifty_two_week_trade_low = {}

-- Size: Fifty Two Week Trade Low
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fifty_two_week_trade_low.size = 8

-- Display: Fifty Two Week Trade Low
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fifty_two_week_trade_low.display = function(value)
  return "Fifty Two Week Trade Low: "..value
end

-- Translate: Fifty Two Week Trade Low
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fifty_two_week_trade_low.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Fifty Two Week Trade Low
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fifty_two_week_trade_low.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fifty_two_week_trade_low.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fifty_two_week_trade_low.translate(raw)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fifty_two_week_trade_low.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.fifty_two_week_trade_low, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Four Weeks Aggregation Flag: FWAF when the trade is a four weeks aggregation trade.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.four_weeks_aggregation_flag = {}

-- Size: Four Weeks Aggregation Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.four_weeks_aggregation_flag.size = 4

-- Display: Four Weeks Aggregation Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.four_weeks_aggregation_flag.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Four Weeks Aggregation Flag: No Value"
  end

  return "Four Weeks Aggregation Flag: "..value
end

-- Dissect: Four Weeks Aggregation Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.four_weeks_aggregation_flag.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.four_weeks_aggregation_flag.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.four_weeks_aggregation_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Four Weeks Aggregation Flag: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.four_weeks_aggregation_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Group Id: Group/Segment ID if Request Level is 1. Blank if not.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.group_id = {}

-- Size: Group Id
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.group_id.size = 6

-- Display: Group Id
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.group_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Group Id: No Value"
  end

  return "Group Id: "..value
end

-- Dissect: Group Id
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.group_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.group_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.group_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Group Id: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.group_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Iau Paired Size: Not Applicable to TRADEcho

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.iau_paired_size = {}

-- Size: Iau Paired Size
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.iau_paired_size.size = 8

-- Parse: Iau Paired Size
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.iau_paired_size.parse = TvbRange.le_uint64

-- Display: Iau Paired Size
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.iau_paired_size.display = function(value)
  return "Iau Paired Size: "..value
end

-- Translate: Iau Paired Size
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.iau_paired_size.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Iau Paired Size
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.iau_paired_size.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.iau_paired_size.size
  local range = buffer(offset, length)
  local raw = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.iau_paired_size.parse(range)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.iau_paired_size.translate(raw)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.iau_paired_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.iau_paired_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Iau Price: Not Applicable to TRADEcho

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.iau_price = {}

-- Size: Iau Price
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.iau_price.size = 8

-- Display: Iau Price
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.iau_price.display = function(value)
  return "Iau Price: "..value
end

-- Translate: Iau Price
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.iau_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Iau Price
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.iau_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.iau_price.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.iau_price.translate(raw)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.iau_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.iau_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Imbalance Direction: Not Applicable to TRADEcho

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.imbalance_direction = {}

-- Size: Imbalance Direction
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.imbalance_direction.size = 1

-- Display: Imbalance Direction
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.imbalance_direction.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Imbalance Direction: No Value"
  end

  return "Imbalance Direction: "..value
end

-- Dissect: Imbalance Direction
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.imbalance_direction.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.imbalance_direction.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.imbalance_direction.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Imbalance Direction: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.imbalance_direction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Imbalance Quantity: Not Applicable to TRADEcho

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.imbalance_quantity = {}

-- Size: Imbalance Quantity
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.imbalance_quantity.size = 8

-- Parse: Imbalance Quantity
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.imbalance_quantity.parse = TvbRange.le_uint64

-- Display: Imbalance Quantity
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.imbalance_quantity.display = function(value)
  return "Imbalance Quantity: "..value
end

-- Translate: Imbalance Quantity
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.imbalance_quantity.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Imbalance Quantity
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.imbalance_quantity.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.imbalance_quantity.size
  local range = buffer(offset, length)
  local raw = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.imbalance_quantity.parse(range)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.imbalance_quantity.translate(raw)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.imbalance_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.imbalance_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument: GTP Instrument identifier if Request Level is 0. Blank if not.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument = {}

-- Size: Instrument
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument.size = 8

-- Parse: Instrument
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument.parse = TvbRange.le_uint64

-- Display: Instrument
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument.display = function(value)
  return "Instrument: "..value
end

-- Dissect: Instrument
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument.parse(range)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.instrument, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Identification Code: Instrument identification number (UPI or ISIN code).

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_identification_code = {}

-- Size: Instrument Identification Code
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_identification_code.size = 12

-- Display: Instrument Identification Code
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_identification_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Instrument Identification Code: No Value"
  end

  return "Instrument Identification Code: "..value
end

-- Dissect: Instrument Identification Code
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_identification_code.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_identification_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_identification_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Instrument Identification Code: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.instrument_identification_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Identification Code Type: Type of the instrument identification code.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_identification_code_type = {}

-- Size: Instrument Identification Code Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_identification_code_type.size = 4

-- Display: Instrument Identification Code Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_identification_code_type.display = function(value)
  if value == "UPI" then
    return "Instrument Identification Code Type: Unique Product Identifier (UPI)"
  end
  if value == "ISIN" then
    return "Instrument Identification Code Type: International Securities Identification Number (ISIN)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Instrument Identification Code Type: No Value"
  end

  return "Instrument Identification Code Type: Unknown("..value..")"
end

-- Dissect: Instrument Identification Code Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_identification_code_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_identification_code_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_identification_code_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Instrument Identification Code Type: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.instrument_identification_code_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Type: Indicates whether an OTC derivative is a swap, an option, or a forward. Blank if
-- not applicable.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_type = {}

-- Size: Instrument Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_type.size = 4

-- Display: Instrument Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_type.display = function(value)
  if value == "SWAP" then
    return "Instrument Type: Swaps (SWAP)"
  end
  if value == "OPTN" then
    return "Instrument Type: Option (OPTN)"
  end
  if value == "FORW" then
    return "Instrument Type: Forward (FORW)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Instrument Type: No Value"
  end

  return "Instrument Type: Unknown("..value..")"
end

-- Dissect: Instrument Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Instrument Type: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.instrument_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Isin: ISIN Code of an instrument.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.isin = {}

-- Size: Isin
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.isin.size = 12

-- Display: Isin
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.isin.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Isin: No Value"
  end

  return "Isin: "..value
end

-- Dissect: Isin
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.isin.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.isin.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.isin.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Isin: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.isin, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Trade Price: Not Applicable to TRADEcho

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.last_trade_price = {}

-- Size: Last Trade Price
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.last_trade_price.size = 8

-- Display: Last Trade Price
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.last_trade_price.display = function(value)
  return "Last Trade Price: "..value
end

-- Translate: Last Trade Price
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.last_trade_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Last Trade Price
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.last_trade_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.last_trade_price.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.last_trade_price.translate(raw)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.last_trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.last_trade_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Trade Quantity: Not Applicable to TRADEcho

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.last_trade_quantity = {}

-- Size: Last Trade Quantity
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.last_trade_quantity.size = 8

-- Parse: Last Trade Quantity
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.last_trade_quantity.parse = TvbRange.le_uint64

-- Display: Last Trade Quantity
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.last_trade_quantity.display = function(value)
  return "Last Trade Quantity: "..value
end

-- Translate: Last Trade Quantity
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.last_trade_quantity.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Last Trade Quantity
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.last_trade_quantity.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.last_trade_quantity.size
  local range = buffer(offset, length)
  local raw = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.last_trade_quantity.parse(range)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.last_trade_quantity.translate(raw)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.last_trade_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.last_trade_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Trade Time: Not Applicable to TRADEcho

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.last_trade_time = {}

-- Size: Last Trade Time
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.last_trade_time.size = 8

-- Parse: Last Trade Time
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.last_trade_time.parse = TvbRange.le_uint64

-- Dissect: Last Trade Time
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.last_trade_time.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.last_trade_time.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.last_trade_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.last_trade_time
  if lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.timestamp_format == 3 then field = omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.last_trade_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ld Full Details Flag: FULF for full details of an earlier limited details trade.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.ld_full_details_flag = {}

-- Size: Ld Full Details Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.ld_full_details_flag.size = 4

-- Display: Ld Full Details Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.ld_full_details_flag.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Ld Full Details Flag: No Value"
  end

  return "Ld Full Details Flag: "..value
end

-- Dissect: Ld Full Details Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.ld_full_details_flag.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.ld_full_details_flag.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.ld_full_details_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Ld Full Details Flag: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.ld_full_details_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lei Of Clearing House: Clearing house which the transaction will be cleared through. Blank if not
-- applicable.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.lei_of_clearing_house = {}

-- Size: Lei Of Clearing House
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.lei_of_clearing_house.size = 20

-- Display: Lei Of Clearing House
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.lei_of_clearing_house.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Lei Of Clearing House: No Value"
  end

  return "Lei Of Clearing House: "..value
end

-- Dissect: Lei Of Clearing House
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.lei_of_clearing_house.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.lei_of_clearing_house.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.lei_of_clearing_house.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Lei Of Clearing House: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.lei_of_clearing_house, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Length: Length of the message block including the header and all payload messages

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.length = {}

-- Size: Length
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.length.size = 2

-- Parse: Length
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.length.parse = TvbRange.le_uint

-- Display: Length
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.length.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.length.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.length.parse(range)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limited Details Flag: LMTF when the trade is a limited details trade.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.limited_details_flag = {}

-- Size: Limited Details Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.limited_details_flag.size = 4

-- Display: Limited Details Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.limited_details_flag.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Limited Details Flag: No Value"
  end

  return "Limited Details Flag: "..value
end

-- Dissect: Limited Details Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.limited_details_flag.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.limited_details_flag.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.limited_details_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Limited Details Flag: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.limited_details_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Login Status: Status of the login request.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.login_status = {}

-- Size: Login Status
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.login_status.size = 1

-- Display: Login Status
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.login_status.display = function(value)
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
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.login_status.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.login_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.login_status.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Login Status: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.login_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Closing Price Flag: CLSE for a benchmark transaction executed at the market closing price.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.market_closing_price_flag = {}

-- Size: Market Closing Price Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.market_closing_price_flag.size = 4

-- Display: Market Closing Price Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.market_closing_price_flag.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Market Closing Price Flag: No Value"
  end

  return "Market Closing Price Flag: "..value
end

-- Dissect: Market Closing Price Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.market_closing_price_flag.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.market_closing_price_flag.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.market_closing_price_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Market Closing Price Flag: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.market_closing_price_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Data Group: Identity of the market data group the payload messages relate to

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.market_data_group = {}

-- Size: Market Data Group
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.market_data_group.size = 1

-- Parse: Market Data Group
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.market_data_group.parse = TvbRange.string

-- Display: Market Data Group
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.market_data_group.display = function(value)
  return "Market Data Group: "..value
end

-- Dissect: Market Data Group
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.market_data_group.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.market_data_group.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.market_data_group.parse(range)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.market_data_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.market_data_group, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Mechanism: Market mechanism on which the transaction was executed.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.market_mechanism = {}

-- Size: Market Mechanism
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.market_mechanism.size = 1

-- Display: Market Mechanism
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.market_mechanism.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Market Mechanism: No Value"
  end

  if value == "1" then
    return "Market Mechanism: Central Limit Order Book (1)"
  end
  if value == "2" then
    return "Market Mechanism: Quote Driven Market (2)"
  end
  if value == "3" then
    return "Market Mechanism: Dark Order Book (3)"
  end
  if value == "4" then
    return "Market Mechanism: Off Book (4)"
  end
  if value == "5" then
    return "Market Mechanism: Periodic Auction (5)"
  end
  if value == "6" then
    return "Market Mechanism: Request For Quotes (6)"
  end
  if value == "7" then
    return "Market Mechanism: Any Other Including Hybrid (7)"
  end
  if value == "8" then
    return "Market Mechanism: Hybrid Market (8)"
  end
  if value == "9" then
    return "Market Mechanism: Other Market (9)"
  end

  return "Market Mechanism: Unknown("..value..")"
end

-- Dissect: Market Mechanism
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.market_mechanism.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.market_mechanism.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.market_mechanism.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Market Mechanism: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.market_mechanism, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Matched Principal Trade Flag: MTCH when the trade is a matched principal trade.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.matched_principal_trade_flag = {}

-- Size: Matched Principal Trade Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.matched_principal_trade_flag.size = 4

-- Display: Matched Principal Trade Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.matched_principal_trade_flag.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Matched Principal Trade Flag: No Value"
  end

  return "Matched Principal Trade Flag: "..value
end

-- Dissect: Matched Principal Trade Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.matched_principal_trade_flag.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.matched_principal_trade_flag.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.matched_principal_trade_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Matched Principal Trade Flag: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.matched_principal_trade_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Maturity Date Of The Contract: Termination date of the financial instrument's contract. Blank if
-- not applicable.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.maturity_date_of_the_contract = {}

-- Size: Maturity Date Of The Contract
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.maturity_date_of_the_contract.size = 10

-- Parse: Maturity Date Of The Contract
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.maturity_date_of_the_contract.parse = TvbRange.string

-- Display: Maturity Date Of The Contract
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.maturity_date_of_the_contract.display = function(value)
  -- Check if field has value
  if value == nil or value:match("^%s*$") ~= nil then
    return "Maturity Date Of The Contract: No Value"
  end

  return "Maturity Date Of The Contract: "..value
end

-- Dissect: Maturity Date Of The Contract
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.maturity_date_of_the_contract.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.maturity_date_of_the_contract.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.maturity_date_of_the_contract.parse(range)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.maturity_date_of_the_contract.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Maturity Date Of The Contract: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.maturity_date_of_the_contract, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Count: Number of payload messages that will follow the header

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message_count = {}

-- Size: Message Count
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message_count.size = 1

-- Parse: Message Count
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message_count.parse = TvbRange.uint

-- Display: Message Count
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message_count.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message_count.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message_count.parse(range)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.message_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Length: Length of message including this field

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message_length = {}

-- Size: Message Length
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message_length.size = 2

-- Parse: Message Length
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message_length.parse = TvbRange.le_uint

-- Display: Message Length
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message_length.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message_length.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message_length.parse(range)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.message_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Type: Code identifying this message type

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message_type = {}

-- Size: Message Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message_type.size = 1

-- Parse: Message Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message_type.parse = TvbRange.uint

-- Display: Message Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message_type.display = function(value)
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
  if value == 0x70 then
    return "Message Type: Instrument Directory Message (0x70)"
  end
  if value == 0x48 then
    return "Message Type: Instrument Status Message (0x48)"
  end
  if value == 0x6b then
    return "Message Type: Statistics Snapshot Message (0x6b)"
  end
  if value == 0x54 then
    return "Message Type: Mifid Ii Trade Report Message (0x54)"
  end

  return "Message Type: Unknown("..string.format("0x%02X", value)..")"
end

-- Dissect: Message Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message_type.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message_type.parse(range)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Missing Price Price Conditions: Missing Price (ESMA) / Price Conditions (FCA), PNDG or NOAP.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.missing_price_price_conditions = {}

-- Size: Missing Price Price Conditions
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.missing_price_price_conditions.size = 4

-- Display: Missing Price Price Conditions
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.missing_price_price_conditions.display = function(value)
  if value == "PNDG" then
    return "Missing Price Price Conditions: Price Is Currently Not Available But Pending (PNDG)"
  end
  if value == "NOAP" then
    return "Missing Price Price Conditions: Price Is Not Applicable (NOAP)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Missing Price Price Conditions: No Value"
  end

  return "Missing Price Price Conditions: Unknown("..value..")"
end

-- Dissect: Missing Price Price Conditions
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.missing_price_price_conditions.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.missing_price_price_conditions.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.missing_price_price_conditions.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Missing Price Price Conditions: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.missing_price_price_conditions, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Modification Indicator: Modification indicator short code.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.modification_indicator = {}

-- Size: Modification Indicator
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.modification_indicator.size = 1

-- Display: Modification Indicator
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.modification_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Modification Indicator: No Value"
  end

  if value == "C" then
    return "Modification Indicator: Trade Cancellation (C)"
  end
  if value == "A" then
    return "Modification Indicator: Trade Amendment (A)"
  end
  if value == "-" then
    return "Modification Indicator: New Trade (-)"
  end

  return "Modification Indicator: Unknown("..value..")"
end

-- Dissect: Modification Indicator
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.modification_indicator.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.modification_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.modification_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Modification Indicator: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.modification_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Negotiation Indicator: Negotiation indicator short code.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.negotiation_indicator = {}

-- Size: Negotiation Indicator
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.negotiation_indicator.size = 1

-- Display: Negotiation Indicator
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.negotiation_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Negotiation Indicator: No Value"
  end

  if value == "N" then
    return "Negotiation Indicator: Negotiation Trade (N)"
  end
  if value == "1" then
    return "Negotiation Indicator: Negotiated Trade In Liquid Financial Instruments (1)"
  end
  if value == "2" then
    return "Negotiation Indicator: Negotiated Trade In Illiquid Financial Instruments (2)"
  end
  if value == "3" then
    return "Negotiation Indicator: Negotiated Trade Subject To Conditions Other Than The Current Market Price (3)"
  end
  if value == "7" then
    return "Negotiation Indicator: Negotiated Trade Larger Than Lis Brought Onto A Venue (7)"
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
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.negotiation_indicator.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.negotiation_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.negotiation_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Negotiation Indicator: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.negotiation_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Negotiation Trade Flag: NEGO when the trade is a negotiation trade.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.negotiation_trade_flag = {}

-- Size: Negotiation Trade Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.negotiation_trade_flag.size = 4

-- Display: Negotiation Trade Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.negotiation_trade_flag.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Negotiation Trade Flag: No Value"
  end

  return "Negotiation Trade Flag: "..value
end

-- Dissect: Negotiation Trade Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.negotiation_trade_flag.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.negotiation_trade_flag.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.negotiation_trade_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Negotiation Trade Flag: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.negotiation_trade_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- New End Time: Not Applicable to TRADEcho

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.new_end_time = {}

-- Size: New End Time
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.new_end_time.size = 6

-- Display: New End Time
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.new_end_time.display = function(value)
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
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.new_end_time.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.new_end_time.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.new_end_time.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "New End Time: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.new_end_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Non Price Contribution To Discovery: TNCP when the trade does not contribute to the price
-- discovery process.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.non_price_contribution_to_discovery = {}

-- Size: Non Price Contribution To Discovery
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.non_price_contribution_to_discovery.size = 4

-- Display: Non Price Contribution To Discovery
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.non_price_contribution_to_discovery.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Non Price Contribution To Discovery: No Value"
  end

  return "Non Price Contribution To Discovery: "..value
end

-- Dissect: Non Price Contribution To Discovery
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.non_price_contribution_to_discovery.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.non_price_contribution_to_discovery.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.non_price_contribution_to_discovery.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Non Price Contribution To Discovery: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.non_price_contribution_to_discovery, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Non Price Forming Transactions Flag: NPFT when the trade is a non-price forming trade.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.non_price_forming_transactions_flag = {}

-- Size: Non Price Forming Transactions Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.non_price_forming_transactions_flag.size = 4

-- Display: Non Price Forming Transactions Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.non_price_forming_transactions_flag.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Non Price Forming Transactions Flag: No Value"
  end

  return "Non Price Forming Transactions Flag: "..value
end

-- Dissect: Non Price Forming Transactions Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.non_price_forming_transactions_flag.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.non_price_forming_transactions_flag.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.non_price_forming_transactions_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Non Price Forming Transactions Flag: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.non_price_forming_transactions_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Notation Of The Quantity In Measurement Unit: Indication of measurement units used to represent
-- the value in the Quantity in Measurement Unit.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.notation_of_the_quantity_in_measurement_unit = {}

-- Size: Notation Of The Quantity In Measurement Unit
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.notation_of_the_quantity_in_measurement_unit.size = 25

-- Display: Notation Of The Quantity In Measurement Unit
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.notation_of_the_quantity_in_measurement_unit.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Notation Of The Quantity In Measurement Unit: No Value"
  end

  return "Notation Of The Quantity In Measurement Unit: "..value
end

-- Dissect: Notation Of The Quantity In Measurement Unit
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.notation_of_the_quantity_in_measurement_unit.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.notation_of_the_quantity_in_measurement_unit.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.notation_of_the_quantity_in_measurement_unit.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Notation Of The Quantity In Measurement Unit: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.notation_of_the_quantity_in_measurement_unit, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Notional Amount: Notional value relevant to the security, limited to a precision of
-- {DECIMAL-19/18}.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.notional_amount = {}

-- Size: Notional Amount
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.notional_amount.size = 20

-- Display: Notional Amount
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.notional_amount.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.notional_amount.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Notional Amount: No Value"
  end

  return "Notional Amount: "..text
end

-- Dissect: Notional Amount
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.notional_amount.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.notional_amount.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    value = 0
    tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.notional_amount, range, value, "Notional Amount: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.notional_amount, range, value, "Notional Amount: Not Applicable")
    item:add_proto_expert_info(omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.experts.not_a_number, "Notional Amount is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.notional_amount.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.notional_amount, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Notional Currency: Major currency in which the notional amount is denominated.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.notional_currency = {}

-- Size: Notional Currency
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.notional_currency.size = 3

-- Display: Notional Currency
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.notional_currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Notional Currency: No Value"
  end

  return "Notional Currency: "..value
end

-- Dissect: Notional Currency
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.notional_currency.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.notional_currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.notional_currency.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Notional Currency: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.notional_currency, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Notional Schedule: Indicates whether the swap has a constant, accreting, amortising or customised
-- notional schedule. Blank if not applicable.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.notional_schedule = {}

-- Size: Notional Schedule
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.notional_schedule.size = 4

-- Display: Notional Schedule
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.notional_schedule.display = function(value)
  if value == "CONS" then
    return "Notional Schedule: Constant (CONS)"
  end
  if value == "ACCR" then
    return "Notional Schedule: Accreting (ACCR)"
  end
  if value == "AMOR" then
    return "Notional Schedule: Amortising (AMOR)"
  end
  if value == "CUST" then
    return "Notional Schedule: Customised (CUST)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Notional Schedule: No Value"
  end

  return "Notional Schedule: Unknown("..value..")"
end

-- Dissect: Notional Schedule
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.notional_schedule.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.notional_schedule.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.notional_schedule.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Notional Schedule: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.notional_schedule, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Nt Large In Scale Flag: NTLS for a negotiated trade larger than LIS brought onto a venue.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.nt_large_in_scale_flag = {}

-- Size: Nt Large In Scale Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.nt_large_in_scale_flag.size = 4

-- Display: Nt Large In Scale Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.nt_large_in_scale_flag.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Nt Large In Scale Flag: No Value"
  end

  return "Nt Large In Scale Flag: "..value
end

-- Dissect: Nt Large In Scale Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.nt_large_in_scale_flag.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.nt_large_in_scale_flag.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.nt_large_in_scale_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Nt Large In Scale Flag: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.nt_large_in_scale_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Nt Liquidity Flag: Negotiated trade liquidity indication, NLIQ or OILQ.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.nt_liquidity_flag = {}

-- Size: Nt Liquidity Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.nt_liquidity_flag.size = 4

-- Display: Nt Liquidity Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.nt_liquidity_flag.display = function(value)
  if value == "NLIQ" then
    return "Nt Liquidity Flag: Negotiated Trade In Liquid Financial Instruments (NLIQ)"
  end
  if value == "OILQ" then
    return "Nt Liquidity Flag: Negotiated Trade In Illiquid Financial Instruments (OILQ)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Nt Liquidity Flag: No Value"
  end

  return "Nt Liquidity Flag: Unknown("..value..")"
end

-- Dissect: Nt Liquidity Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.nt_liquidity_flag.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.nt_liquidity_flag.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.nt_liquidity_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Nt Liquidity Flag: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.nt_liquidity_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Nt Pre Trade Transparency Flag: NETW for a negotiated trade with a pre trade transparency waiver.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.nt_pre_trade_transparency_flag = {}

-- Size: Nt Pre Trade Transparency Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.nt_pre_trade_transparency_flag.size = 4

-- Display: Nt Pre Trade Transparency Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.nt_pre_trade_transparency_flag.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Nt Pre Trade Transparency Flag: No Value"
  end

  return "Nt Pre Trade Transparency Flag: "..value
end

-- Dissect: Nt Pre Trade Transparency Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.nt_pre_trade_transparency_flag.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.nt_pre_trade_transparency_flag.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.nt_pre_trade_transparency_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Nt Pre Trade Transparency Flag: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.nt_pre_trade_transparency_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Nt Price Conditions Flag: PRIC when the negotiated trade is subject to conditions other than the
-- current market price.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.nt_price_conditions_flag = {}

-- Size: Nt Price Conditions Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.nt_price_conditions_flag.size = 4

-- Display: Nt Price Conditions Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.nt_price_conditions_flag.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Nt Price Conditions Flag: No Value"
  end

  return "Nt Price Conditions Flag: "..value
end

-- Dissect: Nt Price Conditions Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.nt_price_conditions_flag.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.nt_price_conditions_flag.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.nt_price_conditions_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Nt Price Conditions Flag: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.nt_price_conditions_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Trades: Count of all trades for the day.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.number_of_trades = {}

-- Size: Number Of Trades
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.number_of_trades.size = 4

-- Parse: Number Of Trades
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.number_of_trades.parse = TvbRange.le_uint

-- Display: Number Of Trades
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.number_of_trades.display = function(value)
  return "Number Of Trades: "..value
end

-- Dissect: Number Of Trades
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.number_of_trades.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.number_of_trades.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.number_of_trades.parse(range)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.number_of_trades.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.number_of_trades, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Trades On Book Only: Count of trades for the day excluding off-book trades.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.number_of_trades_on_book_only = {}

-- Size: Number Of Trades On Book Only
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.number_of_trades_on_book_only.size = 4

-- Parse: Number Of Trades On Book Only
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.number_of_trades_on_book_only.parse = TvbRange.le_uint

-- Display: Number Of Trades On Book Only
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.number_of_trades_on_book_only.display = function(value)
  return "Number Of Trades On Book Only: "..value
end

-- Dissect: Number Of Trades On Book Only
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.number_of_trades_on_book_only.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.number_of_trades_on_book_only.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.number_of_trades_on_book_only.parse(range)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.number_of_trades_on_book_only.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.number_of_trades_on_book_only, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Off Book Automated Indicator: Off book automated indicator.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.off_book_automated_indicator = {}

-- Size: Off Book Automated Indicator
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.off_book_automated_indicator.size = 1

-- Display: Off Book Automated Indicator
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.off_book_automated_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Off Book Automated Indicator: No Value"
  end

  if value == "M" then
    return "Off Book Automated Indicator: Off Book Non Automated (M)"
  end
  if value == "Q" then
    return "Off Book Automated Indicator: Off Book Automated (Q)"
  end
  if value == "-" then
    return "Off Book Automated Indicator: Unspecified Or Does Not Apply (-)"
  end

  return "Off Book Automated Indicator: Unknown("..value..")"
end

-- Dissect: Off Book Automated Indicator
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.off_book_automated_indicator.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.off_book_automated_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.off_book_automated_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Off Book Automated Indicator: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.off_book_automated_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Official Closing Price: Not Applicable to TRADEcho

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.official_closing_price = {}

-- Size: Official Closing Price
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.official_closing_price.size = 8

-- Display: Official Closing Price
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.official_closing_price.display = function(value)
  return "Official Closing Price: "..value
end

-- Translate: Official Closing Price
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.official_closing_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Official Closing Price
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.official_closing_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.official_closing_price.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.official_closing_price.translate(raw)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.official_closing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.official_closing_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Official Opening Price: Not Applicable to TRADEcho

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.official_opening_price = {}

-- Size: Official Opening Price
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.official_opening_price.size = 8

-- Display: Official Opening Price
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.official_opening_price.display = function(value)
  return "Official Opening Price: "..value
end

-- Translate: Official Opening Price
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.official_opening_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Official Opening Price
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.official_opening_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.official_opening_price.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.official_opening_price.translate(raw)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.official_opening_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.official_opening_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Opening Price Indicator: Not Applicable to TRADEcho

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.opening_price_indicator = {}

-- Size: Opening Price Indicator
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.opening_price_indicator.size = 1

-- Display: Opening Price Indicator
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.opening_price_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Opening Price Indicator: No Value"
  end

  return "Opening Price Indicator: "..value
end

-- Dissect: Opening Price Indicator
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.opening_price_indicator.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.opening_price_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.opening_price_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Opening Price Indicator: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.opening_price_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Book Type: Order book type the status applies to.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.order_book_type = {}

-- Size: Order Book Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.order_book_type.size = 1

-- Parse: Order Book Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.order_book_type.parse = TvbRange.uint

-- Display: Order Book Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.order_book_type.labels = {
  [2] = "Order Book Type: Off Book (2)",
}

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.order_book_type.display = function(value)
  return lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.order_book_type.labels[value] or "Order Book Type: Unknown("..value..")"
end

-- Dissect: Order Book Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.order_book_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.order_book_type.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.order_book_type.parse(range)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.order_book_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.order_book_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Portfolio Transaction Flag: PORT when the trade is a portfolio trade.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.portfolio_transaction_flag = {}

-- Size: Portfolio Transaction Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.portfolio_transaction_flag.size = 4

-- Display: Portfolio Transaction Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.portfolio_transaction_flag.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Portfolio Transaction Flag: No Value"
  end

  return "Portfolio Transaction Flag: "..value
end

-- Dissect: Portfolio Transaction Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.portfolio_transaction_flag.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.portfolio_transaction_flag.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.portfolio_transaction_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Portfolio Transaction Flag: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.portfolio_transaction_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Post Trade Deferral Reason: Post trade deferral reason short code.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.post_trade_deferral_reason = {}

-- Size: Post Trade Deferral Reason
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.post_trade_deferral_reason.size = 1

-- Display: Post Trade Deferral Reason
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.post_trade_deferral_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Post Trade Deferral Reason: No Value"
  end

  if value == "2" then
    return "Post Trade Deferral Reason: Non Immediate Publication Deferral For Large In Scale (2)"
  end
  if value == "3" then
    return "Post Trade Deferral Reason: Non Immediate Publication Deferral For Illiquid Instrument (3)"
  end
  if value == "4" then
    return "Post Trade Deferral Reason: Non Immediate Publication Deferral For Size Specific (4)"
  end
  if value == "5" then
    return "Post Trade Deferral Reason: Non Immediate Publication Deferrals Of Illiquid Instrument And Size Specific (5)"
  end
  if value == "6" then
    return "Post Trade Deferral Reason: Non Immediate Publication Deferrals Of Illiquid Instrument And Large In Scale (6)"
  end
  if value == "A" then
    return "Post Trade Deferral Reason: Non Immediate Publication Deferral For Medium Size Liquid Market (A)"
  end
  if value == "B" then
    return "Post Trade Deferral Reason: Non Immediate Publication Deferral For Medium Size Illiquid Market (B)"
  end
  if value == "C" then
    return "Post Trade Deferral Reason: Non Immediate Publication Deferral For Large Size Liquid Market (C)"
  end
  if value == "D" then
    return "Post Trade Deferral Reason: Non Immediate Publication Deferral For Large Size Illiquid Market (D)"
  end
  if value == "E" then
    return "Post Trade Deferral Reason: Non Immediate Publication Deferral For Very Large Size Liquid Market (E)"
  end
  if value == "F" then
    return "Post Trade Deferral Reason: Non Immediate Publication Deferral For Very Large Size Illiquid Market (F)"
  end
  if value == "G" then
    return "Post Trade Deferral Reason: Non Immediate Publication Deferral For Et Cs Et Ns Sf Ps Emission Allowances (G)"
  end
  if value == "-" then
    return "Post Trade Deferral Reason: Immediate Publication (-)"
  end

  return "Post Trade Deferral Reason: Unknown("..value..")"
end

-- Dissect: Post Trade Deferral Reason
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.post_trade_deferral_reason.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.post_trade_deferral_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.post_trade_deferral_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Post Trade Deferral Reason: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.post_trade_deferral_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: The trade price, limited to a precision of {DECIMAL-19/18}. Will be set to default value
-- (20 spaces) if there is a pending price (PNDG). In case of transactions under ESMA jurisdiction,
-- will be set to default value (20 spaces) if price is not available (NOAP).

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price = {}

-- Size: Price
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price.size = 20

-- Display: Price
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Price: No Value"
  end

  return "Price: "..text
end

-- Dissect: Price
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    value = 0
    tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.price, range, value, "Price: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.price, range, value, "Price: Not Applicable")
    item:add_proto_expert_info(omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.experts.not_a_number, "Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Band Tolerances: Not Applicable to TRADEcho

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price_band_tolerances = {}

-- Size: Price Band Tolerances
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price_band_tolerances.size = 8

-- Display: Price Band Tolerances
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price_band_tolerances.display = function(value)
  return "Price Band Tolerances: "..value
end

-- Translate: Price Band Tolerances
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price_band_tolerances.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Price Band Tolerances
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price_band_tolerances.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price_band_tolerances.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price_band_tolerances.translate(raw)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price_band_tolerances.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.price_band_tolerances, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Formation Indicator: Price formation indicator short code.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price_formation_indicator = {}

-- Size: Price Formation Indicator
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price_formation_indicator.size = 1

-- Display: Price Formation Indicator
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price_formation_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Price Formation Indicator: No Value"
  end

  if value == "P" then
    return "Price Formation Indicator: Plain Vanilla Trade (P)"
  end
  if value == "T" then
    return "Price Formation Indicator: Non Price Forming Trade (T)"
  end
  if value == "J" then
    return "Price Formation Indicator: Trade Not Contributing To Price Discovery (J)"
  end
  if value == "N" then
    return "Price Formation Indicator: Pending Price (N)"
  end
  if value == "Z" then
    return "Price Formation Indicator: Price Is Not Applicable (Z)"
  end

  return "Price Formation Indicator: Unknown("..value..")"
end

-- Dissect: Price Formation Indicator
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price_formation_indicator.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price_formation_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price_formation_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Price Formation Indicator: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.price_formation_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Major Currency Price Currency: Major currency in which the price is expressed (applicable
-- if the price is expressed as monetary value). Currency Code as per ISO 4217. Price Major Currency
-- (FCA 2017/587) / Price Currency (ESMA, FCA 2017/583).

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price_major_currency_price_currency = {}

-- Size: Price Major Currency Price Currency
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price_major_currency_price_currency.size = 3

-- Display: Price Major Currency Price Currency
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price_major_currency_price_currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Price Major Currency Price Currency: No Value"
  end

  return "Price Major Currency Price Currency: "..value
end

-- Dissect: Price Major Currency Price Currency
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price_major_currency_price_currency.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price_major_currency_price_currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price_major_currency_price_currency.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Price Major Currency Price Currency: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.price_major_currency_price_currency, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Notation: Indicates if the price is expressed in monetary value, in percentage or yield.
-- Will be set to default value (4 spaces) if not available.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price_notation = {}

-- Size: Price Notation
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price_notation.size = 4

-- Display: Price Notation
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price_notation.display = function(value)
  if value == "MONE" then
    return "Price Notation: Monetary Value (MONE)"
  end
  if value == "PERC" then
    return "Price Notation: Percentage (PERC)"
  end
  if value == "YIEL" then
    return "Price Notation: Yield (YIEL)"
  end
  if value == "BAPO" then
    return "Price Notation: Basis Point (BAPO)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Price Notation: No Value"
  end

  return "Price Notation: Unknown("..value..")"
end

-- Dissect: Price Notation
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price_notation.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price_notation.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price_notation.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Price Notation: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.price_notation, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pt Deferral Reason Flag: Post trade deferral reason, SIZE or LRGS.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.pt_deferral_reason_flag = {}

-- Size: Pt Deferral Reason Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.pt_deferral_reason_flag.size = 4

-- Display: Pt Deferral Reason Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.pt_deferral_reason_flag.display = function(value)
  if value == "SIZE" then
    return "Pt Deferral Reason Flag: Non Immediate Publication Deferral For Size Specific (SIZE)"
  end
  if value == "LRGS" then
    return "Pt Deferral Reason Flag: Non Immediate Publication Deferral For Large In Scale (LRGS)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Pt Deferral Reason Flag: No Value"
  end

  return "Pt Deferral Reason Flag: Unknown("..value..")"
end

-- Dissect: Pt Deferral Reason Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.pt_deferral_reason_flag.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.pt_deferral_reason_flag.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.pt_deferral_reason_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Pt Deferral Reason Flag: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.pt_deferral_reason_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pt Illiquid Flag: ILQD when publication is deferred for an illiquid instrument.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.pt_illiquid_flag = {}

-- Size: Pt Illiquid Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.pt_illiquid_flag.size = 4

-- Display: Pt Illiquid Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.pt_illiquid_flag.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Pt Illiquid Flag: No Value"
  end

  return "Pt Illiquid Flag: "..value
end

-- Dissect: Pt Illiquid Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.pt_illiquid_flag.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.pt_illiquid_flag.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.pt_illiquid_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Pt Illiquid Flag: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.pt_illiquid_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Publication Date And Time: Date and time when the transaction was published.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.publication_date_and_time = {}

-- Size: Publication Date And Time
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.publication_date_and_time.size = 27

-- Dissect: Publication Date And Time
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.publication_date_and_time.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.publication_date_and_time.size
  local range = buffer(offset, length)
  local text = range:string():gsub("[%z ]+$", "")

  -- The preference picks the field declared in its time base
  local field = omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.publication_date_and_time_utc
  if lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.timestamp_format == 2 then field = omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.publication_date_and_time end

  -- The text read as a date; anything else leaves the parts nil, and fill alone is no value
  local year, month, day, hour, minute, second, fraction = text:match("^(%d%d%d%d)%-(%d%d)%-(%d%d)T(%d%d):(%d%d):(%d%d)%.(%d%d%d%d%d%d)Z$")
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
  local nanos = tonumber(fraction) * 1000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, text
end

-----------------------------------------------------------------------
-- Quantity: The number of units of the financial instrument or the number of derivative contracts
-- in the trade, limited to a precision of {DECIMAL-19/18}. Will be set to default value (20 spaces)
-- if quantity is not available. In case of transactions under FCA jurisdiction, will be set to
-- default value (20 spaces) if the traded security is a bond.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.quantity = {}

-- Size: Quantity
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.quantity.size = 20

-- Display: Quantity
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.quantity.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.quantity.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Quantity: No Value"
  end

  return "Quantity: "..text
end

-- Dissect: Quantity
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.quantity.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.quantity.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    value = 0
    tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.quantity, range, value, "Quantity: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.quantity, range, value, "Quantity: Not Applicable")
    item:add_proto_expert_info(omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.experts.not_a_number, "Quantity is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity In Measurement Unit: The Quantity in Measurement Unit, limited to a precision of IEEE
-- 754 Double Standard.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.quantity_in_measurement_unit = {}

-- Size: Quantity In Measurement Unit
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.quantity_in_measurement_unit.size = 20

-- Display: Quantity In Measurement Unit
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.quantity_in_measurement_unit.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.quantity_in_measurement_unit.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Quantity In Measurement Unit: No Value"
  end

  return "Quantity In Measurement Unit: "..text
end

-- Dissect: Quantity In Measurement Unit
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.quantity_in_measurement_unit.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.quantity_in_measurement_unit.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    value = 0
    tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.quantity_in_measurement_unit, range, value, "Quantity In Measurement Unit: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.quantity_in_measurement_unit, range, value, "Quantity In Measurement Unit: Not Applicable")
    item:add_proto_expert_info(omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.experts.not_a_number, "Quantity In Measurement Unit is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.quantity_in_measurement_unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.quantity_in_measurement_unit, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Recovery Status: Status of the recovery request.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.recovery_status = {}

-- Size: Recovery Status
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.recovery_status.size = 1

-- Display: Recovery Status
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.recovery_status.display = function(value)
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
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.recovery_status.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.recovery_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.recovery_status.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Recovery Status: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.recovery_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Recovery Type: The type of messages to be replayed.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.recovery_type = {}

-- Size: Recovery Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.recovery_type.size = 1

-- Parse: Recovery Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.recovery_type.parse = TvbRange.uint

-- Display: Recovery Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.recovery_type.labels = {
  [0] = "Recovery Type: Instrument Directory (0)",
  [1] = "Recovery Type: Order Book Not Applicable To Mi Fid Ii Post Trade (1)",
  [2] = "Recovery Type: All Trades (2)",
  [3] = "Recovery Type: Statistics (3)",
  [4] = "Recovery Type: Instrument Status (4)",
  [5] = "Recovery Type: Reserved (5)",
  [6] = "Recovery Type: System Event (6)",
}

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.recovery_type.display = function(value)
  return lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.recovery_type.labels[value] or "Recovery Type: Unknown("..value..")"
end

-- Dissect: Recovery Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.recovery_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.recovery_type.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.recovery_type.parse(range)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.recovery_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.recovery_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reference Price Indicator: Reference price indicator short code.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reference_price_indicator = {}

-- Size: Reference Price Indicator
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reference_price_indicator.size = 1

-- Display: Reference Price Indicator
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reference_price_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Reference Price Indicator: No Value"
  end

  if value == "B" then
    return "Reference Price Indicator: Benchmark Trade (B)"
  end
  if value == "S" then
    return "Reference Price Indicator: Reference Price Trade (S)"
  end
  if value == "O" then
    return "Reference Price Indicator: Benchmark Trade And Portfolio Transaction And Contingent Transaction (O)"
  end
  if value == "N" then
    return "Reference Price Indicator: Portfolio Transaction And Contingent Transaction (N)"
  end
  if value == "M" then
    return "Reference Price Indicator: Benchmark Trade And Contingent Transaction (M)"
  end
  if value == "Y" then
    return "Reference Price Indicator: Benchmark Trade And Portfolio Transaction (Y)"
  end
  if value == "C" then
    return "Reference Price Indicator: Contingent Transaction (C)"
  end
  if value == "P" then
    return "Reference Price Indicator: Portfolio Transaction (P)"
  end
  if value == "1" then
    return "Reference Price Indicator: Market Closing Price (1)"
  end
  if value == "2" then
    return "Reference Price Indicator: Market Closing Price And Portfolio Transaction (2)"
  end
  if value == "6" then
    return "Reference Price Indicator: Reference Price Trade And Market Closing Price (6)"
  end
  if value == "-" then
    return "Reference Price Indicator: Not A Reference Price Trade (-)"
  end

  return "Reference Price Indicator: Unknown("..value..")"
end

-- Dissect: Reference Price Indicator
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reference_price_indicator.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reference_price_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reference_price_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Reference Price Indicator: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.reference_price_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reference Price Transaction Flag: RFPT when the trade is a reference price trade.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reference_price_transaction_flag = {}

-- Size: Reference Price Transaction Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reference_price_transaction_flag.size = 4

-- Display: Reference Price Transaction Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reference_price_transaction_flag.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Reference Price Transaction Flag: No Value"
  end

  return "Reference Price Transaction Flag: "..value
end

-- Dissect: Reference Price Transaction Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reference_price_transaction_flag.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reference_price_transaction_flag.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reference_price_transaction_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Reference Price Transaction Flag: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.reference_price_transaction_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Request Id: The value set in this will be echoed back in the corresponding Recovery Response and
-- Recovery Complete. The system will not validate uniqueness of the set value.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.request_id = {}

-- Size: Request Id
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.request_id.size = 4

-- Parse: Request Id
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.request_id.parse = TvbRange.le_uint

-- Display: Request Id
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.request_id.display = function(value)
  return "Request Id: "..value
end

-- Dissect: Request Id
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.request_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.request_id.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.request_id.parse(range)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.request_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.request_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Request Level: Defines the level of the request.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.request_level = {}

-- Size: Request Level
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.request_level.size = 1

-- Parse: Request Level
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.request_level.parse = TvbRange.uint

-- Display: Request Level
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.request_level.labels = {
  [0] = "Request Level: Instrument (0)",
  [1] = "Request Level: Group Segment (1)",
  [2] = "Request Level: Multicast Channel (2)",
}

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.request_level.display = function(value)
  return lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.request_level.labels[value] or "Request Level: Unknown("..value..")"
end

-- Dissect: Request Level
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.request_level.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.request_level.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.request_level.parse(range)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.request_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.request_level, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Request Order Book Type: Only considered if the Request Level is 0. If specified, only data
-- related to the specified order book type is provided. If not specified, data for all available
-- book types for the instrument are provided. For Recovery Type = 3 (Statistics) this has to be set
-- to '0' = All.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.request_order_book_type = {}

-- Size: Request Order Book Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.request_order_book_type.size = 1

-- Parse: Request Order Book Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.request_order_book_type.parse = TvbRange.uint

-- Display: Request Order Book Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.request_order_book_type.labels = {
  [0] = "Request Order Book Type: All Books (0)",
  [2] = "Request Order Book Type: Off Book (2)",
}

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.request_order_book_type.display = function(value)
  return lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.request_order_book_type.labels[value] or "Request Order Book Type: Unknown("..value..")"
end

-- Dissect: Request Order Book Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.request_order_book_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.request_order_book_type.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.request_order_book_type.parse(range)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.request_order_book_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.request_order_book_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 1: Reserved for future use.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_1 = {}

-- Size: Reserved 1
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_1.size = 1

-- Parse: Reserved 1
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_1.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_1.parse(range):tohex(false, " ")
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 12: Reserved for future use.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_12 = {}

-- Size: Reserved 12
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_12.size = 12

-- Parse: Reserved 12
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_12.parse = TvbRange.bytes

-- Display: Reserved 12
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_12.display = function(value)
  return "Reserved 12: "..value
end

-- Dissect: Reserved 12
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_12.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_12.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_12.parse(range):tohex(false, " ")
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_12.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.reserved_12, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 4: Reserved for future use.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_4 = {}

-- Size: Reserved 4
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_4.size = 4

-- Parse: Reserved 4
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_4.parse = TvbRange.bytes

-- Display: Reserved 4
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_4.display = function(value)
  return "Reserved 4: "..value
end

-- Dissect: Reserved 4
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_4.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_4.parse(range):tohex(false, " ")
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.reserved_4, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 8: Reserved for future use.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_8 = {}

-- Size: Reserved 8
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_8.size = 8

-- Parse: Reserved 8
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_8.parse = TvbRange.bytes

-- Display: Reserved 8
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_8.display = function(value)
  return "Reserved 8: "..value
end

-- Dissect: Reserved 8
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_8.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_8.parse(range):tohex(false, " ")
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.reserved_8, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Roll Convention: Code used to determine whether an OTC interest derivative contract uses the
-- calendar, the IMM or any other (non-standard) roll convention. Blank if not applicable.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.roll_convention = {}

-- Size: Roll Convention
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.roll_convention.size = 4

-- Display: Roll Convention
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.roll_convention.display = function(value)
  if value == "IMMX" then
    return "Roll Convention: Imm (IMMX)"
  end
  if value == "STDX" then
    return "Roll Convention: Calendar (STDX)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Roll Convention: No Value"
  end

  return "Roll Convention: Unknown("..value..")"
end

-- Dissect: Roll Convention
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.roll_convention.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.roll_convention.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.roll_convention.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Roll Convention: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.roll_convention, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Second Reserved 1: Reserved for future use.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.second_reserved_1 = {}

-- Size: Second Reserved 1
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.second_reserved_1.size = 1

-- Parse: Second Reserved 1
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.second_reserved_1.parse = TvbRange.bytes

-- Display: Second Reserved 1
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.second_reserved_1.display = function(value)
  return "Second Reserved 1: "..value
end

-- Dissect: Second Reserved 1
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.second_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.second_reserved_1.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.second_reserved_1.parse(range):tohex(false, " ")
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.second_reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.second_reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Second Reserved 8: Reserved for future use.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.second_reserved_8 = {}

-- Size: Second Reserved 8
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.second_reserved_8.size = 8

-- Parse: Second Reserved 8
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.second_reserved_8.parse = TvbRange.bytes

-- Display: Second Reserved 8
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.second_reserved_8.display = function(value)
  return "Second Reserved 8: "..value
end

-- Dissect: Second Reserved 8
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.second_reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.second_reserved_8.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.second_reserved_8.parse(range):tohex(false, " ")
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.second_reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.second_reserved_8, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Exchange: Not Applicable to TRADEcho

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.security_exchange = {}

-- Size: Security Exchange
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.security_exchange.size = 11

-- Display: Security Exchange
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.security_exchange.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Exchange: No Value"
  end

  return "Security Exchange: "..value
end

-- Dissect: Security Exchange
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.security_exchange.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.security_exchange.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.security_exchange.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Security Exchange: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.security_exchange, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Segment: Segment the instrument is assigned to.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.segment = {}

-- Size: Segment
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.segment.size = 6

-- Display: Segment
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.segment.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Segment: No Value"
  end

  return "Segment: "..value
end

-- Dissect: Segment
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.segment.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.segment.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.segment.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Segment: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.segment, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequence Number: Only valid if Recovery Type = 2 (Trades). If specified, the trades reported with
-- an equal or higher sequence number will be sent.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.sequence_number = {}

-- Size: Sequence Number
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.sequence_number.size = 4

-- Parse: Sequence Number
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.sequence_number.parse = TvbRange.le_uint

-- Display: Sequence Number
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.sequence_number.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.sequence_number.parse(range)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Change Reason: Reason for the session change.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.session_change_reason = {}

-- Size: Session Change Reason
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.session_change_reason.size = 1

-- Parse: Session Change Reason
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.session_change_reason.parse = TvbRange.uint

-- Display: Session Change Reason
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.session_change_reason.labels = {
  [0] = "Session Change Reason: Scheduled Transition (0)",
}

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.session_change_reason.display = function(value)
  return lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.session_change_reason.labels[value] or "Session Change Reason: Unknown("..value..")"
end

-- Dissect: Session Change Reason
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.session_change_reason.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.session_change_reason.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.session_change_reason.parse(range)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.session_change_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.session_change_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source Venue: Venue from which market data is received for the instrument.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.source_venue = {}

-- Size: Source Venue
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.source_venue.size = 2

-- Parse: Source Venue
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.source_venue.parse = TvbRange.le_uint

-- Display: Source Venue
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.source_venue.labels = {
  [11] = "Source Venue: Trad Echo (11)",
}

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.source_venue.display = function(value)
  return lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.source_venue.labels[value] or "Source Venue: Unknown("..value..")"
end

-- Dissect: Source Venue
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.source_venue.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.source_venue.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.source_venue.parse(range)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.source_venue.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.source_venue, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Special Dividend Flag: SDIV when the trade is a special dividend trade.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.special_dividend_flag = {}

-- Size: Special Dividend Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.special_dividend_flag.size = 4

-- Display: Special Dividend Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.special_dividend_flag.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Special Dividend Flag: No Value"
  end

  return "Special Dividend Flag: "..value
end

-- Dissect: Special Dividend Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.special_dividend_flag.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.special_dividend_flag.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.special_dividend_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Special Dividend Flag: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.special_dividend_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Special Dividend Indicator: Special dividend indicator short code.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.special_dividend_indicator = {}

-- Size: Special Dividend Indicator
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.special_dividend_indicator.size = 1

-- Display: Special Dividend Indicator
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.special_dividend_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Special Dividend Indicator: No Value"
  end

  if value == "E" then
    return "Special Dividend Indicator: Special Dividend Trade (E)"
  end
  if value == "-" then
    return "Special Dividend Indicator: No Special Dividend Trade (-)"
  end

  return "Special Dividend Indicator: Unknown("..value..")"
end

-- Dissect: Special Dividend Indicator
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.special_dividend_indicator.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.special_dividend_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.special_dividend_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Special Dividend Indicator: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.special_dividend_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Spread: The spread on the floating leg, limited to a precision of IEEE 754 Double Standard. Blank
-- if not applicable.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.spread = {}

-- Size: Spread
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.spread.size = 20

-- Display: Spread
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.spread.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.spread.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Spread: No Value"
  end

  return "Spread: "..text
end

-- Dissect: Spread
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.spread.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.spread.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    value = 0
    tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.spread, range, value, "Spread: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.spread, range, value, "Spread: Not Applicable")
    item:add_proto_expert_info(omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.experts.not_a_number, "Spread is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.spread.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.spread, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Standard Business Terms: Indicates whether the interest rate derivative contract conforms to the
-- standard business terms associated with its underlying reference rate. Blank if not applicable.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.standard_business_terms = {}

-- Size: Standard Business Terms
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.standard_business_terms.size = 5

-- Display: Standard Business Terms
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.standard_business_terms.display = function(value)
  if value == "TRUE" then
    return "Standard Business Terms: Standard Business Terms (TRUE)"
  end
  if value == "FALSE" then
    return "Standard Business Terms: Non Standard Business Terms (FALSE)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Standard Business Terms: No Value"
  end

  return "Standard Business Terms: Unknown("..value..")"
end

-- Dissect: Standard Business Terms
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.standard_business_terms.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.standard_business_terms.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.standard_business_terms.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Standard Business Terms: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.standard_business_terms, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Static Circuit Breaker Tolerances: Not Applicable to TRADEcho

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.static_circuit_breaker_tolerances = {}

-- Size: Static Circuit Breaker Tolerances
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.static_circuit_breaker_tolerances.size = 8

-- Display: Static Circuit Breaker Tolerances
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.static_circuit_breaker_tolerances.display = function(value)
  return "Static Circuit Breaker Tolerances: "..value
end

-- Translate: Static Circuit Breaker Tolerances
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.static_circuit_breaker_tolerances.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Static Circuit Breaker Tolerances
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.static_circuit_breaker_tolerances.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.static_circuit_breaker_tolerances.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.static_circuit_breaker_tolerances.translate(raw)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.static_circuit_breaker_tolerances.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.static_circuit_breaker_tolerances, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Static Reference Price: Not Applicable to TRADEcho

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.static_reference_price = {}

-- Size: Static Reference Price
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.static_reference_price.size = 8

-- Display: Static Reference Price
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.static_reference_price.display = function(value)
  return "Static Reference Price: "..value
end

-- Translate: Static Reference Price
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.static_reference_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Static Reference Price
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.static_reference_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.static_reference_price.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.static_reference_price.translate(raw)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.static_reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.static_reference_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Term Of Underlying Reference Rate: Indicates the term of the rate that the OTC interest rate swap
-- references: an integer of up to 3 digits followed by the unit of term, DAYS, WEEK, MNTH or YEAR
-- (for example 132DAYS). Blank if not applicable.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.term_of_underlying_reference_rate = {}

-- Size: Term Of Underlying Reference Rate
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.term_of_underlying_reference_rate.size = 7

-- Display: Term Of Underlying Reference Rate
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.term_of_underlying_reference_rate.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Term Of Underlying Reference Rate: No Value"
  end

  return "Term Of Underlying Reference Rate: "..value
end

-- Dissect: Term Of Underlying Reference Rate
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.term_of_underlying_reference_rate.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.term_of_underlying_reference_rate.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.term_of_underlying_reference_rate.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Term Of Underlying Reference Rate: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.term_of_underlying_reference_rate, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Third Country Trading Venue Of Execution: Identification of the third-country trading venue where
-- the transaction was executed.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.third_country_trading_venue_of_execution = {}

-- Size: Third Country Trading Venue Of Execution
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.third_country_trading_venue_of_execution.size = 4

-- Display: Third Country Trading Venue Of Execution
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.third_country_trading_venue_of_execution.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Third Country Trading Venue Of Execution: No Value"
  end

  return "Third Country Trading Venue Of Execution: "..value
end

-- Dissect: Third Country Trading Venue Of Execution
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.third_country_trading_venue_of_execution.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.third_country_trading_venue_of_execution.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.third_country_trading_venue_of_execution.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Third Country Trading Venue Of Execution: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.third_country_trading_venue_of_execution, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Third Reserved 8: Reserved for future use.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.third_reserved_8 = {}

-- Size: Third Reserved 8
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.third_reserved_8.size = 8

-- Parse: Third Reserved 8
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.third_reserved_8.parse = TvbRange.bytes

-- Display: Third Reserved 8
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.third_reserved_8.display = function(value)
  return "Third Reserved 8: "..value
end

-- Dissect: Third Reserved 8
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.third_reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.third_reserved_8.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.third_reserved_8.parse(range):tohex(false, " ")
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.third_reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.third_reserved_8, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Tick Id: Not Applicable to TRADEcho

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.tick_id = {}

-- Size: Tick Id
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.tick_id.size = 2

-- Display: Tick Id
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.tick_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Tick Id: No Value"
  end

  return "Tick Id: "..value
end

-- Dissect: Tick Id
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.tick_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.tick_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.tick_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Tick Id: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.tick_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Timestamp: Time the message was generated.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.timestamp = {}

-- Size: Timestamp
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.timestamp.size = 8

-- Parse: Timestamp
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.timestamp.parse = TvbRange.le_uint64

-- Dissect: Timestamp
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.timestamp.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.timestamp
  if lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.timestamp_format == 3 then field = omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Number Of Transactions: Total Number of Transactions of aggregated trade.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.total_number_of_transactions = {}

-- Size: Total Number Of Transactions
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.total_number_of_transactions.size = 4

-- Parse: Total Number Of Transactions
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.total_number_of_transactions.parse = TvbRange.le_uint

-- Display: Total Number Of Transactions
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.total_number_of_transactions.display = function(value)
  return "Total Number Of Transactions: "..value
end

-- Dissect: Total Number Of Transactions
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.total_number_of_transactions.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.total_number_of_transactions.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.total_number_of_transactions.parse(range)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.total_number_of_transactions.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.total_number_of_transactions, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade High: Not Applicable to TRADEcho

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_high = {}

-- Size: Trade High
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_high.size = 8

-- Display: Trade High
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_high.display = function(value)
  return "Trade High: "..value
end

-- Translate: Trade High
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_high.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Trade High
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_high.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_high.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_high.translate(raw)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_high.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.trade_high, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade High Off Book: Not Applicable to TRADEcho

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_high_off_book = {}

-- Size: Trade High Off Book
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_high_off_book.size = 8

-- Display: Trade High Off Book
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_high_off_book.display = function(value)
  return "Trade High Off Book: "..value
end

-- Translate: Trade High Off Book
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_high_off_book.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Trade High Off Book
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_high_off_book.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_high_off_book.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_high_off_book.translate(raw)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_high_off_book.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.trade_high_off_book, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade High On Book Only: Not Applicable to TRADEcho

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_high_on_book_only = {}

-- Size: Trade High On Book Only
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_high_on_book_only.size = 8

-- Display: Trade High On Book Only
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_high_on_book_only.display = function(value)
  return "Trade High On Book Only: "..value
end

-- Translate: Trade High On Book Only
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_high_on_book_only.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Trade High On Book Only
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_high_on_book_only.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_high_on_book_only.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_high_on_book_only.translate(raw)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_high_on_book_only.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.trade_high_on_book_only, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Low: Not Applicable to TRADEcho

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_low = {}

-- Size: Trade Low
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_low.size = 8

-- Display: Trade Low
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_low.display = function(value)
  return "Trade Low: "..value
end

-- Translate: Trade Low
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_low.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Trade Low
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_low.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_low.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_low.translate(raw)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_low.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.trade_low, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Low Off Book: Not Applicable to TRADEcho

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_low_off_book = {}

-- Size: Trade Low Off Book
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_low_off_book.size = 8

-- Display: Trade Low Off Book
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_low_off_book.display = function(value)
  return "Trade Low Off Book: "..value
end

-- Translate: Trade Low Off Book
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_low_off_book.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Trade Low Off Book
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_low_off_book.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_low_off_book.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_low_off_book.translate(raw)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_low_off_book.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.trade_low_off_book, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Low On Book Only: Not Applicable to TRADEcho

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_low_on_book_only = {}

-- Size: Trade Low On Book Only
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_low_on_book_only.size = 8

-- Display: Trade Low On Book Only
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_low_on_book_only.display = function(value)
  return "Trade Low On Book Only: "..value
end

-- Translate: Trade Low On Book Only
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_low_on_book_only.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Trade Low On Book Only
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_low_on_book_only.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_low_on_book_only.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_low_on_book_only.translate(raw)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_low_on_book_only.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.trade_low_on_book_only, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Report Id: Unique Identifier generated for each trade report publication. A distinct
-- identifier will be assigned for every life cycle events (new, amend and cancel).

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_report_id = {}

-- Size: Trade Report Id
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_report_id.size = 12

-- Display: Trade Report Id
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_report_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Trade Report Id: No Value"
  end

  return "Trade Report Id: "..value
end

-- Dissect: Trade Report Id
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_report_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_report_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_report_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Trade Report Id: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.trade_report_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Date And Time: Date and time when the transaction was executed or agreed upon. If a trade
-- is cancelled or amended, this field will contain the trading date and time of the original trade.
-- Blank for aggregated publications: DATF, FWAF, AGFW.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trading_date_and_time = {}

-- Size: Trading Date And Time
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trading_date_and_time.size = 27

-- Dissect: Trading Date And Time
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trading_date_and_time.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trading_date_and_time.size
  local range = buffer(offset, length)
  local text = range:string():gsub("[%z ]+$", "")

  -- The preference picks the field declared in its time base
  local field = omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.trading_date_and_time_utc
  if lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.timestamp_format == 2 then field = omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.trading_date_and_time end

  -- The text read as a date; anything else leaves the parts nil, and fill alone is no value
  local year, month, day, hour, minute, second, fraction = text:match("^(%d%d%d%d)%-(%d%d)%-(%d%d)T(%d%d):(%d%d):(%d%d)%.(%d%d%d%d%d%d)Z$")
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
  local nanos = tonumber(fraction) * 1000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, text
end

-----------------------------------------------------------------------
-- Trading Mode: Trading mode in which the transaction was executed.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trading_mode = {}

-- Size: Trading Mode
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trading_mode.size = 1

-- Display: Trading Mode
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trading_mode.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trading Mode: No Value"
  end

  if value == "1" then
    return "Trading Mode: Undefined Auction (1)"
  end
  if value == "2" then
    return "Trading Mode: Continuous Trading (2)"
  end
  if value == "3" then
    return "Trading Mode: At Market Close Trading (3)"
  end
  if value == "4" then
    return "Trading Mode: Out Of Main Session Trading (4)"
  end
  if value == "5" then
    return "Trading Mode: Trade Reporting On Exchange (5)"
  end
  if value == "6" then
    return "Trading Mode: Trade Reporting Off Exchange (6)"
  end
  if value == "7" then
    return "Trading Mode: Trade Reporting Systemic Internaliser (7)"
  end
  if value == "O" then
    return "Trading Mode: Scheduled Opening Auction (O)"
  end
  if value == "K" then
    return "Trading Mode: Scheduled Closing Auction (K)"
  end
  if value == "I" then
    return "Trading Mode: Scheduled Intraday Auction (I)"
  end
  if value == "U" then
    return "Trading Mode: Unscheduled Auction (U)"
  end

  return "Trading Mode: Unknown("..value..")"
end

-- Dissect: Trading Mode
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trading_mode.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trading_mode.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trading_mode.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Trading Mode: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.trading_mode, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Status: Current Trading status of the Instrument. Populated only when the message is sent
-- at the end of individual order book snapshots during a trading session. Blank if not applicable.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trading_status = {}

-- Size: Trading Status
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trading_status.size = 1

-- Display: Trading Status
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trading_status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trading Status: No Value"
  end

  if value == "1" then
    return "Trading Status: Inactive (1)"
  end
  if value == "2" then
    return "Trading Status: Suspended (2)"
  end
  if value == "3" then
    return "Trading Status: Active (3)"
  end
  if value == "P" then
    return "Trading Status: Regulatory Halt (P)"
  end

  return "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trading_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trading_status.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Trading Status: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.trading_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading System: Type of trading system on which the transaction was executed. Blank if not
-- specified in the underlying trade report or Venue of Execution is populated with SINT or XOFF.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trading_system = {}

-- Size: Trading System
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trading_system.size = 4

-- Display: Trading System
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trading_system.display = function(value)
  if value == "CLOB" then
    return "Trading System: Central Limit Order Book (CLOB)"
  end
  if value == "QDTS" then
    return "Trading System: Quote Driven Market (QDTS)"
  end
  if value == "PATS" then
    return "Trading System: Periodic Auction (PATS)"
  end
  if value == "RFQT" then
    return "Trading System: Request For Quote (RFQT)"
  end
  if value == "VOIC" then
    return "Trading System: Voice Trading (VOIC)"
  end
  if value == "HYBR" then
    return "Trading System: Hybrid System (HYBR)"
  end
  if value == "OTHR" then
    return "Trading System: Any Other (OTHR)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Trading System: No Value"
  end

  return "Trading System: Unknown("..value..")"
end

-- Dissect: Trading System
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trading_system.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trading_system.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trading_system.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Trading System: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.trading_system, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Transaction Category: Transaction category short code.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.transaction_category = {}

-- Size: Transaction Category
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.transaction_category.size = 1

-- Display: Transaction Category
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.transaction_category.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Transaction Category: No Value"
  end

  if value == "Z" then
    return "Transaction Category: Package Trade Excluding Exchange For Physicals (Z)"
  end
  if value == "Y" then
    return "Transaction Category: Exchange For Physicals Trade (Y)"
  end
  if value == "G" then
    return "Transaction Category: Rfmd Give Up Trade (G)"
  end
  if value == "H" then
    return "Transaction Category: Rfmd Give Up Trade And Exchange For Physicals Trade (H)"
  end
  if value == "-" then
    return "Transaction Category: None Apply (-)"
  end

  return "Transaction Category: Unknown("..value..")"
end

-- Dissect: Transaction Category
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.transaction_category.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.transaction_category.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.transaction_category.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Transaction Category: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.transaction_category, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Transaction Identification Code: A unique trade identifier. This identifier will be same across
-- the trade life cycle (new, amend, cancel). The value will be right aligned.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.transaction_identification_code = {}

-- Size: Transaction Identification Code
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.transaction_identification_code.size = 52

-- Display: Transaction Identification Code
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.transaction_identification_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Transaction Identification Code: No Value"
  end

  return "Transaction Identification Code: "..value
end

-- Dissect: Transaction Identification Code
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.transaction_identification_code.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.transaction_identification_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.transaction_identification_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Transaction Identification Code: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.transaction_identification_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Transaction To Be Cleared: Identifies if the firm intends to clear the transaction. ESMA field
-- for derivatives. Blank if not applicable.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.transaction_to_be_cleared = {}

-- Size: Transaction To Be Cleared
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.transaction_to_be_cleared.size = 1

-- Display: Transaction To Be Cleared
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.transaction_to_be_cleared.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Transaction To Be Cleared: No Value"
  end

  if value == "0" then
    return "Transaction To Be Cleared: No (0)"
  end
  if value == "1" then
    return "Transaction To Be Cleared: Yes (1)"
  end

  return "Transaction To Be Cleared: Unknown("..value..")"
end

-- Dissect: Transaction To Be Cleared
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.transaction_to_be_cleared.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.transaction_to_be_cleared.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.transaction_to_be_cleared.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Transaction To Be Cleared: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.transaction_to_be_cleared, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Turnover: Not Applicable to TRADEcho

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.turnover = {}

-- Size: Turnover
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.turnover.size = 8

-- Display: Turnover
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.turnover.display = function(value)
  return "Turnover: "..value
end

-- Translate: Turnover
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.turnover.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Turnover
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.turnover.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.turnover.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.turnover.translate(raw)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.turnover.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.turnover, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Turnover On Book Only: Not Applicable to TRADEcho

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.turnover_on_book_only = {}

-- Size: Turnover On Book Only
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.turnover_on_book_only.size = 8

-- Display: Turnover On Book Only
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.turnover_on_book_only.display = function(value)
  return "Turnover On Book Only: "..value
end

-- Translate: Turnover On Book Only
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.turnover_on_book_only.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Turnover On Book Only
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.turnover_on_book_only.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.turnover_on_book_only.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.turnover_on_book_only.translate(raw)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.turnover_on_book_only.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.turnover_on_book_only, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Asset Type: Indicates whether an OTC interest rate swap is a fixed-to-floating, a
-- fixed-to-fixed, or a floating-to-floating (basis) swap. Blank if not applicable.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.underlying_asset_type = {}

-- Size: Underlying Asset Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.underlying_asset_type.size = 4

-- Display: Underlying Asset Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.underlying_asset_type.display = function(value)
  if value == "FIFL" then
    return "Underlying Asset Type: Fixed To Floating (FIFL)"
  end
  if value == "FIFI" then
    return "Underlying Asset Type: Fixed To Fixed (FIFI)"
  end
  if value == "FLFL" then
    return "Underlying Asset Type: Floating To Floating (FLFL)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying Asset Type: No Value"
  end

  return "Underlying Asset Type: Unknown("..value..")"
end

-- Dissect: Underlying Asset Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.underlying_asset_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.underlying_asset_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.underlying_asset_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Underlying Asset Type: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.underlying_asset_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Reference Rate: Indicates the rate that the OTC interest rate swap references.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.underlying_reference_rate = {}

-- Size: Underlying Reference Rate
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.underlying_reference_rate.size = 25

-- Display: Underlying Reference Rate
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.underlying_reference_rate.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying Reference Rate: No Value"
  end

  return "Underlying Reference Rate: "..value
end

-- Dissect: Underlying Reference Rate
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.underlying_reference_rate.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.underlying_reference_rate.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.underlying_reference_rate.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Underlying Reference Rate: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.underlying_reference_rate, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Upfront Payment: The upfront payment exchanged as part of CDS transactions, limited to a
-- precision of {DECIMAL-19/18}. Blank if not applicable.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.upfront_payment = {}

-- Size: Upfront Payment
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.upfront_payment.size = 20

-- Display: Upfront Payment
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.upfront_payment.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.upfront_payment.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Upfront Payment: No Value"
  end

  return "Upfront Payment: "..text
end

-- Dissect: Upfront Payment
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.upfront_payment.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.upfront_payment.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    value = 0
    tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.upfront_payment, range, value, "Upfront Payment: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.upfront_payment, range, value, "Upfront Payment: Not Applicable")
    item:add_proto_expert_info(omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.experts.not_a_number, "Upfront Payment is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.upfront_payment.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.upfront_payment, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Username: CompID assigned to the client.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.username = {}

-- Size: Username
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.username.size = 8

-- Display: Username
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.username.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Username: No Value"
  end

  return "Username: "..value
end

-- Dissect: Username
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.username.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.username.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Username: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.username, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Venue Book Definition Id: Book Definition ID sent by the venue.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_book_definition_id = {}

-- Size: Venue Book Definition Id
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_book_definition_id.size = 1

-- Parse: Venue Book Definition Id
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_book_definition_id.parse = TvbRange.uint

-- Display: Venue Book Definition Id
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_book_definition_id.labels = {
  [0] = "Venue Book Definition Id: On Book (0)",
  [1] = "Venue Book Definition Id: Off Book (1)",
}

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_book_definition_id.display = function(value)
  return lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_book_definition_id.labels[value] or "Venue Book Definition Id: Unknown("..value..")"
end

-- Dissect: Venue Book Definition Id
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_book_definition_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_book_definition_id.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_book_definition_id.parse(range)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_book_definition_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.venue_book_definition_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Venue Instrument Id: Instrument identifier used by the source venue.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_instrument_id = {}

-- Size: Venue Instrument Id
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_instrument_id.size = 11

-- Display: Venue Instrument Id
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_instrument_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Venue Instrument Id: No Value"
  end

  return "Venue Instrument Id: "..value
end

-- Dissect: Venue Instrument Id
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_instrument_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_instrument_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Venue Instrument Id: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.venue_instrument_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Venue Of Execution: Identification of the venue where the transaction was executed. XOFF = OTC,
-- SINT = Systematic Internaliser, or the MIC corresponding to the relevant RM/MTF/OTF.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_of_execution = {}

-- Size: Venue Of Execution
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_of_execution.size = 4

-- Display: Venue Of Execution
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_of_execution.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Venue Of Execution: No Value"
  end

  return "Venue Of Execution: "..value
end

-- Dissect: Venue Of Execution
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_of_execution.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_of_execution.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_of_execution.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Venue Of Execution: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.venue_of_execution, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Venue Of Publication: Identification of the regulatory regime under which the transaction was
-- published. The value sent by the source venue is passed on. ECHO = UK APA Regulation, ECEU = EU
-- APA Regulation, or the MIC corresponding to the relevant RM/MTF/OTF.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_of_publication = {}

-- Size: Venue Of Publication
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_of_publication.size = 4

-- Display: Venue Of Publication
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_of_publication.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Venue Of Publication: No Value"
  end

  return "Venue Of Publication: "..value
end

-- Dissect: Venue Of Publication
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_of_publication.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_of_publication.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_of_publication.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Venue Of Publication: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.venue_of_publication, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Venue Type: Type sent by the venue.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_type = {}

-- Size: Venue Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_type.size = 1

-- Parse: Venue Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_type.parse = TvbRange.uint

-- Display: Venue Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_type.labels = {
  [0] = "Venue Type: Unspecified (0)",
  [1] = "Venue Type: Mtf (1)",
  [2] = "Venue Type: Otf (2)",
  [3] = "Venue Type: Regulated Market (3)",
}

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_type.display = function(value)
  return lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_type.labels[value] or "Venue Type: Unknown("..value..")"
end

-- Dissect: Venue Type
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_type.size
  local range = buffer(offset, length)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_type.parse(range)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.venue_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Vo Full Details Flag: FULV for full details of an earlier volume omission trade.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.vo_full_details_flag = {}

-- Size: Vo Full Details Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.vo_full_details_flag.size = 4

-- Display: Vo Full Details Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.vo_full_details_flag.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Vo Full Details Flag: No Value"
  end

  return "Vo Full Details Flag: "..value
end

-- Dissect: Vo Full Details Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.vo_full_details_flag.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.vo_full_details_flag.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.vo_full_details_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Vo Full Details Flag: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.vo_full_details_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Volume: Cumulative volume of all trades for the trading day.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.volume = {}

-- Size: Volume
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.volume.size = 8

-- Parse: Volume
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.volume.parse = TvbRange.le_uint64

-- Display: Volume
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.volume.display = function(value)
  return "Volume: "..value
end

-- Translate: Volume
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.volume.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Volume
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.volume.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.volume.size
  local range = buffer(offset, length)
  local raw = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.volume.parse(range)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.volume.translate(raw)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Volume Omission Flag: VOLO when the trade is a volume omission trade.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.volume_omission_flag = {}

-- Size: Volume Omission Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.volume_omission_flag.size = 4

-- Display: Volume Omission Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.volume_omission_flag.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Volume Omission Flag: No Value"
  end

  return "Volume Omission Flag: "..value
end

-- Dissect: Volume Omission Flag
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.volume_omission_flag.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.volume_omission_flag.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.volume_omission_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Volume Omission Flag: No Value"
  end

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.volume_omission_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Volume On Book Only: Cumulative volume for the trading day excluding off-book trades.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.volume_on_book_only = {}

-- Size: Volume On Book Only
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.volume_on_book_only.size = 8

-- Parse: Volume On Book Only
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.volume_on_book_only.parse = TvbRange.le_uint64

-- Display: Volume On Book Only
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.volume_on_book_only.display = function(value)
  return "Volume On Book Only: "..value
end

-- Translate: Volume On Book Only
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.volume_on_book_only.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Volume On Book Only
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.volume_on_book_only.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.volume_on_book_only.size
  local range = buffer(offset, length)
  local raw = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.volume_on_book_only.parse(range)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.volume_on_book_only.translate(raw)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.volume_on_book_only.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.volume_on_book_only, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Vwap: Not Applicable to TRADEcho

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.vwap = {}

-- Size: Vwap
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.vwap.size = 8

-- Display: Vwap
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.vwap.display = function(value)
  return "Vwap: "..value
end

-- Translate: Vwap
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.vwap.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Vwap
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.vwap.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.vwap.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.vwap.translate(raw)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.vwap.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.vwap, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Vwap On Book Only: Not Applicable to TRADEcho

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.vwap_on_book_only = {}

-- Size: Vwap On Book Only
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.vwap_on_book_only.size = 8

-- Display: Vwap On Book Only
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.vwap_on_book_only.display = function(value)
  return "Vwap On Book Only: "..value
end

-- Translate: Vwap On Book Only
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.vwap_on_book_only.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Vwap On Book Only
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.vwap_on_book_only.dissect = function(buffer, offset, packet, parent)
  local length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.vwap_on_book_only.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.vwap_on_book_only.translate(raw)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.vwap_on_book_only.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.vwap_on_book_only, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Lseg TradeEcho Mifid2PostTradeRecovery Gtp 29.2.1
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Mifid Ii Trade Report Message: Sent to report the MiFID compliant details of a privately
-- negotiated trade

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.mifid_ii_trade_report_message = {}

-- Size: Mifid Ii Trade Report Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.mifid_ii_trade_report_message.size =
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.timestamp.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.transaction_identification_code.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.total_number_of_transactions.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.asset_class.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_type.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.source_venue.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.quantity.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trading_date_and_time.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_identification_code_type.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_identification_code.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price_notation.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price_major_currency_price_currency.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.notional_amount.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.notional_currency.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_of_execution.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.publication_date_and_time.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.benchmark_transaction_flag.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.underlying_asset_type.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.non_price_forming_transactions_flag.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.non_price_contribution_to_discovery.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.special_dividend_flag.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.pt_deferral_reason_flag.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reference_price_transaction_flag.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.nt_liquidity_flag.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.nt_price_conditions_flag.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.algo_transaction_flag.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.pt_illiquid_flag.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.delivery_type.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.cancellation_flag.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.amendment_flag.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.notional_schedule.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.exchange_for_physicals_flag.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.limited_details_flag.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.ld_full_details_flag.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.daily_aggregated_transaction_flag.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.da_full_details_flag.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.volume_omission_flag.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.vo_full_details_flag.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.four_weeks_aggregation_flag.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fa_full_details_flag.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_report_id.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_1.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_type.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_book_definition_id.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.notation_of_the_quantity_in_measurement_unit.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.quantity_in_measurement_unit.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.transaction_to_be_cleared.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.emission_allowance_type.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_of_publication.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.market_mechanism.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trading_mode.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.transaction_category.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.negotiation_indicator.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.agency_cross_indicator.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.modification_indicator.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reference_price_indicator.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.special_dividend_indicator.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.off_book_automated_indicator.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price_formation_indicator.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.algorithmic_indicator.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.post_trade_deferral_reason.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.deferral_enrichment_type.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.duplicative_indicator.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.third_country_trading_venue_of_execution.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.portfolio_transaction_flag.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.contingent_transaction_flag.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.missing_price_price_conditions.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.market_closing_price_flag.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.nt_large_in_scale_flag.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.nt_pre_trade_transparency_flag.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.effective_date_of_the_contract.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.maturity_date_of_the_contract.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.spread.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.upfront_payment.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.lei_of_clearing_house.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.matched_principal_trade_flag.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.esma_standard_deferral_flags.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.negotiation_trade_flag.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.esma_supplementary_deferral_flags.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trading_system.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.apa_received_date_and_time.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.underlying_reference_rate.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.term_of_underlying_reference_rate.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.contractual_term.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.effective_date_offset.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.standard_business_terms.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.roll_convention.size

-- Display: Mifid Ii Trade Report Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.mifid_ii_trade_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mifid Ii Trade Report Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.mifid_ii_trade_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument.dissect(buffer, index, packet, parent)

  -- Transaction Identification Code: Alpha
  index, transaction_identification_code = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.transaction_identification_code.dissect(buffer, index, packet, parent)

  -- Total Number Of Transactions: UInt32
  index, total_number_of_transactions = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.total_number_of_transactions.dissect(buffer, index, packet, parent)

  -- Asset Class: Alpha
  index, asset_class = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.asset_class.dissect(buffer, index, packet, parent)

  -- Instrument Type: Alpha
  index, instrument_type = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_type.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.source_venue.dissect(buffer, index, packet, parent)

  -- Price: MiFID Decimal
  index, price = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price.dissect(buffer, index, packet, parent)

  -- Quantity: MiFID Decimal
  index, quantity = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.quantity.dissect(buffer, index, packet, parent)

  -- Trading Date And Time: Date and Time
  index, trading_date_and_time = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trading_date_and_time.dissect(buffer, index, packet, parent)

  -- Instrument Identification Code Type: Alpha
  index, instrument_identification_code_type = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_identification_code_type.dissect(buffer, index, packet, parent)

  -- Instrument Identification Code: Alpha
  index, instrument_identification_code = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_identification_code.dissect(buffer, index, packet, parent)

  -- Price Notation: Alpha
  index, price_notation = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price_notation.dissect(buffer, index, packet, parent)

  -- Price Major Currency Price Currency: Alpha
  index, price_major_currency_price_currency = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price_major_currency_price_currency.dissect(buffer, index, packet, parent)

  -- Notional Amount: MiFID Decimal
  index, notional_amount = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.notional_amount.dissect(buffer, index, packet, parent)

  -- Notional Currency: Alpha
  index, notional_currency = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.notional_currency.dissect(buffer, index, packet, parent)

  -- Venue Of Execution: Alpha
  index, venue_of_execution = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_of_execution.dissect(buffer, index, packet, parent)

  -- Publication Date And Time: Date and Time
  index, publication_date_and_time = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.publication_date_and_time.dissect(buffer, index, packet, parent)

  -- Benchmark Transaction Flag: Alpha
  index, benchmark_transaction_flag = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.benchmark_transaction_flag.dissect(buffer, index, packet, parent)

  -- Underlying Asset Type: Alpha
  index, underlying_asset_type = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.underlying_asset_type.dissect(buffer, index, packet, parent)

  -- Non Price Forming Transactions Flag: Alpha
  index, non_price_forming_transactions_flag = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.non_price_forming_transactions_flag.dissect(buffer, index, packet, parent)

  -- Non Price Contribution To Discovery: Alpha
  index, non_price_contribution_to_discovery = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.non_price_contribution_to_discovery.dissect(buffer, index, packet, parent)

  -- Special Dividend Flag: Alpha
  index, special_dividend_flag = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.special_dividend_flag.dissect(buffer, index, packet, parent)

  -- Pt Deferral Reason Flag: Alpha
  index, pt_deferral_reason_flag = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.pt_deferral_reason_flag.dissect(buffer, index, packet, parent)

  -- Reference Price Transaction Flag: Alpha
  index, reference_price_transaction_flag = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reference_price_transaction_flag.dissect(buffer, index, packet, parent)

  -- Nt Liquidity Flag: Alpha
  index, nt_liquidity_flag = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.nt_liquidity_flag.dissect(buffer, index, packet, parent)

  -- Nt Price Conditions Flag: Alpha
  index, nt_price_conditions_flag = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.nt_price_conditions_flag.dissect(buffer, index, packet, parent)

  -- Algo Transaction Flag: Alpha
  index, algo_transaction_flag = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.algo_transaction_flag.dissect(buffer, index, packet, parent)

  -- Pt Illiquid Flag: Alpha
  index, pt_illiquid_flag = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.pt_illiquid_flag.dissect(buffer, index, packet, parent)

  -- Delivery Type: Alpha
  index, delivery_type = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.delivery_type.dissect(buffer, index, packet, parent)

  -- Cancellation Flag: Alpha
  index, cancellation_flag = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.cancellation_flag.dissect(buffer, index, packet, parent)

  -- Amendment Flag: Alpha
  index, amendment_flag = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.amendment_flag.dissect(buffer, index, packet, parent)

  -- Notional Schedule: Alpha
  index, notional_schedule = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.notional_schedule.dissect(buffer, index, packet, parent)

  -- Exchange For Physicals Flag: Alpha
  index, exchange_for_physicals_flag = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.exchange_for_physicals_flag.dissect(buffer, index, packet, parent)

  -- Limited Details Flag: Alpha
  index, limited_details_flag = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.limited_details_flag.dissect(buffer, index, packet, parent)

  -- Ld Full Details Flag: Alpha
  index, ld_full_details_flag = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.ld_full_details_flag.dissect(buffer, index, packet, parent)

  -- Daily Aggregated Transaction Flag: Alpha
  index, daily_aggregated_transaction_flag = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.daily_aggregated_transaction_flag.dissect(buffer, index, packet, parent)

  -- Da Full Details Flag: Alpha
  index, da_full_details_flag = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.da_full_details_flag.dissect(buffer, index, packet, parent)

  -- Volume Omission Flag: Alpha
  index, volume_omission_flag = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.volume_omission_flag.dissect(buffer, index, packet, parent)

  -- Vo Full Details Flag: Alpha
  index, vo_full_details_flag = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.vo_full_details_flag.dissect(buffer, index, packet, parent)

  -- Four Weeks Aggregation Flag: Alpha
  index, four_weeks_aggregation_flag = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.four_weeks_aggregation_flag.dissect(buffer, index, packet, parent)

  -- Fa Full Details Flag: Alpha
  index, fa_full_details_flag = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fa_full_details_flag.dissect(buffer, index, packet, parent)

  -- Trade Report Id: Alpha
  index, trade_report_id = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_report_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: Byte
  if show.padding then
    index, reserved_1 = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_1.size
  end

  -- Venue Type: UInt8
  index, venue_type = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_type.dissect(buffer, index, packet, parent)

  -- Venue Book Definition Id: UInt8
  index, venue_book_definition_id = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_book_definition_id.dissect(buffer, index, packet, parent)

  -- Notation Of The Quantity In Measurement Unit: Alpha
  index, notation_of_the_quantity_in_measurement_unit = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.notation_of_the_quantity_in_measurement_unit.dissect(buffer, index, packet, parent)

  -- Quantity In Measurement Unit: MiFID Decimal
  index, quantity_in_measurement_unit = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.quantity_in_measurement_unit.dissect(buffer, index, packet, parent)

  -- Transaction To Be Cleared: Byte
  index, transaction_to_be_cleared = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.transaction_to_be_cleared.dissect(buffer, index, packet, parent)

  -- Emission Allowance Type: Alpha
  index, emission_allowance_type = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.emission_allowance_type.dissect(buffer, index, packet, parent)

  -- Venue Of Publication: Alpha
  index, venue_of_publication = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_of_publication.dissect(buffer, index, packet, parent)

  -- Market Mechanism: Byte
  index, market_mechanism = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.market_mechanism.dissect(buffer, index, packet, parent)

  -- Trading Mode: Byte
  index, trading_mode = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trading_mode.dissect(buffer, index, packet, parent)

  -- Transaction Category: Byte
  index, transaction_category = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.transaction_category.dissect(buffer, index, packet, parent)

  -- Negotiation Indicator: Byte
  index, negotiation_indicator = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.negotiation_indicator.dissect(buffer, index, packet, parent)

  -- Agency Cross Indicator: Byte
  index, agency_cross_indicator = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.agency_cross_indicator.dissect(buffer, index, packet, parent)

  -- Modification Indicator: Byte
  index, modification_indicator = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.modification_indicator.dissect(buffer, index, packet, parent)

  -- Reference Price Indicator: Byte
  index, reference_price_indicator = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reference_price_indicator.dissect(buffer, index, packet, parent)

  -- Special Dividend Indicator: Byte
  index, special_dividend_indicator = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.special_dividend_indicator.dissect(buffer, index, packet, parent)

  -- Off Book Automated Indicator: Byte
  index, off_book_automated_indicator = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.off_book_automated_indicator.dissect(buffer, index, packet, parent)

  -- Price Formation Indicator: Byte
  index, price_formation_indicator = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price_formation_indicator.dissect(buffer, index, packet, parent)

  -- Algorithmic Indicator: Byte
  index, algorithmic_indicator = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.algorithmic_indicator.dissect(buffer, index, packet, parent)

  -- Post Trade Deferral Reason: Byte
  index, post_trade_deferral_reason = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.post_trade_deferral_reason.dissect(buffer, index, packet, parent)

  -- Deferral Enrichment Type: Byte
  index, deferral_enrichment_type = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.deferral_enrichment_type.dissect(buffer, index, packet, parent)

  -- Duplicative Indicator: Byte
  index, duplicative_indicator = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.duplicative_indicator.dissect(buffer, index, packet, parent)

  -- Third Country Trading Venue Of Execution: Alpha
  index, third_country_trading_venue_of_execution = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.third_country_trading_venue_of_execution.dissect(buffer, index, packet, parent)

  -- Portfolio Transaction Flag: Alpha
  index, portfolio_transaction_flag = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.portfolio_transaction_flag.dissect(buffer, index, packet, parent)

  -- Contingent Transaction Flag: Alpha
  index, contingent_transaction_flag = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.contingent_transaction_flag.dissect(buffer, index, packet, parent)

  -- Missing Price Price Conditions: Alpha
  index, missing_price_price_conditions = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.missing_price_price_conditions.dissect(buffer, index, packet, parent)

  -- Market Closing Price Flag: Alpha
  index, market_closing_price_flag = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.market_closing_price_flag.dissect(buffer, index, packet, parent)

  -- Nt Large In Scale Flag: Alpha
  index, nt_large_in_scale_flag = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.nt_large_in_scale_flag.dissect(buffer, index, packet, parent)

  -- Nt Pre Trade Transparency Flag: Alpha
  index, nt_pre_trade_transparency_flag = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.nt_pre_trade_transparency_flag.dissect(buffer, index, packet, parent)

  -- Effective Date Of The Contract: MiFID Date
  index, effective_date_of_the_contract = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.effective_date_of_the_contract.dissect(buffer, index, packet, parent)

  -- Maturity Date Of The Contract: MiFID Date
  index, maturity_date_of_the_contract = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.maturity_date_of_the_contract.dissect(buffer, index, packet, parent)

  -- Spread: MiFID Decimal
  index, spread = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.spread.dissect(buffer, index, packet, parent)

  -- Upfront Payment: MiFID Decimal
  index, upfront_payment = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.upfront_payment.dissect(buffer, index, packet, parent)

  -- Lei Of Clearing House: Alpha
  index, lei_of_clearing_house = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.lei_of_clearing_house.dissect(buffer, index, packet, parent)

  -- Matched Principal Trade Flag: Alpha
  index, matched_principal_trade_flag = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.matched_principal_trade_flag.dissect(buffer, index, packet, parent)

  -- Esma Standard Deferral Flags: Alpha
  index, esma_standard_deferral_flags = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.esma_standard_deferral_flags.dissect(buffer, index, packet, parent)

  -- Negotiation Trade Flag: Alpha
  index, negotiation_trade_flag = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.negotiation_trade_flag.dissect(buffer, index, packet, parent)

  -- Esma Supplementary Deferral Flags: Alpha
  index, esma_supplementary_deferral_flags = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.esma_supplementary_deferral_flags.dissect(buffer, index, packet, parent)

  -- Trading System: Alpha
  index, trading_system = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trading_system.dissect(buffer, index, packet, parent)

  -- Apa Received Date And Time: Date and Time
  index, apa_received_date_and_time = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.apa_received_date_and_time.dissect(buffer, index, packet, parent)

  -- Underlying Reference Rate: Alpha
  index, underlying_reference_rate = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.underlying_reference_rate.dissect(buffer, index, packet, parent)

  -- Term Of Underlying Reference Rate: Alpha
  index, term_of_underlying_reference_rate = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.term_of_underlying_reference_rate.dissect(buffer, index, packet, parent)

  -- Contractual Term: Alpha
  index, contractual_term = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.contractual_term.dissect(buffer, index, packet, parent)

  -- Effective Date Offset: Alpha
  index, effective_date_offset = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.effective_date_offset.dissect(buffer, index, packet, parent)

  -- Standard Business Terms: Alpha
  index, standard_business_terms = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.standard_business_terms.dissect(buffer, index, packet, parent)

  -- Roll Convention: Alpha
  index, roll_convention = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.roll_convention.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mifid Ii Trade Report Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.mifid_ii_trade_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.mifid_ii_trade_report_message, buffer(offset, 0))
    local index = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.mifid_ii_trade_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.mifid_ii_trade_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.mifid_ii_trade_report_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Statistics Snapshot Message: A snapshot of an instrument's statistics that is used for recovery

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.statistics_snapshot_message = {}

-- Size: Statistics Snapshot Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.statistics_snapshot_message.size =
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.timestamp.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.source_venue.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.volume.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.volume_on_book_only.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.vwap.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.vwap_on_book_only.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.number_of_trades.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.number_of_trades_on_book_only.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.turnover.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.turnover_on_book_only.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.official_opening_price.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.official_closing_price.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_high_on_book_only.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_low_on_book_only.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_high.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_low.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fifty_two_week_trade_high.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fifty_two_week_trade_low.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.opening_price_indicator.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.closing_price_indicator.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.iau_price.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.iau_paired_size.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.imbalance_quantity.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.imbalance_direction.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_bid_price.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_ask_price.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_bid_size.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_ask_size.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_high_off_book.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_low_off_book.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_8.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.second_reserved_8.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.auction_type.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.last_trade_price.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.last_trade_quantity.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.last_trade_time.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.static_reference_price.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.dynamic_reference_price.size

-- Display: Statistics Snapshot Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.statistics_snapshot_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Statistics Snapshot Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.statistics_snapshot_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.source_venue.dissect(buffer, index, packet, parent)

  -- Volume: Size4
  index, volume = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.volume.dissect(buffer, index, packet, parent)

  -- Volume On Book Only: Size4
  index, volume_on_book_only = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.volume_on_book_only.dissect(buffer, index, packet, parent)

  -- Vwap: Price4
  index, vwap = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.vwap.dissect(buffer, index, packet, parent)

  -- Vwap On Book Only: Price4
  index, vwap_on_book_only = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.vwap_on_book_only.dissect(buffer, index, packet, parent)

  -- Number Of Trades: UInt32
  index, number_of_trades = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.number_of_trades.dissect(buffer, index, packet, parent)

  -- Number Of Trades On Book Only: UInt32
  index, number_of_trades_on_book_only = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.number_of_trades_on_book_only.dissect(buffer, index, packet, parent)

  -- Turnover: Price4
  index, turnover = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.turnover.dissect(buffer, index, packet, parent)

  -- Turnover On Book Only: Price4
  index, turnover_on_book_only = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.turnover_on_book_only.dissect(buffer, index, packet, parent)

  -- Official Opening Price: Price
  index, official_opening_price = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.official_opening_price.dissect(buffer, index, packet, parent)

  -- Official Closing Price: Price
  index, official_closing_price = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.official_closing_price.dissect(buffer, index, packet, parent)

  -- Trade High On Book Only: Price
  index, trade_high_on_book_only = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_high_on_book_only.dissect(buffer, index, packet, parent)

  -- Trade Low On Book Only: Price
  index, trade_low_on_book_only = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_low_on_book_only.dissect(buffer, index, packet, parent)

  -- Trade High: Price
  index, trade_high = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_high.dissect(buffer, index, packet, parent)

  -- Trade Low: Price
  index, trade_low = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_low.dissect(buffer, index, packet, parent)

  -- Fifty Two Week Trade High: Price
  index, fifty_two_week_trade_high = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fifty_two_week_trade_high.dissect(buffer, index, packet, parent)

  -- Fifty Two Week Trade Low: Price
  index, fifty_two_week_trade_low = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fifty_two_week_trade_low.dissect(buffer, index, packet, parent)

  -- Opening Price Indicator: Byte
  index, opening_price_indicator = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.opening_price_indicator.dissect(buffer, index, packet, parent)

  -- Closing Price Indicator: Byte
  index, closing_price_indicator = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.closing_price_indicator.dissect(buffer, index, packet, parent)

  -- Iau Price: Price
  index, iau_price = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.iau_price.dissect(buffer, index, packet, parent)

  -- Iau Paired Size: Size
  index, iau_paired_size = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.iau_paired_size.dissect(buffer, index, packet, parent)

  -- Imbalance Quantity: Size
  index, imbalance_quantity = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.imbalance_quantity.dissect(buffer, index, packet, parent)

  -- Imbalance Direction: Byte
  index, imbalance_direction = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.imbalance_direction.dissect(buffer, index, packet, parent)

  -- Best Closing Bid Price: Price
  index, best_closing_bid_price = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_bid_price.dissect(buffer, index, packet, parent)

  -- Best Closing Ask Price: Price
  index, best_closing_ask_price = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_ask_price.dissect(buffer, index, packet, parent)

  -- Best Closing Bid Size: Size
  index, best_closing_bid_size = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_bid_size.dissect(buffer, index, packet, parent)

  -- Best Closing Ask Size: Size
  index, best_closing_ask_size = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.best_closing_ask_size.dissect(buffer, index, packet, parent)

  -- Trade High Off Book: Price
  index, trade_high_off_book = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_high_off_book.dissect(buffer, index, packet, parent)

  -- Trade Low Off Book: Price
  index, trade_low_off_book = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trade_low_off_book.dissect(buffer, index, packet, parent)

  -- Reserved 8: Alpha
  if show.padding then
    index, reserved_8 = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_8.size
  end

  -- Second Reserved 8: Alpha
  if show.padding then
    index, second_reserved_8 = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.second_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.second_reserved_8.size
  end

  -- Auction Type: Byte
  index, auction_type = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.auction_type.dissect(buffer, index, packet, parent)

  -- Last Trade Price: Price
  index, last_trade_price = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.last_trade_price.dissect(buffer, index, packet, parent)

  -- Last Trade Quantity: Size
  index, last_trade_quantity = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.last_trade_quantity.dissect(buffer, index, packet, parent)

  -- Last Trade Time: UDT
  index, last_trade_time = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.last_trade_time.dissect(buffer, index, packet, parent)

  -- Static Reference Price: Price
  index, static_reference_price = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.static_reference_price.dissect(buffer, index, packet, parent)

  -- Dynamic Reference Price: Price
  index, dynamic_reference_price = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.dynamic_reference_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Statistics Snapshot Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.statistics_snapshot_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.statistics_snapshot_message, buffer(offset, 0))
    local index = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.statistics_snapshot_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.statistics_snapshot_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.statistics_snapshot_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Instrument Status Message: Should a specific instrument be subject to individual status change,
-- such as suspension or halt, this will be communicated by the instrument status message

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_status_message = {}

-- Size: Instrument Status Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_status_message.size =
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.timestamp.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.source_venue.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trading_status.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.session_change_reason.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.new_end_time.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.order_book_type.size

-- Display: Instrument Status Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Status Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.source_venue.dissect(buffer, index, packet, parent)

  -- Trading Status: Byte
  index, trading_status = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trading_status.dissect(buffer, index, packet, parent)

  -- Session Change Reason: UInt8
  index, session_change_reason = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.session_change_reason.dissect(buffer, index, packet, parent)

  -- New End Time: Time
  index, new_end_time = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.new_end_time.dissect(buffer, index, packet, parent)

  -- Order Book Type: UInt8
  index, order_book_type = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.order_book_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Status Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.instrument_status_message, buffer(offset, 0))
    local index = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_status_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Allowed Book Types: Defines the order-book types that are allowed for the instrument

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.allowed_book_types = {}

-- Size: Allowed Book Types
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.allowed_book_types.size = 1

-- Parse: Allowed Book Types
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.allowed_book_types.parse = TvbRange.le_uint

-- Display: Allowed Book Types
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.allowed_book_types.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Off Book flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Off Book"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Allowed Book Types
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.allowed_book_types.bits = function(range, value, packet, parent)

  -- Unused 2: 2 Bit
  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.unused_2, range, value)

  -- Off Book: 1 Bit
  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.off_book, range, value)

  -- Unused 5: 5 Bit
  tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.unused_5, range, value)
end

-- Dissect: Allowed Book Types
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.allowed_book_types.dissect = function(buffer, offset, packet, parent)
  local size = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.allowed_book_types.size
  local range = buffer(offset, size)
  local value = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.allowed_book_types.parse(range)
  local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.allowed_book_types.display(range, value, packet, parent)
  local element = tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.allowed_book_types, range, display)

  if show.structs then
    lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.allowed_book_types.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Instrument Directory Message: Used to disseminate a limited set of data for all configured
-- instrument types on the real-time channels

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_directory_message = {}

-- Size: Instrument Directory Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_directory_message.size =
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.timestamp.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.isin.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.allowed_book_types.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.source_venue.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_instrument_id.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.tick_id.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price_band_tolerances.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.dynamic_circuit_breaker_tolerances.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.static_circuit_breaker_tolerances.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.segment.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_12.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.security_exchange.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.currency.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_1.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_4.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.average_daily_turnover_adt.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_8.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.second_reserved_1.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.second_reserved_8.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.third_reserved_8.size

-- Display: Instrument Directory Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Directory Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument.dissect(buffer, index, packet, parent)

  -- Isin: Alpha
  index, isin = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.isin.dissect(buffer, index, packet, parent)

  -- Allowed Book Types: Struct of 3 fields
  index, allowed_book_types = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.allowed_book_types.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.source_venue.dissect(buffer, index, packet, parent)

  -- Venue Instrument Id: Alpha
  index, venue_instrument_id = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.venue_instrument_id.dissect(buffer, index, packet, parent)

  -- Tick Id: Alpha
  index, tick_id = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.tick_id.dissect(buffer, index, packet, parent)

  -- Price Band Tolerances: Price
  index, price_band_tolerances = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.price_band_tolerances.dissect(buffer, index, packet, parent)

  -- Dynamic Circuit Breaker Tolerances: Price
  index, dynamic_circuit_breaker_tolerances = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.dynamic_circuit_breaker_tolerances.dissect(buffer, index, packet, parent)

  -- Static Circuit Breaker Tolerances: Price
  index, static_circuit_breaker_tolerances = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.static_circuit_breaker_tolerances.dissect(buffer, index, packet, parent)

  -- Segment: Alpha
  index, segment = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.segment.dissect(buffer, index, packet, parent)

  -- Reserved 12: Alpha
  if show.padding then
    index, reserved_12 = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_12.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_12.size
  end

  -- Security Exchange: Alpha
  index, security_exchange = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.security_exchange.dissect(buffer, index, packet, parent)

  -- Currency: Alpha
  index, currency = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.currency.dissect(buffer, index, packet, parent)

  -- Reserved 1: Byte
  if show.padding then
    index, reserved_1 = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_1.size
  end

  -- Reserved 4: Alpha
  if show.padding then
    index, reserved_4 = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_4.size
  end

  -- Average Daily Turnover Adt: Price4
  index, average_daily_turnover_adt = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.average_daily_turnover_adt.dissect(buffer, index, packet, parent)

  -- Reserved 8: Alpha
  if show.padding then
    index, reserved_8 = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.reserved_8.size
  end

  -- Second Reserved 1: Byte
  if show.padding then
    index, second_reserved_1 = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.second_reserved_1.size
  end

  -- Second Reserved 8: Alpha
  if show.padding then
    index, second_reserved_8 = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.second_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.second_reserved_8.size
  end

  -- Third Reserved 8: Alpha
  if show.padding then
    index, third_reserved_8 = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.third_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.third_reserved_8.size
  end

  return index
end

-- Dissect: Instrument Directory Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.instrument_directory_message, buffer(offset, 0))
    local index = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_directory_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- System Event Message: Broadcast at the start and end of day on TRADEcho. Session transition is
-- advertised via one system event message for all instruments allocated to the same multicast
-- channel

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.system_event_message = {}

-- Size: System Event Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.system_event_message.size =
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.timestamp.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.event_code.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.source_venue.size

-- Display: System Event Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.timestamp.dissect(buffer, index, packet, parent)

  -- Event Code: Byte
  index, event_code = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.event_code.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.source_venue.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.system_event_message, buffer(offset, 0))
    local index = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Replay And Recovery Complete Message: Used by the server to indicate the successful completion of
-- servicing a message replay or a recovery request.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.replay_and_recovery_complete_message = {}

-- Size: Replay And Recovery Complete Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.replay_and_recovery_complete_message.size =
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.request_id.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trading_status.size

-- Display: Replay And Recovery Complete Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.replay_and_recovery_complete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replay And Recovery Complete Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.replay_and_recovery_complete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Request Id: UInt32
  index, request_id = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.request_id.dissect(buffer, index, packet, parent)

  -- Trading Status: Byte
  index, trading_status = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.trading_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replay And Recovery Complete Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.replay_and_recovery_complete_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.replay_and_recovery_complete_message, buffer(offset, 0))
    local index = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.replay_and_recovery_complete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.replay_and_recovery_complete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.replay_and_recovery_complete_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Recovery Response Message: Used by the server to respond to a snapshot request on the recovery
-- channel.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.recovery_response_message = {}

-- Size: Recovery Response Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.recovery_response_message.size =
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.sequence_number.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.count.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.recovery_status.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.request_id.size

-- Display: Recovery Response Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.recovery_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Recovery Response Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.recovery_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: UInt32
  index, sequence_number = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.sequence_number.dissect(buffer, index, packet, parent)

  -- Count: UInt32
  index, count = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.count.dissect(buffer, index, packet, parent)

  -- Recovery Status: Byte
  index, recovery_status = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.recovery_status.dissect(buffer, index, packet, parent)

  -- Request Id: UInt32
  index, request_id = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.request_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Recovery Response Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.recovery_response_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.recovery_response_message, buffer(offset, 0))
    local index = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.recovery_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.recovery_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.recovery_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Login Response Message: Used by the server to accept or reject a login request to the replay or
-- recovery channel.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.login_response_message = {}

-- Size: Login Response Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.login_response_message.size =
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.login_status.size

-- Display: Login Response Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.login_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Response Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.login_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Login Status: Byte
  index, login_status = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.login_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Response Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.login_response_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.login_response_message, buffer(offset, 0))
    local index = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.login_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.login_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.login_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Recovery Request Message: Used by the client to request data on the recovery channel.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.recovery_request_message = {}

-- Size: Recovery Request Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.recovery_request_message.size =
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.request_level.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.group_id.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.request_order_book_type.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.source_venue.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.recovery_type.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.sequence_number.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.request_id.size

-- Display: Recovery Request Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.recovery_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Recovery Request Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.recovery_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Request Level: UInt8
  index, request_level = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.request_level.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument.dissect(buffer, index, packet, parent)

  -- Group Id: Alpha
  index, group_id = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.group_id.dissect(buffer, index, packet, parent)

  -- Request Order Book Type: UInt8
  index, request_order_book_type = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.request_order_book_type.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.source_venue.dissect(buffer, index, packet, parent)

  -- Recovery Type: UInt8
  index, recovery_type = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.recovery_type.dissect(buffer, index, packet, parent)

  -- Sequence Number: UInt32
  index, sequence_number = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.sequence_number.dissect(buffer, index, packet, parent)

  -- Request Id: UInt32
  index, request_id = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.request_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Recovery Request Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.recovery_request_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.recovery_request_message, buffer(offset, 0))
    local index = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.recovery_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.recovery_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.recovery_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Login Request Message: Used by the client to log in to the replay or recovery channel.

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.login_request_message = {}

-- Size: Login Request Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.login_request_message.size =
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.username.size

-- Display: Login Request Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.login_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.login_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: Alpha
  index, username = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.username.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.login_request_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.login_request_message, buffer(offset, 0))
    local index = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.login_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.login_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.login_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Payload: Branch

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.payload = {}

-- Dissect: Payload
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.payload.dissect = function(buffer, offset, packet, parent, message_type)
  -- Dissect Login Request Message
  if message_type == 0x01 then
    return lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.login_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Recovery Request Message
  if message_type == 0x81 then
    return lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.recovery_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Login Response Message
  if message_type == 0x02 then
    return lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.login_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Recovery Response Message
  if message_type == 0x82 then
    return lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.recovery_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Replay And Recovery Complete Message
  if message_type == 0x83 then
    return lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.replay_and_recovery_complete_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect System Event Message
  if message_type == 0x53 then
    return lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.system_event_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Instrument Directory Message
  if message_type == 0x70 then
    return lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_directory_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Instrument Status Message
  if message_type == 0x48 then
    return lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.instrument_status_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Statistics Snapshot Message
  if message_type == 0x6b then
    return lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.statistics_snapshot_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Mifid Ii Trade Report Message
  if message_type == 0x54 then
    return lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.mifid_ii_trade_report_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Message Header: Gtp Tcp Message Header

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message_header = {}

-- Size: Message Header
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message_header.size =
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message_length.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message_type.size

-- Display: Message Header
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 10 values
  index, message_type = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.message_header, buffer(offset, 0))
    local index = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message: Gtp Tcp Message

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message = {}

-- Display: Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):uint()

  -- Payload: Runtime Type with 10 branches
  index = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-----------------------------------------------------------------------
-- Unit Header: Gtp Tcp Unit Header

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.unit_header = {}

-- Size: Unit Header
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.unit_header.size =
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.length.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message_count.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.market_data_group.size + 
  lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.sequence_number.size

-- Display: Unit Header
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.unit_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unit Header
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.unit_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Length: 2 Byte Unsigned Fixed Width Integer
  index, length = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.length.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message_count.dissect(buffer, index, packet, parent)

  -- Market Data Group: 1 Byte Ascii String
  index, market_data_group = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.market_data_group.dissect(buffer, index, packet, parent)

  -- Sequence Number: UInt32
  index, sequence_number = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Unit Header
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.unit_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.unit_header, buffer(offset, 0))
    local index = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.unit_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.unit_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.unit_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Tcp Unit: One unit on the tcp stream: the unit header and its payload messages

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.tcp_unit = {}

-- Display: Tcp Unit
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.tcp_unit.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Tcp Unit
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.tcp_unit.fields = function(buffer, offset, packet, parent, size_of_tcp_unit)
  local index = offset

  -- Unit Header: Struct of 4 fields
  index, unit_header = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.unit_header.dissect(buffer, index, packet, parent)

  -- Dependency for Message
  local end_of_payload = offset + size_of_tcp_unit

  -- Message: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload and message_index < message_count do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 2 > end_of_payload then
      parent:add_proto_expert_info(omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.experts.undecoded, "Message Length runs past the end of the payload")
      break
    end

    -- Dependency element: Message Length
    local message_length = buffer(index, 2):le_uint()

    -- Stop where the size cannot hold what it is read from
    if message_length < 3 then
      parent:add_proto_expert_info(omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.experts.message_length_too_small, "Message of "..message_length.." bytes ends inside its Message Header")
      break
    end

    -- Runtime Size Of: Message
    index, message = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.message.dissect(buffer, index, packet, parent, message_length, message_index)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  -- Bytes the count leaves are no entry it states
  if message_index >= message_count and index < end_of_payload then
    parent:add_proto_expert_info(omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.experts.uncounted, "Bytes remain past the "..message_count.." Message the count states")
  end

  return index
end

-- Dissect: Tcp Unit
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.tcp_unit.dissect = function(buffer, offset, packet, parent, size_of_tcp_unit)
  local index = offset + size_of_tcp_unit

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.fields.tcp_unit, buffer(offset, 0))
    local decoded, failure = pcall(lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.tcp_unit.fields, bounded, offset, packet, parent, size_of_tcp_unit)
    if not decoded then
      undecoded(failure, parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.experts.undecoded, "Tcp Unit does not decode within its "..size_of_tcp_unit.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Tcp Unit reads "..(failure - offset).." of its "..size_of_tcp_unit.." bytes")
    end
    tree.set_len(parent, size_of_tcp_unit)
    local display = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.tcp_unit.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.tcp_unit.fields, bounded, offset, packet, parent, size_of_tcp_unit)
    if not decoded then
      undecoded(failure, parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.experts.undecoded, "Tcp Unit does not decode within its "..size_of_tcp_unit.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Tcp Unit reads "..(failure - offset).." of its "..size_of_tcp_unit.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Tcp Unit
local tcp_unit_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.unit_header.size then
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

lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.packet = {}

-- Verify required size of Tcp packet
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.packet.requiredsize = function(buffer)
  return buffer:len() >= lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.unit_header.size
end

-- Dissect Packet
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Tcp Unit
  local end_of_payload = buffer:len()

  -- Tcp Unit: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_tcp_unit = tcp_unit_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_tcp_unit < 8 then
      parent:add_proto_expert_info(omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.experts.length_too_small, "Tcp Unit of "..size_of_tcp_unit.." bytes ends inside its Unit Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_tcp_unit):tvb()
      index = lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.tcp_unit.dissect(frame, index, packet, parent, size_of_tcp_unit)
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
function omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.init()
end

-- Dissector for Lseg TradeEcho Mifid2PostTradeRecovery Gtp 29.2.1
function omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1, buffer(), omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.description, "("..buffer:len().." Bytes)")
  return lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.packet.fingerprint = function(buffer)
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

  -- Instrument Directory Message
  if message_type == 0x70 then
    return true
  end

  -- Instrument Status Message
  if message_type == 0x48 then
    return true
  end

  -- Statistics Snapshot Message
  if message_type == 0x6b then
    return true
  end

  -- Mifid Ii Trade Report Message
  if message_type == 0x54 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Lseg TradeEcho Mifid2PostTradeRecovery Gtp 29.2.1 (Tcp)
local function omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp packet message dispatch
  if not lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1
  omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Lseg TradeEcho Mifid2PostTradeRecovery Gtp 29.2.1
omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1:register_heuristic("tcp", omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1_tcp_heuristic)

-- Register Lseg TradeEcho Mifid2PostTradeRecovery Gtp 29.2.1 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_lseg_tradeecho_mifid2posttraderecovery_gtp_v29_2_1)
