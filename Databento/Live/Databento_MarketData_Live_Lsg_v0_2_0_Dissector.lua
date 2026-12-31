-----------------------------------------------------------------------
-- Databento MarketData Live Lsg v0.2.0 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: Databento
--   Version: 0.2.0
--   Publication: Wednesday, October 28, 2026
--   Model: Databento.MarketData.Live.Lsg.v0.2.0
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

-- Databento MarketData Live Lsg 0.2.0 Protocol
local omi_databento_marketdata_live_lsg_v0_2_0 = Proto("Omi.Databento.MarketData.Live.Lsg.v0.2.0", "Databento MarketData Live Lsg 0.2.0")

-- Protocol table
local databento_marketdata_live_lsg_v0_2_0 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Databento MarketData Live Lsg 0.2.0 Fields
omi_databento_marketdata_live_lsg_v0_2_0.fields.action = ProtoField.new("Action", "databento.marketdata.live.lsg.v0.2.0.action", ftypes.STRING, nil, nil, nil, "The event action")
omi_databento_marketdata_live_lsg_v0_2_0.fields.activation_utc = ProtoField.new("Activation", "databento.marketdata.live.lsg.v0.2.0.activation.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time of instrument activation expressed as the number of nanoseconds since the UNIX epoch")
omi_databento_marketdata_live_lsg_v0_2_0.fields.activation = ProtoField.new("Activation", "databento.marketdata.live.lsg.v0.2.0.activation", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time of instrument activation expressed as the number of nanoseconds since the UNIX epoch")
omi_databento_marketdata_live_lsg_v0_2_0.fields.appl_id = ProtoField.new("Appl Id", "databento.marketdata.live.lsg.v0.2.0.applid", ftypes.INT16, nil, nil, nil, "The appl id")
omi_databento_marketdata_live_lsg_v0_2_0.fields.ask_ct = ProtoField.new("Ask Ct", "databento.marketdata.live.lsg.v0.2.0.askct", ftypes.UINT32, nil, nil, nil, "The number of ask orders")
omi_databento_marketdata_live_lsg_v0_2_0.fields.ask_pb = ProtoField.new("Ask Pb", "databento.marketdata.live.lsg.v0.2.0.askpb", ftypes.UINT16, nil, nil, nil, "The publisher ID indicating the venue containing the best ask")
omi_databento_marketdata_live_lsg_v0_2_0.fields.ask_px = ProtoField.new("Ask Px", "databento.marketdata.live.lsg.v0.2.0.askpx", ftypes.DOUBLE, nil, nil, nil, "The ask price")
omi_databento_marketdata_live_lsg_v0_2_0.fields.ask_sz = ProtoField.new("Ask Sz", "databento.marketdata.live.lsg.v0.2.0.asksz", ftypes.UINT32, nil, nil, nil, "The ask size")
omi_databento_marketdata_live_lsg_v0_2_0.fields.asset = ProtoField.new("Asset", "databento.marketdata.live.lsg.v0.2.0.asset", ftypes.STRING, nil, nil, nil, "The asset")
omi_databento_marketdata_live_lsg_v0_2_0.fields.auct_interest_clr_price = ProtoField.new("Auct Interest Clr Price", "databento.marketdata.live.lsg.v0.2.0.auctinterestclrprice", ftypes.DOUBLE, nil, nil, nil, "The hypothetical auction-clearing price for cross orders only")
omi_databento_marketdata_live_lsg_v0_2_0.fields.auction_status = ProtoField.new("Auction Status", "databento.marketdata.live.lsg.v0.2.0.auctionstatus", ftypes.UINT8, nil, nil, nil, "Reserved for future use")
omi_databento_marketdata_live_lsg_v0_2_0.fields.auction_time_utc = ProtoField.new("Auction Time", "databento.marketdata.live.lsg.v0.2.0.auctiontime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Reserved for future use")
omi_databento_marketdata_live_lsg_v0_2_0.fields.auction_time = ProtoField.new("Auction Time", "databento.marketdata.live.lsg.v0.2.0.auctiontime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Reserved for future use")
omi_databento_marketdata_live_lsg_v0_2_0.fields.auction_type = ProtoField.new("Auction Type", "databento.marketdata.live.lsg.v0.2.0.auctiontype", ftypes.STRING, nil, nil, nil, "Venue-specific character code indicating the auction type; ~ when unused")
omi_databento_marketdata_live_lsg_v0_2_0.fields.authentication_response = ProtoField.new("Authentication Response", "databento.marketdata.live.lsg.v0.2.0.authenticationresponse", ftypes.STRING, nil, nil, nil, "The gateway sends this response following the client's authentication request (success, and error or session_id)")
omi_databento_marketdata_live_lsg_v0_2_0.fields.bad_ts_recv = ProtoField.new("Bad Ts Recv", "databento.marketdata.live.lsg.v0.2.0.badtsrecv", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "Indicates the ts_recv value is inaccurate due to clock issues or packet reordering (bit 3)")
omi_databento_marketdata_live_lsg_v0_2_0.fields.bid_ask_pair = ProtoField.new("Bid Ask Pair", "databento.marketdata.live.lsg.v0.2.0.bidaskpair", ftypes.STRING, nil, nil, nil, "A level")
omi_databento_marketdata_live_lsg_v0_2_0.fields.bid_ct = ProtoField.new("Bid Ct", "databento.marketdata.live.lsg.v0.2.0.bidct", ftypes.UINT32, nil, nil, nil, "The number of bid orders")
omi_databento_marketdata_live_lsg_v0_2_0.fields.bid_pb = ProtoField.new("Bid Pb", "databento.marketdata.live.lsg.v0.2.0.bidpb", ftypes.UINT16, nil, nil, nil, "The publisher ID indicating the venue containing the best bid")
omi_databento_marketdata_live_lsg_v0_2_0.fields.bid_px = ProtoField.new("Bid Px", "databento.marketdata.live.lsg.v0.2.0.bidpx", ftypes.DOUBLE, nil, nil, nil, "The bid price")
omi_databento_marketdata_live_lsg_v0_2_0.fields.bid_sz = ProtoField.new("Bid Sz", "databento.marketdata.live.lsg.v0.2.0.bidsz", ftypes.UINT32, nil, nil, nil, "The bid size")
omi_databento_marketdata_live_lsg_v0_2_0.fields.cfi = ProtoField.new("Cfi", "databento.marketdata.live.lsg.v0.2.0.cfi", ftypes.STRING, nil, nil, nil, "The cfi")
omi_databento_marketdata_live_lsg_v0_2_0.fields.challenge_request = ProtoField.new("Challenge Request", "databento.marketdata.live.lsg.v0.2.0.challengerequest", ftypes.STRING, nil, nil, nil, "The gateway sends this message immediately following the greeting message to authenticate the client (cram: a randomly-generated challenge string)")
omi_databento_marketdata_live_lsg_v0_2_0.fields.channel = ProtoField.new("Channel", "databento.marketdata.live.lsg.v0.2.0.channel", ftypes.UINT16, nil, nil, nil, "The channel ID assigned by Databento as an incrementing integer starting at zero")
omi_databento_marketdata_live_lsg_v0_2_0.fields.channel_id = ProtoField.new("Channel Id", "databento.marketdata.live.lsg.v0.2.0.channelid", ftypes.UINT8, nil, nil, nil, "The channel ID assigned by Databento as an incrementing integer starting at zero")
omi_databento_marketdata_live_lsg_v0_2_0.fields.close = ProtoField.new("Close", "databento.marketdata.live.lsg.v0.2.0.close", ftypes.DOUBLE, nil, nil, nil, "The close price for the bar")
omi_databento_marketdata_live_lsg_v0_2_0.fields.consolidated_bid_ask_pair = ProtoField.new("Consolidated Bid Ask Pair", "databento.marketdata.live.lsg.v0.2.0.consolidatedbidaskpair", ftypes.STRING, nil, nil, nil, "A price level consolidated from multiple venues")
omi_databento_marketdata_live_lsg_v0_2_0.fields.cont_book_clr_price = ProtoField.new("Cont Book Clr Price", "databento.marketdata.live.lsg.v0.2.0.contbookclrprice", ftypes.DOUBLE, nil, nil, nil, "The hypothetical auction-clearing price for both cross and continuous orders")
omi_databento_marketdata_live_lsg_v0_2_0.fields.contract_multiplier = ProtoField.new("Contract Multiplier", "databento.marketdata.live.lsg.v0.2.0.contractmultiplier", ftypes.INT32, nil, nil, nil, "The contract multiplier")
omi_databento_marketdata_live_lsg_v0_2_0.fields.contract_multiplier_unit = ProtoField.new("Contract Multiplier Unit", "databento.marketdata.live.lsg.v0.2.0.contractmultiplierunit", ftypes.INT8, nil, nil, nil, "The contract multiplier unit")
omi_databento_marketdata_live_lsg_v0_2_0.fields.control_fields = ProtoField.new("Control Fields", "databento.marketdata.live.lsg.v0.2.0.controlfields", ftypes.STRING, nil, nil, nil, "ASCII key=value pairs separated by the | character, terminated by a newline character")
omi_databento_marketdata_live_lsg_v0_2_0.fields.currency = ProtoField.new("Currency", "databento.marketdata.live.lsg.v0.2.0.currency", ftypes.STRING, nil, nil, nil, "The currency")
omi_databento_marketdata_live_lsg_v0_2_0.fields.dataset = ProtoField.new("Dataset", "databento.marketdata.live.lsg.v0.2.0.dataset", ftypes.STRING, nil, nil, nil, "The dataset code")
omi_databento_marketdata_live_lsg_v0_2_0.fields.decay_quantity = ProtoField.new("Decay Quantity", "databento.marketdata.live.lsg.v0.2.0.decayquantity", ftypes.INT32, nil, nil, nil, "The decay quantity")
omi_databento_marketdata_live_lsg_v0_2_0.fields.decay_start_date = ProtoField.new("Decay Start Date", "databento.marketdata.live.lsg.v0.2.0.decaystartdate", ftypes.UINT16, nil, nil, nil, "The decay start date")
omi_databento_marketdata_live_lsg_v0_2_0.fields.depth = ProtoField.new("Depth", "databento.marketdata.live.lsg.v0.2.0.depth", ftypes.UINT8, nil, nil, nil, "The book level where the update event occurred")
omi_databento_marketdata_live_lsg_v0_2_0.fields.display_factor = ProtoField.new("Display Factor", "databento.marketdata.live.lsg.v0.2.0.displayfactor", ftypes.DOUBLE, nil, nil, nil, "The display factor, where every 1 unit corresponds to 1e-9")
omi_databento_marketdata_live_lsg_v0_2_0.fields.end__utc = ProtoField.new("End", "databento.marketdata.live.lsg.v0.2.0.end.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The end time of query range in UNIX epoch nanoseconds; no value when unbounded")
omi_databento_marketdata_live_lsg_v0_2_0.fields.end_ = ProtoField.new("End", "databento.marketdata.live.lsg.v0.2.0.end", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The end time of query range in UNIX epoch nanoseconds; no value when unbounded")
omi_databento_marketdata_live_lsg_v0_2_0.fields.end_date = ProtoField.new("End Date", "databento.marketdata.live.lsg.v0.2.0.enddate", ftypes.UINT32, nil, nil, nil, "The UTC end date of the mapping interval, as a YYYYMMDD integer")
omi_databento_marketdata_live_lsg_v0_2_0.fields.end_ts_utc = ProtoField.new("End Ts", "databento.marketdata.live.lsg.v0.2.0.endts.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The end of the mapping interval expressed as the number of nanoseconds since the UNIX epoch")
omi_databento_marketdata_live_lsg_v0_2_0.fields.end_ts = ProtoField.new("End Ts", "databento.marketdata.live.lsg.v0.2.0.endts", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The end of the mapping interval expressed as the number of nanoseconds since the UNIX epoch")
omi_databento_marketdata_live_lsg_v0_2_0.fields.err = ProtoField.new("Err", "databento.marketdata.live.lsg.v0.2.0.err", ftypes.STRING, nil, nil, nil, "The error message")
omi_databento_marketdata_live_lsg_v0_2_0.fields.error_code = ProtoField.new("Error Code", "databento.marketdata.live.lsg.v0.2.0.errorcode", ftypes.UINT8, nil, nil, nil, "The error code")
omi_databento_marketdata_live_lsg_v0_2_0.fields.exchange = ProtoField.new("Exchange", "databento.marketdata.live.lsg.v0.2.0.exchange", ftypes.STRING, nil, nil, nil, "The exchange")
omi_databento_marketdata_live_lsg_v0_2_0.fields.expiration_utc = ProtoField.new("Expiration", "databento.marketdata.live.lsg.v0.2.0.expiration.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The last eligible trade time expressed as the number of nanoseconds since the UNIX epoch")
omi_databento_marketdata_live_lsg_v0_2_0.fields.expiration = ProtoField.new("Expiration", "databento.marketdata.live.lsg.v0.2.0.expiration", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The last eligible trade time expressed as the number of nanoseconds since the UNIX epoch")
omi_databento_marketdata_live_lsg_v0_2_0.fields.flags = ProtoField.new("Flags", "databento.marketdata.live.lsg.v0.2.0.flags", ftypes.STRING, nil, nil, nil, "A bit field indicating event end, message characteristics, and data quality; declared least significant bit first")
omi_databento_marketdata_live_lsg_v0_2_0.fields.flow_schedule_type = ProtoField.new("Flow Schedule Type", "databento.marketdata.live.lsg.v0.2.0.flowscheduletype", ftypes.INT8, nil, nil, nil, "The flow schedule type")
omi_databento_marketdata_live_lsg_v0_2_0.fields.freeze_status = ProtoField.new("Freeze Status", "databento.marketdata.live.lsg.v0.2.0.freezestatus", ftypes.UINT8, nil, nil, nil, "Reserved for future use")
omi_databento_marketdata_live_lsg_v0_2_0.fields.greeting = ProtoField.new("Greeting", "databento.marketdata.live.lsg.v0.2.0.greeting", ftypes.STRING, nil, nil, nil, "The message sent by the gateway immediately after a client connects (lsg_version: the live gateway version)")
omi_databento_marketdata_live_lsg_v0_2_0.fields.group = ProtoField.new("Group", "databento.marketdata.live.lsg.v0.2.0.group", ftypes.STRING, nil, nil, nil, "The group")
omi_databento_marketdata_live_lsg_v0_2_0.fields.high = ProtoField.new("High", "databento.marketdata.live.lsg.v0.2.0.high", ftypes.DOUBLE, nil, nil, nil, "The high price for the bar")
omi_databento_marketdata_live_lsg_v0_2_0.fields.high_limit_price = ProtoField.new("High Limit Price", "databento.marketdata.live.lsg.v0.2.0.highlimitprice", ftypes.DOUBLE, nil, nil, nil, "The high limit price, where every 1 unit corresponds to 1e-9")
omi_databento_marketdata_live_lsg_v0_2_0.fields.ind_match_price = ProtoField.new("Ind Match Price", "databento.marketdata.live.lsg.v0.2.0.indmatchprice", ftypes.DOUBLE, nil, nil, nil, "Reserved for future use")
omi_databento_marketdata_live_lsg_v0_2_0.fields.inst_attrib_value = ProtoField.new("Inst Attrib Value", "databento.marketdata.live.lsg.v0.2.0.instattribvalue", ftypes.INT32, nil, nil, nil, "A bitmap of instrument eligibility attributes; venue-specific")
omi_databento_marketdata_live_lsg_v0_2_0.fields.instrument_class = ProtoField.new("Instrument Class", "databento.marketdata.live.lsg.v0.2.0.instrumentclass", ftypes.STRING, nil, nil, nil, "The classification of the instrument")
omi_databento_marketdata_live_lsg_v0_2_0.fields.instrument_id = ProtoField.new("Instrument Id", "databento.marketdata.live.lsg.v0.2.0.instrumentid", ftypes.UINT32, nil, nil, nil, "The numeric instrument ID")
omi_databento_marketdata_live_lsg_v0_2_0.fields.interval_count = ProtoField.new("Interval Count", "databento.marketdata.live.lsg.v0.2.0.intervalcount", ftypes.UINT32, nil, nil, nil, "The number of mapping intervals of the symbol")
omi_databento_marketdata_live_lsg_v0_2_0.fields.is_last = ProtoField.new("Is Last", "databento.marketdata.live.lsg.v0.2.0.islast", ftypes.UINT8, nil, nil, nil, "Sometimes multiple errors are sent together; 1 when this is the last in the series")
omi_databento_marketdata_live_lsg_v0_2_0.fields.is_quoting = ProtoField.new("Is Quoting", "databento.marketdata.live.lsg.v0.2.0.isquoting", ftypes.STRING, nil, nil, nil, "The state of quoting in the instrument")
omi_databento_marketdata_live_lsg_v0_2_0.fields.is_short_sell_restricted = ProtoField.new("Is Short Sell Restricted", "databento.marketdata.live.lsg.v0.2.0.isshortsellrestricted", ftypes.STRING, nil, nil, nil, "The state of short sell restrictions for the instrument")
omi_databento_marketdata_live_lsg_v0_2_0.fields.is_trading = ProtoField.new("Is Trading", "databento.marketdata.live.lsg.v0.2.0.istrading", ftypes.STRING, nil, nil, nil, "The state of trading in the instrument")
omi_databento_marketdata_live_lsg_v0_2_0.fields.last = ProtoField.new("Last", "databento.marketdata.live.lsg.v0.2.0.last", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "Marks the last record in a single event for a given instrument_id (bit 7)")
omi_databento_marketdata_live_lsg_v0_2_0.fields.leg_count = ProtoField.new("Leg Count", "databento.marketdata.live.lsg.v0.2.0.legcount", ftypes.UINT16, nil, nil, nil, "The leg count")
omi_databento_marketdata_live_lsg_v0_2_0.fields.leg_delta = ProtoField.new("Leg Delta", "databento.marketdata.live.lsg.v0.2.0.legdelta", ftypes.DOUBLE, nil, nil, nil, "The leg delta, where every 1 unit corresponds to 1e-9")
omi_databento_marketdata_live_lsg_v0_2_0.fields.leg_index = ProtoField.new("Leg Index", "databento.marketdata.live.lsg.v0.2.0.legindex", ftypes.UINT16, nil, nil, nil, "The leg index")
omi_databento_marketdata_live_lsg_v0_2_0.fields.leg_instrument_class = ProtoField.new("Leg Instrument Class", "databento.marketdata.live.lsg.v0.2.0.leginstrumentclass", ftypes.STRING, nil, nil, nil, "The classification of the leg instrument")
omi_databento_marketdata_live_lsg_v0_2_0.fields.leg_instrument_id = ProtoField.new("Leg Instrument Id", "databento.marketdata.live.lsg.v0.2.0.leginstrumentid", ftypes.UINT32, nil, nil, nil, "The leg instrument id")
omi_databento_marketdata_live_lsg_v0_2_0.fields.leg_price = ProtoField.new("Leg Price", "databento.marketdata.live.lsg.v0.2.0.legprice", ftypes.DOUBLE, nil, nil, nil, "The leg price, where every 1 unit corresponds to 1e-9")
omi_databento_marketdata_live_lsg_v0_2_0.fields.leg_ratio_price_denominator = ProtoField.new("Leg Ratio Price Denominator", "databento.marketdata.live.lsg.v0.2.0.legratiopricedenominator", ftypes.INT32, nil, nil, nil, "The leg ratio price denominator")
omi_databento_marketdata_live_lsg_v0_2_0.fields.leg_ratio_price_numerator = ProtoField.new("Leg Ratio Price Numerator", "databento.marketdata.live.lsg.v0.2.0.legratiopricenumerator", ftypes.INT32, nil, nil, nil, "The leg ratio price numerator")
omi_databento_marketdata_live_lsg_v0_2_0.fields.leg_ratio_qty_denominator = ProtoField.new("Leg Ratio Qty Denominator", "databento.marketdata.live.lsg.v0.2.0.legratioqtydenominator", ftypes.INT32, nil, nil, nil, "The leg ratio qty denominator")
omi_databento_marketdata_live_lsg_v0_2_0.fields.leg_ratio_qty_numerator = ProtoField.new("Leg Ratio Qty Numerator", "databento.marketdata.live.lsg.v0.2.0.legratioqtynumerator", ftypes.INT32, nil, nil, nil, "The leg ratio qty numerator")
omi_databento_marketdata_live_lsg_v0_2_0.fields.leg_raw_symbol = ProtoField.new("Leg Raw Symbol", "databento.marketdata.live.lsg.v0.2.0.legrawsymbol", ftypes.STRING, nil, nil, nil, "The leg raw symbol")
omi_databento_marketdata_live_lsg_v0_2_0.fields.leg_side = ProtoField.new("Leg Side", "databento.marketdata.live.lsg.v0.2.0.legside", ftypes.STRING, nil, nil, nil, "The side taken for the leg when purchasing the spread")
omi_databento_marketdata_live_lsg_v0_2_0.fields.leg_underlying_id = ProtoField.new("Leg Underlying Id", "databento.marketdata.live.lsg.v0.2.0.legunderlyingid", ftypes.UINT32, nil, nil, nil, "The leg underlying id")
omi_databento_marketdata_live_lsg_v0_2_0.fields.limit = ProtoField.new("Limit", "databento.marketdata.live.lsg.v0.2.0.limit", ftypes.UINT64, nil, nil, nil, "The maximum number of records to return; no value when unlimited")
omi_databento_marketdata_live_lsg_v0_2_0.fields.low = ProtoField.new("Low", "databento.marketdata.live.lsg.v0.2.0.low", ftypes.DOUBLE, nil, nil, nil, "The low price for the bar")
omi_databento_marketdata_live_lsg_v0_2_0.fields.low_limit_price = ProtoField.new("Low Limit Price", "databento.marketdata.live.lsg.v0.2.0.lowlimitprice", ftypes.DOUBLE, nil, nil, nil, "The low limit price, where every 1 unit corresponds to 1e-9")
omi_databento_marketdata_live_lsg_v0_2_0.fields.lower_collar = ProtoField.new("Lower Collar", "databento.marketdata.live.lsg.v0.2.0.lowercollar", ftypes.DOUBLE, nil, nil, nil, "Reserved for future use")
omi_databento_marketdata_live_lsg_v0_2_0.fields.magic = ProtoField.new("Magic", "databento.marketdata.live.lsg.v0.2.0.magic", ftypes.STRING, nil, nil, nil, "The DBN magic string")
omi_databento_marketdata_live_lsg_v0_2_0.fields.main_fraction = ProtoField.new("Main Fraction", "databento.marketdata.live.lsg.v0.2.0.mainfraction", ftypes.UINT8, nil, nil, nil, "The main fraction")
omi_databento_marketdata_live_lsg_v0_2_0.fields.mapped_symbol = ProtoField.new("Mapped Symbol", "databento.marketdata.live.lsg.v0.2.0.mappedsymbol", ftypes.STRING, nil, nil, nil, "The resolved symbol for this interval")
omi_databento_marketdata_live_lsg_v0_2_0.fields.mapping_interval = ProtoField.new("Mapping Interval", "databento.marketdata.live.lsg.v0.2.0.mappinginterval", ftypes.STRING, nil, nil, nil, "The resolution of a symbol for a date range")
omi_databento_marketdata_live_lsg_v0_2_0.fields.mappings_count = ProtoField.new("Mappings Count", "databento.marketdata.live.lsg.v0.2.0.mappingscount", ftypes.UINT32, nil, nil, nil, "The number of symbol mappings")
omi_databento_marketdata_live_lsg_v0_2_0.fields.market_depth = ProtoField.new("Market Depth", "databento.marketdata.live.lsg.v0.2.0.marketdepth", ftypes.INT32, nil, nil, nil, "The market depth")
omi_databento_marketdata_live_lsg_v0_2_0.fields.market_depth_implied = ProtoField.new("Market Depth Implied", "databento.marketdata.live.lsg.v0.2.0.marketdepthimplied", ftypes.INT32, nil, nil, nil, "The market depth implied")
omi_databento_marketdata_live_lsg_v0_2_0.fields.market_imbalance_qty = ProtoField.new("Market Imbalance Qty", "databento.marketdata.live.lsg.v0.2.0.marketimbalanceqty", ftypes.UINT32, nil, nil, nil, "Reserved for future use")
omi_databento_marketdata_live_lsg_v0_2_0.fields.market_segment_id = ProtoField.new("Market Segment Id", "databento.marketdata.live.lsg.v0.2.0.marketsegmentid", ftypes.UINT32, nil, nil, nil, "The market segment id")
omi_databento_marketdata_live_lsg_v0_2_0.fields.match_algorithm = ProtoField.new("Match Algorithm", "databento.marketdata.live.lsg.v0.2.0.matchalgorithm", ftypes.STRING, nil, nil, nil, "The matching algorithm used for the instrument, typically FIFO")
omi_databento_marketdata_live_lsg_v0_2_0.fields.maturity_day = ProtoField.new("Maturity Day", "databento.marketdata.live.lsg.v0.2.0.maturityday", ftypes.UINT8, nil, nil, nil, "The maturity day")
omi_databento_marketdata_live_lsg_v0_2_0.fields.maturity_month = ProtoField.new("Maturity Month", "databento.marketdata.live.lsg.v0.2.0.maturitymonth", ftypes.UINT8, nil, nil, nil, "The maturity month")
omi_databento_marketdata_live_lsg_v0_2_0.fields.maturity_week = ProtoField.new("Maturity Week", "databento.marketdata.live.lsg.v0.2.0.maturityweek", ftypes.UINT8, nil, nil, nil, "The maturity week")
omi_databento_marketdata_live_lsg_v0_2_0.fields.maturity_year = ProtoField.new("Maturity Year", "databento.marketdata.live.lsg.v0.2.0.maturityyear", ftypes.UINT16, nil, nil, nil, "The maturity year")
omi_databento_marketdata_live_lsg_v0_2_0.fields.max_price_variation = ProtoField.new("Max Price Variation", "databento.marketdata.live.lsg.v0.2.0.maxpricevariation", ftypes.DOUBLE, nil, nil, nil, "The max price variation, where every 1 unit corresponds to 1e-9")
omi_databento_marketdata_live_lsg_v0_2_0.fields.max_trade_vol = ProtoField.new("Max Trade Vol", "databento.marketdata.live.lsg.v0.2.0.maxtradevol", ftypes.UINT32, nil, nil, nil, "The max trade vol")
omi_databento_marketdata_live_lsg_v0_2_0.fields.maybe_bad_book = ProtoField.new("Maybe Bad Book", "databento.marketdata.live.lsg.v0.2.0.maybebadbook", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "Indicates an unrecoverable gap was detected in the channel (bit 2)")
omi_databento_marketdata_live_lsg_v0_2_0.fields.mbp = ProtoField.new("Mbp", "databento.marketdata.live.lsg.v0.2.0.mbp", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10, "Indicates an aggregated price level message, not an individual order (bit 4)")
omi_databento_marketdata_live_lsg_v0_2_0.fields.metadata = ProtoField.new("Metadata", "databento.marketdata.live.lsg.v0.2.0.metadata", ftypes.STRING, nil, nil, nil, "DBN metadata header, once at the start of a file or stream")
omi_databento_marketdata_live_lsg_v0_2_0.fields.metadata_length = ProtoField.new("Metadata Length", "databento.marketdata.live.lsg.v0.2.0.metadatalength", ftypes.UINT32, nil, nil, nil, "The length of the metadata after this field, in bytes")
omi_databento_marketdata_live_lsg_v0_2_0.fields.metadata_padding = ProtoField.new("Metadata Padding", "databento.marketdata.live.lsg.v0.2.0.metadatapadding", ftypes.BYTES, nil, nil, nil, "Padding to an 8 byte boundary")
omi_databento_marketdata_live_lsg_v0_2_0.fields.metadata_reserved = ProtoField.new("Metadata Reserved", "databento.marketdata.live.lsg.v0.2.0.metadatareserved", ftypes.BYTES, nil, nil, nil, "Reserved, 53 bytes")
omi_databento_marketdata_live_lsg_v0_2_0.fields.min_lot_size = ProtoField.new("Min Lot Size", "databento.marketdata.live.lsg.v0.2.0.minlotsize", ftypes.INT32, nil, nil, nil, "The min lot size")
omi_databento_marketdata_live_lsg_v0_2_0.fields.min_lot_size_block = ProtoField.new("Min Lot Size Block", "databento.marketdata.live.lsg.v0.2.0.minlotsizeblock", ftypes.INT32, nil, nil, nil, "The min lot size block")
omi_databento_marketdata_live_lsg_v0_2_0.fields.min_lot_size_round_lot = ProtoField.new("Min Lot Size Round Lot", "databento.marketdata.live.lsg.v0.2.0.minlotsizeroundlot", ftypes.INT32, nil, nil, nil, "The min lot size round lot")
omi_databento_marketdata_live_lsg_v0_2_0.fields.min_price_increment = ProtoField.new("Min Price Increment", "databento.marketdata.live.lsg.v0.2.0.minpriceincrement", ftypes.DOUBLE, nil, nil, nil, "The min price increment, where every 1 unit corresponds to 1e-9")
omi_databento_marketdata_live_lsg_v0_2_0.fields.min_price_increment_amount = ProtoField.new("Min Price Increment Amount", "databento.marketdata.live.lsg.v0.2.0.minpriceincrementamount", ftypes.DOUBLE, nil, nil, nil, "The min price increment amount, where every 1 unit corresponds to 1e-9")
omi_databento_marketdata_live_lsg_v0_2_0.fields.min_trade_vol = ProtoField.new("Min Trade Vol", "databento.marketdata.live.lsg.v0.2.0.mintradevol", ftypes.UINT32, nil, nil, nil, "The min trade vol")
omi_databento_marketdata_live_lsg_v0_2_0.fields.msg = ProtoField.new("Msg", "databento.marketdata.live.lsg.v0.2.0.msg", ftypes.STRING, nil, nil, nil, "The message from the Databento Live Subscription Gateway (LSG)")
omi_databento_marketdata_live_lsg_v0_2_0.fields.not_found_count = ProtoField.new("Not Found Count", "databento.marketdata.live.lsg.v0.2.0.notfoundcount", ftypes.UINT32, nil, nil, nil, "The number of symbols that did not resolve for any day in the query time range")
omi_databento_marketdata_live_lsg_v0_2_0.fields.not_found_symbol = ProtoField.new("Not Found Symbol", "databento.marketdata.live.lsg.v0.2.0.notfoundsymbol", ftypes.STRING, nil, nil, nil, "One of the symbols that did not resolve for any day in the query time range")
omi_databento_marketdata_live_lsg_v0_2_0.fields.num_extensions = ProtoField.new("Num Extensions", "databento.marketdata.live.lsg.v0.2.0.numextensions", ftypes.UINT8, nil, nil, nil, "Reserved for future use")
omi_databento_marketdata_live_lsg_v0_2_0.fields.open = ProtoField.new("Open", "databento.marketdata.live.lsg.v0.2.0.open", ftypes.DOUBLE, nil, nil, nil, "The open price for the bar")
omi_databento_marketdata_live_lsg_v0_2_0.fields.order_id = ProtoField.new("Order Id", "databento.marketdata.live.lsg.v0.2.0.orderid", ftypes.UINT64, nil, nil, nil, "The order ID assigned at the venue")
omi_databento_marketdata_live_lsg_v0_2_0.fields.original_contract_size = ProtoField.new("Original Contract Size", "databento.marketdata.live.lsg.v0.2.0.originalcontractsize", ftypes.INT32, nil, nil, nil, "The original contract size")
omi_databento_marketdata_live_lsg_v0_2_0.fields.paired_qty = ProtoField.new("Paired Qty", "databento.marketdata.live.lsg.v0.2.0.pairedqty", ftypes.UINT32, nil, nil, nil, "The quantity of shares that are eligible to be matched at ref_price")
omi_databento_marketdata_live_lsg_v0_2_0.fields.partial_count = ProtoField.new("Partial Count", "databento.marketdata.live.lsg.v0.2.0.partialcount", ftypes.UINT32, nil, nil, nil, "The number of symbols that did not resolve for at least one day in the query time range")
omi_databento_marketdata_live_lsg_v0_2_0.fields.partial_symbol = ProtoField.new("Partial Symbol", "databento.marketdata.live.lsg.v0.2.0.partialsymbol", ftypes.STRING, nil, nil, nil, "One of the symbols that did not resolve for at least one day in the query time range")
omi_databento_marketdata_live_lsg_v0_2_0.fields.price = ProtoField.new("Price", "databento.marketdata.live.lsg.v0.2.0.price", ftypes.DOUBLE, nil, nil, nil, "The price where every 1 unit corresponds to 1e-9")
omi_databento_marketdata_live_lsg_v0_2_0.fields.price_display_format = ProtoField.new("Price Display Format", "databento.marketdata.live.lsg.v0.2.0.pricedisplayformat", ftypes.UINT8, nil, nil, nil, "The price display format")
omi_databento_marketdata_live_lsg_v0_2_0.fields.price_ratio = ProtoField.new("Price Ratio", "databento.marketdata.live.lsg.v0.2.0.priceratio", ftypes.DOUBLE, nil, nil, nil, "The price ratio, where every 1 unit corresponds to 1e-9")
omi_databento_marketdata_live_lsg_v0_2_0.fields.publisher_id = ProtoField.new("Publisher Id", "databento.marketdata.live.lsg.v0.2.0.publisherid", ftypes.UINT16, nil, nil, nil, "The publisher ID assigned by Databento, which denotes the dataset and venue")
omi_databento_marketdata_live_lsg_v0_2_0.fields.publisher_specific = ProtoField.new("Publisher Specific", "databento.marketdata.live.lsg.v0.2.0.publisherspecific", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Indicates a publisher-specific event (bit 1)")
omi_databento_marketdata_live_lsg_v0_2_0.fields.quantity = ProtoField.new("Quantity", "databento.marketdata.live.lsg.v0.2.0.quantity", ftypes.INT64, nil, nil, nil, "The value for non-price statistics")
omi_databento_marketdata_live_lsg_v0_2_0.fields.raw_instrument_id = ProtoField.new("Raw Instrument Id", "databento.marketdata.live.lsg.v0.2.0.rawinstrumentid", ftypes.UINT64, nil, nil, nil, "The instrument ID assigned by the publisher; may be the same as instrument_id")
omi_databento_marketdata_live_lsg_v0_2_0.fields.raw_symbol = ProtoField.new("Raw Symbol", "databento.marketdata.live.lsg.v0.2.0.rawsymbol", ftypes.STRING, nil, nil, nil, "The raw symbol")
omi_databento_marketdata_live_lsg_v0_2_0.fields.raw_symbol_in = ProtoField.new("Raw Symbol In", "databento.marketdata.live.lsg.v0.2.0.rawsymbolin", ftypes.STRING, nil, nil, nil, "The symbol assigned by publisher")
omi_databento_marketdata_live_lsg_v0_2_0.fields.record_header = ProtoField.new("Record Header", "databento.marketdata.live.lsg.v0.2.0.recordheader", ftypes.STRING, nil, nil, nil, "DBN common header of every record")
omi_databento_marketdata_live_lsg_v0_2_0.fields.record_length = ProtoField.new("Record Length", "databento.marketdata.live.lsg.v0.2.0.recordlength", ftypes.UINT8, nil, nil, nil, "The length of the record in 32-bit words, including this header and any ts_out trailer")
omi_databento_marketdata_live_lsg_v0_2_0.fields.ref_price = ProtoField.new("Ref Price", "databento.marketdata.live.lsg.v0.2.0.refprice", ftypes.DOUBLE, nil, nil, nil, "The price at which the imbalance shares are calculated")
omi_databento_marketdata_live_lsg_v0_2_0.fields.reserved_1 = ProtoField.new("Reserved 1", "databento.marketdata.live.lsg.v0.2.0.reserved1", ftypes.BYTES, nil, nil, nil, "Reserved, 1 byte")
omi_databento_marketdata_live_lsg_v0_2_0.fields.reserved_17 = ProtoField.new("Reserved 17", "databento.marketdata.live.lsg.v0.2.0.reserved17", ftypes.BYTES, nil, nil, nil, "Reserved, 17 bytes")
omi_databento_marketdata_live_lsg_v0_2_0.fields.reserved_18 = ProtoField.new("Reserved 18", "databento.marketdata.live.lsg.v0.2.0.reserved18", ftypes.BYTES, nil, nil, nil, "Reserved, 18 bytes")
omi_databento_marketdata_live_lsg_v0_2_0.fields.reserved_2 = ProtoField.new("Reserved 2", "databento.marketdata.live.lsg.v0.2.0.reserved2", ftypes.BYTES, nil, nil, nil, "Reserved, 2 bytes")
omi_databento_marketdata_live_lsg_v0_2_0.fields.reserved_4 = ProtoField.new("Reserved 4", "databento.marketdata.live.lsg.v0.2.0.reserved4", ftypes.BYTES, nil, nil, nil, "Reserved, 4 bytes")
omi_databento_marketdata_live_lsg_v0_2_0.fields.reserved_7 = ProtoField.new("Reserved 7", "databento.marketdata.live.lsg.v0.2.0.reserved7", ftypes.BYTES, nil, nil, nil, "Reserved, 7 bytes")
omi_databento_marketdata_live_lsg_v0_2_0.fields.reserved_8 = ProtoField.new("Reserved 8", "databento.marketdata.live.lsg.v0.2.0.reserved8", ftypes.BYTES, nil, nil, nil, "Reserved, 8 bytes")
omi_databento_marketdata_live_lsg_v0_2_0.fields.reserved_flag = ProtoField.new("Reserved Flag", "databento.marketdata.live.lsg.v0.2.0.reservedflag", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Bit 0, unused")
omi_databento_marketdata_live_lsg_v0_2_0.fields.rtype = ProtoField.new("Rtype", "databento.marketdata.live.lsg.v0.2.0.rtype", ftypes.UINT8, nil, nil, nil, "The record type, which selects the record that follows the header")
omi_databento_marketdata_live_lsg_v0_2_0.fields.schema = ProtoField.new("Schema", "databento.marketdata.live.lsg.v0.2.0.schema", ftypes.UINT16, nil, nil, nil, "The data record schema; no value for a file of mixed schemas")
omi_databento_marketdata_live_lsg_v0_2_0.fields.schema_definition = ProtoField.new("Schema Definition", "databento.marketdata.live.lsg.v0.2.0.schemadefinition", ftypes.BYTES, nil, nil, nil, "The schema definition; always empty")
omi_databento_marketdata_live_lsg_v0_2_0.fields.schema_definition_length = ProtoField.new("Schema Definition Length", "databento.marketdata.live.lsg.v0.2.0.schemadefinitionlength", ftypes.UINT32, nil, nil, nil, "The length of the schema definition; always 0")
omi_databento_marketdata_live_lsg_v0_2_0.fields.second_reserved_1 = ProtoField.new("Second Reserved 1", "databento.marketdata.live.lsg.v0.2.0.secondreserved1", ftypes.BYTES, nil, nil, nil, "Reserved, 1 byte")
omi_databento_marketdata_live_lsg_v0_2_0.fields.second_reserved_2 = ProtoField.new("Second Reserved 2", "databento.marketdata.live.lsg.v0.2.0.secondreserved2", ftypes.BYTES, nil, nil, nil, "Reserved, 2 bytes")
omi_databento_marketdata_live_lsg_v0_2_0.fields.secsubtype = ProtoField.new("Secsubtype", "databento.marketdata.live.lsg.v0.2.0.secsubtype", ftypes.STRING, nil, nil, nil, "The secsubtype")
omi_databento_marketdata_live_lsg_v0_2_0.fields.security_type = ProtoField.new("Security Type", "databento.marketdata.live.lsg.v0.2.0.securitytype", ftypes.STRING, nil, nil, nil, "The security type")
omi_databento_marketdata_live_lsg_v0_2_0.fields.security_update_action = ProtoField.new("Security Update Action", "databento.marketdata.live.lsg.v0.2.0.securityupdateaction", ftypes.STRING, nil, nil, nil, "Indicates if the instrument definition has been added, modified, or deleted")
omi_databento_marketdata_live_lsg_v0_2_0.fields.sequence = ProtoField.new("Sequence", "databento.marketdata.live.lsg.v0.2.0.sequence", ftypes.UINT32, nil, nil, nil, "The message sequence number assigned at the venue")
omi_databento_marketdata_live_lsg_v0_2_0.fields.settl_currency = ProtoField.new("Settl Currency", "databento.marketdata.live.lsg.v0.2.0.settlcurrency", ftypes.STRING, nil, nil, nil, "The settl currency")
omi_databento_marketdata_live_lsg_v0_2_0.fields.side = ProtoField.new("Side", "databento.marketdata.live.lsg.v0.2.0.side", ftypes.STRING, nil, nil, nil, "The side that initiates the event")
omi_databento_marketdata_live_lsg_v0_2_0.fields.significant_imbalance = ProtoField.new("Significant Imbalance", "databento.marketdata.live.lsg.v0.2.0.significantimbalance", ftypes.STRING, nil, nil, nil, "Venue-specific character code; for Nasdaq, contains the raw Price Variation Indicator")
omi_databento_marketdata_live_lsg_v0_2_0.fields.size = ProtoField.new("Size", "databento.marketdata.live.lsg.v0.2.0.size", ftypes.UINT32, nil, nil, nil, "The order quantity")
omi_databento_marketdata_live_lsg_v0_2_0.fields.snapshot = ProtoField.new("Snapshot", "databento.marketdata.live.lsg.v0.2.0.snapshot", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20, "Indicates the message was sourced from a replay, such as a snapshot server (bit 5)")
omi_databento_marketdata_live_lsg_v0_2_0.fields.ssr_filling_price = ProtoField.new("Ssr Filling Price", "databento.marketdata.live.lsg.v0.2.0.ssrfillingprice", ftypes.DOUBLE, nil, nil, nil, "Reserved for future use")
omi_databento_marketdata_live_lsg_v0_2_0.fields.start_utc = ProtoField.new("Start", "databento.marketdata.live.lsg.v0.2.0.start.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The start time of query range in UNIX epoch nanoseconds")
omi_databento_marketdata_live_lsg_v0_2_0.fields.start = ProtoField.new("Start", "databento.marketdata.live.lsg.v0.2.0.start", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The start time of query range in UNIX epoch nanoseconds")
omi_databento_marketdata_live_lsg_v0_2_0.fields.start_date = ProtoField.new("Start Date", "databento.marketdata.live.lsg.v0.2.0.startdate", ftypes.UINT32, nil, nil, nil, "The UTC start date of the mapping interval, as a YYYYMMDD integer")
omi_databento_marketdata_live_lsg_v0_2_0.fields.start_ts_utc = ProtoField.new("Start Ts", "databento.marketdata.live.lsg.v0.2.0.startts.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The start of the mapping interval expressed as the number of nanoseconds since the UNIX epoch")
omi_databento_marketdata_live_lsg_v0_2_0.fields.start_ts = ProtoField.new("Start Ts", "databento.marketdata.live.lsg.v0.2.0.startts", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The start of the mapping interval expressed as the number of nanoseconds since the UNIX epoch")
omi_databento_marketdata_live_lsg_v0_2_0.fields.stat_flags = ProtoField.new("Stat Flags", "databento.marketdata.live.lsg.v0.2.0.statflags", ftypes.UINT8, nil, nil, nil, "Additional flags associated with certain stat types")
omi_databento_marketdata_live_lsg_v0_2_0.fields.stat_type = ProtoField.new("Stat Type", "databento.marketdata.live.lsg.v0.2.0.stattype", ftypes.UINT16, nil, nil, nil, "The type of statistic value contained in the message")
omi_databento_marketdata_live_lsg_v0_2_0.fields.status_action = ProtoField.new("Status Action", "databento.marketdata.live.lsg.v0.2.0.statusaction", ftypes.UINT16, nil, nil, nil, "The type of status change")
omi_databento_marketdata_live_lsg_v0_2_0.fields.status_reason = ProtoField.new("Status Reason", "databento.marketdata.live.lsg.v0.2.0.statusreason", ftypes.UINT16, nil, nil, nil, "Additional details about the cause of the status change")
omi_databento_marketdata_live_lsg_v0_2_0.fields.strike_price = ProtoField.new("Strike Price", "databento.marketdata.live.lsg.v0.2.0.strikeprice", ftypes.DOUBLE, nil, nil, nil, "The strike price, where every 1 unit corresponds to 1e-9")
omi_databento_marketdata_live_lsg_v0_2_0.fields.strike_price_currency = ProtoField.new("Strike Price Currency", "databento.marketdata.live.lsg.v0.2.0.strikepricecurrency", ftypes.STRING, nil, nil, nil, "The strike price currency")
omi_databento_marketdata_live_lsg_v0_2_0.fields.stype_in = ProtoField.new("Stype In", "databento.marketdata.live.lsg.v0.2.0.stypein", ftypes.UINT8, nil, nil, nil, "The input symbology type")
omi_databento_marketdata_live_lsg_v0_2_0.fields.stype_in_symbol = ProtoField.new("Stype In Symbol", "databento.marketdata.live.lsg.v0.2.0.stypeinsymbol", ftypes.STRING, nil, nil, nil, "The input symbol")
omi_databento_marketdata_live_lsg_v0_2_0.fields.stype_out = ProtoField.new("Stype Out", "databento.marketdata.live.lsg.v0.2.0.stypeout", ftypes.UINT8, nil, nil, nil, "The output symbology type")
omi_databento_marketdata_live_lsg_v0_2_0.fields.stype_out_symbol = ProtoField.new("Stype Out Symbol", "databento.marketdata.live.lsg.v0.2.0.stypeoutsymbol", ftypes.STRING, nil, nil, nil, "The output symbol")
omi_databento_marketdata_live_lsg_v0_2_0.fields.sub_fraction = ProtoField.new("Sub Fraction", "databento.marketdata.live.lsg.v0.2.0.subfraction", ftypes.UINT8, nil, nil, nil, "The sub fraction")
omi_databento_marketdata_live_lsg_v0_2_0.fields.symbol = ProtoField.new("Symbol", "databento.marketdata.live.lsg.v0.2.0.symbol", ftypes.STRING, nil, nil, nil, "One of the query input symbols")
omi_databento_marketdata_live_lsg_v0_2_0.fields.symbol_cstr_len = ProtoField.new("Symbol Cstr Len", "databento.marketdata.live.lsg.v0.2.0.symbolcstrlen", ftypes.UINT16, nil, nil, nil, "The number of bytes in fixed-length symbol strings, including a null terminator byte; 71 in version 3")
omi_databento_marketdata_live_lsg_v0_2_0.fields.symbol_mapping = ProtoField.new("Symbol Mapping", "databento.marketdata.live.lsg.v0.2.0.symbolmapping", ftypes.STRING, nil, nil, nil, "The mappings of one raw symbol")
omi_databento_marketdata_live_lsg_v0_2_0.fields.symbols_count = ProtoField.new("Symbols Count", "databento.marketdata.live.lsg.v0.2.0.symbolscount", ftypes.UINT32, nil, nil, nil, "The number of query input symbols")
omi_databento_marketdata_live_lsg_v0_2_0.fields.system_code = ProtoField.new("System Code", "databento.marketdata.live.lsg.v0.2.0.systemcode", ftypes.UINT8, nil, nil, nil, "Type of system message")
omi_databento_marketdata_live_lsg_v0_2_0.fields.tick_rule = ProtoField.new("Tick Rule", "databento.marketdata.live.lsg.v0.2.0.tickrule", ftypes.UINT8, nil, nil, nil, "The tick rule")
omi_databento_marketdata_live_lsg_v0_2_0.fields.tob = ProtoField.new("Tob", "databento.marketdata.live.lsg.v0.2.0.tob", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40, "Indicates a top-of-book message, not an individual order (bit 6)")
omi_databento_marketdata_live_lsg_v0_2_0.fields.total_imbalance_qty = ProtoField.new("Total Imbalance Qty", "databento.marketdata.live.lsg.v0.2.0.totalimbalanceqty", ftypes.UINT32, nil, nil, nil, "The quantity of shares that are not paired at ref_price")
omi_databento_marketdata_live_lsg_v0_2_0.fields.trading_event = ProtoField.new("Trading Event", "databento.marketdata.live.lsg.v0.2.0.tradingevent", ftypes.UINT16, nil, nil, nil, "Further information about a status update")
omi_databento_marketdata_live_lsg_v0_2_0.fields.ts_event_utc = ProtoField.new("Ts Event", "databento.marketdata.live.lsg.v0.2.0.tsevent.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The matching-engine-received timestamp expressed as the number of nanoseconds since the UNIX epoch")
omi_databento_marketdata_live_lsg_v0_2_0.fields.ts_event = ProtoField.new("Ts Event", "databento.marketdata.live.lsg.v0.2.0.tsevent", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The matching-engine-received timestamp expressed as the number of nanoseconds since the UNIX epoch")
omi_databento_marketdata_live_lsg_v0_2_0.fields.ts_in_delta = ProtoField.new("Ts In Delta", "databento.marketdata.live.lsg.v0.2.0.tsindelta", ftypes.INT32, nil, nil, nil, "The matching-engine-sending timestamp expressed as the number of nanoseconds before ts_recv")
omi_databento_marketdata_live_lsg_v0_2_0.fields.ts_out = ProtoField.new("Ts Out", "databento.marketdata.live.lsg.v0.2.0.tsout", ftypes.UINT8, nil, nil, nil, "Whether every record carries a ts_out trailer, the live gateway send timestamp")
omi_databento_marketdata_live_lsg_v0_2_0.fields.ts_out_time_utc = ProtoField.new("Ts Out Time", "databento.marketdata.live.lsg.v0.2.0.tsouttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The live gateway send timestamp, present on every record when the metadata ts_out flag is set")
omi_databento_marketdata_live_lsg_v0_2_0.fields.ts_out_time = ProtoField.new("Ts Out Time", "databento.marketdata.live.lsg.v0.2.0.tsouttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The live gateway send timestamp, present on every record when the metadata ts_out flag is set")
omi_databento_marketdata_live_lsg_v0_2_0.fields.ts_recv_utc = ProtoField.new("Ts Recv", "databento.marketdata.live.lsg.v0.2.0.tsrecv.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The capture-server-received timestamp expressed as the number of nanoseconds since the UNIX epoch")
omi_databento_marketdata_live_lsg_v0_2_0.fields.ts_recv = ProtoField.new("Ts Recv", "databento.marketdata.live.lsg.v0.2.0.tsrecv", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The capture-server-received timestamp expressed as the number of nanoseconds since the UNIX epoch")
omi_databento_marketdata_live_lsg_v0_2_0.fields.ts_ref_utc = ProtoField.new("Ts Ref", "databento.marketdata.live.lsg.v0.2.0.tsref.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The reference timestamp of the statistic value expressed as the number of nanoseconds since the UNIX epoch")
omi_databento_marketdata_live_lsg_v0_2_0.fields.ts_ref = ProtoField.new("Ts Ref", "databento.marketdata.live.lsg.v0.2.0.tsref", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The reference timestamp of the statistic value expressed as the number of nanoseconds since the UNIX epoch")
omi_databento_marketdata_live_lsg_v0_2_0.fields.underlying = ProtoField.new("Underlying", "databento.marketdata.live.lsg.v0.2.0.underlying", ftypes.STRING, nil, nil, nil, "The underlying")
omi_databento_marketdata_live_lsg_v0_2_0.fields.underlying_id = ProtoField.new("Underlying Id", "databento.marketdata.live.lsg.v0.2.0.underlyingid", ftypes.UINT32, nil, nil, nil, "The underlying id")
omi_databento_marketdata_live_lsg_v0_2_0.fields.underlying_product = ProtoField.new("Underlying Product", "databento.marketdata.live.lsg.v0.2.0.underlyingproduct", ftypes.UINT8, nil, nil, nil, "The underlying product")
omi_databento_marketdata_live_lsg_v0_2_0.fields.unit_of_measure = ProtoField.new("Unit Of Measure", "databento.marketdata.live.lsg.v0.2.0.unitofmeasure", ftypes.STRING, nil, nil, nil, "The unit of measure")
omi_databento_marketdata_live_lsg_v0_2_0.fields.unit_of_measure_qty = ProtoField.new("Unit Of Measure Qty", "databento.marketdata.live.lsg.v0.2.0.unitofmeasureqty", ftypes.DOUBLE, nil, nil, nil, "The unit of measure qty, where every 1 unit corresponds to 1e-9")
omi_databento_marketdata_live_lsg_v0_2_0.fields.unpaired_qty = ProtoField.new("Unpaired Qty", "databento.marketdata.live.lsg.v0.2.0.unpairedqty", ftypes.UINT32, nil, nil, nil, "Reserved for future use")
omi_databento_marketdata_live_lsg_v0_2_0.fields.unpaired_side = ProtoField.new("Unpaired Side", "databento.marketdata.live.lsg.v0.2.0.unpairedside", ftypes.STRING, nil, nil, nil, "Reserved for future use")
omi_databento_marketdata_live_lsg_v0_2_0.fields.update_action = ProtoField.new("Update Action", "databento.marketdata.live.lsg.v0.2.0.updateaction", ftypes.UINT8, nil, nil, nil, "Indicates if the statistic is newly added or deleted")
omi_databento_marketdata_live_lsg_v0_2_0.fields.upper_collar = ProtoField.new("Upper Collar", "databento.marketdata.live.lsg.v0.2.0.uppercollar", ftypes.DOUBLE, nil, nil, nil, "Reserved for future use")
omi_databento_marketdata_live_lsg_v0_2_0.fields.user_defined_instrument = ProtoField.new("User Defined Instrument", "databento.marketdata.live.lsg.v0.2.0.userdefinedinstrument", ftypes.STRING, nil, nil, nil, "Indicates if the instrument is user defined")
omi_databento_marketdata_live_lsg_v0_2_0.fields.version = ProtoField.new("Version", "databento.marketdata.live.lsg.v0.2.0.version", ftypes.UINT8, nil, nil, nil, "The DBN schema version number")
omi_databento_marketdata_live_lsg_v0_2_0.fields.volume = ProtoField.new("Volume", "databento.marketdata.live.lsg.v0.2.0.volume", ftypes.UINT64, nil, nil, nil, "The total volume traded during the aggregation period")

-- Databento MarketData Live Lsg 0.2.0 Framing
omi_databento_marketdata_live_lsg_v0_2_0.fields.client_stream = ProtoField.new("Client Stream", "databento.marketdata.live.lsg.v0.2.0.clientstream", ftypes.STRING, nil, nil, nil, "The client's control messages: authentication, subscriptions and the session start")
omi_databento_marketdata_live_lsg_v0_2_0.fields.control_message = ProtoField.new("Control Message", "databento.marketdata.live.lsg.v0.2.0.controlmessage", ftypes.STRING, nil, nil, nil, "A control message: key=value fields separated by |, ending on a newline")
omi_databento_marketdata_live_lsg_v0_2_0.fields.gateway_stream = ProtoField.new("Gateway Stream", "databento.marketdata.live.lsg.v0.2.0.gatewaystream", ftypes.STRING, nil, nil, nil, "The gateway's control messages, then the DBN stream: its metadata, then records")
omi_databento_marketdata_live_lsg_v0_2_0.fields.record = ProtoField.new("Record", "databento.marketdata.live.lsg.v0.2.0.record", ftypes.STRING, nil, nil, nil, "A DBN record: the common header, the record its rtype selects, and the ts_out trailer when the metadata asks for it")

-- Databento MarketData Live 0.2.0 Application Messages
omi_databento_marketdata_live_lsg_v0_2_0.fields.bbo_msg = ProtoField.new("Bbo Msg", "databento.marketdata.live.lsg.v0.2.0.bbomsg", ftypes.STRING, nil, nil, nil, "Subsampled market by price with a known book depth of 1; the record of the bbo-1s and bbo-1m schemas")
omi_databento_marketdata_live_lsg_v0_2_0.fields.cbbo_msg = ProtoField.new("Cbbo Msg", "databento.marketdata.live.lsg.v0.2.0.cbbomsg", ftypes.STRING, nil, nil, nil, "Subsampled consolidated market by price with a known book depth of 1; the record of the cbbo-1s and cbbo-1m schemas")
omi_databento_marketdata_live_lsg_v0_2_0.fields.cmbp_1_msg = ProtoField.new("Cmbp 1 Msg", "databento.marketdata.live.lsg.v0.2.0.cmbp1msg", ftypes.STRING, nil, nil, nil, "Consolidated market by price implementation with a known book depth of 1; the record of the cmbp-1 and tcbbo schemas")
omi_databento_marketdata_live_lsg_v0_2_0.fields.error_msg = ProtoField.new("Error Msg", "databento.marketdata.live.lsg.v0.2.0.errormsg", ftypes.STRING, nil, nil, nil, "An error message from the Databento Live Subscription Gateway (LSG)")
omi_databento_marketdata_live_lsg_v0_2_0.fields.imbalance_msg = ProtoField.new("Imbalance Msg", "databento.marketdata.live.lsg.v0.2.0.imbalancemsg", ftypes.STRING, nil, nil, nil, "An auction imbalance message; the record of the imbalance schema")
omi_databento_marketdata_live_lsg_v0_2_0.fields.instrument_def_msg = ProtoField.new("Instrument Def Msg", "databento.marketdata.live.lsg.v0.2.0.instrumentdefmsg", ftypes.STRING, nil, nil, nil, "A definition of an instrument; the record of the definition schema")
omi_databento_marketdata_live_lsg_v0_2_0.fields.mbo_msg = ProtoField.new("Mbo Msg", "databento.marketdata.live.lsg.v0.2.0.mbomsg", ftypes.STRING, nil, nil, nil, "A market-by-order (MBO) tick message")
omi_databento_marketdata_live_lsg_v0_2_0.fields.mbp_1_msg = ProtoField.new("Mbp 1 Msg", "databento.marketdata.live.lsg.v0.2.0.mbp1msg", ftypes.STRING, nil, nil, nil, "Market by price implementation with a known book depth of 1; the record of the mbp-1 and tbbo schemas")
omi_databento_marketdata_live_lsg_v0_2_0.fields.mbp_10_msg = ProtoField.new("Mbp 10 Msg", "databento.marketdata.live.lsg.v0.2.0.mbp10msg", ftypes.STRING, nil, nil, nil, "Market by price implementation with a known book depth of 10")
omi_databento_marketdata_live_lsg_v0_2_0.fields.ohlcv_msg = ProtoField.new("Ohlcv Msg", "databento.marketdata.live.lsg.v0.2.0.ohlcvmsg", ftypes.STRING, nil, nil, nil, "Open, high, low, close, and volume; the record of the ohlcv schemas")
omi_databento_marketdata_live_lsg_v0_2_0.fields.stat_msg = ProtoField.new("Stat Msg", "databento.marketdata.live.lsg.v0.2.0.statmsg", ftypes.STRING, nil, nil, nil, "A statistics message; the record of the statistics schema")
omi_databento_marketdata_live_lsg_v0_2_0.fields.status_msg = ProtoField.new("Status Msg", "databento.marketdata.live.lsg.v0.2.0.statusmsg", ftypes.STRING, nil, nil, nil, "A trading status update message; the record of the status schema")
omi_databento_marketdata_live_lsg_v0_2_0.fields.symbol_mapping_msg = ProtoField.new("Symbol Mapping Msg", "databento.marketdata.live.lsg.v0.2.0.symbolmappingmsg", ftypes.STRING, nil, nil, nil, "A symbol mapping message, which maps a symbol of one SType to another")
omi_databento_marketdata_live_lsg_v0_2_0.fields.system_msg = ProtoField.new("System Msg", "databento.marketdata.live.lsg.v0.2.0.systemmsg", ftypes.STRING, nil, nil, nil, "A non-error message from the Databento Live Subscription Gateway (LSG); also used for heartbeating")
omi_databento_marketdata_live_lsg_v0_2_0.fields.trade_msg = ProtoField.new("Trade Msg", "databento.marketdata.live.lsg.v0.2.0.trademsg", ftypes.STRING, nil, nil, nil, "Market by price implementation with a book depth of 0; equivalent to MBP-0, the record of the trades schema")

-- Databento MarketData Live Lsg 0.2.0 Generated Fields
omi_databento_marketdata_live_lsg_v0_2_0.fields.bid_ask_pair_index = ProtoField.new("Bid Ask Pair Index", "databento.marketdata.live.lsg.v0.2.0.bidaskpairindex", ftypes.UINT16)
omi_databento_marketdata_live_lsg_v0_2_0.fields.mapping_interval_index = ProtoField.new("Mapping Interval Index", "databento.marketdata.live.lsg.v0.2.0.mappingintervalindex", ftypes.UINT16)
omi_databento_marketdata_live_lsg_v0_2_0.fields.not_found_symbol_index = ProtoField.new("Not Found Symbol Index", "databento.marketdata.live.lsg.v0.2.0.notfoundsymbolindex", ftypes.UINT16)
omi_databento_marketdata_live_lsg_v0_2_0.fields.partial_symbol_index = ProtoField.new("Partial Symbol Index", "databento.marketdata.live.lsg.v0.2.0.partialsymbolindex", ftypes.UINT16)
omi_databento_marketdata_live_lsg_v0_2_0.fields.symbol_index = ProtoField.new("Symbol Index", "databento.marketdata.live.lsg.v0.2.0.symbolindex", ftypes.UINT16)
omi_databento_marketdata_live_lsg_v0_2_0.fields.symbol_mapping_index = ProtoField.new("Symbol Mapping Index", "databento.marketdata.live.lsg.v0.2.0.symbolmappingindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_databento_marketdata_live_lsg_v0_2_0.experts.undecoded = ProtoExpert.new("databento.marketdata.live.lsg.v0.2.0.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_databento_marketdata_live_lsg_v0_2_0.experts.trailing_bytes = ProtoExpert.new("databento.marketdata.live.lsg.v0.2.0.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_databento_marketdata_live_lsg_v0_2_0.experts.record_length_too_small = ProtoExpert.new("databento.marketdata.live.lsg.v0.2.0.recordlengthtoosmall", "Record Length too small to reach the end of its Record Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Declare Text Fields
-----------------------------------------------------------------------

-- Databento MarketData Live Lsg 0.2.0 Token Fields
omi_databento_marketdata_live_lsg_v0_2_0.fields.authentication_request_auth = ProtoField.new("Auth", "databento.marketdata.live.lsg.v0.2.0.authenticationrequest.auth", ftypes.STRING)
omi_databento_marketdata_live_lsg_v0_2_0.fields.authentication_request_compression = ProtoField.new("Compression", "databento.marketdata.live.lsg.v0.2.0.authenticationrequest.compression", ftypes.STRING)
omi_databento_marketdata_live_lsg_v0_2_0.fields.authentication_request_dataset = ProtoField.new("Dataset", "databento.marketdata.live.lsg.v0.2.0.authenticationrequest.dataset", ftypes.STRING)
omi_databento_marketdata_live_lsg_v0_2_0.fields.authentication_request_encoding = ProtoField.new("Encoding", "databento.marketdata.live.lsg.v0.2.0.authenticationrequest.encoding", ftypes.STRING)
omi_databento_marketdata_live_lsg_v0_2_0.fields.authentication_request_heartbeat_interval_s = ProtoField.new("Heartbeat Interval S", "databento.marketdata.live.lsg.v0.2.0.authenticationrequest.heartbeatintervals", ftypes.UINT32)
omi_databento_marketdata_live_lsg_v0_2_0.fields.authentication_request_pretty_px = ProtoField.new("Pretty Px", "databento.marketdata.live.lsg.v0.2.0.authenticationrequest.prettypx", ftypes.INT8)
omi_databento_marketdata_live_lsg_v0_2_0.fields.authentication_request_pretty_ts = ProtoField.new("Pretty Ts", "databento.marketdata.live.lsg.v0.2.0.authenticationrequest.prettyts", ftypes.INT8)
omi_databento_marketdata_live_lsg_v0_2_0.fields.authentication_request_slow_reader_behavior = ProtoField.new("Slow Reader Behavior", "databento.marketdata.live.lsg.v0.2.0.authenticationrequest.slowreaderbehavior", ftypes.STRING)
omi_databento_marketdata_live_lsg_v0_2_0.fields.authentication_request_ts_out = ProtoField.new("Ts Out", "databento.marketdata.live.lsg.v0.2.0.authenticationrequest.tsout", ftypes.INT8)
omi_databento_marketdata_live_lsg_v0_2_0.fields.authentication_response_error = ProtoField.new("Error", "databento.marketdata.live.lsg.v0.2.0.authenticationresponse.error", ftypes.STRING)
omi_databento_marketdata_live_lsg_v0_2_0.fields.authentication_response_session_id = ProtoField.new("Session Id", "databento.marketdata.live.lsg.v0.2.0.authenticationresponse.sessionid", ftypes.STRING)
omi_databento_marketdata_live_lsg_v0_2_0.fields.authentication_response_success = ProtoField.new("Success", "databento.marketdata.live.lsg.v0.2.0.authenticationresponse.success", ftypes.STRING)
omi_databento_marketdata_live_lsg_v0_2_0.fields.challenge_request_cram = ProtoField.new("Cram", "databento.marketdata.live.lsg.v0.2.0.challengerequest.cram", ftypes.STRING)
omi_databento_marketdata_live_lsg_v0_2_0.fields.greeting_lsg_version = ProtoField.new("Lsg Version", "databento.marketdata.live.lsg.v0.2.0.greeting.lsgversion", ftypes.STRING)
omi_databento_marketdata_live_lsg_v0_2_0.fields.session_start_start_session = ProtoField.new("Start Session", "databento.marketdata.live.lsg.v0.2.0.sessionstart.startsession", ftypes.STRING)
omi_databento_marketdata_live_lsg_v0_2_0.fields.subscription_request_id = ProtoField.new("Id", "databento.marketdata.live.lsg.v0.2.0.subscriptionrequest.id", ftypes.UINT32)
omi_databento_marketdata_live_lsg_v0_2_0.fields.subscription_request_is_last = ProtoField.new("Is Last", "databento.marketdata.live.lsg.v0.2.0.subscriptionrequest.islast", ftypes.INT8)
omi_databento_marketdata_live_lsg_v0_2_0.fields.subscription_request_schema = ProtoField.new("Schema", "databento.marketdata.live.lsg.v0.2.0.subscriptionrequest.schema", ftypes.STRING)
omi_databento_marketdata_live_lsg_v0_2_0.fields.subscription_request_snapshot = ProtoField.new("Snapshot", "databento.marketdata.live.lsg.v0.2.0.subscriptionrequest.snapshot", ftypes.INT8)
omi_databento_marketdata_live_lsg_v0_2_0.fields.subscription_request_start = ProtoField.new("Start", "databento.marketdata.live.lsg.v0.2.0.subscriptionrequest.start", ftypes.STRING)
omi_databento_marketdata_live_lsg_v0_2_0.fields.subscription_request_stype_in = ProtoField.new("Stype In", "databento.marketdata.live.lsg.v0.2.0.subscriptionrequest.stypein", ftypes.STRING)
omi_databento_marketdata_live_lsg_v0_2_0.fields.subscription_request_symbols = ProtoField.new("Symbols", "databento.marketdata.live.lsg.v0.2.0.subscriptionrequest.symbols", ftypes.STRING)
omi_databento_marketdata_live_lsg_v0_2_0.fields.unsubscribe_request_is_last = ProtoField.new("Is Last", "databento.marketdata.live.lsg.v0.2.0.unsubscriberequest.islast", ftypes.INT8)
omi_databento_marketdata_live_lsg_v0_2_0.fields.unsubscribe_request_schema = ProtoField.new("Schema", "databento.marketdata.live.lsg.v0.2.0.unsubscriberequest.schema", ftypes.STRING)
omi_databento_marketdata_live_lsg_v0_2_0.fields.unsubscribe_request_stype_in = ProtoField.new("Stype In", "databento.marketdata.live.lsg.v0.2.0.unsubscriberequest.stypein", ftypes.STRING)
omi_databento_marketdata_live_lsg_v0_2_0.fields.unsubscribe_request_symbols = ProtoField.new("Symbols", "databento.marketdata.live.lsg.v0.2.0.unsubscriberequest.symbols", ftypes.STRING)
omi_databento_marketdata_live_lsg_v0_2_0.fields.unsubscribe_request_unsubscribe = ProtoField.new("Unsubscribe", "databento.marketdata.live.lsg.v0.2.0.unsubscriberequest.unsubscribe", ftypes.STRING)

-- Databento MarketData Live Lsg 0.2.0 Message Fields
omi_databento_marketdata_live_lsg_v0_2_0.fields.authentication_request_message = ProtoField.new("Authentication Request Message", "databento.marketdata.live.lsg.v0.2.0.authenticationrequestmessage", ftypes.STRING)
omi_databento_marketdata_live_lsg_v0_2_0.fields.authentication_response_message = ProtoField.new("Authentication Response Message", "databento.marketdata.live.lsg.v0.2.0.authenticationresponsemessage", ftypes.STRING)
omi_databento_marketdata_live_lsg_v0_2_0.fields.challenge_request_message = ProtoField.new("Challenge Request Message", "databento.marketdata.live.lsg.v0.2.0.challengerequestmessage", ftypes.STRING)
omi_databento_marketdata_live_lsg_v0_2_0.fields.greeting_message = ProtoField.new("Greeting Message", "databento.marketdata.live.lsg.v0.2.0.greetingmessage", ftypes.STRING)
omi_databento_marketdata_live_lsg_v0_2_0.fields.session_start_message = ProtoField.new("Session Start Message", "databento.marketdata.live.lsg.v0.2.0.sessionstartmessage", ftypes.STRING)
omi_databento_marketdata_live_lsg_v0_2_0.fields.subscription_request_message = ProtoField.new("Subscription Request Message", "databento.marketdata.live.lsg.v0.2.0.subscriptionrequestmessage", ftypes.STRING)
omi_databento_marketdata_live_lsg_v0_2_0.fields.unsubscribe_request_message = ProtoField.new("Unsubscribe Request Message", "databento.marketdata.live.lsg.v0.2.0.unsubscriberequestmessage", ftypes.STRING)

-- Databento MarketData Live Lsg 0.2.0 Payload Fields
omi_databento_marketdata_live_lsg_v0_2_0.fields.text_raw = ProtoField.new("Token", "databento.marketdata.live.lsg.v0.2.0.textraw", ftypes.STRING)
omi_databento_marketdata_live_lsg_v0_2_0.fields.text_null = ProtoField.new("Null", "databento.marketdata.live.lsg.v0.2.0.textnull", ftypes.STRING)
omi_databento_marketdata_live_lsg_v0_2_0.fields.text_response = ProtoField.new("Response", "databento.marketdata.live.lsg.v0.2.0.textresponse", ftypes.STRING)

-- Databento MarketData Live Lsg 0.2.0 Expert Info
omi_databento_marketdata_live_lsg_v0_2_0.experts.unknown_message = ProtoExpert.new("databento.marketdata.live.lsg.v0.2.0.unknownmessage", "Text of no message its side sends", expert.group.UNDECODED, expert.severity.WARN)
omi_databento_marketdata_live_lsg_v0_2_0.experts.unknown_token = ProtoExpert.new("databento.marketdata.live.lsg.v0.2.0.unknowntoken", "Unknown token", expert.group.UNDECODED, expert.severity.NOTE)
omi_databento_marketdata_live_lsg_v0_2_0.experts.unknown_value = ProtoExpert.new("databento.marketdata.live.lsg.v0.2.0.unknownvalue", "Value the model names no meaning for", expert.group.UNDECODED, expert.severity.NOTE)
omi_databento_marketdata_live_lsg_v0_2_0.experts.missing_token = ProtoExpert.new("databento.marketdata.live.lsg.v0.2.0.missingtoken", "Mandatory token missing", expert.group.MALFORMED, expert.severity.WARN)
omi_databento_marketdata_live_lsg_v0_2_0.experts.invalid_value = ProtoExpert.new("databento.marketdata.live.lsg.v0.2.0.invalidvalue", "Value does not read as its type", expert.group.MALFORMED, expert.severity.WARN)


-----------------------------------------------------------------------
-- Databento MarketData Live Lsg 0.2.0 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
databento_marketdata_live_lsg_v0_2_0.timestamp_format = 3

-- assumed connection role
local role_enum = {
  { 1, "Resolve from the conversation", 0 },
  { 2, "Initiator", 1 },
  { 3, "Acceptor", 2 }
}


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Databento MarketData Live Lsg 0.2.0 Element Dissection Options
show.structs = true
show.application_messages = true
show.padding = false
show.indexes = true

-- Register Databento MarketData Live Lsg 0.2.0 Show Options
omi_databento_marketdata_live_lsg_v0_2_0.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_databento_marketdata_live_lsg_v0_2_0.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_databento_marketdata_live_lsg_v0_2_0.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_databento_marketdata_live_lsg_v0_2_0.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_databento_marketdata_live_lsg_v0_2_0.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_databento_marketdata_live_lsg_v0_2_0.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_databento_marketdata_live_lsg_v0_2_0.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_databento_marketdata_live_lsg_v0_2_0.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_databento_marketdata_live_lsg_v0_2_0.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_databento_marketdata_live_lsg_v0_2_0.prefs.show_application_messages then
    show.application_messages = omi_databento_marketdata_live_lsg_v0_2_0.prefs.show_application_messages
  end
  if show.padding ~= omi_databento_marketdata_live_lsg_v0_2_0.prefs.show_padding then
    show.padding = omi_databento_marketdata_live_lsg_v0_2_0.prefs.show_padding
  end
  if show.structs ~= omi_databento_marketdata_live_lsg_v0_2_0.prefs.show_structs then
    show.structs = omi_databento_marketdata_live_lsg_v0_2_0.prefs.show_structs
  end
  if show.indexes ~= omi_databento_marketdata_live_lsg_v0_2_0.prefs.show_indexes then
    show.indexes = omi_databento_marketdata_live_lsg_v0_2_0.prefs.show_indexes
  end
  if databento_marketdata_live_lsg_v0_2_0.timestamp_format ~= omi_databento_marketdata_live_lsg_v0_2_0.prefs.timestamp_format then
    databento_marketdata_live_lsg_v0_2_0.timestamp_format = omi_databento_marketdata_live_lsg_v0_2_0.prefs.timestamp_format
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
databento_marketdata_live_lsg_v0_2_0.conversation = {}
databento_marketdata_live_lsg_v0_2_0.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
databento_marketdata_live_lsg_v0_2_0.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end

-- Get/create our protocol's data record for the current packet's flow
databento_marketdata_live_lsg_v0_2_0.conversation.data = function(packet)
  local key = databento_marketdata_live_lsg_v0_2_0.conversation.key(packet)
  local data = databento_marketdata_live_lsg_v0_2_0.conversation.flows[key]
  if data == nil then
    data = { ts_out = { last = nil, frames = {} }, stream = { place = 0, frames = {} } }
    databento_marketdata_live_lsg_v0_2_0.conversation.flows[key] = data
  end
  return data
end

-- Handle to the current packet's conversation data
databento_marketdata_live_lsg_v0_2_0.conversation.current = nil

-- Stream place: how far into what its stream opens with each dissection starts
databento_marketdata_live_lsg_v0_2_0.stream_place = {}
databento_marketdata_live_lsg_v0_2_0.stream_place.frame = nil
databento_marketdata_live_lsg_v0_2_0.stream_place.occurrence = 0

-- Context of this dissection: memoized on the first pass, replayed in order on a revisit
databento_marketdata_live_lsg_v0_2_0.stream_place.context = function(data, packet)
  local memo = data.stream.frames[packet.number]
  if not packet.visited then
    if memo == nil then
      memo = {}
      data.stream.frames[packet.number] = memo
    end
    local context = { place = data.stream.place, ts_out = data.ts_out.last }
    memo[#memo + 1] = context
    return context
  end

  if memo == nil or #memo == 0 then
    return { place = data.stream.place, ts_out = data.ts_out.last }
  end

  if databento_marketdata_live_lsg_v0_2_0.stream_place.frame ~= packet.number or databento_marketdata_live_lsg_v0_2_0.stream_place.occurrence >= #memo then
    databento_marketdata_live_lsg_v0_2_0.stream_place.frame = packet.number
    databento_marketdata_live_lsg_v0_2_0.stream_place.occurrence = 0
  end
  databento_marketdata_live_lsg_v0_2_0.stream_place.occurrence = databento_marketdata_live_lsg_v0_2_0.stream_place.occurrence + 1
  return memo[databento_marketdata_live_lsg_v0_2_0.stream_place.occurrence]
end


-- Record that the stream has read its preamble up to a place
databento_marketdata_live_lsg_v0_2_0.stream_place.advance = function(data, packet, place)
  if not packet.visited then
    data.stream.place = place
  end
  return place
end



-----------------------------------------------------------------------
-- Protocol Functions
-----------------------------------------------------------------------


-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Databento MarketData Live Lsg 0.2.0 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Action: The event action

databento_marketdata_live_lsg_v0_2_0.action = {}

-- Size: Action
databento_marketdata_live_lsg_v0_2_0.action.size = 1

-- Parse: Action
databento_marketdata_live_lsg_v0_2_0.action.parse = TvbRange.string

-- Display: Action
databento_marketdata_live_lsg_v0_2_0.action.labels = {
  ["A"] = "Action: Add (A)",
  ["C"] = "Action: Cancel (C)",
  ["F"] = "Action: Fill (F)",
  ["M"] = "Action: Modify (M)",
  ["N"] = "Action: None (N)",
  ["R"] = "Action: Clear (R)",
  ["T"] = "Action: Trade (T)",
}

databento_marketdata_live_lsg_v0_2_0.action.display = function(value)
  return databento_marketdata_live_lsg_v0_2_0.action.labels[value] or "Action: Unknown("..value..")"
end

-- Dissect: Action
databento_marketdata_live_lsg_v0_2_0.action.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.action.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.action.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.action, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Activation: The time of instrument activation expressed as the number of nanoseconds since the
-- UNIX epoch

databento_marketdata_live_lsg_v0_2_0.activation = {}

-- Size: Activation
databento_marketdata_live_lsg_v0_2_0.activation.size = 8

-- Parse: Activation
databento_marketdata_live_lsg_v0_2_0.activation.parse = TvbRange.le_uint64

-- Dissect: Activation
databento_marketdata_live_lsg_v0_2_0.activation.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.activation.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.activation.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_databento_marketdata_live_lsg_v0_2_0.fields.activation
  if databento_marketdata_live_lsg_v0_2_0.timestamp_format == 3 then field = omi_databento_marketdata_live_lsg_v0_2_0.fields.activation_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Activation: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Appl Id: The appl id

databento_marketdata_live_lsg_v0_2_0.appl_id = {}

-- Size: Appl Id
databento_marketdata_live_lsg_v0_2_0.appl_id.size = 2

-- Parse: Appl Id
databento_marketdata_live_lsg_v0_2_0.appl_id.parse = TvbRange.le_int

-- Display: Appl Id
databento_marketdata_live_lsg_v0_2_0.appl_id.display = function(value)
  return "Appl Id: "..value
end

-- Dissect: Appl Id
databento_marketdata_live_lsg_v0_2_0.appl_id.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.appl_id.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.appl_id.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.appl_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.appl_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Ct: The number of ask orders

databento_marketdata_live_lsg_v0_2_0.ask_ct = {}

-- Size: Ask Ct
databento_marketdata_live_lsg_v0_2_0.ask_ct.size = 4

-- Parse: Ask Ct
databento_marketdata_live_lsg_v0_2_0.ask_ct.parse = TvbRange.le_uint

-- Display: Ask Ct
databento_marketdata_live_lsg_v0_2_0.ask_ct.display = function(value)
  return "Ask Ct: "..value
end

-- Dissect: Ask Ct
databento_marketdata_live_lsg_v0_2_0.ask_ct.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.ask_ct.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.ask_ct.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.ask_ct.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.ask_ct, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Pb: The publisher ID indicating the venue containing the best ask

databento_marketdata_live_lsg_v0_2_0.ask_pb = {}

-- Size: Ask Pb
databento_marketdata_live_lsg_v0_2_0.ask_pb.size = 2

-- Parse: Ask Pb
databento_marketdata_live_lsg_v0_2_0.ask_pb.parse = TvbRange.le_uint

-- Display: Ask Pb
databento_marketdata_live_lsg_v0_2_0.ask_pb.display = function(value)
  return "Ask Pb: "..value
end

-- Dissect: Ask Pb
databento_marketdata_live_lsg_v0_2_0.ask_pb.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.ask_pb.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.ask_pb.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.ask_pb.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.ask_pb, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Px: The ask price

databento_marketdata_live_lsg_v0_2_0.ask_px = {}

-- Size: Ask Px
databento_marketdata_live_lsg_v0_2_0.ask_px.size = 8

-- Parse: Ask Px
databento_marketdata_live_lsg_v0_2_0.ask_px.parse = TvbRange.le_int64

-- Display: Ask Px
databento_marketdata_live_lsg_v0_2_0.ask_px.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Ask Px: No Value"
  end

  return "Ask Px: "..value
end

-- Translate: Ask Px
databento_marketdata_live_lsg_v0_2_0.ask_px.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Ask Px
databento_marketdata_live_lsg_v0_2_0.ask_px.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.ask_px.size
  local range = buffer(offset, length)
  local raw = databento_marketdata_live_lsg_v0_2_0.ask_px.parse(range)
  local value = databento_marketdata_live_lsg_v0_2_0.ask_px.translate(raw)
  local display = databento_marketdata_live_lsg_v0_2_0.ask_px.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.ask_px, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Sz: The ask size

databento_marketdata_live_lsg_v0_2_0.ask_sz = {}

-- Size: Ask Sz
databento_marketdata_live_lsg_v0_2_0.ask_sz.size = 4

-- Parse: Ask Sz
databento_marketdata_live_lsg_v0_2_0.ask_sz.parse = TvbRange.le_uint

-- Display: Ask Sz
databento_marketdata_live_lsg_v0_2_0.ask_sz.display = function(value)
  return "Ask Sz: "..value
end

-- Dissect: Ask Sz
databento_marketdata_live_lsg_v0_2_0.ask_sz.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.ask_sz.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.ask_sz.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.ask_sz.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.ask_sz, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Asset: The asset

databento_marketdata_live_lsg_v0_2_0.asset = {}

-- Size: Asset
databento_marketdata_live_lsg_v0_2_0.asset.size = 11

-- Display: Asset
databento_marketdata_live_lsg_v0_2_0.asset.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Asset: No Value"
  end

  return "Asset: "..value
end

-- Dissect: Asset
databento_marketdata_live_lsg_v0_2_0.asset.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.asset.size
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

  local display = databento_marketdata_live_lsg_v0_2_0.asset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.asset, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auct Interest Clr Price: The hypothetical auction-clearing price for cross orders only

databento_marketdata_live_lsg_v0_2_0.auct_interest_clr_price = {}

-- Size: Auct Interest Clr Price
databento_marketdata_live_lsg_v0_2_0.auct_interest_clr_price.size = 8

-- Parse: Auct Interest Clr Price
databento_marketdata_live_lsg_v0_2_0.auct_interest_clr_price.parse = TvbRange.le_int64

-- Display: Auct Interest Clr Price
databento_marketdata_live_lsg_v0_2_0.auct_interest_clr_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Auct Interest Clr Price: No Value"
  end

  return "Auct Interest Clr Price: "..value
end

-- Translate: Auct Interest Clr Price
databento_marketdata_live_lsg_v0_2_0.auct_interest_clr_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Auct Interest Clr Price
databento_marketdata_live_lsg_v0_2_0.auct_interest_clr_price.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.auct_interest_clr_price.size
  local range = buffer(offset, length)
  local raw = databento_marketdata_live_lsg_v0_2_0.auct_interest_clr_price.parse(range)
  local value = databento_marketdata_live_lsg_v0_2_0.auct_interest_clr_price.translate(raw)
  local display = databento_marketdata_live_lsg_v0_2_0.auct_interest_clr_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.auct_interest_clr_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Status: Reserved for future use

databento_marketdata_live_lsg_v0_2_0.auction_status = {}

-- Size: Auction Status
databento_marketdata_live_lsg_v0_2_0.auction_status.size = 1

-- Parse: Auction Status
databento_marketdata_live_lsg_v0_2_0.auction_status.parse = TvbRange.uint

-- Display: Auction Status
databento_marketdata_live_lsg_v0_2_0.auction_status.display = function(value)
  return "Auction Status: "..value
end

-- Dissect: Auction Status
databento_marketdata_live_lsg_v0_2_0.auction_status.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.auction_status.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.auction_status.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.auction_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.auction_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Time: Reserved for future use

databento_marketdata_live_lsg_v0_2_0.auction_time = {}

-- Size: Auction Time
databento_marketdata_live_lsg_v0_2_0.auction_time.size = 8

-- Parse: Auction Time
databento_marketdata_live_lsg_v0_2_0.auction_time.parse = TvbRange.le_uint64

-- Dissect: Auction Time
databento_marketdata_live_lsg_v0_2_0.auction_time.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.auction_time.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.auction_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_databento_marketdata_live_lsg_v0_2_0.fields.auction_time
  if databento_marketdata_live_lsg_v0_2_0.timestamp_format == 3 then field = omi_databento_marketdata_live_lsg_v0_2_0.fields.auction_time_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Auction Time: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Type: Venue-specific character code indicating the auction type; ~ when unused

databento_marketdata_live_lsg_v0_2_0.auction_type = {}

-- Size: Auction Type
databento_marketdata_live_lsg_v0_2_0.auction_type.size = 1

-- Parse: Auction Type
databento_marketdata_live_lsg_v0_2_0.auction_type.parse = TvbRange.string

-- Display: Auction Type
databento_marketdata_live_lsg_v0_2_0.auction_type.display = function(value)
  return "Auction Type: "..value
end

-- Dissect: Auction Type
databento_marketdata_live_lsg_v0_2_0.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.auction_type.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.auction_type.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.auction_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Ct: The number of bid orders

databento_marketdata_live_lsg_v0_2_0.bid_ct = {}

-- Size: Bid Ct
databento_marketdata_live_lsg_v0_2_0.bid_ct.size = 4

-- Parse: Bid Ct
databento_marketdata_live_lsg_v0_2_0.bid_ct.parse = TvbRange.le_uint

-- Display: Bid Ct
databento_marketdata_live_lsg_v0_2_0.bid_ct.display = function(value)
  return "Bid Ct: "..value
end

-- Dissect: Bid Ct
databento_marketdata_live_lsg_v0_2_0.bid_ct.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.bid_ct.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.bid_ct.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.bid_ct.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.bid_ct, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Pb: The publisher ID indicating the venue containing the best bid

databento_marketdata_live_lsg_v0_2_0.bid_pb = {}

-- Size: Bid Pb
databento_marketdata_live_lsg_v0_2_0.bid_pb.size = 2

-- Parse: Bid Pb
databento_marketdata_live_lsg_v0_2_0.bid_pb.parse = TvbRange.le_uint

-- Display: Bid Pb
databento_marketdata_live_lsg_v0_2_0.bid_pb.display = function(value)
  return "Bid Pb: "..value
end

-- Dissect: Bid Pb
databento_marketdata_live_lsg_v0_2_0.bid_pb.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.bid_pb.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.bid_pb.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.bid_pb.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.bid_pb, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Px: The bid price

databento_marketdata_live_lsg_v0_2_0.bid_px = {}

-- Size: Bid Px
databento_marketdata_live_lsg_v0_2_0.bid_px.size = 8

-- Parse: Bid Px
databento_marketdata_live_lsg_v0_2_0.bid_px.parse = TvbRange.le_int64

-- Display: Bid Px
databento_marketdata_live_lsg_v0_2_0.bid_px.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Bid Px: No Value"
  end

  return "Bid Px: "..value
end

-- Translate: Bid Px
databento_marketdata_live_lsg_v0_2_0.bid_px.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Bid Px
databento_marketdata_live_lsg_v0_2_0.bid_px.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.bid_px.size
  local range = buffer(offset, length)
  local raw = databento_marketdata_live_lsg_v0_2_0.bid_px.parse(range)
  local value = databento_marketdata_live_lsg_v0_2_0.bid_px.translate(raw)
  local display = databento_marketdata_live_lsg_v0_2_0.bid_px.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.bid_px, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Sz: The bid size

databento_marketdata_live_lsg_v0_2_0.bid_sz = {}

-- Size: Bid Sz
databento_marketdata_live_lsg_v0_2_0.bid_sz.size = 4

-- Parse: Bid Sz
databento_marketdata_live_lsg_v0_2_0.bid_sz.parse = TvbRange.le_uint

-- Display: Bid Sz
databento_marketdata_live_lsg_v0_2_0.bid_sz.display = function(value)
  return "Bid Sz: "..value
end

-- Dissect: Bid Sz
databento_marketdata_live_lsg_v0_2_0.bid_sz.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.bid_sz.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.bid_sz.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.bid_sz.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.bid_sz, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cfi: The cfi

databento_marketdata_live_lsg_v0_2_0.cfi = {}

-- Size: Cfi
databento_marketdata_live_lsg_v0_2_0.cfi.size = 7

-- Display: Cfi
databento_marketdata_live_lsg_v0_2_0.cfi.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Cfi: No Value"
  end

  return "Cfi: "..value
end

-- Dissect: Cfi
databento_marketdata_live_lsg_v0_2_0.cfi.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.cfi.size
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

  local display = databento_marketdata_live_lsg_v0_2_0.cfi.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.cfi, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Channel: The channel ID assigned by Databento as an incrementing integer starting at zero

databento_marketdata_live_lsg_v0_2_0.channel = {}

-- Size: Channel
databento_marketdata_live_lsg_v0_2_0.channel.size = 2

-- Parse: Channel
databento_marketdata_live_lsg_v0_2_0.channel.parse = TvbRange.le_uint

-- Display: Channel
databento_marketdata_live_lsg_v0_2_0.channel.display = function(value)
  return "Channel: "..value
end

-- Dissect: Channel
databento_marketdata_live_lsg_v0_2_0.channel.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.channel.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.channel.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.channel.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.channel, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Channel Id: The channel ID assigned by Databento as an incrementing integer starting at zero

databento_marketdata_live_lsg_v0_2_0.channel_id = {}

-- Size: Channel Id
databento_marketdata_live_lsg_v0_2_0.channel_id.size = 1

-- Parse: Channel Id
databento_marketdata_live_lsg_v0_2_0.channel_id.parse = TvbRange.uint

-- Display: Channel Id
databento_marketdata_live_lsg_v0_2_0.channel_id.display = function(value)
  return "Channel Id: "..value
end

-- Dissect: Channel Id
databento_marketdata_live_lsg_v0_2_0.channel_id.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.channel_id.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.channel_id.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.channel_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.channel_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Close: The close price for the bar

databento_marketdata_live_lsg_v0_2_0.close = {}

-- Size: Close
databento_marketdata_live_lsg_v0_2_0.close.size = 8

-- Parse: Close
databento_marketdata_live_lsg_v0_2_0.close.parse = TvbRange.le_int64

-- Display: Close
databento_marketdata_live_lsg_v0_2_0.close.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Close: No Value"
  end

  return "Close: "..value
end

-- Translate: Close
databento_marketdata_live_lsg_v0_2_0.close.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Close
databento_marketdata_live_lsg_v0_2_0.close.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.close.size
  local range = buffer(offset, length)
  local raw = databento_marketdata_live_lsg_v0_2_0.close.parse(range)
  local value = databento_marketdata_live_lsg_v0_2_0.close.translate(raw)
  local display = databento_marketdata_live_lsg_v0_2_0.close.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.close, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cont Book Clr Price: The hypothetical auction-clearing price for both cross and continuous orders

databento_marketdata_live_lsg_v0_2_0.cont_book_clr_price = {}

-- Size: Cont Book Clr Price
databento_marketdata_live_lsg_v0_2_0.cont_book_clr_price.size = 8

-- Parse: Cont Book Clr Price
databento_marketdata_live_lsg_v0_2_0.cont_book_clr_price.parse = TvbRange.le_int64

-- Display: Cont Book Clr Price
databento_marketdata_live_lsg_v0_2_0.cont_book_clr_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Cont Book Clr Price: No Value"
  end

  return "Cont Book Clr Price: "..value
end

-- Translate: Cont Book Clr Price
databento_marketdata_live_lsg_v0_2_0.cont_book_clr_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Cont Book Clr Price
databento_marketdata_live_lsg_v0_2_0.cont_book_clr_price.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.cont_book_clr_price.size
  local range = buffer(offset, length)
  local raw = databento_marketdata_live_lsg_v0_2_0.cont_book_clr_price.parse(range)
  local value = databento_marketdata_live_lsg_v0_2_0.cont_book_clr_price.translate(raw)
  local display = databento_marketdata_live_lsg_v0_2_0.cont_book_clr_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.cont_book_clr_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Contract Multiplier: The contract multiplier

databento_marketdata_live_lsg_v0_2_0.contract_multiplier = {}

-- Size: Contract Multiplier
databento_marketdata_live_lsg_v0_2_0.contract_multiplier.size = 4

-- Parse: Contract Multiplier
databento_marketdata_live_lsg_v0_2_0.contract_multiplier.parse = TvbRange.le_int

-- Display: Contract Multiplier
databento_marketdata_live_lsg_v0_2_0.contract_multiplier.display = function(value)
  return "Contract Multiplier: "..value
end

-- Dissect: Contract Multiplier
databento_marketdata_live_lsg_v0_2_0.contract_multiplier.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.contract_multiplier.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.contract_multiplier.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.contract_multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.contract_multiplier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Contract Multiplier Unit: The contract multiplier unit

databento_marketdata_live_lsg_v0_2_0.contract_multiplier_unit = {}

-- Size: Contract Multiplier Unit
databento_marketdata_live_lsg_v0_2_0.contract_multiplier_unit.size = 1

-- Parse: Contract Multiplier Unit
databento_marketdata_live_lsg_v0_2_0.contract_multiplier_unit.parse = TvbRange.int

-- Display: Contract Multiplier Unit
databento_marketdata_live_lsg_v0_2_0.contract_multiplier_unit.display = function(value)
  return "Contract Multiplier Unit: "..value
end

-- Dissect: Contract Multiplier Unit
databento_marketdata_live_lsg_v0_2_0.contract_multiplier_unit.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.contract_multiplier_unit.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.contract_multiplier_unit.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.contract_multiplier_unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.contract_multiplier_unit, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Control Fields: ASCII key=value pairs separated by the | character, terminated by a newline
-- character

databento_marketdata_live_lsg_v0_2_0.control_fields = {}

-- Size: Control Fields
databento_marketdata_live_lsg_v0_2_0.control_fields.size = function(buffer, offset)
  local maximum = buffer:len() - offset
  local terminator = 10
  local length = 0
  while length < maximum and buffer(offset + length, 1):uint() ~= terminator do
    length = length + 1
  end
  -- consume the terminator byte itself when present
  if length < maximum and buffer:len() > offset + length and buffer(offset + length, 1):uint() == terminator then
    length = length + 1
  end

  return length
end

-- Display: Control Fields
databento_marketdata_live_lsg_v0_2_0.control_fields.display = function(value)
  -- Check if field has value
  if value == "" then
    return "Control Fields: No Value"
  end

  return "Control Fields: "..value
end

-- Dissect: Control Fields
databento_marketdata_live_lsg_v0_2_0.control_fields.dissect = function(buffer, offset, packet, parent)
  local maximum = buffer:len() - offset
  local terminator = 10
  local length = 0
  while length < maximum and buffer(offset + length, 1):uint() ~= terminator do
    length = length + 1
  end
  -- consume the terminator byte itself when present
  if length < maximum and buffer:len() > offset + length and buffer(offset + length, 1):uint() == terminator then
    length = length + 1
  end

  local range = buffer(offset, length)
  local value = range:string()
  local display = databento_marketdata_live_lsg_v0_2_0.control_fields.display(value, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.control_fields, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Currency: The currency

databento_marketdata_live_lsg_v0_2_0.currency = {}

-- Size: Currency
databento_marketdata_live_lsg_v0_2_0.currency.size = 4

-- Display: Currency
databento_marketdata_live_lsg_v0_2_0.currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Currency: No Value"
  end

  return "Currency: "..value
end

-- Dissect: Currency
databento_marketdata_live_lsg_v0_2_0.currency.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.currency.size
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

  local display = databento_marketdata_live_lsg_v0_2_0.currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.currency, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Dataset: The dataset code

databento_marketdata_live_lsg_v0_2_0.dataset = {}

-- Size: Dataset
databento_marketdata_live_lsg_v0_2_0.dataset.size = 16

-- Display: Dataset
databento_marketdata_live_lsg_v0_2_0.dataset.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Dataset: No Value"
  end

  return "Dataset: "..value
end

-- Dissect: Dataset
databento_marketdata_live_lsg_v0_2_0.dataset.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.dataset.size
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

  local display = databento_marketdata_live_lsg_v0_2_0.dataset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.dataset, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Decay Quantity: The decay quantity

databento_marketdata_live_lsg_v0_2_0.decay_quantity = {}

-- Size: Decay Quantity
databento_marketdata_live_lsg_v0_2_0.decay_quantity.size = 4

-- Parse: Decay Quantity
databento_marketdata_live_lsg_v0_2_0.decay_quantity.parse = TvbRange.le_int

-- Display: Decay Quantity
databento_marketdata_live_lsg_v0_2_0.decay_quantity.display = function(value)
  return "Decay Quantity: "..value
end

-- Dissect: Decay Quantity
databento_marketdata_live_lsg_v0_2_0.decay_quantity.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.decay_quantity.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.decay_quantity.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.decay_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.decay_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Decay Start Date: The decay start date

databento_marketdata_live_lsg_v0_2_0.decay_start_date = {}

-- Size: Decay Start Date
databento_marketdata_live_lsg_v0_2_0.decay_start_date.size = 2

-- Parse: Decay Start Date
databento_marketdata_live_lsg_v0_2_0.decay_start_date.parse = TvbRange.le_uint

-- Display: Decay Start Date
databento_marketdata_live_lsg_v0_2_0.decay_start_date.display = function(value)
  return "Decay Start Date: "..value
end

-- Dissect: Decay Start Date
databento_marketdata_live_lsg_v0_2_0.decay_start_date.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.decay_start_date.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.decay_start_date.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.decay_start_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.decay_start_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Depth: The book level where the update event occurred

databento_marketdata_live_lsg_v0_2_0.depth = {}

-- Size: Depth
databento_marketdata_live_lsg_v0_2_0.depth.size = 1

-- Parse: Depth
databento_marketdata_live_lsg_v0_2_0.depth.parse = TvbRange.uint

-- Display: Depth
databento_marketdata_live_lsg_v0_2_0.depth.display = function(value)
  return "Depth: "..value
end

-- Dissect: Depth
databento_marketdata_live_lsg_v0_2_0.depth.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.depth.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.depth.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.depth.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.depth, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Display Factor: The display factor, where every 1 unit corresponds to 1e-9

databento_marketdata_live_lsg_v0_2_0.display_factor = {}

-- Size: Display Factor
databento_marketdata_live_lsg_v0_2_0.display_factor.size = 8

-- Parse: Display Factor
databento_marketdata_live_lsg_v0_2_0.display_factor.parse = TvbRange.le_int64

-- Display: Display Factor
databento_marketdata_live_lsg_v0_2_0.display_factor.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Display Factor: No Value"
  end

  return "Display Factor: "..value
end

-- Translate: Display Factor
databento_marketdata_live_lsg_v0_2_0.display_factor.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Display Factor
databento_marketdata_live_lsg_v0_2_0.display_factor.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.display_factor.size
  local range = buffer(offset, length)
  local raw = databento_marketdata_live_lsg_v0_2_0.display_factor.parse(range)
  local value = databento_marketdata_live_lsg_v0_2_0.display_factor.translate(raw)
  local display = databento_marketdata_live_lsg_v0_2_0.display_factor.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.display_factor, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- End: The end time of query range in UNIX epoch nanoseconds; no value when unbounded

databento_marketdata_live_lsg_v0_2_0.end_ = {}

-- Size: End
databento_marketdata_live_lsg_v0_2_0.end_.size = 8

-- Parse: End
databento_marketdata_live_lsg_v0_2_0.end_.parse = TvbRange.le_uint64

-- Dissect: End
databento_marketdata_live_lsg_v0_2_0.end_.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.end_.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.end_.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_databento_marketdata_live_lsg_v0_2_0.fields.end_
  if databento_marketdata_live_lsg_v0_2_0.timestamp_format == 3 then field = omi_databento_marketdata_live_lsg_v0_2_0.fields.end__utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("End: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- End Date: The UTC end date of the mapping interval, as a YYYYMMDD integer

databento_marketdata_live_lsg_v0_2_0.end_date = {}

-- Size: End Date
databento_marketdata_live_lsg_v0_2_0.end_date.size = 4

-- Parse: End Date
databento_marketdata_live_lsg_v0_2_0.end_date.parse = TvbRange.le_uint

-- Display: End Date
databento_marketdata_live_lsg_v0_2_0.end_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("End Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: End Date
databento_marketdata_live_lsg_v0_2_0.end_date.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.end_date.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.end_date.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.end_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.end_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- End Ts: The end of the mapping interval expressed as the number of nanoseconds since the UNIX
-- epoch

databento_marketdata_live_lsg_v0_2_0.end_ts = {}

-- Size: End Ts
databento_marketdata_live_lsg_v0_2_0.end_ts.size = 8

-- Parse: End Ts
databento_marketdata_live_lsg_v0_2_0.end_ts.parse = TvbRange.le_uint64

-- Dissect: End Ts
databento_marketdata_live_lsg_v0_2_0.end_ts.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.end_ts.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.end_ts.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_databento_marketdata_live_lsg_v0_2_0.fields.end_ts
  if databento_marketdata_live_lsg_v0_2_0.timestamp_format == 3 then field = omi_databento_marketdata_live_lsg_v0_2_0.fields.end_ts_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("End Ts: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Err: The error message

databento_marketdata_live_lsg_v0_2_0.err = {}

-- Size: Err
databento_marketdata_live_lsg_v0_2_0.err.size = 302

-- Display: Err
databento_marketdata_live_lsg_v0_2_0.err.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Err: No Value"
  end

  return "Err: "..value
end

-- Dissect: Err
databento_marketdata_live_lsg_v0_2_0.err.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.err.size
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

  local display = databento_marketdata_live_lsg_v0_2_0.err.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.err, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Error Code: The error code

databento_marketdata_live_lsg_v0_2_0.error_code = {}

-- Size: Error Code
databento_marketdata_live_lsg_v0_2_0.error_code.size = 1

-- Parse: Error Code
databento_marketdata_live_lsg_v0_2_0.error_code.parse = TvbRange.uint

-- Display: Error Code
databento_marketdata_live_lsg_v0_2_0.error_code.labels = {
  [1] = "Error Code: Auth Failed (1)",
  [2] = "Error Code: Api Key Deactivated (2)",
  [3] = "Error Code: Connection Limit Exceeded (3)",
  [4] = "Error Code: Symbol Resolution Failed (4)",
  [5] = "Error Code: Invalid Subscription (5)",
  [6] = "Error Code: Internal Error (6)",
  [7] = "Error Code: Skipped Records After Slow Reading (7)",
  [8] = "Error Code: Replay Data Aged Out (8)",
  [255] = "Error Code: Unset (255)",
}

databento_marketdata_live_lsg_v0_2_0.error_code.display = function(value)
  return databento_marketdata_live_lsg_v0_2_0.error_code.labels[value] or "Error Code: Unknown("..value..")"
end

-- Dissect: Error Code
databento_marketdata_live_lsg_v0_2_0.error_code.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.error_code.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.error_code.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.error_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.error_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exchange: The exchange

databento_marketdata_live_lsg_v0_2_0.exchange = {}

-- Size: Exchange
databento_marketdata_live_lsg_v0_2_0.exchange.size = 5

-- Display: Exchange
databento_marketdata_live_lsg_v0_2_0.exchange.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Exchange: No Value"
  end

  return "Exchange: "..value
end

-- Dissect: Exchange
databento_marketdata_live_lsg_v0_2_0.exchange.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.exchange.size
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

  local display = databento_marketdata_live_lsg_v0_2_0.exchange.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.exchange, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expiration: The last eligible trade time expressed as the number of nanoseconds since the UNIX
-- epoch

databento_marketdata_live_lsg_v0_2_0.expiration = {}

-- Size: Expiration
databento_marketdata_live_lsg_v0_2_0.expiration.size = 8

-- Parse: Expiration
databento_marketdata_live_lsg_v0_2_0.expiration.parse = TvbRange.le_uint64

-- Dissect: Expiration
databento_marketdata_live_lsg_v0_2_0.expiration.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.expiration.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.expiration.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_databento_marketdata_live_lsg_v0_2_0.fields.expiration
  if databento_marketdata_live_lsg_v0_2_0.timestamp_format == 3 then field = omi_databento_marketdata_live_lsg_v0_2_0.fields.expiration_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Expiration: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Flow Schedule Type: The flow schedule type

databento_marketdata_live_lsg_v0_2_0.flow_schedule_type = {}

-- Size: Flow Schedule Type
databento_marketdata_live_lsg_v0_2_0.flow_schedule_type.size = 1

-- Parse: Flow Schedule Type
databento_marketdata_live_lsg_v0_2_0.flow_schedule_type.parse = TvbRange.int

-- Display: Flow Schedule Type
databento_marketdata_live_lsg_v0_2_0.flow_schedule_type.display = function(value)
  return "Flow Schedule Type: "..value
end

-- Dissect: Flow Schedule Type
databento_marketdata_live_lsg_v0_2_0.flow_schedule_type.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.flow_schedule_type.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.flow_schedule_type.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.flow_schedule_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.flow_schedule_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Freeze Status: Reserved for future use

databento_marketdata_live_lsg_v0_2_0.freeze_status = {}

-- Size: Freeze Status
databento_marketdata_live_lsg_v0_2_0.freeze_status.size = 1

-- Parse: Freeze Status
databento_marketdata_live_lsg_v0_2_0.freeze_status.parse = TvbRange.uint

-- Display: Freeze Status
databento_marketdata_live_lsg_v0_2_0.freeze_status.display = function(value)
  return "Freeze Status: "..value
end

-- Dissect: Freeze Status
databento_marketdata_live_lsg_v0_2_0.freeze_status.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.freeze_status.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.freeze_status.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.freeze_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.freeze_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Group: The group

databento_marketdata_live_lsg_v0_2_0.group = {}

-- Size: Group
databento_marketdata_live_lsg_v0_2_0.group.size = 21

-- Display: Group
databento_marketdata_live_lsg_v0_2_0.group.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Group: No Value"
  end

  return "Group: "..value
end

-- Dissect: Group
databento_marketdata_live_lsg_v0_2_0.group.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.group.size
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

  local display = databento_marketdata_live_lsg_v0_2_0.group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.group, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- High: The high price for the bar

databento_marketdata_live_lsg_v0_2_0.high = {}

-- Size: High
databento_marketdata_live_lsg_v0_2_0.high.size = 8

-- Parse: High
databento_marketdata_live_lsg_v0_2_0.high.parse = TvbRange.le_int64

-- Display: High
databento_marketdata_live_lsg_v0_2_0.high.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "High: No Value"
  end

  return "High: "..value
end

-- Translate: High
databento_marketdata_live_lsg_v0_2_0.high.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: High
databento_marketdata_live_lsg_v0_2_0.high.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.high.size
  local range = buffer(offset, length)
  local raw = databento_marketdata_live_lsg_v0_2_0.high.parse(range)
  local value = databento_marketdata_live_lsg_v0_2_0.high.translate(raw)
  local display = databento_marketdata_live_lsg_v0_2_0.high.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.high, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- High Limit Price: The high limit price, where every 1 unit corresponds to 1e-9

databento_marketdata_live_lsg_v0_2_0.high_limit_price = {}

-- Size: High Limit Price
databento_marketdata_live_lsg_v0_2_0.high_limit_price.size = 8

-- Parse: High Limit Price
databento_marketdata_live_lsg_v0_2_0.high_limit_price.parse = TvbRange.le_int64

-- Display: High Limit Price
databento_marketdata_live_lsg_v0_2_0.high_limit_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "High Limit Price: No Value"
  end

  return "High Limit Price: "..value
end

-- Translate: High Limit Price
databento_marketdata_live_lsg_v0_2_0.high_limit_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: High Limit Price
databento_marketdata_live_lsg_v0_2_0.high_limit_price.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.high_limit_price.size
  local range = buffer(offset, length)
  local raw = databento_marketdata_live_lsg_v0_2_0.high_limit_price.parse(range)
  local value = databento_marketdata_live_lsg_v0_2_0.high_limit_price.translate(raw)
  local display = databento_marketdata_live_lsg_v0_2_0.high_limit_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.high_limit_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ind Match Price: Reserved for future use

databento_marketdata_live_lsg_v0_2_0.ind_match_price = {}

-- Size: Ind Match Price
databento_marketdata_live_lsg_v0_2_0.ind_match_price.size = 8

-- Parse: Ind Match Price
databento_marketdata_live_lsg_v0_2_0.ind_match_price.parse = TvbRange.le_int64

-- Display: Ind Match Price
databento_marketdata_live_lsg_v0_2_0.ind_match_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Ind Match Price: No Value"
  end

  return "Ind Match Price: "..value
end

-- Translate: Ind Match Price
databento_marketdata_live_lsg_v0_2_0.ind_match_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Ind Match Price
databento_marketdata_live_lsg_v0_2_0.ind_match_price.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.ind_match_price.size
  local range = buffer(offset, length)
  local raw = databento_marketdata_live_lsg_v0_2_0.ind_match_price.parse(range)
  local value = databento_marketdata_live_lsg_v0_2_0.ind_match_price.translate(raw)
  local display = databento_marketdata_live_lsg_v0_2_0.ind_match_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.ind_match_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Inst Attrib Value: A bitmap of instrument eligibility attributes; venue-specific

databento_marketdata_live_lsg_v0_2_0.inst_attrib_value = {}

-- Size: Inst Attrib Value
databento_marketdata_live_lsg_v0_2_0.inst_attrib_value.size = 4

-- Parse: Inst Attrib Value
databento_marketdata_live_lsg_v0_2_0.inst_attrib_value.parse = TvbRange.le_int

-- Display: Inst Attrib Value
databento_marketdata_live_lsg_v0_2_0.inst_attrib_value.display = function(value)
  return "Inst Attrib Value: "..value
end

-- Dissect: Inst Attrib Value
databento_marketdata_live_lsg_v0_2_0.inst_attrib_value.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.inst_attrib_value.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.inst_attrib_value.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.inst_attrib_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.inst_attrib_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Class: The classification of the instrument

databento_marketdata_live_lsg_v0_2_0.instrument_class = {}

-- Size: Instrument Class
databento_marketdata_live_lsg_v0_2_0.instrument_class.size = 1

-- Parse: Instrument Class
databento_marketdata_live_lsg_v0_2_0.instrument_class.parse = TvbRange.string

-- Display: Instrument Class
databento_marketdata_live_lsg_v0_2_0.instrument_class.labels = {
  ["B"] = "Instrument Class: Bond (B)",
  ["C"] = "Instrument Class: Call (C)",
  ["F"] = "Instrument Class: Future (F)",
  ["I"] = "Instrument Class: Index (I)",
  ["K"] = "Instrument Class: Stock (K)",
  ["M"] = "Instrument Class: Mixed Spread (M)",
  ["P"] = "Instrument Class: Put (P)",
  ["S"] = "Instrument Class: Future Spread (S)",
  ["T"] = "Instrument Class: Option Spread (T)",
  ["X"] = "Instrument Class: Fx Spot (X)",
  ["Y"] = "Instrument Class: Commodity Spot (Y)",
}

databento_marketdata_live_lsg_v0_2_0.instrument_class.display = function(value)
  return databento_marketdata_live_lsg_v0_2_0.instrument_class.labels[value] or "Instrument Class: Unknown("..value..")"
end

-- Dissect: Instrument Class
databento_marketdata_live_lsg_v0_2_0.instrument_class.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.instrument_class.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.instrument_class.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.instrument_class.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.instrument_class, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Id: The numeric instrument ID

databento_marketdata_live_lsg_v0_2_0.instrument_id = {}

-- Size: Instrument Id
databento_marketdata_live_lsg_v0_2_0.instrument_id.size = 4

-- Parse: Instrument Id
databento_marketdata_live_lsg_v0_2_0.instrument_id.parse = TvbRange.le_uint

-- Display: Instrument Id
databento_marketdata_live_lsg_v0_2_0.instrument_id.display = function(value)
  return "Instrument Id: "..value
end

-- Dissect: Instrument Id
databento_marketdata_live_lsg_v0_2_0.instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.instrument_id.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.instrument_id.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.instrument_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Interval Count: The number of mapping intervals of the symbol

databento_marketdata_live_lsg_v0_2_0.interval_count = {}

-- Size: Interval Count
databento_marketdata_live_lsg_v0_2_0.interval_count.size = 4

-- Parse: Interval Count
databento_marketdata_live_lsg_v0_2_0.interval_count.parse = TvbRange.le_uint

-- Display: Interval Count
databento_marketdata_live_lsg_v0_2_0.interval_count.display = function(value)
  return "Interval Count: "..value
end

-- Dissect: Interval Count
databento_marketdata_live_lsg_v0_2_0.interval_count.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.interval_count.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.interval_count.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.interval_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.interval_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Is Last: Sometimes multiple errors are sent together; 1 when this is the last in the series

databento_marketdata_live_lsg_v0_2_0.is_last = {}

-- Size: Is Last
databento_marketdata_live_lsg_v0_2_0.is_last.size = 1

-- Parse: Is Last
databento_marketdata_live_lsg_v0_2_0.is_last.parse = TvbRange.uint

-- Display: Is Last
databento_marketdata_live_lsg_v0_2_0.is_last.display = function(value)
  return "Is Last: "..value
end

-- Dissect: Is Last
databento_marketdata_live_lsg_v0_2_0.is_last.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.is_last.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.is_last.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.is_last.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.is_last, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Is Quoting: The state of quoting in the instrument

databento_marketdata_live_lsg_v0_2_0.is_quoting = {}

-- Size: Is Quoting
databento_marketdata_live_lsg_v0_2_0.is_quoting.size = 1

-- Parse: Is Quoting
databento_marketdata_live_lsg_v0_2_0.is_quoting.parse = TvbRange.string

-- Display: Is Quoting
databento_marketdata_live_lsg_v0_2_0.is_quoting.labels = {
  ["~"] = "Is Quoting: Not Available (~)",
  ["N"] = "Is Quoting: No (N)",
  ["Y"] = "Is Quoting: Yes (Y)",
}

databento_marketdata_live_lsg_v0_2_0.is_quoting.display = function(value)
  return databento_marketdata_live_lsg_v0_2_0.is_quoting.labels[value] or "Is Quoting: Unknown("..value..")"
end

-- Dissect: Is Quoting
databento_marketdata_live_lsg_v0_2_0.is_quoting.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.is_quoting.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.is_quoting.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.is_quoting.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.is_quoting, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Is Short Sell Restricted: The state of short sell restrictions for the instrument

databento_marketdata_live_lsg_v0_2_0.is_short_sell_restricted = {}

-- Size: Is Short Sell Restricted
databento_marketdata_live_lsg_v0_2_0.is_short_sell_restricted.size = 1

-- Parse: Is Short Sell Restricted
databento_marketdata_live_lsg_v0_2_0.is_short_sell_restricted.parse = TvbRange.string

-- Display: Is Short Sell Restricted
databento_marketdata_live_lsg_v0_2_0.is_short_sell_restricted.labels = {
  ["~"] = "Is Short Sell Restricted: Not Available (~)",
  ["N"] = "Is Short Sell Restricted: No (N)",
  ["Y"] = "Is Short Sell Restricted: Yes (Y)",
}

databento_marketdata_live_lsg_v0_2_0.is_short_sell_restricted.display = function(value)
  return databento_marketdata_live_lsg_v0_2_0.is_short_sell_restricted.labels[value] or "Is Short Sell Restricted: Unknown("..value..")"
end

-- Dissect: Is Short Sell Restricted
databento_marketdata_live_lsg_v0_2_0.is_short_sell_restricted.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.is_short_sell_restricted.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.is_short_sell_restricted.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.is_short_sell_restricted.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.is_short_sell_restricted, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Is Trading: The state of trading in the instrument

databento_marketdata_live_lsg_v0_2_0.is_trading = {}

-- Size: Is Trading
databento_marketdata_live_lsg_v0_2_0.is_trading.size = 1

-- Parse: Is Trading
databento_marketdata_live_lsg_v0_2_0.is_trading.parse = TvbRange.string

-- Display: Is Trading
databento_marketdata_live_lsg_v0_2_0.is_trading.labels = {
  ["~"] = "Is Trading: Not Available (~)",
  ["N"] = "Is Trading: No (N)",
  ["Y"] = "Is Trading: Yes (Y)",
}

databento_marketdata_live_lsg_v0_2_0.is_trading.display = function(value)
  return databento_marketdata_live_lsg_v0_2_0.is_trading.labels[value] or "Is Trading: Unknown("..value..")"
end

-- Dissect: Is Trading
databento_marketdata_live_lsg_v0_2_0.is_trading.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.is_trading.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.is_trading.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.is_trading.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.is_trading, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Count: The leg count

databento_marketdata_live_lsg_v0_2_0.leg_count = {}

-- Size: Leg Count
databento_marketdata_live_lsg_v0_2_0.leg_count.size = 2

-- Parse: Leg Count
databento_marketdata_live_lsg_v0_2_0.leg_count.parse = TvbRange.le_uint

-- Display: Leg Count
databento_marketdata_live_lsg_v0_2_0.leg_count.display = function(value)
  return "Leg Count: "..value
end

-- Dissect: Leg Count
databento_marketdata_live_lsg_v0_2_0.leg_count.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.leg_count.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.leg_count.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.leg_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.leg_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Delta: The leg delta, where every 1 unit corresponds to 1e-9

databento_marketdata_live_lsg_v0_2_0.leg_delta = {}

-- Size: Leg Delta
databento_marketdata_live_lsg_v0_2_0.leg_delta.size = 8

-- Parse: Leg Delta
databento_marketdata_live_lsg_v0_2_0.leg_delta.parse = TvbRange.le_int64

-- Display: Leg Delta
databento_marketdata_live_lsg_v0_2_0.leg_delta.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Leg Delta: No Value"
  end

  return "Leg Delta: "..value
end

-- Translate: Leg Delta
databento_marketdata_live_lsg_v0_2_0.leg_delta.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Leg Delta
databento_marketdata_live_lsg_v0_2_0.leg_delta.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.leg_delta.size
  local range = buffer(offset, length)
  local raw = databento_marketdata_live_lsg_v0_2_0.leg_delta.parse(range)
  local value = databento_marketdata_live_lsg_v0_2_0.leg_delta.translate(raw)
  local display = databento_marketdata_live_lsg_v0_2_0.leg_delta.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.leg_delta, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Index: The leg index

databento_marketdata_live_lsg_v0_2_0.leg_index = {}

-- Size: Leg Index
databento_marketdata_live_lsg_v0_2_0.leg_index.size = 2

-- Parse: Leg Index
databento_marketdata_live_lsg_v0_2_0.leg_index.parse = TvbRange.le_uint

-- Display: Leg Index
databento_marketdata_live_lsg_v0_2_0.leg_index.display = function(value)
  return "Leg Index: "..value
end

-- Dissect: Leg Index
databento_marketdata_live_lsg_v0_2_0.leg_index.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.leg_index.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.leg_index.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.leg_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.leg_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Instrument Class: The classification of the leg instrument

databento_marketdata_live_lsg_v0_2_0.leg_instrument_class = {}

-- Size: Leg Instrument Class
databento_marketdata_live_lsg_v0_2_0.leg_instrument_class.size = 1

-- Parse: Leg Instrument Class
databento_marketdata_live_lsg_v0_2_0.leg_instrument_class.parse = TvbRange.string

-- Display: Leg Instrument Class
databento_marketdata_live_lsg_v0_2_0.leg_instrument_class.labels = {
  ["B"] = "Leg Instrument Class: Bond (B)",
  ["C"] = "Leg Instrument Class: Call (C)",
  ["F"] = "Leg Instrument Class: Future (F)",
  ["I"] = "Leg Instrument Class: Index (I)",
  ["K"] = "Leg Instrument Class: Stock (K)",
  ["M"] = "Leg Instrument Class: Mixed Spread (M)",
  ["P"] = "Leg Instrument Class: Put (P)",
  ["S"] = "Leg Instrument Class: Future Spread (S)",
  ["T"] = "Leg Instrument Class: Option Spread (T)",
  ["X"] = "Leg Instrument Class: Fx Spot (X)",
  ["Y"] = "Leg Instrument Class: Commodity Spot (Y)",
}

databento_marketdata_live_lsg_v0_2_0.leg_instrument_class.display = function(value)
  return databento_marketdata_live_lsg_v0_2_0.leg_instrument_class.labels[value] or "Leg Instrument Class: Unknown("..value..")"
end

-- Dissect: Leg Instrument Class
databento_marketdata_live_lsg_v0_2_0.leg_instrument_class.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.leg_instrument_class.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.leg_instrument_class.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.leg_instrument_class.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.leg_instrument_class, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Instrument Id: The leg instrument id

databento_marketdata_live_lsg_v0_2_0.leg_instrument_id = {}

-- Size: Leg Instrument Id
databento_marketdata_live_lsg_v0_2_0.leg_instrument_id.size = 4

-- Parse: Leg Instrument Id
databento_marketdata_live_lsg_v0_2_0.leg_instrument_id.parse = TvbRange.le_uint

-- Display: Leg Instrument Id
databento_marketdata_live_lsg_v0_2_0.leg_instrument_id.display = function(value)
  return "Leg Instrument Id: "..value
end

-- Dissect: Leg Instrument Id
databento_marketdata_live_lsg_v0_2_0.leg_instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.leg_instrument_id.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.leg_instrument_id.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.leg_instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.leg_instrument_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Price: The leg price, where every 1 unit corresponds to 1e-9

databento_marketdata_live_lsg_v0_2_0.leg_price = {}

-- Size: Leg Price
databento_marketdata_live_lsg_v0_2_0.leg_price.size = 8

-- Parse: Leg Price
databento_marketdata_live_lsg_v0_2_0.leg_price.parse = TvbRange.le_int64

-- Display: Leg Price
databento_marketdata_live_lsg_v0_2_0.leg_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Leg Price: No Value"
  end

  return "Leg Price: "..value
end

-- Translate: Leg Price
databento_marketdata_live_lsg_v0_2_0.leg_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Leg Price
databento_marketdata_live_lsg_v0_2_0.leg_price.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.leg_price.size
  local range = buffer(offset, length)
  local raw = databento_marketdata_live_lsg_v0_2_0.leg_price.parse(range)
  local value = databento_marketdata_live_lsg_v0_2_0.leg_price.translate(raw)
  local display = databento_marketdata_live_lsg_v0_2_0.leg_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.leg_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Ratio Price Denominator: The leg ratio price denominator

databento_marketdata_live_lsg_v0_2_0.leg_ratio_price_denominator = {}

-- Size: Leg Ratio Price Denominator
databento_marketdata_live_lsg_v0_2_0.leg_ratio_price_denominator.size = 4

-- Parse: Leg Ratio Price Denominator
databento_marketdata_live_lsg_v0_2_0.leg_ratio_price_denominator.parse = TvbRange.le_int

-- Display: Leg Ratio Price Denominator
databento_marketdata_live_lsg_v0_2_0.leg_ratio_price_denominator.display = function(value)
  return "Leg Ratio Price Denominator: "..value
end

-- Dissect: Leg Ratio Price Denominator
databento_marketdata_live_lsg_v0_2_0.leg_ratio_price_denominator.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.leg_ratio_price_denominator.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.leg_ratio_price_denominator.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.leg_ratio_price_denominator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.leg_ratio_price_denominator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Ratio Price Numerator: The leg ratio price numerator

databento_marketdata_live_lsg_v0_2_0.leg_ratio_price_numerator = {}

-- Size: Leg Ratio Price Numerator
databento_marketdata_live_lsg_v0_2_0.leg_ratio_price_numerator.size = 4

-- Parse: Leg Ratio Price Numerator
databento_marketdata_live_lsg_v0_2_0.leg_ratio_price_numerator.parse = TvbRange.le_int

-- Display: Leg Ratio Price Numerator
databento_marketdata_live_lsg_v0_2_0.leg_ratio_price_numerator.display = function(value)
  return "Leg Ratio Price Numerator: "..value
end

-- Dissect: Leg Ratio Price Numerator
databento_marketdata_live_lsg_v0_2_0.leg_ratio_price_numerator.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.leg_ratio_price_numerator.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.leg_ratio_price_numerator.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.leg_ratio_price_numerator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.leg_ratio_price_numerator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Ratio Qty Denominator: The leg ratio qty denominator

databento_marketdata_live_lsg_v0_2_0.leg_ratio_qty_denominator = {}

-- Size: Leg Ratio Qty Denominator
databento_marketdata_live_lsg_v0_2_0.leg_ratio_qty_denominator.size = 4

-- Parse: Leg Ratio Qty Denominator
databento_marketdata_live_lsg_v0_2_0.leg_ratio_qty_denominator.parse = TvbRange.le_int

-- Display: Leg Ratio Qty Denominator
databento_marketdata_live_lsg_v0_2_0.leg_ratio_qty_denominator.display = function(value)
  return "Leg Ratio Qty Denominator: "..value
end

-- Dissect: Leg Ratio Qty Denominator
databento_marketdata_live_lsg_v0_2_0.leg_ratio_qty_denominator.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.leg_ratio_qty_denominator.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.leg_ratio_qty_denominator.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.leg_ratio_qty_denominator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.leg_ratio_qty_denominator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Ratio Qty Numerator: The leg ratio qty numerator

databento_marketdata_live_lsg_v0_2_0.leg_ratio_qty_numerator = {}

-- Size: Leg Ratio Qty Numerator
databento_marketdata_live_lsg_v0_2_0.leg_ratio_qty_numerator.size = 4

-- Parse: Leg Ratio Qty Numerator
databento_marketdata_live_lsg_v0_2_0.leg_ratio_qty_numerator.parse = TvbRange.le_int

-- Display: Leg Ratio Qty Numerator
databento_marketdata_live_lsg_v0_2_0.leg_ratio_qty_numerator.display = function(value)
  return "Leg Ratio Qty Numerator: "..value
end

-- Dissect: Leg Ratio Qty Numerator
databento_marketdata_live_lsg_v0_2_0.leg_ratio_qty_numerator.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.leg_ratio_qty_numerator.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.leg_ratio_qty_numerator.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.leg_ratio_qty_numerator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.leg_ratio_qty_numerator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Raw Symbol: The leg raw symbol

databento_marketdata_live_lsg_v0_2_0.leg_raw_symbol = {}

-- Size: Leg Raw Symbol
databento_marketdata_live_lsg_v0_2_0.leg_raw_symbol.size = 71

-- Display: Leg Raw Symbol
databento_marketdata_live_lsg_v0_2_0.leg_raw_symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Leg Raw Symbol: No Value"
  end

  return "Leg Raw Symbol: "..value
end

-- Dissect: Leg Raw Symbol
databento_marketdata_live_lsg_v0_2_0.leg_raw_symbol.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.leg_raw_symbol.size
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

  local display = databento_marketdata_live_lsg_v0_2_0.leg_raw_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.leg_raw_symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Side: The side taken for the leg when purchasing the spread

databento_marketdata_live_lsg_v0_2_0.leg_side = {}

-- Size: Leg Side
databento_marketdata_live_lsg_v0_2_0.leg_side.size = 1

-- Parse: Leg Side
databento_marketdata_live_lsg_v0_2_0.leg_side.parse = TvbRange.string

-- Display: Leg Side
databento_marketdata_live_lsg_v0_2_0.leg_side.labels = {
  ["A"] = "Leg Side: Ask (A)",
  ["B"] = "Leg Side: Bid (B)",
  ["N"] = "Leg Side: None (N)",
}

databento_marketdata_live_lsg_v0_2_0.leg_side.display = function(value)
  return databento_marketdata_live_lsg_v0_2_0.leg_side.labels[value] or "Leg Side: Unknown("..value..")"
end

-- Dissect: Leg Side
databento_marketdata_live_lsg_v0_2_0.leg_side.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.leg_side.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.leg_side.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.leg_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.leg_side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Underlying Id: The leg underlying id

databento_marketdata_live_lsg_v0_2_0.leg_underlying_id = {}

-- Size: Leg Underlying Id
databento_marketdata_live_lsg_v0_2_0.leg_underlying_id.size = 4

-- Parse: Leg Underlying Id
databento_marketdata_live_lsg_v0_2_0.leg_underlying_id.parse = TvbRange.le_uint

-- Display: Leg Underlying Id
databento_marketdata_live_lsg_v0_2_0.leg_underlying_id.display = function(value)
  return "Leg Underlying Id: "..value
end

-- Dissect: Leg Underlying Id
databento_marketdata_live_lsg_v0_2_0.leg_underlying_id.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.leg_underlying_id.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.leg_underlying_id.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.leg_underlying_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.leg_underlying_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit: The maximum number of records to return; no value when unlimited

databento_marketdata_live_lsg_v0_2_0.limit = {}

-- Size: Limit
databento_marketdata_live_lsg_v0_2_0.limit.size = 8

-- Parse: Limit
databento_marketdata_live_lsg_v0_2_0.limit.parse = TvbRange.le_uint64

-- Display: Limit
databento_marketdata_live_lsg_v0_2_0.limit.display = function(value)
  -- Check if field has value
  if value == UInt64(0x00000000, 0x00000000) then
    return "Limit: No Value"
  end

  return "Limit: "..value
end

-- Dissect: Limit
databento_marketdata_live_lsg_v0_2_0.limit.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.limit.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.limit.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.limit, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Low: The low price for the bar

databento_marketdata_live_lsg_v0_2_0.low = {}

-- Size: Low
databento_marketdata_live_lsg_v0_2_0.low.size = 8

-- Parse: Low
databento_marketdata_live_lsg_v0_2_0.low.parse = TvbRange.le_int64

-- Display: Low
databento_marketdata_live_lsg_v0_2_0.low.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Low: No Value"
  end

  return "Low: "..value
end

-- Translate: Low
databento_marketdata_live_lsg_v0_2_0.low.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Low
databento_marketdata_live_lsg_v0_2_0.low.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.low.size
  local range = buffer(offset, length)
  local raw = databento_marketdata_live_lsg_v0_2_0.low.parse(range)
  local value = databento_marketdata_live_lsg_v0_2_0.low.translate(raw)
  local display = databento_marketdata_live_lsg_v0_2_0.low.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.low, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Low Limit Price: The low limit price, where every 1 unit corresponds to 1e-9

databento_marketdata_live_lsg_v0_2_0.low_limit_price = {}

-- Size: Low Limit Price
databento_marketdata_live_lsg_v0_2_0.low_limit_price.size = 8

-- Parse: Low Limit Price
databento_marketdata_live_lsg_v0_2_0.low_limit_price.parse = TvbRange.le_int64

-- Display: Low Limit Price
databento_marketdata_live_lsg_v0_2_0.low_limit_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Low Limit Price: No Value"
  end

  return "Low Limit Price: "..value
end

-- Translate: Low Limit Price
databento_marketdata_live_lsg_v0_2_0.low_limit_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Low Limit Price
databento_marketdata_live_lsg_v0_2_0.low_limit_price.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.low_limit_price.size
  local range = buffer(offset, length)
  local raw = databento_marketdata_live_lsg_v0_2_0.low_limit_price.parse(range)
  local value = databento_marketdata_live_lsg_v0_2_0.low_limit_price.translate(raw)
  local display = databento_marketdata_live_lsg_v0_2_0.low_limit_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.low_limit_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lower Collar: Reserved for future use

databento_marketdata_live_lsg_v0_2_0.lower_collar = {}

-- Size: Lower Collar
databento_marketdata_live_lsg_v0_2_0.lower_collar.size = 8

-- Parse: Lower Collar
databento_marketdata_live_lsg_v0_2_0.lower_collar.parse = TvbRange.le_int64

-- Display: Lower Collar
databento_marketdata_live_lsg_v0_2_0.lower_collar.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Lower Collar: No Value"
  end

  return "Lower Collar: "..value
end

-- Translate: Lower Collar
databento_marketdata_live_lsg_v0_2_0.lower_collar.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Lower Collar
databento_marketdata_live_lsg_v0_2_0.lower_collar.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.lower_collar.size
  local range = buffer(offset, length)
  local raw = databento_marketdata_live_lsg_v0_2_0.lower_collar.parse(range)
  local value = databento_marketdata_live_lsg_v0_2_0.lower_collar.translate(raw)
  local display = databento_marketdata_live_lsg_v0_2_0.lower_collar.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.lower_collar, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Magic: The DBN magic string

databento_marketdata_live_lsg_v0_2_0.magic = {}

-- Size: Magic
databento_marketdata_live_lsg_v0_2_0.magic.size = 3

-- Display: Magic
databento_marketdata_live_lsg_v0_2_0.magic.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Magic: No Value"
  end

  return "Magic: "..value
end

-- Dissect: Magic
databento_marketdata_live_lsg_v0_2_0.magic.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.magic.size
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

  local display = databento_marketdata_live_lsg_v0_2_0.magic.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.magic, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Main Fraction: The main fraction

databento_marketdata_live_lsg_v0_2_0.main_fraction = {}

-- Size: Main Fraction
databento_marketdata_live_lsg_v0_2_0.main_fraction.size = 1

-- Parse: Main Fraction
databento_marketdata_live_lsg_v0_2_0.main_fraction.parse = TvbRange.uint

-- Display: Main Fraction
databento_marketdata_live_lsg_v0_2_0.main_fraction.display = function(value)
  return "Main Fraction: "..value
end

-- Dissect: Main Fraction
databento_marketdata_live_lsg_v0_2_0.main_fraction.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.main_fraction.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.main_fraction.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.main_fraction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.main_fraction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mapped Symbol: The resolved symbol for this interval

databento_marketdata_live_lsg_v0_2_0.mapped_symbol = {}

-- Size: Mapped Symbol
databento_marketdata_live_lsg_v0_2_0.mapped_symbol.size = 71

-- Display: Mapped Symbol
databento_marketdata_live_lsg_v0_2_0.mapped_symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mapped Symbol: No Value"
  end

  return "Mapped Symbol: "..value
end

-- Dissect: Mapped Symbol
databento_marketdata_live_lsg_v0_2_0.mapped_symbol.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.mapped_symbol.size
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

  local display = databento_marketdata_live_lsg_v0_2_0.mapped_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.mapped_symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mappings Count: The number of symbol mappings

databento_marketdata_live_lsg_v0_2_0.mappings_count = {}

-- Size: Mappings Count
databento_marketdata_live_lsg_v0_2_0.mappings_count.size = 4

-- Parse: Mappings Count
databento_marketdata_live_lsg_v0_2_0.mappings_count.parse = TvbRange.le_uint

-- Display: Mappings Count
databento_marketdata_live_lsg_v0_2_0.mappings_count.display = function(value)
  return "Mappings Count: "..value
end

-- Dissect: Mappings Count
databento_marketdata_live_lsg_v0_2_0.mappings_count.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.mappings_count.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.mappings_count.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.mappings_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.mappings_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Depth: The market depth

databento_marketdata_live_lsg_v0_2_0.market_depth = {}

-- Size: Market Depth
databento_marketdata_live_lsg_v0_2_0.market_depth.size = 4

-- Parse: Market Depth
databento_marketdata_live_lsg_v0_2_0.market_depth.parse = TvbRange.le_int

-- Display: Market Depth
databento_marketdata_live_lsg_v0_2_0.market_depth.display = function(value)
  return "Market Depth: "..value
end

-- Dissect: Market Depth
databento_marketdata_live_lsg_v0_2_0.market_depth.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.market_depth.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.market_depth.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.market_depth.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.market_depth, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Depth Implied: The market depth implied

databento_marketdata_live_lsg_v0_2_0.market_depth_implied = {}

-- Size: Market Depth Implied
databento_marketdata_live_lsg_v0_2_0.market_depth_implied.size = 4

-- Parse: Market Depth Implied
databento_marketdata_live_lsg_v0_2_0.market_depth_implied.parse = TvbRange.le_int

-- Display: Market Depth Implied
databento_marketdata_live_lsg_v0_2_0.market_depth_implied.display = function(value)
  return "Market Depth Implied: "..value
end

-- Dissect: Market Depth Implied
databento_marketdata_live_lsg_v0_2_0.market_depth_implied.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.market_depth_implied.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.market_depth_implied.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.market_depth_implied.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.market_depth_implied, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Imbalance Qty: Reserved for future use

databento_marketdata_live_lsg_v0_2_0.market_imbalance_qty = {}

-- Size: Market Imbalance Qty
databento_marketdata_live_lsg_v0_2_0.market_imbalance_qty.size = 4

-- Parse: Market Imbalance Qty
databento_marketdata_live_lsg_v0_2_0.market_imbalance_qty.parse = TvbRange.le_uint

-- Display: Market Imbalance Qty
databento_marketdata_live_lsg_v0_2_0.market_imbalance_qty.display = function(value)
  return "Market Imbalance Qty: "..value
end

-- Dissect: Market Imbalance Qty
databento_marketdata_live_lsg_v0_2_0.market_imbalance_qty.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.market_imbalance_qty.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.market_imbalance_qty.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.market_imbalance_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.market_imbalance_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Segment Id: The market segment id

databento_marketdata_live_lsg_v0_2_0.market_segment_id = {}

-- Size: Market Segment Id
databento_marketdata_live_lsg_v0_2_0.market_segment_id.size = 4

-- Parse: Market Segment Id
databento_marketdata_live_lsg_v0_2_0.market_segment_id.parse = TvbRange.le_uint

-- Display: Market Segment Id
databento_marketdata_live_lsg_v0_2_0.market_segment_id.display = function(value)
  return "Market Segment Id: "..value
end

-- Dissect: Market Segment Id
databento_marketdata_live_lsg_v0_2_0.market_segment_id.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.market_segment_id.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.market_segment_id.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.market_segment_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.market_segment_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Match Algorithm: The matching algorithm used for the instrument, typically FIFO

databento_marketdata_live_lsg_v0_2_0.match_algorithm = {}

-- Size: Match Algorithm
databento_marketdata_live_lsg_v0_2_0.match_algorithm.size = 1

-- Parse: Match Algorithm
databento_marketdata_live_lsg_v0_2_0.match_algorithm.parse = TvbRange.string

-- Display: Match Algorithm
databento_marketdata_live_lsg_v0_2_0.match_algorithm.display = function(value)
  if value == " " then
    return "Match Algorithm: Undefined (<whitespace>)"
  end
  if value == "A" then
    return "Match Algorithm: Allocation (A)"
  end
  if value == "C" then
    return "Match Algorithm: Pro Rata (C)"
  end
  if value == "F" then
    return "Match Algorithm: Fifo (F)"
  end
  if value == "K" then
    return "Match Algorithm: Configurable (K)"
  end
  if value == "O" then
    return "Match Algorithm: Threshold Pro Rata (O)"
  end
  if value == "P" then
    return "Match Algorithm: Time Pro Rata (P)"
  end
  if value == "Q" then
    return "Match Algorithm: Threshold Pro Rata Lmm (Q)"
  end
  if value == "S" then
    return "Match Algorithm: Fifo Top Lmm (S)"
  end
  if value == "T" then
    return "Match Algorithm: Fifo Lmm (T)"
  end
  if value == "V" then
    return "Match Algorithm: Institutional Prioritization (V)"
  end
  if value == "Y" then
    return "Match Algorithm: Eurodollar Futures (Y)"
  end

  return "Match Algorithm: Unknown("..value..")"
end

-- Dissect: Match Algorithm
databento_marketdata_live_lsg_v0_2_0.match_algorithm.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.match_algorithm.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.match_algorithm.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.match_algorithm.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.match_algorithm, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Maturity Day: The maturity day

databento_marketdata_live_lsg_v0_2_0.maturity_day = {}

-- Size: Maturity Day
databento_marketdata_live_lsg_v0_2_0.maturity_day.size = 1

-- Parse: Maturity Day
databento_marketdata_live_lsg_v0_2_0.maturity_day.parse = TvbRange.uint

-- Display: Maturity Day
databento_marketdata_live_lsg_v0_2_0.maturity_day.display = function(value)
  return "Maturity Day: "..value
end

-- Dissect: Maturity Day
databento_marketdata_live_lsg_v0_2_0.maturity_day.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.maturity_day.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.maturity_day.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.maturity_day.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.maturity_day, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Maturity Month: The maturity month

databento_marketdata_live_lsg_v0_2_0.maturity_month = {}

-- Size: Maturity Month
databento_marketdata_live_lsg_v0_2_0.maturity_month.size = 1

-- Parse: Maturity Month
databento_marketdata_live_lsg_v0_2_0.maturity_month.parse = TvbRange.uint

-- Display: Maturity Month
databento_marketdata_live_lsg_v0_2_0.maturity_month.display = function(value)
  return "Maturity Month: "..value
end

-- Dissect: Maturity Month
databento_marketdata_live_lsg_v0_2_0.maturity_month.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.maturity_month.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.maturity_month.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.maturity_month.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.maturity_month, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Maturity Week: The maturity week

databento_marketdata_live_lsg_v0_2_0.maturity_week = {}

-- Size: Maturity Week
databento_marketdata_live_lsg_v0_2_0.maturity_week.size = 1

-- Parse: Maturity Week
databento_marketdata_live_lsg_v0_2_0.maturity_week.parse = TvbRange.uint

-- Display: Maturity Week
databento_marketdata_live_lsg_v0_2_0.maturity_week.display = function(value)
  return "Maturity Week: "..value
end

-- Dissect: Maturity Week
databento_marketdata_live_lsg_v0_2_0.maturity_week.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.maturity_week.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.maturity_week.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.maturity_week.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.maturity_week, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Maturity Year: The maturity year

databento_marketdata_live_lsg_v0_2_0.maturity_year = {}

-- Size: Maturity Year
databento_marketdata_live_lsg_v0_2_0.maturity_year.size = 2

-- Parse: Maturity Year
databento_marketdata_live_lsg_v0_2_0.maturity_year.parse = TvbRange.le_uint

-- Display: Maturity Year
databento_marketdata_live_lsg_v0_2_0.maturity_year.display = function(value)
  return "Maturity Year: "..value
end

-- Dissect: Maturity Year
databento_marketdata_live_lsg_v0_2_0.maturity_year.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.maturity_year.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.maturity_year.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.maturity_year.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.maturity_year, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Max Price Variation: The max price variation, where every 1 unit corresponds to 1e-9

databento_marketdata_live_lsg_v0_2_0.max_price_variation = {}

-- Size: Max Price Variation
databento_marketdata_live_lsg_v0_2_0.max_price_variation.size = 8

-- Parse: Max Price Variation
databento_marketdata_live_lsg_v0_2_0.max_price_variation.parse = TvbRange.le_int64

-- Display: Max Price Variation
databento_marketdata_live_lsg_v0_2_0.max_price_variation.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Max Price Variation: No Value"
  end

  return "Max Price Variation: "..value
end

-- Translate: Max Price Variation
databento_marketdata_live_lsg_v0_2_0.max_price_variation.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Max Price Variation
databento_marketdata_live_lsg_v0_2_0.max_price_variation.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.max_price_variation.size
  local range = buffer(offset, length)
  local raw = databento_marketdata_live_lsg_v0_2_0.max_price_variation.parse(range)
  local value = databento_marketdata_live_lsg_v0_2_0.max_price_variation.translate(raw)
  local display = databento_marketdata_live_lsg_v0_2_0.max_price_variation.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.max_price_variation, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Max Trade Vol: The max trade vol

databento_marketdata_live_lsg_v0_2_0.max_trade_vol = {}

-- Size: Max Trade Vol
databento_marketdata_live_lsg_v0_2_0.max_trade_vol.size = 4

-- Parse: Max Trade Vol
databento_marketdata_live_lsg_v0_2_0.max_trade_vol.parse = TvbRange.le_uint

-- Display: Max Trade Vol
databento_marketdata_live_lsg_v0_2_0.max_trade_vol.display = function(value)
  return "Max Trade Vol: "..value
end

-- Dissect: Max Trade Vol
databento_marketdata_live_lsg_v0_2_0.max_trade_vol.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.max_trade_vol.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.max_trade_vol.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.max_trade_vol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.max_trade_vol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Metadata Length: The length of the metadata after this field, in bytes

databento_marketdata_live_lsg_v0_2_0.metadata_length = {}

-- Size: Metadata Length
databento_marketdata_live_lsg_v0_2_0.metadata_length.size = 4

-- Parse: Metadata Length
databento_marketdata_live_lsg_v0_2_0.metadata_length.parse = TvbRange.le_uint

-- Display: Metadata Length
databento_marketdata_live_lsg_v0_2_0.metadata_length.display = function(value)
  return "Metadata Length: "..value
end

-- Dissect: Metadata Length
databento_marketdata_live_lsg_v0_2_0.metadata_length.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.metadata_length.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.metadata_length.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.metadata_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.metadata_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Metadata Padding: Padding to an 8 byte boundary

databento_marketdata_live_lsg_v0_2_0.metadata_padding = {}

-- Display: Metadata Padding
databento_marketdata_live_lsg_v0_2_0.metadata_padding.display = function(value)
  return "Metadata Padding: "..value
end

-- Dissect runtime sized field: Metadata Padding
databento_marketdata_live_lsg_v0_2_0.metadata_padding.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = databento_marketdata_live_lsg_v0_2_0.metadata_padding.display(value, packet, parent, size)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.metadata_padding, range, range:raw(), display)

  return offset + size, value
end

-----------------------------------------------------------------------
-- Metadata Reserved: Reserved, 53 bytes

databento_marketdata_live_lsg_v0_2_0.metadata_reserved = {}

-- Size: Metadata Reserved
databento_marketdata_live_lsg_v0_2_0.metadata_reserved.size = 53

-- Parse: Metadata Reserved
databento_marketdata_live_lsg_v0_2_0.metadata_reserved.parse = TvbRange.bytes

-- Display: Metadata Reserved
databento_marketdata_live_lsg_v0_2_0.metadata_reserved.display = function(value)
  return "Metadata Reserved: "..value
end

-- Dissect: Metadata Reserved
databento_marketdata_live_lsg_v0_2_0.metadata_reserved.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.metadata_reserved.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.metadata_reserved.parse(range):tohex(false, " ")
  local display = databento_marketdata_live_lsg_v0_2_0.metadata_reserved.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.metadata_reserved, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Min Lot Size: The min lot size

databento_marketdata_live_lsg_v0_2_0.min_lot_size = {}

-- Size: Min Lot Size
databento_marketdata_live_lsg_v0_2_0.min_lot_size.size = 4

-- Parse: Min Lot Size
databento_marketdata_live_lsg_v0_2_0.min_lot_size.parse = TvbRange.le_int

-- Display: Min Lot Size
databento_marketdata_live_lsg_v0_2_0.min_lot_size.display = function(value)
  return "Min Lot Size: "..value
end

-- Dissect: Min Lot Size
databento_marketdata_live_lsg_v0_2_0.min_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.min_lot_size.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.min_lot_size.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.min_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.min_lot_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Min Lot Size Block: The min lot size block

databento_marketdata_live_lsg_v0_2_0.min_lot_size_block = {}

-- Size: Min Lot Size Block
databento_marketdata_live_lsg_v0_2_0.min_lot_size_block.size = 4

-- Parse: Min Lot Size Block
databento_marketdata_live_lsg_v0_2_0.min_lot_size_block.parse = TvbRange.le_int

-- Display: Min Lot Size Block
databento_marketdata_live_lsg_v0_2_0.min_lot_size_block.display = function(value)
  return "Min Lot Size Block: "..value
end

-- Dissect: Min Lot Size Block
databento_marketdata_live_lsg_v0_2_0.min_lot_size_block.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.min_lot_size_block.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.min_lot_size_block.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.min_lot_size_block.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.min_lot_size_block, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Min Lot Size Round Lot: The min lot size round lot

databento_marketdata_live_lsg_v0_2_0.min_lot_size_round_lot = {}

-- Size: Min Lot Size Round Lot
databento_marketdata_live_lsg_v0_2_0.min_lot_size_round_lot.size = 4

-- Parse: Min Lot Size Round Lot
databento_marketdata_live_lsg_v0_2_0.min_lot_size_round_lot.parse = TvbRange.le_int

-- Display: Min Lot Size Round Lot
databento_marketdata_live_lsg_v0_2_0.min_lot_size_round_lot.display = function(value)
  return "Min Lot Size Round Lot: "..value
end

-- Dissect: Min Lot Size Round Lot
databento_marketdata_live_lsg_v0_2_0.min_lot_size_round_lot.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.min_lot_size_round_lot.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.min_lot_size_round_lot.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.min_lot_size_round_lot.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.min_lot_size_round_lot, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Min Price Increment: The min price increment, where every 1 unit corresponds to 1e-9

databento_marketdata_live_lsg_v0_2_0.min_price_increment = {}

-- Size: Min Price Increment
databento_marketdata_live_lsg_v0_2_0.min_price_increment.size = 8

-- Parse: Min Price Increment
databento_marketdata_live_lsg_v0_2_0.min_price_increment.parse = TvbRange.le_int64

-- Display: Min Price Increment
databento_marketdata_live_lsg_v0_2_0.min_price_increment.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Min Price Increment: No Value"
  end

  return "Min Price Increment: "..value
end

-- Translate: Min Price Increment
databento_marketdata_live_lsg_v0_2_0.min_price_increment.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Min Price Increment
databento_marketdata_live_lsg_v0_2_0.min_price_increment.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.min_price_increment.size
  local range = buffer(offset, length)
  local raw = databento_marketdata_live_lsg_v0_2_0.min_price_increment.parse(range)
  local value = databento_marketdata_live_lsg_v0_2_0.min_price_increment.translate(raw)
  local display = databento_marketdata_live_lsg_v0_2_0.min_price_increment.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.min_price_increment, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Min Price Increment Amount: The min price increment amount, where every 1 unit corresponds to
-- 1e-9

databento_marketdata_live_lsg_v0_2_0.min_price_increment_amount = {}

-- Size: Min Price Increment Amount
databento_marketdata_live_lsg_v0_2_0.min_price_increment_amount.size = 8

-- Parse: Min Price Increment Amount
databento_marketdata_live_lsg_v0_2_0.min_price_increment_amount.parse = TvbRange.le_int64

-- Display: Min Price Increment Amount
databento_marketdata_live_lsg_v0_2_0.min_price_increment_amount.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Min Price Increment Amount: No Value"
  end

  return "Min Price Increment Amount: "..value
end

-- Translate: Min Price Increment Amount
databento_marketdata_live_lsg_v0_2_0.min_price_increment_amount.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Min Price Increment Amount
databento_marketdata_live_lsg_v0_2_0.min_price_increment_amount.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.min_price_increment_amount.size
  local range = buffer(offset, length)
  local raw = databento_marketdata_live_lsg_v0_2_0.min_price_increment_amount.parse(range)
  local value = databento_marketdata_live_lsg_v0_2_0.min_price_increment_amount.translate(raw)
  local display = databento_marketdata_live_lsg_v0_2_0.min_price_increment_amount.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.min_price_increment_amount, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Min Trade Vol: The min trade vol

databento_marketdata_live_lsg_v0_2_0.min_trade_vol = {}

-- Size: Min Trade Vol
databento_marketdata_live_lsg_v0_2_0.min_trade_vol.size = 4

-- Parse: Min Trade Vol
databento_marketdata_live_lsg_v0_2_0.min_trade_vol.parse = TvbRange.le_uint

-- Display: Min Trade Vol
databento_marketdata_live_lsg_v0_2_0.min_trade_vol.display = function(value)
  return "Min Trade Vol: "..value
end

-- Dissect: Min Trade Vol
databento_marketdata_live_lsg_v0_2_0.min_trade_vol.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.min_trade_vol.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.min_trade_vol.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.min_trade_vol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.min_trade_vol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Msg: The message from the Databento Live Subscription Gateway (LSG)

databento_marketdata_live_lsg_v0_2_0.msg = {}

-- Size: Msg
databento_marketdata_live_lsg_v0_2_0.msg.size = 303

-- Display: Msg
databento_marketdata_live_lsg_v0_2_0.msg.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Msg: No Value"
  end

  return "Msg: "..value
end

-- Dissect: Msg
databento_marketdata_live_lsg_v0_2_0.msg.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.msg.size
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

  local display = databento_marketdata_live_lsg_v0_2_0.msg.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.msg, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Not Found Count: The number of symbols that did not resolve for any day in the query time range

databento_marketdata_live_lsg_v0_2_0.not_found_count = {}

-- Size: Not Found Count
databento_marketdata_live_lsg_v0_2_0.not_found_count.size = 4

-- Parse: Not Found Count
databento_marketdata_live_lsg_v0_2_0.not_found_count.parse = TvbRange.le_uint

-- Display: Not Found Count
databento_marketdata_live_lsg_v0_2_0.not_found_count.display = function(value)
  return "Not Found Count: "..value
end

-- Dissect: Not Found Count
databento_marketdata_live_lsg_v0_2_0.not_found_count.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.not_found_count.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.not_found_count.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.not_found_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.not_found_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Not Found Symbol: One of the symbols that did not resolve for any day in the query time range

databento_marketdata_live_lsg_v0_2_0.not_found_symbol = {}

-- Size: Not Found Symbol
databento_marketdata_live_lsg_v0_2_0.not_found_symbol.size = 71

-- Display: Not Found Symbol
databento_marketdata_live_lsg_v0_2_0.not_found_symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Not Found Symbol: No Value"
  end

  return "Not Found Symbol: "..value
end

-- Dissect: Not Found Symbol
databento_marketdata_live_lsg_v0_2_0.not_found_symbol.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.not_found_symbol.size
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

  local display = databento_marketdata_live_lsg_v0_2_0.not_found_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.not_found_symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Num Extensions: Reserved for future use

databento_marketdata_live_lsg_v0_2_0.num_extensions = {}

-- Size: Num Extensions
databento_marketdata_live_lsg_v0_2_0.num_extensions.size = 1

-- Parse: Num Extensions
databento_marketdata_live_lsg_v0_2_0.num_extensions.parse = TvbRange.uint

-- Display: Num Extensions
databento_marketdata_live_lsg_v0_2_0.num_extensions.display = function(value)
  return "Num Extensions: "..value
end

-- Dissect: Num Extensions
databento_marketdata_live_lsg_v0_2_0.num_extensions.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.num_extensions.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.num_extensions.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.num_extensions.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.num_extensions, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Open: The open price for the bar

databento_marketdata_live_lsg_v0_2_0.open = {}

-- Size: Open
databento_marketdata_live_lsg_v0_2_0.open.size = 8

-- Parse: Open
databento_marketdata_live_lsg_v0_2_0.open.parse = TvbRange.le_int64

-- Display: Open
databento_marketdata_live_lsg_v0_2_0.open.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Open: No Value"
  end

  return "Open: "..value
end

-- Translate: Open
databento_marketdata_live_lsg_v0_2_0.open.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Open
databento_marketdata_live_lsg_v0_2_0.open.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.open.size
  local range = buffer(offset, length)
  local raw = databento_marketdata_live_lsg_v0_2_0.open.parse(range)
  local value = databento_marketdata_live_lsg_v0_2_0.open.translate(raw)
  local display = databento_marketdata_live_lsg_v0_2_0.open.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.open, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Id: The order ID assigned at the venue

databento_marketdata_live_lsg_v0_2_0.order_id = {}

-- Size: Order Id
databento_marketdata_live_lsg_v0_2_0.order_id.size = 8

-- Parse: Order Id
databento_marketdata_live_lsg_v0_2_0.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
databento_marketdata_live_lsg_v0_2_0.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
databento_marketdata_live_lsg_v0_2_0.order_id.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.order_id.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.order_id.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Original Contract Size: The original contract size

databento_marketdata_live_lsg_v0_2_0.original_contract_size = {}

-- Size: Original Contract Size
databento_marketdata_live_lsg_v0_2_0.original_contract_size.size = 4

-- Parse: Original Contract Size
databento_marketdata_live_lsg_v0_2_0.original_contract_size.parse = TvbRange.le_int

-- Display: Original Contract Size
databento_marketdata_live_lsg_v0_2_0.original_contract_size.display = function(value)
  return "Original Contract Size: "..value
end

-- Dissect: Original Contract Size
databento_marketdata_live_lsg_v0_2_0.original_contract_size.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.original_contract_size.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.original_contract_size.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.original_contract_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.original_contract_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Paired Qty: The quantity of shares that are eligible to be matched at ref_price

databento_marketdata_live_lsg_v0_2_0.paired_qty = {}

-- Size: Paired Qty
databento_marketdata_live_lsg_v0_2_0.paired_qty.size = 4

-- Parse: Paired Qty
databento_marketdata_live_lsg_v0_2_0.paired_qty.parse = TvbRange.le_uint

-- Display: Paired Qty
databento_marketdata_live_lsg_v0_2_0.paired_qty.display = function(value)
  return "Paired Qty: "..value
end

-- Dissect: Paired Qty
databento_marketdata_live_lsg_v0_2_0.paired_qty.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.paired_qty.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.paired_qty.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.paired_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.paired_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Partial Count: The number of symbols that did not resolve for at least one day in the query time
-- range

databento_marketdata_live_lsg_v0_2_0.partial_count = {}

-- Size: Partial Count
databento_marketdata_live_lsg_v0_2_0.partial_count.size = 4

-- Parse: Partial Count
databento_marketdata_live_lsg_v0_2_0.partial_count.parse = TvbRange.le_uint

-- Display: Partial Count
databento_marketdata_live_lsg_v0_2_0.partial_count.display = function(value)
  return "Partial Count: "..value
end

-- Dissect: Partial Count
databento_marketdata_live_lsg_v0_2_0.partial_count.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.partial_count.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.partial_count.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.partial_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.partial_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Partial Symbol: One of the symbols that did not resolve for at least one day in the query time
-- range

databento_marketdata_live_lsg_v0_2_0.partial_symbol = {}

-- Size: Partial Symbol
databento_marketdata_live_lsg_v0_2_0.partial_symbol.size = 71

-- Display: Partial Symbol
databento_marketdata_live_lsg_v0_2_0.partial_symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Partial Symbol: No Value"
  end

  return "Partial Symbol: "..value
end

-- Dissect: Partial Symbol
databento_marketdata_live_lsg_v0_2_0.partial_symbol.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.partial_symbol.size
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

  local display = databento_marketdata_live_lsg_v0_2_0.partial_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.partial_symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: The price where every 1 unit corresponds to 1e-9

databento_marketdata_live_lsg_v0_2_0.price = {}

-- Size: Price
databento_marketdata_live_lsg_v0_2_0.price.size = 8

-- Parse: Price
databento_marketdata_live_lsg_v0_2_0.price.parse = TvbRange.le_int64

-- Display: Price
databento_marketdata_live_lsg_v0_2_0.price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Price: No Value"
  end

  return "Price: "..value
end

-- Translate: Price
databento_marketdata_live_lsg_v0_2_0.price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Price
databento_marketdata_live_lsg_v0_2_0.price.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.price.size
  local range = buffer(offset, length)
  local raw = databento_marketdata_live_lsg_v0_2_0.price.parse(range)
  local value = databento_marketdata_live_lsg_v0_2_0.price.translate(raw)
  local display = databento_marketdata_live_lsg_v0_2_0.price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Display Format: The price display format

databento_marketdata_live_lsg_v0_2_0.price_display_format = {}

-- Size: Price Display Format
databento_marketdata_live_lsg_v0_2_0.price_display_format.size = 1

-- Parse: Price Display Format
databento_marketdata_live_lsg_v0_2_0.price_display_format.parse = TvbRange.uint

-- Display: Price Display Format
databento_marketdata_live_lsg_v0_2_0.price_display_format.display = function(value)
  return "Price Display Format: "..value
end

-- Dissect: Price Display Format
databento_marketdata_live_lsg_v0_2_0.price_display_format.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.price_display_format.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.price_display_format.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.price_display_format.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.price_display_format, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Ratio: The price ratio, where every 1 unit corresponds to 1e-9

databento_marketdata_live_lsg_v0_2_0.price_ratio = {}

-- Size: Price Ratio
databento_marketdata_live_lsg_v0_2_0.price_ratio.size = 8

-- Parse: Price Ratio
databento_marketdata_live_lsg_v0_2_0.price_ratio.parse = TvbRange.le_int64

-- Display: Price Ratio
databento_marketdata_live_lsg_v0_2_0.price_ratio.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Price Ratio: No Value"
  end

  return "Price Ratio: "..value
end

-- Translate: Price Ratio
databento_marketdata_live_lsg_v0_2_0.price_ratio.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Price Ratio
databento_marketdata_live_lsg_v0_2_0.price_ratio.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.price_ratio.size
  local range = buffer(offset, length)
  local raw = databento_marketdata_live_lsg_v0_2_0.price_ratio.parse(range)
  local value = databento_marketdata_live_lsg_v0_2_0.price_ratio.translate(raw)
  local display = databento_marketdata_live_lsg_v0_2_0.price_ratio.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.price_ratio, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Publisher Id: The publisher ID assigned by Databento, which denotes the dataset and venue

databento_marketdata_live_lsg_v0_2_0.publisher_id = {}

-- Size: Publisher Id
databento_marketdata_live_lsg_v0_2_0.publisher_id.size = 2

-- Parse: Publisher Id
databento_marketdata_live_lsg_v0_2_0.publisher_id.parse = TvbRange.le_uint

-- Display: Publisher Id
databento_marketdata_live_lsg_v0_2_0.publisher_id.display = function(value)
  return "Publisher Id: "..value
end

-- Dissect: Publisher Id
databento_marketdata_live_lsg_v0_2_0.publisher_id.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.publisher_id.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.publisher_id.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.publisher_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.publisher_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity: The value for non-price statistics

databento_marketdata_live_lsg_v0_2_0.quantity = {}

-- Size: Quantity
databento_marketdata_live_lsg_v0_2_0.quantity.size = 8

-- Parse: Quantity
databento_marketdata_live_lsg_v0_2_0.quantity.parse = TvbRange.le_int64

-- Display: Quantity
databento_marketdata_live_lsg_v0_2_0.quantity.display = function(value)
  -- Check if field has value
  if value == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Quantity: No Value"
  end

  return "Quantity: "..value
end

-- Dissect: Quantity
databento_marketdata_live_lsg_v0_2_0.quantity.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.quantity.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.quantity.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Raw Instrument Id: The instrument ID assigned by the publisher; may be the same as instrument_id

databento_marketdata_live_lsg_v0_2_0.raw_instrument_id = {}

-- Size: Raw Instrument Id
databento_marketdata_live_lsg_v0_2_0.raw_instrument_id.size = 8

-- Parse: Raw Instrument Id
databento_marketdata_live_lsg_v0_2_0.raw_instrument_id.parse = TvbRange.le_uint64

-- Display: Raw Instrument Id
databento_marketdata_live_lsg_v0_2_0.raw_instrument_id.display = function(value)
  return "Raw Instrument Id: "..value
end

-- Dissect: Raw Instrument Id
databento_marketdata_live_lsg_v0_2_0.raw_instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.raw_instrument_id.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.raw_instrument_id.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.raw_instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.raw_instrument_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Raw Symbol: The raw symbol

databento_marketdata_live_lsg_v0_2_0.raw_symbol = {}

-- Size: Raw Symbol
databento_marketdata_live_lsg_v0_2_0.raw_symbol.size = 71

-- Display: Raw Symbol
databento_marketdata_live_lsg_v0_2_0.raw_symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Raw Symbol: No Value"
  end

  return "Raw Symbol: "..value
end

-- Dissect: Raw Symbol
databento_marketdata_live_lsg_v0_2_0.raw_symbol.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.raw_symbol.size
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

  local display = databento_marketdata_live_lsg_v0_2_0.raw_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.raw_symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Raw Symbol In: The symbol assigned by publisher

databento_marketdata_live_lsg_v0_2_0.raw_symbol_in = {}

-- Size: Raw Symbol In
databento_marketdata_live_lsg_v0_2_0.raw_symbol_in.size = 71

-- Display: Raw Symbol In
databento_marketdata_live_lsg_v0_2_0.raw_symbol_in.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Raw Symbol In: No Value"
  end

  return "Raw Symbol In: "..value
end

-- Dissect: Raw Symbol In
databento_marketdata_live_lsg_v0_2_0.raw_symbol_in.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.raw_symbol_in.size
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

  local display = databento_marketdata_live_lsg_v0_2_0.raw_symbol_in.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.raw_symbol_in, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Record Length: The length of the record in 32-bit words, including this header and any ts_out
-- trailer

databento_marketdata_live_lsg_v0_2_0.record_length = {}

-- Size: Record Length
databento_marketdata_live_lsg_v0_2_0.record_length.size = 1

-- Parse: Record Length
databento_marketdata_live_lsg_v0_2_0.record_length.parse = TvbRange.uint

-- Display: Record Length
databento_marketdata_live_lsg_v0_2_0.record_length.display = function(value)
  return "Record Length: "..value
end

-- Dissect: Record Length
databento_marketdata_live_lsg_v0_2_0.record_length.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.record_length.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.record_length.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.record_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.record_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ref Price: The price at which the imbalance shares are calculated

databento_marketdata_live_lsg_v0_2_0.ref_price = {}

-- Size: Ref Price
databento_marketdata_live_lsg_v0_2_0.ref_price.size = 8

-- Parse: Ref Price
databento_marketdata_live_lsg_v0_2_0.ref_price.parse = TvbRange.le_int64

-- Display: Ref Price
databento_marketdata_live_lsg_v0_2_0.ref_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Ref Price: No Value"
  end

  return "Ref Price: "..value
end

-- Translate: Ref Price
databento_marketdata_live_lsg_v0_2_0.ref_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Ref Price
databento_marketdata_live_lsg_v0_2_0.ref_price.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.ref_price.size
  local range = buffer(offset, length)
  local raw = databento_marketdata_live_lsg_v0_2_0.ref_price.parse(range)
  local value = databento_marketdata_live_lsg_v0_2_0.ref_price.translate(raw)
  local display = databento_marketdata_live_lsg_v0_2_0.ref_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.ref_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 1: Reserved, 1 byte

databento_marketdata_live_lsg_v0_2_0.reserved_1 = {}

-- Size: Reserved 1
databento_marketdata_live_lsg_v0_2_0.reserved_1.size = 1

-- Parse: Reserved 1
databento_marketdata_live_lsg_v0_2_0.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
databento_marketdata_live_lsg_v0_2_0.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
databento_marketdata_live_lsg_v0_2_0.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.reserved_1.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.reserved_1.parse(range):tohex(false, " ")
  local display = databento_marketdata_live_lsg_v0_2_0.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 17: Reserved, 17 bytes

databento_marketdata_live_lsg_v0_2_0.reserved_17 = {}

-- Size: Reserved 17
databento_marketdata_live_lsg_v0_2_0.reserved_17.size = 17

-- Parse: Reserved 17
databento_marketdata_live_lsg_v0_2_0.reserved_17.parse = TvbRange.bytes

-- Display: Reserved 17
databento_marketdata_live_lsg_v0_2_0.reserved_17.display = function(value)
  return "Reserved 17: "..value
end

-- Dissect: Reserved 17
databento_marketdata_live_lsg_v0_2_0.reserved_17.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.reserved_17.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.reserved_17.parse(range):tohex(false, " ")
  local display = databento_marketdata_live_lsg_v0_2_0.reserved_17.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.reserved_17, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 18: Reserved, 18 bytes

databento_marketdata_live_lsg_v0_2_0.reserved_18 = {}

-- Size: Reserved 18
databento_marketdata_live_lsg_v0_2_0.reserved_18.size = 18

-- Parse: Reserved 18
databento_marketdata_live_lsg_v0_2_0.reserved_18.parse = TvbRange.bytes

-- Display: Reserved 18
databento_marketdata_live_lsg_v0_2_0.reserved_18.display = function(value)
  return "Reserved 18: "..value
end

-- Dissect: Reserved 18
databento_marketdata_live_lsg_v0_2_0.reserved_18.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.reserved_18.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.reserved_18.parse(range):tohex(false, " ")
  local display = databento_marketdata_live_lsg_v0_2_0.reserved_18.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.reserved_18, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 2: Reserved, 2 bytes

databento_marketdata_live_lsg_v0_2_0.reserved_2 = {}

-- Size: Reserved 2
databento_marketdata_live_lsg_v0_2_0.reserved_2.size = 2

-- Parse: Reserved 2
databento_marketdata_live_lsg_v0_2_0.reserved_2.parse = TvbRange.bytes

-- Display: Reserved 2
databento_marketdata_live_lsg_v0_2_0.reserved_2.display = function(value)
  return "Reserved 2: "..value
end

-- Dissect: Reserved 2
databento_marketdata_live_lsg_v0_2_0.reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.reserved_2.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.reserved_2.parse(range):tohex(false, " ")
  local display = databento_marketdata_live_lsg_v0_2_0.reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.reserved_2, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 4: Reserved, 4 bytes

databento_marketdata_live_lsg_v0_2_0.reserved_4 = {}

-- Size: Reserved 4
databento_marketdata_live_lsg_v0_2_0.reserved_4.size = 4

-- Parse: Reserved 4
databento_marketdata_live_lsg_v0_2_0.reserved_4.parse = TvbRange.bytes

-- Display: Reserved 4
databento_marketdata_live_lsg_v0_2_0.reserved_4.display = function(value)
  return "Reserved 4: "..value
end

-- Dissect: Reserved 4
databento_marketdata_live_lsg_v0_2_0.reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.reserved_4.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.reserved_4.parse(range):tohex(false, " ")
  local display = databento_marketdata_live_lsg_v0_2_0.reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.reserved_4, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 7: Reserved, 7 bytes

databento_marketdata_live_lsg_v0_2_0.reserved_7 = {}

-- Size: Reserved 7
databento_marketdata_live_lsg_v0_2_0.reserved_7.size = 7

-- Parse: Reserved 7
databento_marketdata_live_lsg_v0_2_0.reserved_7.parse = TvbRange.bytes

-- Display: Reserved 7
databento_marketdata_live_lsg_v0_2_0.reserved_7.display = function(value)
  return "Reserved 7: "..value
end

-- Dissect: Reserved 7
databento_marketdata_live_lsg_v0_2_0.reserved_7.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.reserved_7.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.reserved_7.parse(range):tohex(false, " ")
  local display = databento_marketdata_live_lsg_v0_2_0.reserved_7.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.reserved_7, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 8: Reserved, 8 bytes

databento_marketdata_live_lsg_v0_2_0.reserved_8 = {}

-- Size: Reserved 8
databento_marketdata_live_lsg_v0_2_0.reserved_8.size = 8

-- Parse: Reserved 8
databento_marketdata_live_lsg_v0_2_0.reserved_8.parse = TvbRange.bytes

-- Display: Reserved 8
databento_marketdata_live_lsg_v0_2_0.reserved_8.display = function(value)
  return "Reserved 8: "..value
end

-- Dissect: Reserved 8
databento_marketdata_live_lsg_v0_2_0.reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.reserved_8.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.reserved_8.parse(range):tohex(false, " ")
  local display = databento_marketdata_live_lsg_v0_2_0.reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.reserved_8, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Rtype: The record type, which selects the record that follows the header

databento_marketdata_live_lsg_v0_2_0.rtype = {}

-- Size: Rtype
databento_marketdata_live_lsg_v0_2_0.rtype.size = 1

-- Parse: Rtype
databento_marketdata_live_lsg_v0_2_0.rtype.parse = TvbRange.uint

-- Display: Rtype
databento_marketdata_live_lsg_v0_2_0.rtype.labels = {
  [0] = "Rtype: Market By Price 0 (0)",
  [1] = "Rtype: Market By Price 1 (1)",
  [10] = "Rtype: Market By Price 10 (10)",
  [17] = "Rtype: Ohlcv Deprecated (17)",
  [18] = "Rtype: Status (18)",
  [19] = "Rtype: Instrument Definition (19)",
  [20] = "Rtype: Imbalance (20)",
  [21] = "Rtype: Error (21)",
  [22] = "Rtype: Symbol Mapping (22)",
  [23] = "Rtype: System (23)",
  [24] = "Rtype: Statistics (24)",
  [32] = "Rtype: Ohlcv 1 Second (32)",
  [33] = "Rtype: Ohlcv 1 Minute (33)",
  [34] = "Rtype: Ohlcv 1 Hour (34)",
  [35] = "Rtype: Ohlcv 1 Day (35)",
  [36] = "Rtype: Ohlcv End Of Day (36)",
  [160] = "Rtype: Market By Order (160)",
  [177] = "Rtype: Consolidated Market By Price 1 (177)",
  [192] = "Rtype: Consolidated Bbo 1 Second (192)",
  [193] = "Rtype: Consolidated Bbo 1 Minute (193)",
  [194] = "Rtype: Trade With Consolidated Bbo (194)",
  [195] = "Rtype: Bbo 1 Second (195)",
  [196] = "Rtype: Bbo 1 Minute (196)",
}

databento_marketdata_live_lsg_v0_2_0.rtype.display = function(value)
  return databento_marketdata_live_lsg_v0_2_0.rtype.labels[value] or "Rtype: Unknown("..value..")"
end

-- Dissect: Rtype
databento_marketdata_live_lsg_v0_2_0.rtype.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.rtype.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.rtype.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.rtype.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.rtype, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Schema: The data record schema; no value for a file of mixed schemas

databento_marketdata_live_lsg_v0_2_0.schema = {}

-- Size: Schema
databento_marketdata_live_lsg_v0_2_0.schema.size = 2

-- Parse: Schema
databento_marketdata_live_lsg_v0_2_0.schema.parse = TvbRange.le_uint

-- Display: Schema
databento_marketdata_live_lsg_v0_2_0.schema.display = function(value)
  if value == 0 then
    return "Schema: Mbo (0)"
  end
  if value == 1 then
    return "Schema: Mbp1 (1)"
  end
  if value == 2 then
    return "Schema: Mbp10 (2)"
  end
  if value == 3 then
    return "Schema: Tbbo (3)"
  end
  if value == 4 then
    return "Schema: Trades (4)"
  end
  if value == 5 then
    return "Schema: Ohlcv1 S (5)"
  end
  if value == 6 then
    return "Schema: Ohlcv1 M (6)"
  end
  if value == 7 then
    return "Schema: Ohlcv1 H (7)"
  end
  if value == 8 then
    return "Schema: Ohlcv1 D (8)"
  end
  if value == 9 then
    return "Schema: Definition (9)"
  end
  if value == 10 then
    return "Schema: Statistics (10)"
  end
  if value == 11 then
    return "Schema: Status (11)"
  end
  if value == 12 then
    return "Schema: Imbalance (12)"
  end
  if value == 13 then
    return "Schema: Ohlcv Eod (13)"
  end
  if value == 14 then
    return "Schema: Cmbp1 (14)"
  end
  if value == 15 then
    return "Schema: Cbbo1 S (15)"
  end
  if value == 16 then
    return "Schema: Cbbo1 M (16)"
  end
  if value == 17 then
    return "Schema: Tcbbo (17)"
  end
  if value == 18 then
    return "Schema: Bbo1 S (18)"
  end
  if value == 19 then
    return "Schema: Bbo1 M (19)"
  end
  if value == 65535 then
    return "Schema: No Value"
  end

  return "Schema: Unknown("..value..")"
end

-- Dissect: Schema
databento_marketdata_live_lsg_v0_2_0.schema.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.schema.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.schema.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.schema.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.schema, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Schema Definition: The schema definition; always empty

databento_marketdata_live_lsg_v0_2_0.schema_definition = {}

-- Display: Schema Definition
databento_marketdata_live_lsg_v0_2_0.schema_definition.display = function(value)
  return "Schema Definition: "..value
end

-- Dissect runtime sized field: Schema Definition
databento_marketdata_live_lsg_v0_2_0.schema_definition.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = databento_marketdata_live_lsg_v0_2_0.schema_definition.display(value, packet, parent, size)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.schema_definition, range, range:raw(), display)

  return offset + size, value
end

-----------------------------------------------------------------------
-- Schema Definition Length: The length of the schema definition; always 0

databento_marketdata_live_lsg_v0_2_0.schema_definition_length = {}

-- Size: Schema Definition Length
databento_marketdata_live_lsg_v0_2_0.schema_definition_length.size = 4

-- Parse: Schema Definition Length
databento_marketdata_live_lsg_v0_2_0.schema_definition_length.parse = TvbRange.le_uint

-- Display: Schema Definition Length
databento_marketdata_live_lsg_v0_2_0.schema_definition_length.display = function(value)
  return "Schema Definition Length: "..value
end

-- Dissect: Schema Definition Length
databento_marketdata_live_lsg_v0_2_0.schema_definition_length.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.schema_definition_length.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.schema_definition_length.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.schema_definition_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.schema_definition_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Second Reserved 1: Reserved, 1 byte

databento_marketdata_live_lsg_v0_2_0.second_reserved_1 = {}

-- Size: Second Reserved 1
databento_marketdata_live_lsg_v0_2_0.second_reserved_1.size = 1

-- Parse: Second Reserved 1
databento_marketdata_live_lsg_v0_2_0.second_reserved_1.parse = TvbRange.bytes

-- Display: Second Reserved 1
databento_marketdata_live_lsg_v0_2_0.second_reserved_1.display = function(value)
  return "Second Reserved 1: "..value
end

-- Dissect: Second Reserved 1
databento_marketdata_live_lsg_v0_2_0.second_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.second_reserved_1.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.second_reserved_1.parse(range):tohex(false, " ")
  local display = databento_marketdata_live_lsg_v0_2_0.second_reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.second_reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Second Reserved 2: Reserved, 2 bytes

databento_marketdata_live_lsg_v0_2_0.second_reserved_2 = {}

-- Size: Second Reserved 2
databento_marketdata_live_lsg_v0_2_0.second_reserved_2.size = 2

-- Parse: Second Reserved 2
databento_marketdata_live_lsg_v0_2_0.second_reserved_2.parse = TvbRange.bytes

-- Display: Second Reserved 2
databento_marketdata_live_lsg_v0_2_0.second_reserved_2.display = function(value)
  return "Second Reserved 2: "..value
end

-- Dissect: Second Reserved 2
databento_marketdata_live_lsg_v0_2_0.second_reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.second_reserved_2.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.second_reserved_2.parse(range):tohex(false, " ")
  local display = databento_marketdata_live_lsg_v0_2_0.second_reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.second_reserved_2, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Secsubtype: The secsubtype

databento_marketdata_live_lsg_v0_2_0.secsubtype = {}

-- Size: Secsubtype
databento_marketdata_live_lsg_v0_2_0.secsubtype.size = 6

-- Display: Secsubtype
databento_marketdata_live_lsg_v0_2_0.secsubtype.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Secsubtype: No Value"
  end

  return "Secsubtype: "..value
end

-- Dissect: Secsubtype
databento_marketdata_live_lsg_v0_2_0.secsubtype.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.secsubtype.size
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

  local display = databento_marketdata_live_lsg_v0_2_0.secsubtype.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.secsubtype, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Type: The security type

databento_marketdata_live_lsg_v0_2_0.security_type = {}

-- Size: Security Type
databento_marketdata_live_lsg_v0_2_0.security_type.size = 7

-- Display: Security Type
databento_marketdata_live_lsg_v0_2_0.security_type.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Type: No Value"
  end

  return "Security Type: "..value
end

-- Dissect: Security Type
databento_marketdata_live_lsg_v0_2_0.security_type.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.security_type.size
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

  local display = databento_marketdata_live_lsg_v0_2_0.security_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.security_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Update Action: Indicates if the instrument definition has been added, modified, or
-- deleted

databento_marketdata_live_lsg_v0_2_0.security_update_action = {}

-- Size: Security Update Action
databento_marketdata_live_lsg_v0_2_0.security_update_action.size = 1

-- Parse: Security Update Action
databento_marketdata_live_lsg_v0_2_0.security_update_action.parse = TvbRange.string

-- Display: Security Update Action
databento_marketdata_live_lsg_v0_2_0.security_update_action.labels = {
  ["A"] = "Security Update Action: Add (A)",
  ["D"] = "Security Update Action: Delete (D)",
  ["M"] = "Security Update Action: Modify (M)",
  ["~"] = "Security Update Action: Invalid (~)",
}

databento_marketdata_live_lsg_v0_2_0.security_update_action.display = function(value)
  return databento_marketdata_live_lsg_v0_2_0.security_update_action.labels[value] or "Security Update Action: Unknown("..value..")"
end

-- Dissect: Security Update Action
databento_marketdata_live_lsg_v0_2_0.security_update_action.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.security_update_action.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.security_update_action.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.security_update_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.security_update_action, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequence: The message sequence number assigned at the venue

databento_marketdata_live_lsg_v0_2_0.sequence = {}

-- Size: Sequence
databento_marketdata_live_lsg_v0_2_0.sequence.size = 4

-- Parse: Sequence
databento_marketdata_live_lsg_v0_2_0.sequence.parse = TvbRange.le_uint

-- Display: Sequence
databento_marketdata_live_lsg_v0_2_0.sequence.display = function(value)
  return "Sequence: "..value
end

-- Dissect: Sequence
databento_marketdata_live_lsg_v0_2_0.sequence.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.sequence.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.sequence.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.sequence, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Settl Currency: The settl currency

databento_marketdata_live_lsg_v0_2_0.settl_currency = {}

-- Size: Settl Currency
databento_marketdata_live_lsg_v0_2_0.settl_currency.size = 4

-- Display: Settl Currency
databento_marketdata_live_lsg_v0_2_0.settl_currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Settl Currency: No Value"
  end

  return "Settl Currency: "..value
end

-- Dissect: Settl Currency
databento_marketdata_live_lsg_v0_2_0.settl_currency.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.settl_currency.size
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

  local display = databento_marketdata_live_lsg_v0_2_0.settl_currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.settl_currency, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side: The side that initiates the event

databento_marketdata_live_lsg_v0_2_0.side = {}

-- Size: Side
databento_marketdata_live_lsg_v0_2_0.side.size = 1

-- Parse: Side
databento_marketdata_live_lsg_v0_2_0.side.parse = TvbRange.string

-- Display: Side
databento_marketdata_live_lsg_v0_2_0.side.labels = {
  ["A"] = "Side: Ask (A)",
  ["B"] = "Side: Bid (B)",
  ["N"] = "Side: None (N)",
}

databento_marketdata_live_lsg_v0_2_0.side.display = function(value)
  return databento_marketdata_live_lsg_v0_2_0.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
databento_marketdata_live_lsg_v0_2_0.side.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.side.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.side.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Significant Imbalance: Venue-specific character code; for Nasdaq, contains the raw Price
-- Variation Indicator

databento_marketdata_live_lsg_v0_2_0.significant_imbalance = {}

-- Size: Significant Imbalance
databento_marketdata_live_lsg_v0_2_0.significant_imbalance.size = 1

-- Parse: Significant Imbalance
databento_marketdata_live_lsg_v0_2_0.significant_imbalance.parse = TvbRange.string

-- Display: Significant Imbalance
databento_marketdata_live_lsg_v0_2_0.significant_imbalance.display = function(value)
  return "Significant Imbalance: "..value
end

-- Dissect: Significant Imbalance
databento_marketdata_live_lsg_v0_2_0.significant_imbalance.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.significant_imbalance.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.significant_imbalance.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.significant_imbalance.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.significant_imbalance, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Size: The order quantity

databento_marketdata_live_lsg_v0_2_0.size = {}

-- Size: Size
databento_marketdata_live_lsg_v0_2_0.size.size = 4

-- Parse: Size
databento_marketdata_live_lsg_v0_2_0.size.parse = TvbRange.le_uint

-- Display: Size
databento_marketdata_live_lsg_v0_2_0.size.display = function(value)
  return "Size: "..value
end

-- Dissect: Size
databento_marketdata_live_lsg_v0_2_0.size.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.size.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.size.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ssr Filling Price: Reserved for future use

databento_marketdata_live_lsg_v0_2_0.ssr_filling_price = {}

-- Size: Ssr Filling Price
databento_marketdata_live_lsg_v0_2_0.ssr_filling_price.size = 8

-- Parse: Ssr Filling Price
databento_marketdata_live_lsg_v0_2_0.ssr_filling_price.parse = TvbRange.le_int64

-- Display: Ssr Filling Price
databento_marketdata_live_lsg_v0_2_0.ssr_filling_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Ssr Filling Price: No Value"
  end

  return "Ssr Filling Price: "..value
end

-- Translate: Ssr Filling Price
databento_marketdata_live_lsg_v0_2_0.ssr_filling_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Ssr Filling Price
databento_marketdata_live_lsg_v0_2_0.ssr_filling_price.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.ssr_filling_price.size
  local range = buffer(offset, length)
  local raw = databento_marketdata_live_lsg_v0_2_0.ssr_filling_price.parse(range)
  local value = databento_marketdata_live_lsg_v0_2_0.ssr_filling_price.translate(raw)
  local display = databento_marketdata_live_lsg_v0_2_0.ssr_filling_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.ssr_filling_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Start: The start time of query range in UNIX epoch nanoseconds

databento_marketdata_live_lsg_v0_2_0.start = {}

-- Size: Start
databento_marketdata_live_lsg_v0_2_0.start.size = 8

-- Parse: Start
databento_marketdata_live_lsg_v0_2_0.start.parse = TvbRange.le_uint64

-- Dissect: Start
databento_marketdata_live_lsg_v0_2_0.start.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.start.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.start.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_databento_marketdata_live_lsg_v0_2_0.fields.start
  if databento_marketdata_live_lsg_v0_2_0.timestamp_format == 3 then field = omi_databento_marketdata_live_lsg_v0_2_0.fields.start_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Start Date: The UTC start date of the mapping interval, as a YYYYMMDD integer

databento_marketdata_live_lsg_v0_2_0.start_date = {}

-- Size: Start Date
databento_marketdata_live_lsg_v0_2_0.start_date.size = 4

-- Parse: Start Date
databento_marketdata_live_lsg_v0_2_0.start_date.parse = TvbRange.le_uint

-- Display: Start Date
databento_marketdata_live_lsg_v0_2_0.start_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Start Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Start Date
databento_marketdata_live_lsg_v0_2_0.start_date.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.start_date.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.start_date.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.start_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.start_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Start Ts: The start of the mapping interval expressed as the number of nanoseconds since the UNIX
-- epoch

databento_marketdata_live_lsg_v0_2_0.start_ts = {}

-- Size: Start Ts
databento_marketdata_live_lsg_v0_2_0.start_ts.size = 8

-- Parse: Start Ts
databento_marketdata_live_lsg_v0_2_0.start_ts.parse = TvbRange.le_uint64

-- Dissect: Start Ts
databento_marketdata_live_lsg_v0_2_0.start_ts.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.start_ts.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.start_ts.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_databento_marketdata_live_lsg_v0_2_0.fields.start_ts
  if databento_marketdata_live_lsg_v0_2_0.timestamp_format == 3 then field = omi_databento_marketdata_live_lsg_v0_2_0.fields.start_ts_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Start Ts: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stat Flags: Additional flags associated with certain stat types

databento_marketdata_live_lsg_v0_2_0.stat_flags = {}

-- Size: Stat Flags
databento_marketdata_live_lsg_v0_2_0.stat_flags.size = 1

-- Parse: Stat Flags
databento_marketdata_live_lsg_v0_2_0.stat_flags.parse = TvbRange.uint

-- Display: Stat Flags
databento_marketdata_live_lsg_v0_2_0.stat_flags.display = function(value)
  return "Stat Flags: "..value
end

-- Dissect: Stat Flags
databento_marketdata_live_lsg_v0_2_0.stat_flags.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.stat_flags.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.stat_flags.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.stat_flags.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.stat_flags, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stat Type: The type of statistic value contained in the message

databento_marketdata_live_lsg_v0_2_0.stat_type = {}

-- Size: Stat Type
databento_marketdata_live_lsg_v0_2_0.stat_type.size = 2

-- Parse: Stat Type
databento_marketdata_live_lsg_v0_2_0.stat_type.parse = TvbRange.le_uint

-- Display: Stat Type
databento_marketdata_live_lsg_v0_2_0.stat_type.labels = {
  [1] = "Stat Type: Opening Price (1)",
  [2] = "Stat Type: Indicative Opening Price (2)",
  [3] = "Stat Type: Settlement Price (3)",
  [4] = "Stat Type: Trading Session Low Price (4)",
  [5] = "Stat Type: Trading Session High Price (5)",
  [6] = "Stat Type: Cleared Volume (6)",
  [7] = "Stat Type: Lowest Offer (7)",
  [8] = "Stat Type: Highest Bid (8)",
  [9] = "Stat Type: Open Interest (9)",
  [10] = "Stat Type: Fixing Price (10)",
  [11] = "Stat Type: Close Price (11)",
  [12] = "Stat Type: Net Change (12)",
  [13] = "Stat Type: Vwap (13)",
  [14] = "Stat Type: Volatility (14)",
  [15] = "Stat Type: Delta (15)",
  [16] = "Stat Type: Uncrossing Price (16)",
  [17] = "Stat Type: Upper Price Limit (17)",
  [18] = "Stat Type: Lower Price Limit (18)",
  [19] = "Stat Type: Block Volume (19)",
  [20] = "Stat Type: Indicative Close Price (20)",
  [21] = "Stat Type: Mwcb Level1 (21)",
  [22] = "Stat Type: Mwcb Level2 (22)",
  [23] = "Stat Type: Mwcb Level3 (23)",
  [24] = "Stat Type: Auction Collar Reference Price (24)",
  [25] = "Stat Type: Auction Collar Upper Price (25)",
  [26] = "Stat Type: Auction Collar Lower Price (26)",
  [10001] = "Stat Type: Venue Specific Volume1 (10001)",
  [10002] = "Stat Type: Venue Specific Price1 (10002)",
}

databento_marketdata_live_lsg_v0_2_0.stat_type.display = function(value)
  return databento_marketdata_live_lsg_v0_2_0.stat_type.labels[value] or "Stat Type: Unknown("..value..")"
end

-- Dissect: Stat Type
databento_marketdata_live_lsg_v0_2_0.stat_type.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.stat_type.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.stat_type.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.stat_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.stat_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Status Action: The type of status change

databento_marketdata_live_lsg_v0_2_0.status_action = {}

-- Size: Status Action
databento_marketdata_live_lsg_v0_2_0.status_action.size = 2

-- Parse: Status Action
databento_marketdata_live_lsg_v0_2_0.status_action.parse = TvbRange.le_uint

-- Display: Status Action
databento_marketdata_live_lsg_v0_2_0.status_action.labels = {
  [0] = "Status Action: None (0)",
  [1] = "Status Action: Pre Open (1)",
  [2] = "Status Action: Pre Cross (2)",
  [3] = "Status Action: Quoting (3)",
  [4] = "Status Action: Cross (4)",
  [5] = "Status Action: Rotation (5)",
  [6] = "Status Action: New Price Indication (6)",
  [7] = "Status Action: Trading (7)",
  [8] = "Status Action: Halt (8)",
  [9] = "Status Action: Pause (9)",
  [10] = "Status Action: Suspend (10)",
  [11] = "Status Action: Pre Close (11)",
  [12] = "Status Action: Close (12)",
  [13] = "Status Action: Post Close (13)",
  [14] = "Status Action: Ssr Change (14)",
  [15] = "Status Action: Not Available For Trading (15)",
}

databento_marketdata_live_lsg_v0_2_0.status_action.display = function(value)
  return databento_marketdata_live_lsg_v0_2_0.status_action.labels[value] or "Status Action: Unknown("..value..")"
end

-- Dissect: Status Action
databento_marketdata_live_lsg_v0_2_0.status_action.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.status_action.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.status_action.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.status_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.status_action, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Status Reason: Additional details about the cause of the status change

databento_marketdata_live_lsg_v0_2_0.status_reason = {}

-- Size: Status Reason
databento_marketdata_live_lsg_v0_2_0.status_reason.size = 2

-- Parse: Status Reason
databento_marketdata_live_lsg_v0_2_0.status_reason.parse = TvbRange.le_uint

-- Display: Status Reason
databento_marketdata_live_lsg_v0_2_0.status_reason.labels = {
  [0] = "Status Reason: None (0)",
  [1] = "Status Reason: Scheduled (1)",
  [2] = "Status Reason: Surveillance Intervention (2)",
  [3] = "Status Reason: Market Event (3)",
  [4] = "Status Reason: Instrument Activation (4)",
  [5] = "Status Reason: Instrument Expiration (5)",
  [6] = "Status Reason: Recovery In Process (6)",
  [10] = "Status Reason: Regulatory (10)",
  [11] = "Status Reason: Administrative (11)",
  [12] = "Status Reason: Non Compliance (12)",
  [13] = "Status Reason: Filings Not Current (13)",
  [14] = "Status Reason: Sec Trading Suspension (14)",
  [15] = "Status Reason: New Issue (15)",
  [16] = "Status Reason: Issue Available (16)",
  [17] = "Status Reason: Issues Reviewed (17)",
  [18] = "Status Reason: Filing Reqs Satisfied (18)",
  [30] = "Status Reason: News Pending (30)",
  [31] = "Status Reason: News Released (31)",
  [32] = "Status Reason: News And Resumption Times (32)",
  [33] = "Status Reason: News Not Forthcoming (33)",
  [40] = "Status Reason: Order Imbalance (40)",
  [50] = "Status Reason: Luld Pause (50)",
  [60] = "Status Reason: Operational (60)",
  [70] = "Status Reason: Additional Information Requested (70)",
  [80] = "Status Reason: Merger Effective (80)",
  [90] = "Status Reason: Etf (90)",
  [100] = "Status Reason: Corporate Action (100)",
  [110] = "Status Reason: New Security Offering (110)",
  [120] = "Status Reason: Market Wide Halt Level1 (120)",
  [121] = "Status Reason: Market Wide Halt Level2 (121)",
  [122] = "Status Reason: Market Wide Halt Level3 (122)",
  [123] = "Status Reason: Market Wide Halt Carryover (123)",
  [124] = "Status Reason: Market Wide Halt Resumption (124)",
  [130] = "Status Reason: Quotation Not Available (130)",
}

databento_marketdata_live_lsg_v0_2_0.status_reason.display = function(value)
  return databento_marketdata_live_lsg_v0_2_0.status_reason.labels[value] or "Status Reason: Unknown("..value..")"
end

-- Dissect: Status Reason
databento_marketdata_live_lsg_v0_2_0.status_reason.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.status_reason.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.status_reason.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.status_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.status_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Strike Price: The strike price, where every 1 unit corresponds to 1e-9

databento_marketdata_live_lsg_v0_2_0.strike_price = {}

-- Size: Strike Price
databento_marketdata_live_lsg_v0_2_0.strike_price.size = 8

-- Parse: Strike Price
databento_marketdata_live_lsg_v0_2_0.strike_price.parse = TvbRange.le_int64

-- Display: Strike Price
databento_marketdata_live_lsg_v0_2_0.strike_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Strike Price: No Value"
  end

  return "Strike Price: "..value
end

-- Translate: Strike Price
databento_marketdata_live_lsg_v0_2_0.strike_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Strike Price
databento_marketdata_live_lsg_v0_2_0.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.strike_price.size
  local range = buffer(offset, length)
  local raw = databento_marketdata_live_lsg_v0_2_0.strike_price.parse(range)
  local value = databento_marketdata_live_lsg_v0_2_0.strike_price.translate(raw)
  local display = databento_marketdata_live_lsg_v0_2_0.strike_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.strike_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Strike Price Currency: The strike price currency

databento_marketdata_live_lsg_v0_2_0.strike_price_currency = {}

-- Size: Strike Price Currency
databento_marketdata_live_lsg_v0_2_0.strike_price_currency.size = 4

-- Display: Strike Price Currency
databento_marketdata_live_lsg_v0_2_0.strike_price_currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Strike Price Currency: No Value"
  end

  return "Strike Price Currency: "..value
end

-- Dissect: Strike Price Currency
databento_marketdata_live_lsg_v0_2_0.strike_price_currency.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.strike_price_currency.size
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

  local display = databento_marketdata_live_lsg_v0_2_0.strike_price_currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.strike_price_currency, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stype In: The input symbology type

databento_marketdata_live_lsg_v0_2_0.stype_in = {}

-- Size: Stype In
databento_marketdata_live_lsg_v0_2_0.stype_in.size = 1

-- Parse: Stype In
databento_marketdata_live_lsg_v0_2_0.stype_in.parse = TvbRange.uint

-- Display: Stype In
databento_marketdata_live_lsg_v0_2_0.stype_in.display = function(value)
  if value == 0 then
    return "Stype In: Instrument Id (0)"
  end
  if value == 1 then
    return "Stype In: Raw Symbol (1)"
  end
  if value == 2 then
    return "Stype In: Smart (2)"
  end
  if value == 3 then
    return "Stype In: Continuous (3)"
  end
  if value == 4 then
    return "Stype In: Parent (4)"
  end
  if value == 5 then
    return "Stype In: Nasdaq Symbol (5)"
  end
  if value == 6 then
    return "Stype In: Cms Symbol (6)"
  end
  if value == 7 then
    return "Stype In: Isin (7)"
  end
  if value == 8 then
    return "Stype In: Us Code (8)"
  end
  if value == 9 then
    return "Stype In: Bbg Comp Id (9)"
  end
  if value == 10 then
    return "Stype In: Bbg Comp Ticker (10)"
  end
  if value == 11 then
    return "Stype In: Figi (11)"
  end
  if value == 12 then
    return "Stype In: Figi Ticker (12)"
  end
  if value == 13 then
    return "Stype In: Listing Id (13)"
  end
  if value == 14 then
    return "Stype In: Issuer Id (14)"
  end
  if value == 15 then
    return "Stype In: Security Id (15)"
  end
  if value == 255 then
    return "Stype In: No Value"
  end

  return "Stype In: Unknown("..value..")"
end

-- Dissect: Stype In
databento_marketdata_live_lsg_v0_2_0.stype_in.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.stype_in.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.stype_in.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.stype_in.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.stype_in, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stype In Symbol: The input symbol

databento_marketdata_live_lsg_v0_2_0.stype_in_symbol = {}

-- Size: Stype In Symbol
databento_marketdata_live_lsg_v0_2_0.stype_in_symbol.size = 71

-- Display: Stype In Symbol
databento_marketdata_live_lsg_v0_2_0.stype_in_symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Stype In Symbol: No Value"
  end

  return "Stype In Symbol: "..value
end

-- Dissect: Stype In Symbol
databento_marketdata_live_lsg_v0_2_0.stype_in_symbol.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.stype_in_symbol.size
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

  local display = databento_marketdata_live_lsg_v0_2_0.stype_in_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.stype_in_symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stype Out: The output symbology type

databento_marketdata_live_lsg_v0_2_0.stype_out = {}

-- Size: Stype Out
databento_marketdata_live_lsg_v0_2_0.stype_out.size = 1

-- Parse: Stype Out
databento_marketdata_live_lsg_v0_2_0.stype_out.parse = TvbRange.uint

-- Display: Stype Out
databento_marketdata_live_lsg_v0_2_0.stype_out.labels = {
  [0] = "Stype Out: Instrument Id (0)",
  [1] = "Stype Out: Raw Symbol (1)",
  [2] = "Stype Out: Smart (2)",
  [3] = "Stype Out: Continuous (3)",
  [4] = "Stype Out: Parent (4)",
  [5] = "Stype Out: Nasdaq Symbol (5)",
  [6] = "Stype Out: Cms Symbol (6)",
  [7] = "Stype Out: Isin (7)",
  [8] = "Stype Out: Us Code (8)",
  [9] = "Stype Out: Bbg Comp Id (9)",
  [10] = "Stype Out: Bbg Comp Ticker (10)",
  [11] = "Stype Out: Figi (11)",
  [12] = "Stype Out: Figi Ticker (12)",
  [13] = "Stype Out: Listing Id (13)",
  [14] = "Stype Out: Issuer Id (14)",
  [15] = "Stype Out: Security Id (15)",
}

databento_marketdata_live_lsg_v0_2_0.stype_out.display = function(value)
  return databento_marketdata_live_lsg_v0_2_0.stype_out.labels[value] or "Stype Out: Unknown("..value..")"
end

-- Dissect: Stype Out
databento_marketdata_live_lsg_v0_2_0.stype_out.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.stype_out.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.stype_out.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.stype_out.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.stype_out, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stype Out Symbol: The output symbol

databento_marketdata_live_lsg_v0_2_0.stype_out_symbol = {}

-- Size: Stype Out Symbol
databento_marketdata_live_lsg_v0_2_0.stype_out_symbol.size = 71

-- Display: Stype Out Symbol
databento_marketdata_live_lsg_v0_2_0.stype_out_symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Stype Out Symbol: No Value"
  end

  return "Stype Out Symbol: "..value
end

-- Dissect: Stype Out Symbol
databento_marketdata_live_lsg_v0_2_0.stype_out_symbol.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.stype_out_symbol.size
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

  local display = databento_marketdata_live_lsg_v0_2_0.stype_out_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.stype_out_symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sub Fraction: The sub fraction

databento_marketdata_live_lsg_v0_2_0.sub_fraction = {}

-- Size: Sub Fraction
databento_marketdata_live_lsg_v0_2_0.sub_fraction.size = 1

-- Parse: Sub Fraction
databento_marketdata_live_lsg_v0_2_0.sub_fraction.parse = TvbRange.uint

-- Display: Sub Fraction
databento_marketdata_live_lsg_v0_2_0.sub_fraction.display = function(value)
  return "Sub Fraction: "..value
end

-- Dissect: Sub Fraction
databento_marketdata_live_lsg_v0_2_0.sub_fraction.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.sub_fraction.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.sub_fraction.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.sub_fraction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.sub_fraction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol: One of the query input symbols

databento_marketdata_live_lsg_v0_2_0.symbol = {}

-- Size: Symbol
databento_marketdata_live_lsg_v0_2_0.symbol.size = 71

-- Display: Symbol
databento_marketdata_live_lsg_v0_2_0.symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol: No Value"
  end

  return "Symbol: "..value
end

-- Dissect: Symbol
databento_marketdata_live_lsg_v0_2_0.symbol.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.symbol.size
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

  local display = databento_marketdata_live_lsg_v0_2_0.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol Cstr Len: The number of bytes in fixed-length symbol strings, including a null terminator
-- byte; 71 in version 3

databento_marketdata_live_lsg_v0_2_0.symbol_cstr_len = {}

-- Size: Symbol Cstr Len
databento_marketdata_live_lsg_v0_2_0.symbol_cstr_len.size = 2

-- Parse: Symbol Cstr Len
databento_marketdata_live_lsg_v0_2_0.symbol_cstr_len.parse = TvbRange.le_uint

-- Display: Symbol Cstr Len
databento_marketdata_live_lsg_v0_2_0.symbol_cstr_len.display = function(value)
  return "Symbol Cstr Len: "..value
end

-- Dissect: Symbol Cstr Len
databento_marketdata_live_lsg_v0_2_0.symbol_cstr_len.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.symbol_cstr_len.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.symbol_cstr_len.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.symbol_cstr_len.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.symbol_cstr_len, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbols Count: The number of query input symbols

databento_marketdata_live_lsg_v0_2_0.symbols_count = {}

-- Size: Symbols Count
databento_marketdata_live_lsg_v0_2_0.symbols_count.size = 4

-- Parse: Symbols Count
databento_marketdata_live_lsg_v0_2_0.symbols_count.parse = TvbRange.le_uint

-- Display: Symbols Count
databento_marketdata_live_lsg_v0_2_0.symbols_count.display = function(value)
  return "Symbols Count: "..value
end

-- Dissect: Symbols Count
databento_marketdata_live_lsg_v0_2_0.symbols_count.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.symbols_count.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.symbols_count.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.symbols_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.symbols_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- System Code: Type of system message

databento_marketdata_live_lsg_v0_2_0.system_code = {}

-- Size: System Code
databento_marketdata_live_lsg_v0_2_0.system_code.size = 1

-- Parse: System Code
databento_marketdata_live_lsg_v0_2_0.system_code.parse = TvbRange.uint

-- Display: System Code
databento_marketdata_live_lsg_v0_2_0.system_code.labels = {
  [0] = "System Code: Heartbeat (0)",
  [1] = "System Code: Subscription Ack (1)",
  [2] = "System Code: Slow Reader Warning (2)",
  [3] = "System Code: Replay Completed (3)",
  [4] = "System Code: End Of Interval (4)",
  [5] = "System Code: Unsubscribe Ack (5)",
  [255] = "System Code: Unset (255)",
}

databento_marketdata_live_lsg_v0_2_0.system_code.display = function(value)
  return databento_marketdata_live_lsg_v0_2_0.system_code.labels[value] or "System Code: Unknown("..value..")"
end

-- Dissect: System Code
databento_marketdata_live_lsg_v0_2_0.system_code.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.system_code.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.system_code.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.system_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.system_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Tick Rule: The tick rule

databento_marketdata_live_lsg_v0_2_0.tick_rule = {}

-- Size: Tick Rule
databento_marketdata_live_lsg_v0_2_0.tick_rule.size = 1

-- Parse: Tick Rule
databento_marketdata_live_lsg_v0_2_0.tick_rule.parse = TvbRange.uint

-- Display: Tick Rule
databento_marketdata_live_lsg_v0_2_0.tick_rule.display = function(value)
  return "Tick Rule: "..value
end

-- Dissect: Tick Rule
databento_marketdata_live_lsg_v0_2_0.tick_rule.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.tick_rule.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.tick_rule.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.tick_rule.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.tick_rule, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Imbalance Qty: The quantity of shares that are not paired at ref_price

databento_marketdata_live_lsg_v0_2_0.total_imbalance_qty = {}

-- Size: Total Imbalance Qty
databento_marketdata_live_lsg_v0_2_0.total_imbalance_qty.size = 4

-- Parse: Total Imbalance Qty
databento_marketdata_live_lsg_v0_2_0.total_imbalance_qty.parse = TvbRange.le_uint

-- Display: Total Imbalance Qty
databento_marketdata_live_lsg_v0_2_0.total_imbalance_qty.display = function(value)
  return "Total Imbalance Qty: "..value
end

-- Dissect: Total Imbalance Qty
databento_marketdata_live_lsg_v0_2_0.total_imbalance_qty.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.total_imbalance_qty.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.total_imbalance_qty.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.total_imbalance_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.total_imbalance_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Event: Further information about a status update

databento_marketdata_live_lsg_v0_2_0.trading_event = {}

-- Size: Trading Event
databento_marketdata_live_lsg_v0_2_0.trading_event.size = 2

-- Parse: Trading Event
databento_marketdata_live_lsg_v0_2_0.trading_event.parse = TvbRange.le_uint

-- Display: Trading Event
databento_marketdata_live_lsg_v0_2_0.trading_event.labels = {
  [0] = "Trading Event: None (0)",
  [1] = "Trading Event: No Cancel (1)",
  [2] = "Trading Event: Change Trading Session (2)",
  [3] = "Trading Event: Implied Matching On (3)",
  [4] = "Trading Event: Implied Matching Off (4)",
}

databento_marketdata_live_lsg_v0_2_0.trading_event.display = function(value)
  return databento_marketdata_live_lsg_v0_2_0.trading_event.labels[value] or "Trading Event: Unknown("..value..")"
end

-- Dissect: Trading Event
databento_marketdata_live_lsg_v0_2_0.trading_event.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.trading_event.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.trading_event.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.trading_event.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.trading_event, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ts Event: The matching-engine-received timestamp expressed as the number of nanoseconds since the
-- UNIX epoch

databento_marketdata_live_lsg_v0_2_0.ts_event = {}

-- Size: Ts Event
databento_marketdata_live_lsg_v0_2_0.ts_event.size = 8

-- Parse: Ts Event
databento_marketdata_live_lsg_v0_2_0.ts_event.parse = TvbRange.le_uint64

-- Dissect: Ts Event
databento_marketdata_live_lsg_v0_2_0.ts_event.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.ts_event.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.ts_event.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_databento_marketdata_live_lsg_v0_2_0.fields.ts_event
  if databento_marketdata_live_lsg_v0_2_0.timestamp_format == 3 then field = omi_databento_marketdata_live_lsg_v0_2_0.fields.ts_event_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Ts Event: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ts In Delta: The matching-engine-sending timestamp expressed as the number of nanoseconds before
-- ts_recv

databento_marketdata_live_lsg_v0_2_0.ts_in_delta = {}

-- Size: Ts In Delta
databento_marketdata_live_lsg_v0_2_0.ts_in_delta.size = 4

-- Parse: Ts In Delta
databento_marketdata_live_lsg_v0_2_0.ts_in_delta.parse = TvbRange.le_int

-- Display: Ts In Delta
databento_marketdata_live_lsg_v0_2_0.ts_in_delta.display = function(value)
  return "Ts In Delta: "..value
end

-- Dissect: Ts In Delta
databento_marketdata_live_lsg_v0_2_0.ts_in_delta.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.ts_in_delta.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.ts_in_delta.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.ts_in_delta.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.ts_in_delta, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ts Out: Whether every record carries a ts_out trailer, the live gateway send timestamp

databento_marketdata_live_lsg_v0_2_0.ts_out = {}

-- Size: Ts Out
databento_marketdata_live_lsg_v0_2_0.ts_out.size = 1

-- Parse: Ts Out
databento_marketdata_live_lsg_v0_2_0.ts_out.parse = TvbRange.uint

-- Store: Ts Out
databento_marketdata_live_lsg_v0_2_0.ts_out.current = nil

-- Generated: Ts Out
databento_marketdata_live_lsg_v0_2_0.ts_out.generated = function(value, range, packet, parent)
  local display = databento_marketdata_live_lsg_v0_2_0.ts_out.display(value)
  local ts_out = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.ts_out, range, value, display)
  tree.set_generated(ts_out)
end

-- Display: Ts Out
databento_marketdata_live_lsg_v0_2_0.ts_out.labels = {
  [0] = "Ts Out: No (0)",
  [1] = "Ts Out: Yes (1)",
}

databento_marketdata_live_lsg_v0_2_0.ts_out.display = function(value)
  return databento_marketdata_live_lsg_v0_2_0.ts_out.labels[value] or "Ts Out: Unknown("..value..")"
end

-- Dissect: Ts Out
databento_marketdata_live_lsg_v0_2_0.ts_out.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.ts_out.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.ts_out.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.ts_out.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.ts_out, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ts Out Time: The live gateway send timestamp, present on every record when the metadata ts_out
-- flag is set

databento_marketdata_live_lsg_v0_2_0.ts_out_time = {}

-- Size: Ts Out Time
databento_marketdata_live_lsg_v0_2_0.ts_out_time.size = 8

-- Parse: Ts Out Time
databento_marketdata_live_lsg_v0_2_0.ts_out_time.parse = TvbRange.le_uint64

-- Dissect: Ts Out Time
databento_marketdata_live_lsg_v0_2_0.ts_out_time.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.ts_out_time.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.ts_out_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_databento_marketdata_live_lsg_v0_2_0.fields.ts_out_time
  if databento_marketdata_live_lsg_v0_2_0.timestamp_format == 3 then field = omi_databento_marketdata_live_lsg_v0_2_0.fields.ts_out_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ts Recv: The capture-server-received timestamp expressed as the number of nanoseconds since the
-- UNIX epoch

databento_marketdata_live_lsg_v0_2_0.ts_recv = {}

-- Size: Ts Recv
databento_marketdata_live_lsg_v0_2_0.ts_recv.size = 8

-- Parse: Ts Recv
databento_marketdata_live_lsg_v0_2_0.ts_recv.parse = TvbRange.le_uint64

-- Dissect: Ts Recv
databento_marketdata_live_lsg_v0_2_0.ts_recv.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.ts_recv.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.ts_recv.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_databento_marketdata_live_lsg_v0_2_0.fields.ts_recv
  if databento_marketdata_live_lsg_v0_2_0.timestamp_format == 3 then field = omi_databento_marketdata_live_lsg_v0_2_0.fields.ts_recv_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Ts Recv: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ts Ref: The reference timestamp of the statistic value expressed as the number of nanoseconds
-- since the UNIX epoch

databento_marketdata_live_lsg_v0_2_0.ts_ref = {}

-- Size: Ts Ref
databento_marketdata_live_lsg_v0_2_0.ts_ref.size = 8

-- Parse: Ts Ref
databento_marketdata_live_lsg_v0_2_0.ts_ref.parse = TvbRange.le_uint64

-- Dissect: Ts Ref
databento_marketdata_live_lsg_v0_2_0.ts_ref.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.ts_ref.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.ts_ref.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_databento_marketdata_live_lsg_v0_2_0.fields.ts_ref
  if databento_marketdata_live_lsg_v0_2_0.timestamp_format == 3 then field = omi_databento_marketdata_live_lsg_v0_2_0.fields.ts_ref_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Ts Ref: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying: The underlying

databento_marketdata_live_lsg_v0_2_0.underlying = {}

-- Size: Underlying
databento_marketdata_live_lsg_v0_2_0.underlying.size = 21

-- Display: Underlying
databento_marketdata_live_lsg_v0_2_0.underlying.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying: No Value"
  end

  return "Underlying: "..value
end

-- Dissect: Underlying
databento_marketdata_live_lsg_v0_2_0.underlying.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.underlying.size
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

  local display = databento_marketdata_live_lsg_v0_2_0.underlying.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.underlying, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Id: The underlying id

databento_marketdata_live_lsg_v0_2_0.underlying_id = {}

-- Size: Underlying Id
databento_marketdata_live_lsg_v0_2_0.underlying_id.size = 4

-- Parse: Underlying Id
databento_marketdata_live_lsg_v0_2_0.underlying_id.parse = TvbRange.le_uint

-- Display: Underlying Id
databento_marketdata_live_lsg_v0_2_0.underlying_id.display = function(value)
  return "Underlying Id: "..value
end

-- Dissect: Underlying Id
databento_marketdata_live_lsg_v0_2_0.underlying_id.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.underlying_id.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.underlying_id.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.underlying_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.underlying_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Product: The underlying product

databento_marketdata_live_lsg_v0_2_0.underlying_product = {}

-- Size: Underlying Product
databento_marketdata_live_lsg_v0_2_0.underlying_product.size = 1

-- Parse: Underlying Product
databento_marketdata_live_lsg_v0_2_0.underlying_product.parse = TvbRange.uint

-- Display: Underlying Product
databento_marketdata_live_lsg_v0_2_0.underlying_product.display = function(value)
  return "Underlying Product: "..value
end

-- Dissect: Underlying Product
databento_marketdata_live_lsg_v0_2_0.underlying_product.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.underlying_product.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.underlying_product.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.underlying_product.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.underlying_product, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Unit Of Measure: The unit of measure

databento_marketdata_live_lsg_v0_2_0.unit_of_measure = {}

-- Size: Unit Of Measure
databento_marketdata_live_lsg_v0_2_0.unit_of_measure.size = 31

-- Display: Unit Of Measure
databento_marketdata_live_lsg_v0_2_0.unit_of_measure.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Unit Of Measure: No Value"
  end

  return "Unit Of Measure: "..value
end

-- Dissect: Unit Of Measure
databento_marketdata_live_lsg_v0_2_0.unit_of_measure.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.unit_of_measure.size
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

  local display = databento_marketdata_live_lsg_v0_2_0.unit_of_measure.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.unit_of_measure, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Unit Of Measure Qty: The unit of measure qty, where every 1 unit corresponds to 1e-9

databento_marketdata_live_lsg_v0_2_0.unit_of_measure_qty = {}

-- Size: Unit Of Measure Qty
databento_marketdata_live_lsg_v0_2_0.unit_of_measure_qty.size = 8

-- Parse: Unit Of Measure Qty
databento_marketdata_live_lsg_v0_2_0.unit_of_measure_qty.parse = TvbRange.le_int64

-- Display: Unit Of Measure Qty
databento_marketdata_live_lsg_v0_2_0.unit_of_measure_qty.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Unit Of Measure Qty: No Value"
  end

  return "Unit Of Measure Qty: "..value
end

-- Translate: Unit Of Measure Qty
databento_marketdata_live_lsg_v0_2_0.unit_of_measure_qty.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Unit Of Measure Qty
databento_marketdata_live_lsg_v0_2_0.unit_of_measure_qty.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.unit_of_measure_qty.size
  local range = buffer(offset, length)
  local raw = databento_marketdata_live_lsg_v0_2_0.unit_of_measure_qty.parse(range)
  local value = databento_marketdata_live_lsg_v0_2_0.unit_of_measure_qty.translate(raw)
  local display = databento_marketdata_live_lsg_v0_2_0.unit_of_measure_qty.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.unit_of_measure_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Unpaired Qty: Reserved for future use

databento_marketdata_live_lsg_v0_2_0.unpaired_qty = {}

-- Size: Unpaired Qty
databento_marketdata_live_lsg_v0_2_0.unpaired_qty.size = 4

-- Parse: Unpaired Qty
databento_marketdata_live_lsg_v0_2_0.unpaired_qty.parse = TvbRange.le_uint

-- Display: Unpaired Qty
databento_marketdata_live_lsg_v0_2_0.unpaired_qty.display = function(value)
  return "Unpaired Qty: "..value
end

-- Dissect: Unpaired Qty
databento_marketdata_live_lsg_v0_2_0.unpaired_qty.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.unpaired_qty.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.unpaired_qty.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.unpaired_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.unpaired_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Unpaired Side: Reserved for future use

databento_marketdata_live_lsg_v0_2_0.unpaired_side = {}

-- Size: Unpaired Side
databento_marketdata_live_lsg_v0_2_0.unpaired_side.size = 1

-- Parse: Unpaired Side
databento_marketdata_live_lsg_v0_2_0.unpaired_side.parse = TvbRange.string

-- Display: Unpaired Side
databento_marketdata_live_lsg_v0_2_0.unpaired_side.labels = {
  ["A"] = "Unpaired Side: Ask (A)",
  ["B"] = "Unpaired Side: Bid (B)",
  ["N"] = "Unpaired Side: None (N)",
}

databento_marketdata_live_lsg_v0_2_0.unpaired_side.display = function(value)
  return databento_marketdata_live_lsg_v0_2_0.unpaired_side.labels[value] or "Unpaired Side: Unknown("..value..")"
end

-- Dissect: Unpaired Side
databento_marketdata_live_lsg_v0_2_0.unpaired_side.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.unpaired_side.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.unpaired_side.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.unpaired_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.unpaired_side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Update Action: Indicates if the statistic is newly added or deleted

databento_marketdata_live_lsg_v0_2_0.update_action = {}

-- Size: Update Action
databento_marketdata_live_lsg_v0_2_0.update_action.size = 1

-- Parse: Update Action
databento_marketdata_live_lsg_v0_2_0.update_action.parse = TvbRange.uint

-- Display: Update Action
databento_marketdata_live_lsg_v0_2_0.update_action.labels = {
  [1] = "Update Action: New (1)",
  [2] = "Update Action: Delete (2)",
}

databento_marketdata_live_lsg_v0_2_0.update_action.display = function(value)
  return databento_marketdata_live_lsg_v0_2_0.update_action.labels[value] or "Update Action: Unknown("..value..")"
end

-- Dissect: Update Action
databento_marketdata_live_lsg_v0_2_0.update_action.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.update_action.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.update_action.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.update_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.update_action, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Upper Collar: Reserved for future use

databento_marketdata_live_lsg_v0_2_0.upper_collar = {}

-- Size: Upper Collar
databento_marketdata_live_lsg_v0_2_0.upper_collar.size = 8

-- Parse: Upper Collar
databento_marketdata_live_lsg_v0_2_0.upper_collar.parse = TvbRange.le_int64

-- Display: Upper Collar
databento_marketdata_live_lsg_v0_2_0.upper_collar.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Upper Collar: No Value"
  end

  return "Upper Collar: "..value
end

-- Translate: Upper Collar
databento_marketdata_live_lsg_v0_2_0.upper_collar.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Upper Collar
databento_marketdata_live_lsg_v0_2_0.upper_collar.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.upper_collar.size
  local range = buffer(offset, length)
  local raw = databento_marketdata_live_lsg_v0_2_0.upper_collar.parse(range)
  local value = databento_marketdata_live_lsg_v0_2_0.upper_collar.translate(raw)
  local display = databento_marketdata_live_lsg_v0_2_0.upper_collar.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.upper_collar, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- User Defined Instrument: Indicates if the instrument is user defined

databento_marketdata_live_lsg_v0_2_0.user_defined_instrument = {}

-- Size: User Defined Instrument
databento_marketdata_live_lsg_v0_2_0.user_defined_instrument.size = 1

-- Parse: User Defined Instrument
databento_marketdata_live_lsg_v0_2_0.user_defined_instrument.parse = TvbRange.string

-- Display: User Defined Instrument
databento_marketdata_live_lsg_v0_2_0.user_defined_instrument.labels = {
  ["N"] = "User Defined Instrument: No (N)",
  ["Y"] = "User Defined Instrument: Yes (Y)",
}

databento_marketdata_live_lsg_v0_2_0.user_defined_instrument.display = function(value)
  return databento_marketdata_live_lsg_v0_2_0.user_defined_instrument.labels[value] or "User Defined Instrument: Unknown("..value..")"
end

-- Dissect: User Defined Instrument
databento_marketdata_live_lsg_v0_2_0.user_defined_instrument.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.user_defined_instrument.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.user_defined_instrument.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.user_defined_instrument.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.user_defined_instrument, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Version: The DBN schema version number

databento_marketdata_live_lsg_v0_2_0.version = {}

-- Size: Version
databento_marketdata_live_lsg_v0_2_0.version.size = 1

-- Parse: Version
databento_marketdata_live_lsg_v0_2_0.version.parse = TvbRange.uint

-- Display: Version
databento_marketdata_live_lsg_v0_2_0.version.display = function(value)
  if value == 3 then
    return "Version: Version 3 (3)"
  end

  return "Version: Unknown("..value..")"
end

-- Dissect: Version
databento_marketdata_live_lsg_v0_2_0.version.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.version.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.version.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.version, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Volume: The total volume traded during the aggregation period

databento_marketdata_live_lsg_v0_2_0.volume = {}

-- Size: Volume
databento_marketdata_live_lsg_v0_2_0.volume.size = 8

-- Parse: Volume
databento_marketdata_live_lsg_v0_2_0.volume.parse = TvbRange.le_uint64

-- Display: Volume
databento_marketdata_live_lsg_v0_2_0.volume.display = function(value)
  return "Volume: "..value
end

-- Dissect: Volume
databento_marketdata_live_lsg_v0_2_0.volume.dissect = function(buffer, offset, packet, parent)
  local length = databento_marketdata_live_lsg_v0_2_0.volume.size
  local range = buffer(offset, length)
  local value = databento_marketdata_live_lsg_v0_2_0.volume.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.volume, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Databento MarketData Live Lsg 0.2.0
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Control Message: A control message: key=value fields separated by |, ending on a newline

databento_marketdata_live_lsg_v0_2_0.control_message = {}

-- Display: Control Message
databento_marketdata_live_lsg_v0_2_0.control_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Control Message
databento_marketdata_live_lsg_v0_2_0.control_message.fields = function(buffer, offset, packet, parent, size_of_control_message)
  local index = offset

  -- Control Fields: 0 Byte Ascii String
  index, control_fields = databento_marketdata_live_lsg_v0_2_0.control_fields.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Control Message
databento_marketdata_live_lsg_v0_2_0.control_message.dissect = function(buffer, offset, packet, parent, size_of_control_message)
  local index = offset + size_of_control_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.control_message, buffer(offset, 0))
    local decoded, failure = pcall(databento_marketdata_live_lsg_v0_2_0.control_message.fields, bounded, offset, packet, parent, size_of_control_message)
    if not decoded then
      undecoded(failure, parent, omi_databento_marketdata_live_lsg_v0_2_0.experts.undecoded, "Control Message does not decode within its "..size_of_control_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_databento_marketdata_live_lsg_v0_2_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Control Message reads "..(failure - offset).." of its "..size_of_control_message.." bytes")
    end
    tree.set_len(parent, size_of_control_message)
    local display = databento_marketdata_live_lsg_v0_2_0.control_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(databento_marketdata_live_lsg_v0_2_0.control_message.fields, bounded, offset, packet, parent, size_of_control_message)
    if not decoded then
      undecoded(failure, parent, omi_databento_marketdata_live_lsg_v0_2_0.experts.undecoded, "Control Message does not decode within its "..size_of_control_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_databento_marketdata_live_lsg_v0_2_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Control Message reads "..(failure - offset).." of its "..size_of_control_message.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Control Message
local control_message_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- A message runs to the first terminator byte: scan for it
  local terminator = 10
  local current = 0
  while current < remaining and buffer(index + current, 1):uint() ~= terminator do
    current = current + 1
  end

  -- The terminator is not in the bytes available yet: ask for one more segment
  if current >= remaining then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- The message includes the terminator byte it ends on
  current = current + 1

  return remaining, current
end

-----------------------------------------------------------------------
-- Client Stream: The client's control messages: authentication, subscriptions and the session start

databento_marketdata_live_lsg_v0_2_0.client_stream = {}

-- Verify required size of Tcp packet
databento_marketdata_live_lsg_v0_2_0.client_stream.requiredsize = function(buffer)
  return buffer:len() >= 1
end

-- Dissect Client Stream
databento_marketdata_live_lsg_v0_2_0.client_stream.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Control Message
  local end_of_payload = buffer:len()

  -- Control Message: Struct of 1 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_control_message = control_message_bytes_remaining(buffer, index, end_of_payload)

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_control_message):tvb()
      index = databento_marketdata_live_lsg_v0_2_0.control_message.dissect(frame, index, packet, parent, size_of_control_message)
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
-- Bid Ask Pair: A level

databento_marketdata_live_lsg_v0_2_0.bid_ask_pair = {}

-- Size: Bid Ask Pair
databento_marketdata_live_lsg_v0_2_0.bid_ask_pair.size =
  databento_marketdata_live_lsg_v0_2_0.bid_px.size + 
  databento_marketdata_live_lsg_v0_2_0.ask_px.size + 
  databento_marketdata_live_lsg_v0_2_0.bid_sz.size + 
  databento_marketdata_live_lsg_v0_2_0.ask_sz.size + 
  databento_marketdata_live_lsg_v0_2_0.bid_ct.size + 
  databento_marketdata_live_lsg_v0_2_0.ask_ct.size

-- Display: Bid Ask Pair
databento_marketdata_live_lsg_v0_2_0.bid_ask_pair.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bid Ask Pair
databento_marketdata_live_lsg_v0_2_0.bid_ask_pair.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Bid Px: i64
  index, bid_px = databento_marketdata_live_lsg_v0_2_0.bid_px.dissect(buffer, index, packet, parent)

  -- Ask Px: i64
  index, ask_px = databento_marketdata_live_lsg_v0_2_0.ask_px.dissect(buffer, index, packet, parent)

  -- Bid Sz: u32
  index, bid_sz = databento_marketdata_live_lsg_v0_2_0.bid_sz.dissect(buffer, index, packet, parent)

  -- Ask Sz: u32
  index, ask_sz = databento_marketdata_live_lsg_v0_2_0.ask_sz.dissect(buffer, index, packet, parent)

  -- Bid Ct: u32
  index, bid_ct = databento_marketdata_live_lsg_v0_2_0.bid_ct.dissect(buffer, index, packet, parent)

  -- Ask Ct: u32
  index, ask_ct = databento_marketdata_live_lsg_v0_2_0.ask_ct.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Bid Ask Pair
databento_marketdata_live_lsg_v0_2_0.bid_ask_pair.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.bid_ask_pair, buffer(offset, 0))
    local index = databento_marketdata_live_lsg_v0_2_0.bid_ask_pair.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = databento_marketdata_live_lsg_v0_2_0.bid_ask_pair.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return databento_marketdata_live_lsg_v0_2_0.bid_ask_pair.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Flags: A bit field indicating event end, message characteristics, and data quality; declared
-- least significant bit first

databento_marketdata_live_lsg_v0_2_0.flags = {}

-- Size: Flags
databento_marketdata_live_lsg_v0_2_0.flags.size = 1

-- Parse: Flags
databento_marketdata_live_lsg_v0_2_0.flags.parse = TvbRange.le_uint

-- Display: Flags
databento_marketdata_live_lsg_v0_2_0.flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Publisher Specific flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Publisher Specific"
  end
  -- Is Maybe Bad Book flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Maybe Bad Book"
  end
  -- Is Bad Ts Recv flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Bad Ts Recv"
  end
  -- Is Mbp flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Mbp"
  end
  -- Is Snapshot flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Snapshot"
  end
  -- Is Tob flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Tob"
  end
  -- Is Last flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Last"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Flags
databento_marketdata_live_lsg_v0_2_0.flags.bits = function(range, value, packet, parent)

  -- Reserved Flag: bit
  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.reserved_flag, range, value)

  -- Publisher Specific: bit
  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.publisher_specific, range, value)

  -- Maybe Bad Book: bit
  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.maybe_bad_book, range, value)

  -- Bad Ts Recv: bit
  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.bad_ts_recv, range, value)

  -- Mbp: bit
  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.mbp, range, value)

  -- Snapshot: bit
  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.snapshot, range, value)

  -- Tob: bit
  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.tob, range, value)

  -- Last: bit
  tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.last, range, value)
end

-- Dissect: Flags
databento_marketdata_live_lsg_v0_2_0.flags.dissect = function(buffer, offset, packet, parent)
  local size = databento_marketdata_live_lsg_v0_2_0.flags.size
  local range = buffer(offset, size)
  local value = databento_marketdata_live_lsg_v0_2_0.flags.parse(range)
  local display = databento_marketdata_live_lsg_v0_2_0.flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.flags, range, display)

  if show.structs then
    databento_marketdata_live_lsg_v0_2_0.flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Bbo Msg: Subsampled market by price with a known book depth of 1; the record of the bbo-1s and
-- bbo-1m schemas

databento_marketdata_live_lsg_v0_2_0.bbo_msg = {}

-- Size: Bbo Msg
databento_marketdata_live_lsg_v0_2_0.bbo_msg.size =
  databento_marketdata_live_lsg_v0_2_0.price.size + 
  databento_marketdata_live_lsg_v0_2_0.size.size + 
  databento_marketdata_live_lsg_v0_2_0.reserved_1.size + 
  databento_marketdata_live_lsg_v0_2_0.side.size + 
  databento_marketdata_live_lsg_v0_2_0.flags.size + 
  databento_marketdata_live_lsg_v0_2_0.second_reserved_1.size + 
  databento_marketdata_live_lsg_v0_2_0.ts_recv.size + 
  databento_marketdata_live_lsg_v0_2_0.reserved_4.size + 
  databento_marketdata_live_lsg_v0_2_0.sequence.size + 
  databento_marketdata_live_lsg_v0_2_0.bid_ask_pair.size

-- Display: Bbo Msg
databento_marketdata_live_lsg_v0_2_0.bbo_msg.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bbo Msg
databento_marketdata_live_lsg_v0_2_0.bbo_msg.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Price: i64
  index, price = databento_marketdata_live_lsg_v0_2_0.price.dissect(buffer, index, packet, parent)

  -- Size: u32
  index, size = databento_marketdata_live_lsg_v0_2_0.size.dissect(buffer, index, packet, parent)

  -- Reserved 1: [u8; 1]
  if show.padding then
    index, reserved_1 = databento_marketdata_live_lsg_v0_2_0.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + databento_marketdata_live_lsg_v0_2_0.reserved_1.size
  end

  -- Side: c_char
  index, side = databento_marketdata_live_lsg_v0_2_0.side.dissect(buffer, index, packet, parent)

  -- Flags: Struct of 8 fields
  index, flags = databento_marketdata_live_lsg_v0_2_0.flags.dissect(buffer, index, packet, parent)

  -- Second Reserved 1: [u8; 1]
  if show.padding then
    index, second_reserved_1 = databento_marketdata_live_lsg_v0_2_0.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + databento_marketdata_live_lsg_v0_2_0.second_reserved_1.size
  end

  -- Ts Recv: u64
  index, ts_recv = databento_marketdata_live_lsg_v0_2_0.ts_recv.dissect(buffer, index, packet, parent)

  -- Reserved 4: [u8; 4]
  if show.padding then
    index, reserved_4 = databento_marketdata_live_lsg_v0_2_0.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + databento_marketdata_live_lsg_v0_2_0.reserved_4.size
  end

  -- Sequence: u32
  index, sequence = databento_marketdata_live_lsg_v0_2_0.sequence.dissect(buffer, index, packet, parent)

  -- Bid Ask Pair: Struct of 6 fields
  index, bid_ask_pair = databento_marketdata_live_lsg_v0_2_0.bid_ask_pair.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Bbo Msg
databento_marketdata_live_lsg_v0_2_0.bbo_msg.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.bbo_msg, buffer(offset, 0))
    local index = databento_marketdata_live_lsg_v0_2_0.bbo_msg.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = databento_marketdata_live_lsg_v0_2_0.bbo_msg.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return databento_marketdata_live_lsg_v0_2_0.bbo_msg.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Consolidated Bid Ask Pair: A price level consolidated from multiple venues

databento_marketdata_live_lsg_v0_2_0.consolidated_bid_ask_pair = {}

-- Size: Consolidated Bid Ask Pair
databento_marketdata_live_lsg_v0_2_0.consolidated_bid_ask_pair.size =
  databento_marketdata_live_lsg_v0_2_0.bid_px.size + 
  databento_marketdata_live_lsg_v0_2_0.ask_px.size + 
  databento_marketdata_live_lsg_v0_2_0.bid_sz.size + 
  databento_marketdata_live_lsg_v0_2_0.ask_sz.size + 
  databento_marketdata_live_lsg_v0_2_0.bid_pb.size + 
  databento_marketdata_live_lsg_v0_2_0.reserved_2.size + 
  databento_marketdata_live_lsg_v0_2_0.ask_pb.size + 
  databento_marketdata_live_lsg_v0_2_0.second_reserved_2.size

-- Display: Consolidated Bid Ask Pair
databento_marketdata_live_lsg_v0_2_0.consolidated_bid_ask_pair.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Consolidated Bid Ask Pair
databento_marketdata_live_lsg_v0_2_0.consolidated_bid_ask_pair.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Bid Px: i64
  index, bid_px = databento_marketdata_live_lsg_v0_2_0.bid_px.dissect(buffer, index, packet, parent)

  -- Ask Px: i64
  index, ask_px = databento_marketdata_live_lsg_v0_2_0.ask_px.dissect(buffer, index, packet, parent)

  -- Bid Sz: u32
  index, bid_sz = databento_marketdata_live_lsg_v0_2_0.bid_sz.dissect(buffer, index, packet, parent)

  -- Ask Sz: u32
  index, ask_sz = databento_marketdata_live_lsg_v0_2_0.ask_sz.dissect(buffer, index, packet, parent)

  -- Bid Pb: u16
  index, bid_pb = databento_marketdata_live_lsg_v0_2_0.bid_pb.dissect(buffer, index, packet, parent)

  -- Reserved 2: [u8; 2]
  if show.padding then
    index, reserved_2 = databento_marketdata_live_lsg_v0_2_0.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + databento_marketdata_live_lsg_v0_2_0.reserved_2.size
  end

  -- Ask Pb: u16
  index, ask_pb = databento_marketdata_live_lsg_v0_2_0.ask_pb.dissect(buffer, index, packet, parent)

  -- Second Reserved 2: [u8; 2]
  if show.padding then
    index, second_reserved_2 = databento_marketdata_live_lsg_v0_2_0.second_reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + databento_marketdata_live_lsg_v0_2_0.second_reserved_2.size
  end

  return index
end

-- Dissect: Consolidated Bid Ask Pair
databento_marketdata_live_lsg_v0_2_0.consolidated_bid_ask_pair.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.consolidated_bid_ask_pair, buffer(offset, 0))
    local index = databento_marketdata_live_lsg_v0_2_0.consolidated_bid_ask_pair.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = databento_marketdata_live_lsg_v0_2_0.consolidated_bid_ask_pair.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return databento_marketdata_live_lsg_v0_2_0.consolidated_bid_ask_pair.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Cbbo Msg: Subsampled consolidated market by price with a known book depth of 1; the record of the
-- cbbo-1s and cbbo-1m schemas

databento_marketdata_live_lsg_v0_2_0.cbbo_msg = {}

-- Size: Cbbo Msg
databento_marketdata_live_lsg_v0_2_0.cbbo_msg.size =
  databento_marketdata_live_lsg_v0_2_0.price.size + 
  databento_marketdata_live_lsg_v0_2_0.size.size + 
  databento_marketdata_live_lsg_v0_2_0.reserved_1.size + 
  databento_marketdata_live_lsg_v0_2_0.side.size + 
  databento_marketdata_live_lsg_v0_2_0.flags.size + 
  databento_marketdata_live_lsg_v0_2_0.second_reserved_1.size + 
  databento_marketdata_live_lsg_v0_2_0.ts_recv.size + 
  databento_marketdata_live_lsg_v0_2_0.reserved_8.size + 
  databento_marketdata_live_lsg_v0_2_0.consolidated_bid_ask_pair.size

-- Display: Cbbo Msg
databento_marketdata_live_lsg_v0_2_0.cbbo_msg.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cbbo Msg
databento_marketdata_live_lsg_v0_2_0.cbbo_msg.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Price: i64
  index, price = databento_marketdata_live_lsg_v0_2_0.price.dissect(buffer, index, packet, parent)

  -- Size: u32
  index, size = databento_marketdata_live_lsg_v0_2_0.size.dissect(buffer, index, packet, parent)

  -- Reserved 1: [u8; 1]
  if show.padding then
    index, reserved_1 = databento_marketdata_live_lsg_v0_2_0.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + databento_marketdata_live_lsg_v0_2_0.reserved_1.size
  end

  -- Side: c_char
  index, side = databento_marketdata_live_lsg_v0_2_0.side.dissect(buffer, index, packet, parent)

  -- Flags: Struct of 8 fields
  index, flags = databento_marketdata_live_lsg_v0_2_0.flags.dissect(buffer, index, packet, parent)

  -- Second Reserved 1: [u8; 1]
  if show.padding then
    index, second_reserved_1 = databento_marketdata_live_lsg_v0_2_0.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + databento_marketdata_live_lsg_v0_2_0.second_reserved_1.size
  end

  -- Ts Recv: u64
  index, ts_recv = databento_marketdata_live_lsg_v0_2_0.ts_recv.dissect(buffer, index, packet, parent)

  -- Reserved 8: [u8; 8]
  if show.padding then
    index, reserved_8 = databento_marketdata_live_lsg_v0_2_0.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + databento_marketdata_live_lsg_v0_2_0.reserved_8.size
  end

  -- Consolidated Bid Ask Pair: Struct of 8 fields
  index, consolidated_bid_ask_pair = databento_marketdata_live_lsg_v0_2_0.consolidated_bid_ask_pair.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cbbo Msg
databento_marketdata_live_lsg_v0_2_0.cbbo_msg.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.cbbo_msg, buffer(offset, 0))
    local index = databento_marketdata_live_lsg_v0_2_0.cbbo_msg.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = databento_marketdata_live_lsg_v0_2_0.cbbo_msg.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return databento_marketdata_live_lsg_v0_2_0.cbbo_msg.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Cmbp 1 Msg: Consolidated market by price implementation with a known book depth of 1; the record
-- of the cmbp-1 and tcbbo schemas

databento_marketdata_live_lsg_v0_2_0.cmbp_1_msg = {}

-- Size: Cmbp 1 Msg
databento_marketdata_live_lsg_v0_2_0.cmbp_1_msg.size =
  databento_marketdata_live_lsg_v0_2_0.price.size + 
  databento_marketdata_live_lsg_v0_2_0.size.size + 
  databento_marketdata_live_lsg_v0_2_0.action.size + 
  databento_marketdata_live_lsg_v0_2_0.side.size + 
  databento_marketdata_live_lsg_v0_2_0.flags.size + 
  databento_marketdata_live_lsg_v0_2_0.reserved_1.size + 
  databento_marketdata_live_lsg_v0_2_0.ts_recv.size + 
  databento_marketdata_live_lsg_v0_2_0.ts_in_delta.size + 
  databento_marketdata_live_lsg_v0_2_0.reserved_4.size + 
  databento_marketdata_live_lsg_v0_2_0.consolidated_bid_ask_pair.size

-- Display: Cmbp 1 Msg
databento_marketdata_live_lsg_v0_2_0.cmbp_1_msg.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cmbp 1 Msg
databento_marketdata_live_lsg_v0_2_0.cmbp_1_msg.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Price: i64
  index, price = databento_marketdata_live_lsg_v0_2_0.price.dissect(buffer, index, packet, parent)

  -- Size: u32
  index, size = databento_marketdata_live_lsg_v0_2_0.size.dissect(buffer, index, packet, parent)

  -- Action: c_char
  index, action = databento_marketdata_live_lsg_v0_2_0.action.dissect(buffer, index, packet, parent)

  -- Side: c_char
  index, side = databento_marketdata_live_lsg_v0_2_0.side.dissect(buffer, index, packet, parent)

  -- Flags: Struct of 8 fields
  index, flags = databento_marketdata_live_lsg_v0_2_0.flags.dissect(buffer, index, packet, parent)

  -- Reserved 1: [u8; 1]
  if show.padding then
    index, reserved_1 = databento_marketdata_live_lsg_v0_2_0.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + databento_marketdata_live_lsg_v0_2_0.reserved_1.size
  end

  -- Ts Recv: u64
  index, ts_recv = databento_marketdata_live_lsg_v0_2_0.ts_recv.dissect(buffer, index, packet, parent)

  -- Ts In Delta: i32
  index, ts_in_delta = databento_marketdata_live_lsg_v0_2_0.ts_in_delta.dissect(buffer, index, packet, parent)

  -- Reserved 4: [u8; 4]
  if show.padding then
    index, reserved_4 = databento_marketdata_live_lsg_v0_2_0.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + databento_marketdata_live_lsg_v0_2_0.reserved_4.size
  end

  -- Consolidated Bid Ask Pair: Struct of 8 fields
  index, consolidated_bid_ask_pair = databento_marketdata_live_lsg_v0_2_0.consolidated_bid_ask_pair.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cmbp 1 Msg
databento_marketdata_live_lsg_v0_2_0.cmbp_1_msg.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.cmbp_1_msg, buffer(offset, 0))
    local index = databento_marketdata_live_lsg_v0_2_0.cmbp_1_msg.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = databento_marketdata_live_lsg_v0_2_0.cmbp_1_msg.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return databento_marketdata_live_lsg_v0_2_0.cmbp_1_msg.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mbo Msg: A market-by-order (MBO) tick message

databento_marketdata_live_lsg_v0_2_0.mbo_msg = {}

-- Size: Mbo Msg
databento_marketdata_live_lsg_v0_2_0.mbo_msg.size =
  databento_marketdata_live_lsg_v0_2_0.order_id.size + 
  databento_marketdata_live_lsg_v0_2_0.price.size + 
  databento_marketdata_live_lsg_v0_2_0.size.size + 
  databento_marketdata_live_lsg_v0_2_0.flags.size + 
  databento_marketdata_live_lsg_v0_2_0.channel_id.size + 
  databento_marketdata_live_lsg_v0_2_0.action.size + 
  databento_marketdata_live_lsg_v0_2_0.side.size + 
  databento_marketdata_live_lsg_v0_2_0.ts_recv.size + 
  databento_marketdata_live_lsg_v0_2_0.ts_in_delta.size + 
  databento_marketdata_live_lsg_v0_2_0.sequence.size

-- Display: Mbo Msg
databento_marketdata_live_lsg_v0_2_0.mbo_msg.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mbo Msg
databento_marketdata_live_lsg_v0_2_0.mbo_msg.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Id: u64
  index, order_id = databento_marketdata_live_lsg_v0_2_0.order_id.dissect(buffer, index, packet, parent)

  -- Price: i64
  index, price = databento_marketdata_live_lsg_v0_2_0.price.dissect(buffer, index, packet, parent)

  -- Size: u32
  index, size = databento_marketdata_live_lsg_v0_2_0.size.dissect(buffer, index, packet, parent)

  -- Flags: Struct of 8 fields
  index, flags = databento_marketdata_live_lsg_v0_2_0.flags.dissect(buffer, index, packet, parent)

  -- Channel Id: u8
  index, channel_id = databento_marketdata_live_lsg_v0_2_0.channel_id.dissect(buffer, index, packet, parent)

  -- Action: c_char
  index, action = databento_marketdata_live_lsg_v0_2_0.action.dissect(buffer, index, packet, parent)

  -- Side: c_char
  index, side = databento_marketdata_live_lsg_v0_2_0.side.dissect(buffer, index, packet, parent)

  -- Ts Recv: u64
  index, ts_recv = databento_marketdata_live_lsg_v0_2_0.ts_recv.dissect(buffer, index, packet, parent)

  -- Ts In Delta: i32
  index, ts_in_delta = databento_marketdata_live_lsg_v0_2_0.ts_in_delta.dissect(buffer, index, packet, parent)

  -- Sequence: u32
  index, sequence = databento_marketdata_live_lsg_v0_2_0.sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mbo Msg
databento_marketdata_live_lsg_v0_2_0.mbo_msg.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.mbo_msg, buffer(offset, 0))
    local index = databento_marketdata_live_lsg_v0_2_0.mbo_msg.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = databento_marketdata_live_lsg_v0_2_0.mbo_msg.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return databento_marketdata_live_lsg_v0_2_0.mbo_msg.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Stat Msg: A statistics message; the record of the statistics schema

databento_marketdata_live_lsg_v0_2_0.stat_msg = {}

-- Size: Stat Msg
databento_marketdata_live_lsg_v0_2_0.stat_msg.size =
  databento_marketdata_live_lsg_v0_2_0.ts_recv.size + 
  databento_marketdata_live_lsg_v0_2_0.ts_ref.size + 
  databento_marketdata_live_lsg_v0_2_0.price.size + 
  databento_marketdata_live_lsg_v0_2_0.quantity.size + 
  databento_marketdata_live_lsg_v0_2_0.sequence.size + 
  databento_marketdata_live_lsg_v0_2_0.ts_in_delta.size + 
  databento_marketdata_live_lsg_v0_2_0.stat_type.size + 
  databento_marketdata_live_lsg_v0_2_0.channel.size + 
  databento_marketdata_live_lsg_v0_2_0.update_action.size + 
  databento_marketdata_live_lsg_v0_2_0.stat_flags.size + 
  databento_marketdata_live_lsg_v0_2_0.reserved_18.size

-- Display: Stat Msg
databento_marketdata_live_lsg_v0_2_0.stat_msg.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stat Msg
databento_marketdata_live_lsg_v0_2_0.stat_msg.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Ts Recv: u64
  index, ts_recv = databento_marketdata_live_lsg_v0_2_0.ts_recv.dissect(buffer, index, packet, parent)

  -- Ts Ref: u64
  index, ts_ref = databento_marketdata_live_lsg_v0_2_0.ts_ref.dissect(buffer, index, packet, parent)

  -- Price: i64
  index, price = databento_marketdata_live_lsg_v0_2_0.price.dissect(buffer, index, packet, parent)

  -- Quantity: i64
  index, quantity = databento_marketdata_live_lsg_v0_2_0.quantity.dissect(buffer, index, packet, parent)

  -- Sequence: u32
  index, sequence = databento_marketdata_live_lsg_v0_2_0.sequence.dissect(buffer, index, packet, parent)

  -- Ts In Delta: i32
  index, ts_in_delta = databento_marketdata_live_lsg_v0_2_0.ts_in_delta.dissect(buffer, index, packet, parent)

  -- Stat Type: u16
  index, stat_type = databento_marketdata_live_lsg_v0_2_0.stat_type.dissect(buffer, index, packet, parent)

  -- Channel: u16
  index, channel = databento_marketdata_live_lsg_v0_2_0.channel.dissect(buffer, index, packet, parent)

  -- Update Action: u8
  index, update_action = databento_marketdata_live_lsg_v0_2_0.update_action.dissect(buffer, index, packet, parent)

  -- Stat Flags: u8
  index, stat_flags = databento_marketdata_live_lsg_v0_2_0.stat_flags.dissect(buffer, index, packet, parent)

  -- Reserved 18: [u8; 18]
  if show.padding then
    index, reserved_18 = databento_marketdata_live_lsg_v0_2_0.reserved_18.dissect(buffer, index, packet, parent)
  else
    index = index + databento_marketdata_live_lsg_v0_2_0.reserved_18.size
  end

  return index
end

-- Dissect: Stat Msg
databento_marketdata_live_lsg_v0_2_0.stat_msg.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.stat_msg, buffer(offset, 0))
    local index = databento_marketdata_live_lsg_v0_2_0.stat_msg.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = databento_marketdata_live_lsg_v0_2_0.stat_msg.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return databento_marketdata_live_lsg_v0_2_0.stat_msg.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- System Msg: A non-error message from the Databento Live Subscription Gateway (LSG); also used for
-- heartbeating

databento_marketdata_live_lsg_v0_2_0.system_msg = {}

-- Size: System Msg
databento_marketdata_live_lsg_v0_2_0.system_msg.size =
  databento_marketdata_live_lsg_v0_2_0.msg.size + 
  databento_marketdata_live_lsg_v0_2_0.system_code.size

-- Display: System Msg
databento_marketdata_live_lsg_v0_2_0.system_msg.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Msg
databento_marketdata_live_lsg_v0_2_0.system_msg.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg: [c_char; 303]
  index, msg = databento_marketdata_live_lsg_v0_2_0.msg.dissect(buffer, index, packet, parent)

  -- System Code: u8
  index, system_code = databento_marketdata_live_lsg_v0_2_0.system_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Msg
databento_marketdata_live_lsg_v0_2_0.system_msg.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.system_msg, buffer(offset, 0))
    local index = databento_marketdata_live_lsg_v0_2_0.system_msg.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = databento_marketdata_live_lsg_v0_2_0.system_msg.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return databento_marketdata_live_lsg_v0_2_0.system_msg.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Symbol Mapping Msg: A symbol mapping message, which maps a symbol of one SType to another

databento_marketdata_live_lsg_v0_2_0.symbol_mapping_msg = {}

-- Size: Symbol Mapping Msg
databento_marketdata_live_lsg_v0_2_0.symbol_mapping_msg.size =
  databento_marketdata_live_lsg_v0_2_0.stype_in.size + 
  databento_marketdata_live_lsg_v0_2_0.stype_in_symbol.size + 
  databento_marketdata_live_lsg_v0_2_0.stype_out.size + 
  databento_marketdata_live_lsg_v0_2_0.stype_out_symbol.size + 
  databento_marketdata_live_lsg_v0_2_0.start_ts.size + 
  databento_marketdata_live_lsg_v0_2_0.end_ts.size

-- Display: Symbol Mapping Msg
databento_marketdata_live_lsg_v0_2_0.symbol_mapping_msg.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Mapping Msg
databento_marketdata_live_lsg_v0_2_0.symbol_mapping_msg.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stype In: u8
  index, stype_in = databento_marketdata_live_lsg_v0_2_0.stype_in.dissect(buffer, index, packet, parent)

  -- Stype In Symbol: [c_char; 71]
  index, stype_in_symbol = databento_marketdata_live_lsg_v0_2_0.stype_in_symbol.dissect(buffer, index, packet, parent)

  -- Stype Out: u8
  index, stype_out = databento_marketdata_live_lsg_v0_2_0.stype_out.dissect(buffer, index, packet, parent)

  -- Stype Out Symbol: [c_char; 71]
  index, stype_out_symbol = databento_marketdata_live_lsg_v0_2_0.stype_out_symbol.dissect(buffer, index, packet, parent)

  -- Start Ts: u64
  index, start_ts = databento_marketdata_live_lsg_v0_2_0.start_ts.dissect(buffer, index, packet, parent)

  -- End Ts: u64
  index, end_ts = databento_marketdata_live_lsg_v0_2_0.end_ts.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Mapping Msg
databento_marketdata_live_lsg_v0_2_0.symbol_mapping_msg.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.symbol_mapping_msg, buffer(offset, 0))
    local index = databento_marketdata_live_lsg_v0_2_0.symbol_mapping_msg.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = databento_marketdata_live_lsg_v0_2_0.symbol_mapping_msg.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return databento_marketdata_live_lsg_v0_2_0.symbol_mapping_msg.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Error Msg: An error message from the Databento Live Subscription Gateway (LSG)

databento_marketdata_live_lsg_v0_2_0.error_msg = {}

-- Size: Error Msg
databento_marketdata_live_lsg_v0_2_0.error_msg.size =
  databento_marketdata_live_lsg_v0_2_0.err.size + 
  databento_marketdata_live_lsg_v0_2_0.error_code.size + 
  databento_marketdata_live_lsg_v0_2_0.is_last.size

-- Display: Error Msg
databento_marketdata_live_lsg_v0_2_0.error_msg.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Error Msg
databento_marketdata_live_lsg_v0_2_0.error_msg.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Err: [c_char; 302]
  index, err = databento_marketdata_live_lsg_v0_2_0.err.dissect(buffer, index, packet, parent)

  -- Error Code: u8
  index, error_code = databento_marketdata_live_lsg_v0_2_0.error_code.dissect(buffer, index, packet, parent)

  -- Is Last: u8
  index, is_last = databento_marketdata_live_lsg_v0_2_0.is_last.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Error Msg
databento_marketdata_live_lsg_v0_2_0.error_msg.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.error_msg, buffer(offset, 0))
    local index = databento_marketdata_live_lsg_v0_2_0.error_msg.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = databento_marketdata_live_lsg_v0_2_0.error_msg.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return databento_marketdata_live_lsg_v0_2_0.error_msg.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Imbalance Msg: An auction imbalance message; the record of the imbalance schema

databento_marketdata_live_lsg_v0_2_0.imbalance_msg = {}

-- Size: Imbalance Msg
databento_marketdata_live_lsg_v0_2_0.imbalance_msg.size =
  databento_marketdata_live_lsg_v0_2_0.ts_recv.size + 
  databento_marketdata_live_lsg_v0_2_0.ref_price.size + 
  databento_marketdata_live_lsg_v0_2_0.auction_time.size + 
  databento_marketdata_live_lsg_v0_2_0.cont_book_clr_price.size + 
  databento_marketdata_live_lsg_v0_2_0.auct_interest_clr_price.size + 
  databento_marketdata_live_lsg_v0_2_0.ssr_filling_price.size + 
  databento_marketdata_live_lsg_v0_2_0.ind_match_price.size + 
  databento_marketdata_live_lsg_v0_2_0.upper_collar.size + 
  databento_marketdata_live_lsg_v0_2_0.lower_collar.size + 
  databento_marketdata_live_lsg_v0_2_0.paired_qty.size + 
  databento_marketdata_live_lsg_v0_2_0.total_imbalance_qty.size + 
  databento_marketdata_live_lsg_v0_2_0.market_imbalance_qty.size + 
  databento_marketdata_live_lsg_v0_2_0.unpaired_qty.size + 
  databento_marketdata_live_lsg_v0_2_0.auction_type.size + 
  databento_marketdata_live_lsg_v0_2_0.side.size + 
  databento_marketdata_live_lsg_v0_2_0.auction_status.size + 
  databento_marketdata_live_lsg_v0_2_0.freeze_status.size + 
  databento_marketdata_live_lsg_v0_2_0.num_extensions.size + 
  databento_marketdata_live_lsg_v0_2_0.unpaired_side.size + 
  databento_marketdata_live_lsg_v0_2_0.significant_imbalance.size + 
  databento_marketdata_live_lsg_v0_2_0.reserved_1.size

-- Display: Imbalance Msg
databento_marketdata_live_lsg_v0_2_0.imbalance_msg.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Imbalance Msg
databento_marketdata_live_lsg_v0_2_0.imbalance_msg.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Ts Recv: u64
  index, ts_recv = databento_marketdata_live_lsg_v0_2_0.ts_recv.dissect(buffer, index, packet, parent)

  -- Ref Price: i64
  index, ref_price = databento_marketdata_live_lsg_v0_2_0.ref_price.dissect(buffer, index, packet, parent)

  -- Auction Time: u64
  index, auction_time = databento_marketdata_live_lsg_v0_2_0.auction_time.dissect(buffer, index, packet, parent)

  -- Cont Book Clr Price: i64
  index, cont_book_clr_price = databento_marketdata_live_lsg_v0_2_0.cont_book_clr_price.dissect(buffer, index, packet, parent)

  -- Auct Interest Clr Price: i64
  index, auct_interest_clr_price = databento_marketdata_live_lsg_v0_2_0.auct_interest_clr_price.dissect(buffer, index, packet, parent)

  -- Ssr Filling Price: i64
  index, ssr_filling_price = databento_marketdata_live_lsg_v0_2_0.ssr_filling_price.dissect(buffer, index, packet, parent)

  -- Ind Match Price: i64
  index, ind_match_price = databento_marketdata_live_lsg_v0_2_0.ind_match_price.dissect(buffer, index, packet, parent)

  -- Upper Collar: i64
  index, upper_collar = databento_marketdata_live_lsg_v0_2_0.upper_collar.dissect(buffer, index, packet, parent)

  -- Lower Collar: i64
  index, lower_collar = databento_marketdata_live_lsg_v0_2_0.lower_collar.dissect(buffer, index, packet, parent)

  -- Paired Qty: u32
  index, paired_qty = databento_marketdata_live_lsg_v0_2_0.paired_qty.dissect(buffer, index, packet, parent)

  -- Total Imbalance Qty: u32
  index, total_imbalance_qty = databento_marketdata_live_lsg_v0_2_0.total_imbalance_qty.dissect(buffer, index, packet, parent)

  -- Market Imbalance Qty: u32
  index, market_imbalance_qty = databento_marketdata_live_lsg_v0_2_0.market_imbalance_qty.dissect(buffer, index, packet, parent)

  -- Unpaired Qty: u32
  index, unpaired_qty = databento_marketdata_live_lsg_v0_2_0.unpaired_qty.dissect(buffer, index, packet, parent)

  -- Auction Type: c_char
  index, auction_type = databento_marketdata_live_lsg_v0_2_0.auction_type.dissect(buffer, index, packet, parent)

  -- Side: c_char
  index, side = databento_marketdata_live_lsg_v0_2_0.side.dissect(buffer, index, packet, parent)

  -- Auction Status: u8
  index, auction_status = databento_marketdata_live_lsg_v0_2_0.auction_status.dissect(buffer, index, packet, parent)

  -- Freeze Status: u8
  index, freeze_status = databento_marketdata_live_lsg_v0_2_0.freeze_status.dissect(buffer, index, packet, parent)

  -- Num Extensions: u8
  index, num_extensions = databento_marketdata_live_lsg_v0_2_0.num_extensions.dissect(buffer, index, packet, parent)

  -- Unpaired Side: c_char
  index, unpaired_side = databento_marketdata_live_lsg_v0_2_0.unpaired_side.dissect(buffer, index, packet, parent)

  -- Significant Imbalance: c_char
  index, significant_imbalance = databento_marketdata_live_lsg_v0_2_0.significant_imbalance.dissect(buffer, index, packet, parent)

  -- Reserved 1: [u8; 1]
  if show.padding then
    index, reserved_1 = databento_marketdata_live_lsg_v0_2_0.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + databento_marketdata_live_lsg_v0_2_0.reserved_1.size
  end

  return index
end

-- Dissect: Imbalance Msg
databento_marketdata_live_lsg_v0_2_0.imbalance_msg.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.imbalance_msg, buffer(offset, 0))
    local index = databento_marketdata_live_lsg_v0_2_0.imbalance_msg.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = databento_marketdata_live_lsg_v0_2_0.imbalance_msg.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return databento_marketdata_live_lsg_v0_2_0.imbalance_msg.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Instrument Def Msg: A definition of an instrument; the record of the definition schema

databento_marketdata_live_lsg_v0_2_0.instrument_def_msg = {}

-- Size: Instrument Def Msg
databento_marketdata_live_lsg_v0_2_0.instrument_def_msg.size =
  databento_marketdata_live_lsg_v0_2_0.ts_recv.size + 
  databento_marketdata_live_lsg_v0_2_0.min_price_increment.size + 
  databento_marketdata_live_lsg_v0_2_0.display_factor.size + 
  databento_marketdata_live_lsg_v0_2_0.expiration.size + 
  databento_marketdata_live_lsg_v0_2_0.activation.size + 
  databento_marketdata_live_lsg_v0_2_0.high_limit_price.size + 
  databento_marketdata_live_lsg_v0_2_0.low_limit_price.size + 
  databento_marketdata_live_lsg_v0_2_0.max_price_variation.size + 
  databento_marketdata_live_lsg_v0_2_0.unit_of_measure_qty.size + 
  databento_marketdata_live_lsg_v0_2_0.min_price_increment_amount.size + 
  databento_marketdata_live_lsg_v0_2_0.price_ratio.size + 
  databento_marketdata_live_lsg_v0_2_0.strike_price.size + 
  databento_marketdata_live_lsg_v0_2_0.raw_instrument_id.size + 
  databento_marketdata_live_lsg_v0_2_0.leg_price.size + 
  databento_marketdata_live_lsg_v0_2_0.leg_delta.size + 
  databento_marketdata_live_lsg_v0_2_0.inst_attrib_value.size + 
  databento_marketdata_live_lsg_v0_2_0.underlying_id.size + 
  databento_marketdata_live_lsg_v0_2_0.market_depth_implied.size + 
  databento_marketdata_live_lsg_v0_2_0.market_depth.size + 
  databento_marketdata_live_lsg_v0_2_0.market_segment_id.size + 
  databento_marketdata_live_lsg_v0_2_0.max_trade_vol.size + 
  databento_marketdata_live_lsg_v0_2_0.min_lot_size.size + 
  databento_marketdata_live_lsg_v0_2_0.min_lot_size_block.size + 
  databento_marketdata_live_lsg_v0_2_0.min_lot_size_round_lot.size + 
  databento_marketdata_live_lsg_v0_2_0.min_trade_vol.size + 
  databento_marketdata_live_lsg_v0_2_0.contract_multiplier.size + 
  databento_marketdata_live_lsg_v0_2_0.decay_quantity.size + 
  databento_marketdata_live_lsg_v0_2_0.original_contract_size.size + 
  databento_marketdata_live_lsg_v0_2_0.leg_instrument_id.size + 
  databento_marketdata_live_lsg_v0_2_0.leg_ratio_price_numerator.size + 
  databento_marketdata_live_lsg_v0_2_0.leg_ratio_price_denominator.size + 
  databento_marketdata_live_lsg_v0_2_0.leg_ratio_qty_numerator.size + 
  databento_marketdata_live_lsg_v0_2_0.leg_ratio_qty_denominator.size + 
  databento_marketdata_live_lsg_v0_2_0.leg_underlying_id.size + 
  databento_marketdata_live_lsg_v0_2_0.appl_id.size + 
  databento_marketdata_live_lsg_v0_2_0.maturity_year.size + 
  databento_marketdata_live_lsg_v0_2_0.decay_start_date.size + 
  databento_marketdata_live_lsg_v0_2_0.channel.size + 
  databento_marketdata_live_lsg_v0_2_0.leg_count.size + 
  databento_marketdata_live_lsg_v0_2_0.leg_index.size + 
  databento_marketdata_live_lsg_v0_2_0.currency.size + 
  databento_marketdata_live_lsg_v0_2_0.settl_currency.size + 
  databento_marketdata_live_lsg_v0_2_0.secsubtype.size + 
  databento_marketdata_live_lsg_v0_2_0.raw_symbol.size + 
  databento_marketdata_live_lsg_v0_2_0.group.size + 
  databento_marketdata_live_lsg_v0_2_0.exchange.size + 
  databento_marketdata_live_lsg_v0_2_0.asset.size + 
  databento_marketdata_live_lsg_v0_2_0.cfi.size + 
  databento_marketdata_live_lsg_v0_2_0.security_type.size + 
  databento_marketdata_live_lsg_v0_2_0.unit_of_measure.size + 
  databento_marketdata_live_lsg_v0_2_0.underlying.size + 
  databento_marketdata_live_lsg_v0_2_0.strike_price_currency.size + 
  databento_marketdata_live_lsg_v0_2_0.leg_raw_symbol.size + 
  databento_marketdata_live_lsg_v0_2_0.instrument_class.size + 
  databento_marketdata_live_lsg_v0_2_0.match_algorithm.size + 
  databento_marketdata_live_lsg_v0_2_0.main_fraction.size + 
  databento_marketdata_live_lsg_v0_2_0.price_display_format.size + 
  databento_marketdata_live_lsg_v0_2_0.sub_fraction.size + 
  databento_marketdata_live_lsg_v0_2_0.underlying_product.size + 
  databento_marketdata_live_lsg_v0_2_0.security_update_action.size + 
  databento_marketdata_live_lsg_v0_2_0.maturity_month.size + 
  databento_marketdata_live_lsg_v0_2_0.maturity_day.size + 
  databento_marketdata_live_lsg_v0_2_0.maturity_week.size + 
  databento_marketdata_live_lsg_v0_2_0.user_defined_instrument.size + 
  databento_marketdata_live_lsg_v0_2_0.contract_multiplier_unit.size + 
  databento_marketdata_live_lsg_v0_2_0.flow_schedule_type.size + 
  databento_marketdata_live_lsg_v0_2_0.tick_rule.size + 
  databento_marketdata_live_lsg_v0_2_0.leg_instrument_class.size + 
  databento_marketdata_live_lsg_v0_2_0.leg_side.size + 
  databento_marketdata_live_lsg_v0_2_0.reserved_17.size

-- Display: Instrument Def Msg
databento_marketdata_live_lsg_v0_2_0.instrument_def_msg.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Def Msg
databento_marketdata_live_lsg_v0_2_0.instrument_def_msg.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Ts Recv: u64
  index, ts_recv = databento_marketdata_live_lsg_v0_2_0.ts_recv.dissect(buffer, index, packet, parent)

  -- Min Price Increment: i64
  index, min_price_increment = databento_marketdata_live_lsg_v0_2_0.min_price_increment.dissect(buffer, index, packet, parent)

  -- Display Factor: i64
  index, display_factor = databento_marketdata_live_lsg_v0_2_0.display_factor.dissect(buffer, index, packet, parent)

  -- Expiration: u64
  index, expiration = databento_marketdata_live_lsg_v0_2_0.expiration.dissect(buffer, index, packet, parent)

  -- Activation: u64
  index, activation = databento_marketdata_live_lsg_v0_2_0.activation.dissect(buffer, index, packet, parent)

  -- High Limit Price: i64
  index, high_limit_price = databento_marketdata_live_lsg_v0_2_0.high_limit_price.dissect(buffer, index, packet, parent)

  -- Low Limit Price: i64
  index, low_limit_price = databento_marketdata_live_lsg_v0_2_0.low_limit_price.dissect(buffer, index, packet, parent)

  -- Max Price Variation: i64
  index, max_price_variation = databento_marketdata_live_lsg_v0_2_0.max_price_variation.dissect(buffer, index, packet, parent)

  -- Unit Of Measure Qty: i64
  index, unit_of_measure_qty = databento_marketdata_live_lsg_v0_2_0.unit_of_measure_qty.dissect(buffer, index, packet, parent)

  -- Min Price Increment Amount: i64
  index, min_price_increment_amount = databento_marketdata_live_lsg_v0_2_0.min_price_increment_amount.dissect(buffer, index, packet, parent)

  -- Price Ratio: i64
  index, price_ratio = databento_marketdata_live_lsg_v0_2_0.price_ratio.dissect(buffer, index, packet, parent)

  -- Strike Price: i64
  index, strike_price = databento_marketdata_live_lsg_v0_2_0.strike_price.dissect(buffer, index, packet, parent)

  -- Raw Instrument Id: u64
  index, raw_instrument_id = databento_marketdata_live_lsg_v0_2_0.raw_instrument_id.dissect(buffer, index, packet, parent)

  -- Leg Price: i64
  index, leg_price = databento_marketdata_live_lsg_v0_2_0.leg_price.dissect(buffer, index, packet, parent)

  -- Leg Delta: i64
  index, leg_delta = databento_marketdata_live_lsg_v0_2_0.leg_delta.dissect(buffer, index, packet, parent)

  -- Inst Attrib Value: i32
  index, inst_attrib_value = databento_marketdata_live_lsg_v0_2_0.inst_attrib_value.dissect(buffer, index, packet, parent)

  -- Underlying Id: u32
  index, underlying_id = databento_marketdata_live_lsg_v0_2_0.underlying_id.dissect(buffer, index, packet, parent)

  -- Market Depth Implied: i32
  index, market_depth_implied = databento_marketdata_live_lsg_v0_2_0.market_depth_implied.dissect(buffer, index, packet, parent)

  -- Market Depth: i32
  index, market_depth = databento_marketdata_live_lsg_v0_2_0.market_depth.dissect(buffer, index, packet, parent)

  -- Market Segment Id: u32
  index, market_segment_id = databento_marketdata_live_lsg_v0_2_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Max Trade Vol: u32
  index, max_trade_vol = databento_marketdata_live_lsg_v0_2_0.max_trade_vol.dissect(buffer, index, packet, parent)

  -- Min Lot Size: i32
  index, min_lot_size = databento_marketdata_live_lsg_v0_2_0.min_lot_size.dissect(buffer, index, packet, parent)

  -- Min Lot Size Block: i32
  index, min_lot_size_block = databento_marketdata_live_lsg_v0_2_0.min_lot_size_block.dissect(buffer, index, packet, parent)

  -- Min Lot Size Round Lot: i32
  index, min_lot_size_round_lot = databento_marketdata_live_lsg_v0_2_0.min_lot_size_round_lot.dissect(buffer, index, packet, parent)

  -- Min Trade Vol: u32
  index, min_trade_vol = databento_marketdata_live_lsg_v0_2_0.min_trade_vol.dissect(buffer, index, packet, parent)

  -- Contract Multiplier: i32
  index, contract_multiplier = databento_marketdata_live_lsg_v0_2_0.contract_multiplier.dissect(buffer, index, packet, parent)

  -- Decay Quantity: i32
  index, decay_quantity = databento_marketdata_live_lsg_v0_2_0.decay_quantity.dissect(buffer, index, packet, parent)

  -- Original Contract Size: i32
  index, original_contract_size = databento_marketdata_live_lsg_v0_2_0.original_contract_size.dissect(buffer, index, packet, parent)

  -- Leg Instrument Id: u32
  index, leg_instrument_id = databento_marketdata_live_lsg_v0_2_0.leg_instrument_id.dissect(buffer, index, packet, parent)

  -- Leg Ratio Price Numerator: i32
  index, leg_ratio_price_numerator = databento_marketdata_live_lsg_v0_2_0.leg_ratio_price_numerator.dissect(buffer, index, packet, parent)

  -- Leg Ratio Price Denominator: i32
  index, leg_ratio_price_denominator = databento_marketdata_live_lsg_v0_2_0.leg_ratio_price_denominator.dissect(buffer, index, packet, parent)

  -- Leg Ratio Qty Numerator: i32
  index, leg_ratio_qty_numerator = databento_marketdata_live_lsg_v0_2_0.leg_ratio_qty_numerator.dissect(buffer, index, packet, parent)

  -- Leg Ratio Qty Denominator: i32
  index, leg_ratio_qty_denominator = databento_marketdata_live_lsg_v0_2_0.leg_ratio_qty_denominator.dissect(buffer, index, packet, parent)

  -- Leg Underlying Id: u32
  index, leg_underlying_id = databento_marketdata_live_lsg_v0_2_0.leg_underlying_id.dissect(buffer, index, packet, parent)

  -- Appl Id: i16
  index, appl_id = databento_marketdata_live_lsg_v0_2_0.appl_id.dissect(buffer, index, packet, parent)

  -- Maturity Year: u16
  index, maturity_year = databento_marketdata_live_lsg_v0_2_0.maturity_year.dissect(buffer, index, packet, parent)

  -- Decay Start Date: u16
  index, decay_start_date = databento_marketdata_live_lsg_v0_2_0.decay_start_date.dissect(buffer, index, packet, parent)

  -- Channel: u16
  index, channel = databento_marketdata_live_lsg_v0_2_0.channel.dissect(buffer, index, packet, parent)

  -- Leg Count: u16
  index, leg_count = databento_marketdata_live_lsg_v0_2_0.leg_count.dissect(buffer, index, packet, parent)

  -- Leg Index: u16
  index, leg_index = databento_marketdata_live_lsg_v0_2_0.leg_index.dissect(buffer, index, packet, parent)

  -- Currency: [c_char; 4]
  index, currency = databento_marketdata_live_lsg_v0_2_0.currency.dissect(buffer, index, packet, parent)

  -- Settl Currency: [c_char; 4]
  index, settl_currency = databento_marketdata_live_lsg_v0_2_0.settl_currency.dissect(buffer, index, packet, parent)

  -- Secsubtype: [c_char; 6]
  index, secsubtype = databento_marketdata_live_lsg_v0_2_0.secsubtype.dissect(buffer, index, packet, parent)

  -- Raw Symbol: [c_char; 71]
  index, raw_symbol = databento_marketdata_live_lsg_v0_2_0.raw_symbol.dissect(buffer, index, packet, parent)

  -- Group: [c_char; 21]
  index, group = databento_marketdata_live_lsg_v0_2_0.group.dissect(buffer, index, packet, parent)

  -- Exchange: [c_char; 5]
  index, exchange = databento_marketdata_live_lsg_v0_2_0.exchange.dissect(buffer, index, packet, parent)

  -- Asset: [c_char; 11]
  index, asset = databento_marketdata_live_lsg_v0_2_0.asset.dissect(buffer, index, packet, parent)

  -- Cfi: [c_char; 7]
  index, cfi = databento_marketdata_live_lsg_v0_2_0.cfi.dissect(buffer, index, packet, parent)

  -- Security Type: [c_char; 7]
  index, security_type = databento_marketdata_live_lsg_v0_2_0.security_type.dissect(buffer, index, packet, parent)

  -- Unit Of Measure: [c_char; 31]
  index, unit_of_measure = databento_marketdata_live_lsg_v0_2_0.unit_of_measure.dissect(buffer, index, packet, parent)

  -- Underlying: [c_char; 21]
  index, underlying = databento_marketdata_live_lsg_v0_2_0.underlying.dissect(buffer, index, packet, parent)

  -- Strike Price Currency: [c_char; 4]
  index, strike_price_currency = databento_marketdata_live_lsg_v0_2_0.strike_price_currency.dissect(buffer, index, packet, parent)

  -- Leg Raw Symbol: [c_char; 71]
  index, leg_raw_symbol = databento_marketdata_live_lsg_v0_2_0.leg_raw_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Class: c_char
  index, instrument_class = databento_marketdata_live_lsg_v0_2_0.instrument_class.dissect(buffer, index, packet, parent)

  -- Match Algorithm: c_char
  index, match_algorithm = databento_marketdata_live_lsg_v0_2_0.match_algorithm.dissect(buffer, index, packet, parent)

  -- Main Fraction: u8
  index, main_fraction = databento_marketdata_live_lsg_v0_2_0.main_fraction.dissect(buffer, index, packet, parent)

  -- Price Display Format: u8
  index, price_display_format = databento_marketdata_live_lsg_v0_2_0.price_display_format.dissect(buffer, index, packet, parent)

  -- Sub Fraction: u8
  index, sub_fraction = databento_marketdata_live_lsg_v0_2_0.sub_fraction.dissect(buffer, index, packet, parent)

  -- Underlying Product: u8
  index, underlying_product = databento_marketdata_live_lsg_v0_2_0.underlying_product.dissect(buffer, index, packet, parent)

  -- Security Update Action: c_char
  index, security_update_action = databento_marketdata_live_lsg_v0_2_0.security_update_action.dissect(buffer, index, packet, parent)

  -- Maturity Month: u8
  index, maturity_month = databento_marketdata_live_lsg_v0_2_0.maturity_month.dissect(buffer, index, packet, parent)

  -- Maturity Day: u8
  index, maturity_day = databento_marketdata_live_lsg_v0_2_0.maturity_day.dissect(buffer, index, packet, parent)

  -- Maturity Week: u8
  index, maturity_week = databento_marketdata_live_lsg_v0_2_0.maturity_week.dissect(buffer, index, packet, parent)

  -- User Defined Instrument: c_char
  index, user_defined_instrument = databento_marketdata_live_lsg_v0_2_0.user_defined_instrument.dissect(buffer, index, packet, parent)

  -- Contract Multiplier Unit: i8
  index, contract_multiplier_unit = databento_marketdata_live_lsg_v0_2_0.contract_multiplier_unit.dissect(buffer, index, packet, parent)

  -- Flow Schedule Type: i8
  index, flow_schedule_type = databento_marketdata_live_lsg_v0_2_0.flow_schedule_type.dissect(buffer, index, packet, parent)

  -- Tick Rule: u8
  index, tick_rule = databento_marketdata_live_lsg_v0_2_0.tick_rule.dissect(buffer, index, packet, parent)

  -- Leg Instrument Class: c_char
  index, leg_instrument_class = databento_marketdata_live_lsg_v0_2_0.leg_instrument_class.dissect(buffer, index, packet, parent)

  -- Leg Side: c_char
  index, leg_side = databento_marketdata_live_lsg_v0_2_0.leg_side.dissect(buffer, index, packet, parent)

  -- Reserved 17: [u8; 17]
  if show.padding then
    index, reserved_17 = databento_marketdata_live_lsg_v0_2_0.reserved_17.dissect(buffer, index, packet, parent)
  else
    index = index + databento_marketdata_live_lsg_v0_2_0.reserved_17.size
  end

  return index
end

-- Dissect: Instrument Def Msg
databento_marketdata_live_lsg_v0_2_0.instrument_def_msg.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.instrument_def_msg, buffer(offset, 0))
    local index = databento_marketdata_live_lsg_v0_2_0.instrument_def_msg.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = databento_marketdata_live_lsg_v0_2_0.instrument_def_msg.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return databento_marketdata_live_lsg_v0_2_0.instrument_def_msg.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Status Msg: A trading status update message; the record of the status schema

databento_marketdata_live_lsg_v0_2_0.status_msg = {}

-- Size: Status Msg
databento_marketdata_live_lsg_v0_2_0.status_msg.size =
  databento_marketdata_live_lsg_v0_2_0.ts_recv.size + 
  databento_marketdata_live_lsg_v0_2_0.status_action.size + 
  databento_marketdata_live_lsg_v0_2_0.status_reason.size + 
  databento_marketdata_live_lsg_v0_2_0.trading_event.size + 
  databento_marketdata_live_lsg_v0_2_0.is_trading.size + 
  databento_marketdata_live_lsg_v0_2_0.is_quoting.size + 
  databento_marketdata_live_lsg_v0_2_0.is_short_sell_restricted.size + 
  databento_marketdata_live_lsg_v0_2_0.reserved_7.size

-- Display: Status Msg
databento_marketdata_live_lsg_v0_2_0.status_msg.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Status Msg
databento_marketdata_live_lsg_v0_2_0.status_msg.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Ts Recv: u64
  index, ts_recv = databento_marketdata_live_lsg_v0_2_0.ts_recv.dissect(buffer, index, packet, parent)

  -- Status Action: u16
  index, status_action = databento_marketdata_live_lsg_v0_2_0.status_action.dissect(buffer, index, packet, parent)

  -- Status Reason: u16
  index, status_reason = databento_marketdata_live_lsg_v0_2_0.status_reason.dissect(buffer, index, packet, parent)

  -- Trading Event: u16
  index, trading_event = databento_marketdata_live_lsg_v0_2_0.trading_event.dissect(buffer, index, packet, parent)

  -- Is Trading: c_char
  index, is_trading = databento_marketdata_live_lsg_v0_2_0.is_trading.dissect(buffer, index, packet, parent)

  -- Is Quoting: c_char
  index, is_quoting = databento_marketdata_live_lsg_v0_2_0.is_quoting.dissect(buffer, index, packet, parent)

  -- Is Short Sell Restricted: c_char
  index, is_short_sell_restricted = databento_marketdata_live_lsg_v0_2_0.is_short_sell_restricted.dissect(buffer, index, packet, parent)

  -- Reserved 7: [u8; 7]
  if show.padding then
    index, reserved_7 = databento_marketdata_live_lsg_v0_2_0.reserved_7.dissect(buffer, index, packet, parent)
  else
    index = index + databento_marketdata_live_lsg_v0_2_0.reserved_7.size
  end

  return index
end

-- Dissect: Status Msg
databento_marketdata_live_lsg_v0_2_0.status_msg.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.status_msg, buffer(offset, 0))
    local index = databento_marketdata_live_lsg_v0_2_0.status_msg.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = databento_marketdata_live_lsg_v0_2_0.status_msg.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return databento_marketdata_live_lsg_v0_2_0.status_msg.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Ohlcv Msg: Open, high, low, close, and volume; the record of the ohlcv schemas

databento_marketdata_live_lsg_v0_2_0.ohlcv_msg = {}

-- Size: Ohlcv Msg
databento_marketdata_live_lsg_v0_2_0.ohlcv_msg.size =
  databento_marketdata_live_lsg_v0_2_0.open.size + 
  databento_marketdata_live_lsg_v0_2_0.high.size + 
  databento_marketdata_live_lsg_v0_2_0.low.size + 
  databento_marketdata_live_lsg_v0_2_0.close.size + 
  databento_marketdata_live_lsg_v0_2_0.volume.size

-- Display: Ohlcv Msg
databento_marketdata_live_lsg_v0_2_0.ohlcv_msg.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ohlcv Msg
databento_marketdata_live_lsg_v0_2_0.ohlcv_msg.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Open: i64
  index, open = databento_marketdata_live_lsg_v0_2_0.open.dissect(buffer, index, packet, parent)

  -- High: i64
  index, high = databento_marketdata_live_lsg_v0_2_0.high.dissect(buffer, index, packet, parent)

  -- Low: i64
  index, low = databento_marketdata_live_lsg_v0_2_0.low.dissect(buffer, index, packet, parent)

  -- Close: i64
  index, close = databento_marketdata_live_lsg_v0_2_0.close.dissect(buffer, index, packet, parent)

  -- Volume: u64
  index, volume = databento_marketdata_live_lsg_v0_2_0.volume.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ohlcv Msg
databento_marketdata_live_lsg_v0_2_0.ohlcv_msg.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.ohlcv_msg, buffer(offset, 0))
    local index = databento_marketdata_live_lsg_v0_2_0.ohlcv_msg.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = databento_marketdata_live_lsg_v0_2_0.ohlcv_msg.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return databento_marketdata_live_lsg_v0_2_0.ohlcv_msg.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mbp 10 Msg: Market by price implementation with a known book depth of 10

databento_marketdata_live_lsg_v0_2_0.mbp_10_msg = {}

-- Size: Mbp 10 Msg
databento_marketdata_live_lsg_v0_2_0.mbp_10_msg.size =
  databento_marketdata_live_lsg_v0_2_0.price.size + 
  databento_marketdata_live_lsg_v0_2_0.size.size + 
  databento_marketdata_live_lsg_v0_2_0.action.size + 
  databento_marketdata_live_lsg_v0_2_0.side.size + 
  databento_marketdata_live_lsg_v0_2_0.flags.size + 
  databento_marketdata_live_lsg_v0_2_0.depth.size + 
  databento_marketdata_live_lsg_v0_2_0.ts_recv.size + 
  databento_marketdata_live_lsg_v0_2_0.ts_in_delta.size + 
  databento_marketdata_live_lsg_v0_2_0.sequence.size + 
  10 * databento_marketdata_live_lsg_v0_2_0.bid_ask_pair.size

-- Display: Mbp 10 Msg
databento_marketdata_live_lsg_v0_2_0.mbp_10_msg.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mbp 10 Msg
databento_marketdata_live_lsg_v0_2_0.mbp_10_msg.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Price: i64
  index, price = databento_marketdata_live_lsg_v0_2_0.price.dissect(buffer, index, packet, parent)

  -- Size: u32
  index, size = databento_marketdata_live_lsg_v0_2_0.size.dissect(buffer, index, packet, parent)

  -- Action: c_char
  index, action = databento_marketdata_live_lsg_v0_2_0.action.dissect(buffer, index, packet, parent)

  -- Side: c_char
  index, side = databento_marketdata_live_lsg_v0_2_0.side.dissect(buffer, index, packet, parent)

  -- Flags: Struct of 8 fields
  index, flags = databento_marketdata_live_lsg_v0_2_0.flags.dissect(buffer, index, packet, parent)

  -- Depth: u8
  index, depth = databento_marketdata_live_lsg_v0_2_0.depth.dissect(buffer, index, packet, parent)

  -- Ts Recv: u64
  index, ts_recv = databento_marketdata_live_lsg_v0_2_0.ts_recv.dissect(buffer, index, packet, parent)

  -- Ts In Delta: i32
  index, ts_in_delta = databento_marketdata_live_lsg_v0_2_0.ts_in_delta.dissect(buffer, index, packet, parent)

  -- Sequence: u32
  index, sequence = databento_marketdata_live_lsg_v0_2_0.sequence.dissect(buffer, index, packet, parent)

  -- Array Of: Bid Ask Pair
  for bid_ask_pair_index = 1, 10 do
    index, bid_ask_pair = databento_marketdata_live_lsg_v0_2_0.bid_ask_pair.dissect(buffer, index, packet, parent, bid_ask_pair_index)
  end

  return index
end

-- Dissect: Mbp 10 Msg
databento_marketdata_live_lsg_v0_2_0.mbp_10_msg.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.mbp_10_msg, buffer(offset, 0))
    local index = databento_marketdata_live_lsg_v0_2_0.mbp_10_msg.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = databento_marketdata_live_lsg_v0_2_0.mbp_10_msg.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return databento_marketdata_live_lsg_v0_2_0.mbp_10_msg.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mbp 1 Msg: Market by price implementation with a known book depth of 1; the record of the mbp-1
-- and tbbo schemas

databento_marketdata_live_lsg_v0_2_0.mbp_1_msg = {}

-- Size: Mbp 1 Msg
databento_marketdata_live_lsg_v0_2_0.mbp_1_msg.size =
  databento_marketdata_live_lsg_v0_2_0.price.size + 
  databento_marketdata_live_lsg_v0_2_0.size.size + 
  databento_marketdata_live_lsg_v0_2_0.action.size + 
  databento_marketdata_live_lsg_v0_2_0.side.size + 
  databento_marketdata_live_lsg_v0_2_0.flags.size + 
  databento_marketdata_live_lsg_v0_2_0.depth.size + 
  databento_marketdata_live_lsg_v0_2_0.ts_recv.size + 
  databento_marketdata_live_lsg_v0_2_0.ts_in_delta.size + 
  databento_marketdata_live_lsg_v0_2_0.sequence.size + 
  databento_marketdata_live_lsg_v0_2_0.bid_ask_pair.size

-- Display: Mbp 1 Msg
databento_marketdata_live_lsg_v0_2_0.mbp_1_msg.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mbp 1 Msg
databento_marketdata_live_lsg_v0_2_0.mbp_1_msg.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Price: i64
  index, price = databento_marketdata_live_lsg_v0_2_0.price.dissect(buffer, index, packet, parent)

  -- Size: u32
  index, size = databento_marketdata_live_lsg_v0_2_0.size.dissect(buffer, index, packet, parent)

  -- Action: c_char
  index, action = databento_marketdata_live_lsg_v0_2_0.action.dissect(buffer, index, packet, parent)

  -- Side: c_char
  index, side = databento_marketdata_live_lsg_v0_2_0.side.dissect(buffer, index, packet, parent)

  -- Flags: Struct of 8 fields
  index, flags = databento_marketdata_live_lsg_v0_2_0.flags.dissect(buffer, index, packet, parent)

  -- Depth: u8
  index, depth = databento_marketdata_live_lsg_v0_2_0.depth.dissect(buffer, index, packet, parent)

  -- Ts Recv: u64
  index, ts_recv = databento_marketdata_live_lsg_v0_2_0.ts_recv.dissect(buffer, index, packet, parent)

  -- Ts In Delta: i32
  index, ts_in_delta = databento_marketdata_live_lsg_v0_2_0.ts_in_delta.dissect(buffer, index, packet, parent)

  -- Sequence: u32
  index, sequence = databento_marketdata_live_lsg_v0_2_0.sequence.dissect(buffer, index, packet, parent)

  -- Bid Ask Pair: Struct of 6 fields
  index, bid_ask_pair = databento_marketdata_live_lsg_v0_2_0.bid_ask_pair.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mbp 1 Msg
databento_marketdata_live_lsg_v0_2_0.mbp_1_msg.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.mbp_1_msg, buffer(offset, 0))
    local index = databento_marketdata_live_lsg_v0_2_0.mbp_1_msg.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = databento_marketdata_live_lsg_v0_2_0.mbp_1_msg.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return databento_marketdata_live_lsg_v0_2_0.mbp_1_msg.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Msg: Market by price implementation with a book depth of 0; equivalent to MBP-0, the record
-- of the trades schema

databento_marketdata_live_lsg_v0_2_0.trade_msg = {}

-- Size: Trade Msg
databento_marketdata_live_lsg_v0_2_0.trade_msg.size =
  databento_marketdata_live_lsg_v0_2_0.price.size + 
  databento_marketdata_live_lsg_v0_2_0.size.size + 
  databento_marketdata_live_lsg_v0_2_0.action.size + 
  databento_marketdata_live_lsg_v0_2_0.side.size + 
  databento_marketdata_live_lsg_v0_2_0.flags.size + 
  databento_marketdata_live_lsg_v0_2_0.depth.size + 
  databento_marketdata_live_lsg_v0_2_0.ts_recv.size + 
  databento_marketdata_live_lsg_v0_2_0.ts_in_delta.size + 
  databento_marketdata_live_lsg_v0_2_0.sequence.size

-- Display: Trade Msg
databento_marketdata_live_lsg_v0_2_0.trade_msg.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Msg
databento_marketdata_live_lsg_v0_2_0.trade_msg.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Price: i64
  index, price = databento_marketdata_live_lsg_v0_2_0.price.dissect(buffer, index, packet, parent)

  -- Size: u32
  index, size = databento_marketdata_live_lsg_v0_2_0.size.dissect(buffer, index, packet, parent)

  -- Action: c_char
  index, action = databento_marketdata_live_lsg_v0_2_0.action.dissect(buffer, index, packet, parent)

  -- Side: c_char
  index, side = databento_marketdata_live_lsg_v0_2_0.side.dissect(buffer, index, packet, parent)

  -- Flags: Struct of 8 fields
  index, flags = databento_marketdata_live_lsg_v0_2_0.flags.dissect(buffer, index, packet, parent)

  -- Depth: u8
  index, depth = databento_marketdata_live_lsg_v0_2_0.depth.dissect(buffer, index, packet, parent)

  -- Ts Recv: u64
  index, ts_recv = databento_marketdata_live_lsg_v0_2_0.ts_recv.dissect(buffer, index, packet, parent)

  -- Ts In Delta: i32
  index, ts_in_delta = databento_marketdata_live_lsg_v0_2_0.ts_in_delta.dissect(buffer, index, packet, parent)

  -- Sequence: u32
  index, sequence = databento_marketdata_live_lsg_v0_2_0.sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Msg
databento_marketdata_live_lsg_v0_2_0.trade_msg.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.trade_msg, buffer(offset, 0))
    local index = databento_marketdata_live_lsg_v0_2_0.trade_msg.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = databento_marketdata_live_lsg_v0_2_0.trade_msg.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return databento_marketdata_live_lsg_v0_2_0.trade_msg.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Record Body: Branch

databento_marketdata_live_lsg_v0_2_0.record_body = {}

-- Dispatch: Record Body
databento_marketdata_live_lsg_v0_2_0.record_body.dispatch = {
  [0] = databento_marketdata_live_lsg_v0_2_0.trade_msg.dissect,
  [1] = databento_marketdata_live_lsg_v0_2_0.mbp_1_msg.dissect,
  [10] = databento_marketdata_live_lsg_v0_2_0.mbp_10_msg.dissect,
  [17] = databento_marketdata_live_lsg_v0_2_0.ohlcv_msg.dissect,
  [18] = databento_marketdata_live_lsg_v0_2_0.status_msg.dissect,
  [19] = databento_marketdata_live_lsg_v0_2_0.instrument_def_msg.dissect,
  [20] = databento_marketdata_live_lsg_v0_2_0.imbalance_msg.dissect,
  [21] = databento_marketdata_live_lsg_v0_2_0.error_msg.dissect,
  [22] = databento_marketdata_live_lsg_v0_2_0.symbol_mapping_msg.dissect,
  [23] = databento_marketdata_live_lsg_v0_2_0.system_msg.dissect,
  [24] = databento_marketdata_live_lsg_v0_2_0.stat_msg.dissect,
  [32] = databento_marketdata_live_lsg_v0_2_0.ohlcv_msg.dissect,
  [33] = databento_marketdata_live_lsg_v0_2_0.ohlcv_msg.dissect,
  [34] = databento_marketdata_live_lsg_v0_2_0.ohlcv_msg.dissect,
  [35] = databento_marketdata_live_lsg_v0_2_0.ohlcv_msg.dissect,
  [36] = databento_marketdata_live_lsg_v0_2_0.ohlcv_msg.dissect,
  [160] = databento_marketdata_live_lsg_v0_2_0.mbo_msg.dissect,
  [177] = databento_marketdata_live_lsg_v0_2_0.cmbp_1_msg.dissect,
  [192] = databento_marketdata_live_lsg_v0_2_0.cbbo_msg.dissect,
  [193] = databento_marketdata_live_lsg_v0_2_0.cbbo_msg.dissect,
  [194] = databento_marketdata_live_lsg_v0_2_0.cmbp_1_msg.dissect,
  [195] = databento_marketdata_live_lsg_v0_2_0.bbo_msg.dissect,
  [196] = databento_marketdata_live_lsg_v0_2_0.bbo_msg.dissect,
}

-- Dissect: Record Body
databento_marketdata_live_lsg_v0_2_0.record_body.dissect = function(buffer, offset, packet, parent, rtype)
  local dissect = databento_marketdata_live_lsg_v0_2_0.record_body.dispatch[rtype]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Record Header: DBN common header of every record

databento_marketdata_live_lsg_v0_2_0.record_header = {}

-- Size: Record Header
databento_marketdata_live_lsg_v0_2_0.record_header.size =
  databento_marketdata_live_lsg_v0_2_0.record_length.size + 
  databento_marketdata_live_lsg_v0_2_0.rtype.size + 
  databento_marketdata_live_lsg_v0_2_0.publisher_id.size + 
  databento_marketdata_live_lsg_v0_2_0.instrument_id.size + 
  databento_marketdata_live_lsg_v0_2_0.ts_event.size

-- Display: Record Header
databento_marketdata_live_lsg_v0_2_0.record_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Record Header
databento_marketdata_live_lsg_v0_2_0.record_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Record Length: u8
  index, record_length = databento_marketdata_live_lsg_v0_2_0.record_length.dissect(buffer, index, packet, parent)

  -- Rtype: u8
  index, rtype = databento_marketdata_live_lsg_v0_2_0.rtype.dissect(buffer, index, packet, parent)

  -- Publisher Id: u16
  index, publisher_id = databento_marketdata_live_lsg_v0_2_0.publisher_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: u32
  index, instrument_id = databento_marketdata_live_lsg_v0_2_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Ts Event: u64
  index, ts_event = databento_marketdata_live_lsg_v0_2_0.ts_event.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Record Header
databento_marketdata_live_lsg_v0_2_0.record_header.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.record_header, buffer(offset, 0))
    local index = databento_marketdata_live_lsg_v0_2_0.record_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = databento_marketdata_live_lsg_v0_2_0.record_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return databento_marketdata_live_lsg_v0_2_0.record_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Record: A DBN record: the common header, the record its rtype selects, and the ts_out trailer
-- when the metadata asks for it

databento_marketdata_live_lsg_v0_2_0.record = {}

-- Display: Record
databento_marketdata_live_lsg_v0_2_0.record.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Record
databento_marketdata_live_lsg_v0_2_0.record.fields = function(buffer, offset, packet, parent, size_of_record)
  local index = offset

  -- Record Header: Struct of 5 fields
  index, record_header = databento_marketdata_live_lsg_v0_2_0.record_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Rtype
  local rtype = buffer(index - 15, 1):uint()

  -- Record Body: Runtime Type with 15 branches
  index = databento_marketdata_live_lsg_v0_2_0.record_body.dissect(buffer, index, packet, parent, rtype)

  -- Runtime optional field: Ts Out Time
  local ts_out_time = nil

  local ts_out_time_exists = (databento_marketdata_live_lsg_v0_2_0.ts_out.current or 0) == 1

  if ts_out_time_exists then
    index, ts_out_time = databento_marketdata_live_lsg_v0_2_0.ts_out_time.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Record
databento_marketdata_live_lsg_v0_2_0.record.dissect = function(buffer, offset, packet, parent, size_of_record)
  local index = offset + size_of_record

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.record, buffer(offset, 0))
    local decoded, failure = pcall(databento_marketdata_live_lsg_v0_2_0.record.fields, bounded, offset, packet, parent, size_of_record)
    if not decoded then
      undecoded(failure, parent, omi_databento_marketdata_live_lsg_v0_2_0.experts.undecoded, "Record does not decode within its "..size_of_record.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_databento_marketdata_live_lsg_v0_2_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Record reads "..(failure - offset).." of its "..size_of_record.." bytes")
    end
    tree.set_len(parent, size_of_record)
    local display = databento_marketdata_live_lsg_v0_2_0.record.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(databento_marketdata_live_lsg_v0_2_0.record.fields, bounded, offset, packet, parent, size_of_record)
    if not decoded then
      undecoded(failure, parent, omi_databento_marketdata_live_lsg_v0_2_0.experts.undecoded, "Record does not decode within its "..size_of_record.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_databento_marketdata_live_lsg_v0_2_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Record reads "..(failure - offset).." of its "..size_of_record.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Record
local record_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < databento_marketdata_live_lsg_v0_2_0.record_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index, 1):uint() * 4

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-----------------------------------------------------------------------
-- Mapping Interval: The resolution of a symbol for a date range

databento_marketdata_live_lsg_v0_2_0.mapping_interval = {}

-- Size: Mapping Interval
databento_marketdata_live_lsg_v0_2_0.mapping_interval.size =
  databento_marketdata_live_lsg_v0_2_0.start_date.size + 
  databento_marketdata_live_lsg_v0_2_0.end_date.size + 
  databento_marketdata_live_lsg_v0_2_0.mapped_symbol.size

-- Display: Mapping Interval
databento_marketdata_live_lsg_v0_2_0.mapping_interval.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mapping Interval
databento_marketdata_live_lsg_v0_2_0.mapping_interval.fields = function(buffer, offset, packet, parent, mapping_interval_index)
  local index = offset

  -- Implicit Mapping Interval Index
  if mapping_interval_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.mapping_interval_index, mapping_interval_index)
    tree.set_generated(iteration)
  end

  -- Start Date: u32
  index, start_date = databento_marketdata_live_lsg_v0_2_0.start_date.dissect(buffer, index, packet, parent)

  -- End Date: u32
  index, end_date = databento_marketdata_live_lsg_v0_2_0.end_date.dissect(buffer, index, packet, parent)

  -- Mapped Symbol: [c_char; 71]
  index, mapped_symbol = databento_marketdata_live_lsg_v0_2_0.mapped_symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mapping Interval
databento_marketdata_live_lsg_v0_2_0.mapping_interval.dissect = function(buffer, offset, packet, parent, mapping_interval_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.mapping_interval, buffer(offset, 0))
    local index = databento_marketdata_live_lsg_v0_2_0.mapping_interval.fields(buffer, offset, packet, parent, mapping_interval_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = databento_marketdata_live_lsg_v0_2_0.mapping_interval.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return databento_marketdata_live_lsg_v0_2_0.mapping_interval.fields(buffer, offset, packet, parent, mapping_interval_index)
  end
end

-----------------------------------------------------------------------
-- Symbol Mapping: The mappings of one raw symbol

databento_marketdata_live_lsg_v0_2_0.symbol_mapping = {}

-- Calculate size of: Symbol Mapping
databento_marketdata_live_lsg_v0_2_0.symbol_mapping.size = function(buffer, offset)
  local index = 0

  index = index + databento_marketdata_live_lsg_v0_2_0.raw_symbol_in.size

  index = index + databento_marketdata_live_lsg_v0_2_0.interval_count.size

  -- Calculate field size from count
  local mapping_interval_count = buffer(offset + index - 4, 4):le_uint()
  index = index + mapping_interval_count * 79

  return index
end

-- Display: Symbol Mapping
databento_marketdata_live_lsg_v0_2_0.symbol_mapping.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Mapping
databento_marketdata_live_lsg_v0_2_0.symbol_mapping.fields = function(buffer, offset, packet, parent, symbol_mapping_index)
  local index = offset

  -- Implicit Symbol Mapping Index
  if symbol_mapping_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.symbol_mapping_index, symbol_mapping_index)
    tree.set_generated(iteration)
  end

  -- Raw Symbol In: [c_char; 71]
  index, raw_symbol_in = databento_marketdata_live_lsg_v0_2_0.raw_symbol_in.dissect(buffer, index, packet, parent)

  -- Interval Count: u32
  index, interval_count = databento_marketdata_live_lsg_v0_2_0.interval_count.dissect(buffer, index, packet, parent)

  -- Repeating: Mapping Interval
  for mapping_interval_index = 1, interval_count do
    index, mapping_interval = databento_marketdata_live_lsg_v0_2_0.mapping_interval.dissect(buffer, index, packet, parent, mapping_interval_index)
  end

  return index
end

-- Dissect: Symbol Mapping
databento_marketdata_live_lsg_v0_2_0.symbol_mapping.dissect = function(buffer, offset, packet, parent, symbol_mapping_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.symbol_mapping, buffer(offset, 0))
    local index = databento_marketdata_live_lsg_v0_2_0.symbol_mapping.fields(buffer, offset, packet, parent, symbol_mapping_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = databento_marketdata_live_lsg_v0_2_0.symbol_mapping.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return databento_marketdata_live_lsg_v0_2_0.symbol_mapping.fields(buffer, offset, packet, parent, symbol_mapping_index)
  end
end

-----------------------------------------------------------------------
-- Metadata: DBN metadata header, once at the start of a file or stream

databento_marketdata_live_lsg_v0_2_0.metadata = {}

-- Display: Metadata
databento_marketdata_live_lsg_v0_2_0.metadata.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Metadata
databento_marketdata_live_lsg_v0_2_0.metadata.fields = function(buffer, offset, packet, parent, size_of_metadata)
  local index = offset

  -- Magic: [u8; 3]
  index, magic = databento_marketdata_live_lsg_v0_2_0.magic.dissect(buffer, index, packet, parent)

  -- Version: u8
  index, version = databento_marketdata_live_lsg_v0_2_0.version.dissect(buffer, index, packet, parent)

  -- Metadata Length: u32
  index, metadata_length = databento_marketdata_live_lsg_v0_2_0.metadata_length.dissect(buffer, index, packet, parent)

  -- Dataset: [c_char; 16]
  index, dataset = databento_marketdata_live_lsg_v0_2_0.dataset.dissect(buffer, index, packet, parent)

  -- Schema: u16
  index, schema = databento_marketdata_live_lsg_v0_2_0.schema.dissect(buffer, index, packet, parent)

  -- Start: u64
  index, start = databento_marketdata_live_lsg_v0_2_0.start.dissect(buffer, index, packet, parent)

  -- End: u64
  index, end_ = databento_marketdata_live_lsg_v0_2_0.end_.dissect(buffer, index, packet, parent)

  -- Limit: u64
  index, limit = databento_marketdata_live_lsg_v0_2_0.limit.dissect(buffer, index, packet, parent)

  -- Stype In: u8
  index, stype_in = databento_marketdata_live_lsg_v0_2_0.stype_in.dissect(buffer, index, packet, parent)

  -- Stype Out: u8
  index, stype_out = databento_marketdata_live_lsg_v0_2_0.stype_out.dissect(buffer, index, packet, parent)

  -- Ts Out: u8
  index, ts_out = databento_marketdata_live_lsg_v0_2_0.ts_out.dissect(buffer, index, packet, parent)

  -- Store Ts Out Value
  databento_marketdata_live_lsg_v0_2_0.ts_out.current = ts_out

  if not packet.visited then
    databento_marketdata_live_lsg_v0_2_0.conversation.current.ts_out.last = ts_out
  end

  -- Symbol Cstr Len: u16
  index, symbol_cstr_len = databento_marketdata_live_lsg_v0_2_0.symbol_cstr_len.dissect(buffer, index, packet, parent)

  -- Metadata Reserved: [u8; 53]
  if show.padding then
    index, metadata_reserved = databento_marketdata_live_lsg_v0_2_0.metadata_reserved.dissect(buffer, index, packet, parent)
  else
    index = index + databento_marketdata_live_lsg_v0_2_0.metadata_reserved.size
  end

  -- Schema Definition Length: u32
  index, schema_definition_length = databento_marketdata_live_lsg_v0_2_0.schema_definition_length.dissect(buffer, index, packet, parent)

  -- Runtime Size Of: Schema Definition
  index, schema_definition = databento_marketdata_live_lsg_v0_2_0.schema_definition.dissect(buffer, index, packet, parent, schema_definition_length)

  -- Symbols Count: u32
  index, symbols_count = databento_marketdata_live_lsg_v0_2_0.symbols_count.dissect(buffer, index, packet, parent)

  -- Repeating: Symbol
  for symbol_index = 1, symbols_count do
    index, symbol = databento_marketdata_live_lsg_v0_2_0.symbol.dissect(buffer, index, packet, parent, symbol_index)
  end

  -- Partial Count: u32
  index, partial_count = databento_marketdata_live_lsg_v0_2_0.partial_count.dissect(buffer, index, packet, parent)

  -- Repeating: Partial Symbol
  for partial_symbol_index = 1, partial_count do
    index, partial_symbol = databento_marketdata_live_lsg_v0_2_0.partial_symbol.dissect(buffer, index, packet, parent, partial_symbol_index)
  end

  -- Not Found Count: u32
  index, not_found_count = databento_marketdata_live_lsg_v0_2_0.not_found_count.dissect(buffer, index, packet, parent)

  -- Repeating: Not Found Symbol
  for not_found_symbol_index = 1, not_found_count do
    index, not_found_symbol = databento_marketdata_live_lsg_v0_2_0.not_found_symbol.dissect(buffer, index, packet, parent, not_found_symbol_index)
  end

  -- Mappings Count: u32
  index, mappings_count = databento_marketdata_live_lsg_v0_2_0.mappings_count.dissect(buffer, index, packet, parent)

  -- Repeating: Symbol Mapping
  for symbol_mapping_index = 1, mappings_count do
    index, symbol_mapping = databento_marketdata_live_lsg_v0_2_0.symbol_mapping.dissect(buffer, index, packet, parent, symbol_mapping_index)
  end

  -- Runtime Size Of: Metadata Padding
  local size_of_metadata_padding = offset + size_of_metadata - index

  -- Metadata Padding: [u8]
  index, metadata_padding = databento_marketdata_live_lsg_v0_2_0.metadata_padding.dissect(buffer, index, packet, parent, size_of_metadata_padding)

  return index
end

-- Dissect: Metadata
databento_marketdata_live_lsg_v0_2_0.metadata.dissect = function(buffer, offset, packet, parent, size_of_metadata)
  local index = offset + size_of_metadata

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.metadata, buffer(offset, 0))
    local decoded, failure = pcall(databento_marketdata_live_lsg_v0_2_0.metadata.fields, bounded, offset, packet, parent, size_of_metadata)
    if not decoded then
      undecoded(failure, parent, omi_databento_marketdata_live_lsg_v0_2_0.experts.undecoded, "Metadata does not decode within its "..size_of_metadata.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_databento_marketdata_live_lsg_v0_2_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Metadata reads "..(failure - offset).." of its "..size_of_metadata.." bytes")
    end
    tree.set_len(parent, size_of_metadata)
    local display = databento_marketdata_live_lsg_v0_2_0.metadata.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(databento_marketdata_live_lsg_v0_2_0.metadata.fields, bounded, offset, packet, parent, size_of_metadata)
    if not decoded then
      undecoded(failure, parent, omi_databento_marketdata_live_lsg_v0_2_0.experts.undecoded, "Metadata does not decode within its "..size_of_metadata.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_databento_marketdata_live_lsg_v0_2_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Metadata reads "..(failure - offset).." of its "..size_of_metadata.." bytes")
    end

    return index
  end
end

-----------------------------------------------------------------------
-- Authentication Response: The gateway sends this response following the client's authentication
-- request (success, and error or session_id)

databento_marketdata_live_lsg_v0_2_0.authentication_response = {}

-- Calculate size of: Authentication Response
databento_marketdata_live_lsg_v0_2_0.authentication_response.size = function(buffer, offset)
  local index = 0

  index = index + databento_marketdata_live_lsg_v0_2_0.control_fields.size(buffer, offset + index)

  return index
end

-- Display: Authentication Response
databento_marketdata_live_lsg_v0_2_0.authentication_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Authentication Response
databento_marketdata_live_lsg_v0_2_0.authentication_response.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Control Fields: 0 Byte Ascii String
  index, control_fields = databento_marketdata_live_lsg_v0_2_0.control_fields.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Authentication Response
databento_marketdata_live_lsg_v0_2_0.authentication_response.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.authentication_response, buffer(offset, 0))
    local index = databento_marketdata_live_lsg_v0_2_0.authentication_response.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = databento_marketdata_live_lsg_v0_2_0.authentication_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return databento_marketdata_live_lsg_v0_2_0.authentication_response.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Challenge Request: The gateway sends this message immediately following the greeting message to
-- authenticate the client (cram: a randomly-generated challenge string)

databento_marketdata_live_lsg_v0_2_0.challenge_request = {}

-- Calculate size of: Challenge Request
databento_marketdata_live_lsg_v0_2_0.challenge_request.size = function(buffer, offset)
  local index = 0

  index = index + databento_marketdata_live_lsg_v0_2_0.control_fields.size(buffer, offset + index)

  return index
end

-- Display: Challenge Request
databento_marketdata_live_lsg_v0_2_0.challenge_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Challenge Request
databento_marketdata_live_lsg_v0_2_0.challenge_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Control Fields: 0 Byte Ascii String
  index, control_fields = databento_marketdata_live_lsg_v0_2_0.control_fields.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Challenge Request
databento_marketdata_live_lsg_v0_2_0.challenge_request.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.challenge_request, buffer(offset, 0))
    local index = databento_marketdata_live_lsg_v0_2_0.challenge_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = databento_marketdata_live_lsg_v0_2_0.challenge_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return databento_marketdata_live_lsg_v0_2_0.challenge_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Greeting: The message sent by the gateway immediately after a client connects (lsg_version: the
-- live gateway version)

databento_marketdata_live_lsg_v0_2_0.greeting = {}

-- Calculate size of: Greeting
databento_marketdata_live_lsg_v0_2_0.greeting.size = function(buffer, offset)
  local index = 0

  index = index + databento_marketdata_live_lsg_v0_2_0.control_fields.size(buffer, offset + index)

  return index
end

-- Display: Greeting
databento_marketdata_live_lsg_v0_2_0.greeting.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Greeting
databento_marketdata_live_lsg_v0_2_0.greeting.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Control Fields: 0 Byte Ascii String
  index, control_fields = databento_marketdata_live_lsg_v0_2_0.control_fields.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Greeting
databento_marketdata_live_lsg_v0_2_0.greeting.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.greeting, buffer(offset, 0))
    local index = databento_marketdata_live_lsg_v0_2_0.greeting.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = databento_marketdata_live_lsg_v0_2_0.greeting.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return databento_marketdata_live_lsg_v0_2_0.greeting.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Gateway Stream: The gateway's control messages, then the DBN stream: its metadata, then records

databento_marketdata_live_lsg_v0_2_0.gateway_stream = {}

-- Verify required size of Tcp packet
databento_marketdata_live_lsg_v0_2_0.gateway_stream.requiredsize = function(buffer)
  return buffer:len() >= 1
end

-- Remaining Bytes For: Greeting
local greeting_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- The element runs to the first terminator byte: scan for it
  local terminator = 10
  local current = 0
  while current < remaining and buffer(index + current, 1):uint() ~= terminator do
    current = current + 1
  end

  -- The terminator is not in the bytes available yet: ask for one more segment
  if current >= remaining then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- The element includes the terminator byte it ends on
  current = current + 1

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-- Remaining Bytes For: Challenge Request
local challenge_request_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- The element runs to the first terminator byte: scan for it
  local terminator = 10
  local current = 0
  while current < remaining and buffer(index + current, 1):uint() ~= terminator do
    current = current + 1
  end

  -- The terminator is not in the bytes available yet: ask for one more segment
  if current >= remaining then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- The element includes the terminator byte it ends on
  current = current + 1

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-- Remaining Bytes For: Authentication Response
local authentication_response_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- The element runs to the first terminator byte: scan for it
  local terminator = 10
  local current = 0
  while current < remaining and buffer(index + current, 1):uint() ~= terminator do
    current = current + 1
  end

  -- The terminator is not in the bytes available yet: ask for one more segment
  if current >= remaining then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- The element includes the terminator byte it ends on
  current = current + 1

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-- Remaining Bytes For: Metadata
local metadata_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if the size can be read
  if remaining < 4 + databento_marketdata_live_lsg_v0_2_0.metadata_length.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index + 4, 4):le_uint() + 8

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-- Dissect Gateway Stream
databento_marketdata_live_lsg_v0_2_0.gateway_stream.dissect = function(buffer, packet, parent)
  -- establish this dissection's context: its place in the stream and the stored values before it
  local data = databento_marketdata_live_lsg_v0_2_0.conversation.data(packet)
  local context = databento_marketdata_live_lsg_v0_2_0.stream_place.context(data, packet)
  databento_marketdata_live_lsg_v0_2_0.ts_out.current = context.ts_out
  databento_marketdata_live_lsg_v0_2_0.conversation.current = data

  local index = 0
  local place = context.place

  -- Greeting: read once, at the start of the stream
  if place < 1 then
    local available, size_of_greeting = greeting_bytes_remaining(buffer, index, buffer:len())

    if available <= 0 then
      -- More bytes needed, so set packet information
      packet.desegment_offset = index
      packet.desegment_len = -(available)

      -- Claim the whole buffer: tcp keeps the bytes from desegment_offset for reassembly
      return buffer:len()
    end

    -- Greeting: Struct of 1 fields
    index, greeting = databento_marketdata_live_lsg_v0_2_0.greeting.dissect(buffer, index, packet, parent)

    place = databento_marketdata_live_lsg_v0_2_0.stream_place.advance(data, packet, 1)
  end

  -- Challenge Request: read once, at the start of the stream
  if place < 2 then
    local available, size_of_challenge_request = challenge_request_bytes_remaining(buffer, index, buffer:len())

    if available <= 0 then
      -- More bytes needed, so set packet information
      packet.desegment_offset = index
      packet.desegment_len = -(available)

      -- Claim the whole buffer: tcp keeps the bytes from desegment_offset for reassembly
      return buffer:len()
    end

    -- Challenge Request: Struct of 1 fields
    index, challenge_request = databento_marketdata_live_lsg_v0_2_0.challenge_request.dissect(buffer, index, packet, parent)

    place = databento_marketdata_live_lsg_v0_2_0.stream_place.advance(data, packet, 2)
  end

  -- Authentication Response: read once, at the start of the stream
  if place < 3 then
    local available, size_of_authentication_response = authentication_response_bytes_remaining(buffer, index, buffer:len())

    if available <= 0 then
      -- More bytes needed, so set packet information
      packet.desegment_offset = index
      packet.desegment_len = -(available)

      -- Claim the whole buffer: tcp keeps the bytes from desegment_offset for reassembly
      return buffer:len()
    end

    -- Authentication Response: Struct of 1 fields
    index, authentication_response = databento_marketdata_live_lsg_v0_2_0.authentication_response.dissect(buffer, index, packet, parent)

    place = databento_marketdata_live_lsg_v0_2_0.stream_place.advance(data, packet, 3)
  end

  -- Metadata: read once, at the start of the stream
  if place < 4 then
    local available, size_of_metadata = metadata_bytes_remaining(buffer, index, buffer:len())

    if available <= 0 then
      -- More bytes needed, so set packet information
      packet.desegment_offset = index
      packet.desegment_len = -(available)

      -- Claim the whole buffer: tcp keeps the bytes from desegment_offset for reassembly
      return buffer:len()
    end

    -- Dependency element: Metadata Length
    local metadata_length = buffer(index + 4, 4):le_uint()

    -- Runtime Size Of: Metadata
    local size_of_metadata = metadata_length + 8

    -- Metadata: Struct of 24 fields
    index, metadata = databento_marketdata_live_lsg_v0_2_0.metadata.dissect(buffer, index, packet, parent, size_of_metadata)

    place = databento_marketdata_live_lsg_v0_2_0.stream_place.advance(data, packet, 4)
  end

  -- Dependency for Record
  local end_of_payload = buffer:len()

  -- Record: Struct of 3 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_record = record_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_record < 16 then
      parent:add_proto_expert_info(omi_databento_marketdata_live_lsg_v0_2_0.experts.record_length_too_small, "Record of "..size_of_record.." bytes ends inside its Record Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_record):tvb()
      index = databento_marketdata_live_lsg_v0_2_0.record.dissect(frame, index, packet, parent, size_of_record)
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
-- Text Functions
-----------------------------------------------------------------------

-- Pairs of a text from start (one based): offset (zero based) and length of each delimited pair, and its name and the offset and size of its value either side of the first separator
databento_marketdata_live_lsg_v0_2_0.text_pairs = function(text, start, delimiter, separator)
  local found = {}
  while start <= #text do
    local stop = text:find(delimiter, start, true)
    if stop == nil then
      stop = #text + 1
    end
    if stop > start then
      local pair = { offset = start - 1, length = stop - start }
      local at = text:find(separator, start, true)
      if at ~= nil and at < stop then
        pair.name = text:sub(start, at - 1)
        pair.value = at - 1 + #separator
        pair.size = stop - at - #separator
      end
      found[#found + 1] = pair
    end
    start = stop + #delimiter
  end
  return found
end

-- Params of a text at an offset: its "|" delimited pairs, "=" between token and value; a token written alone has no value
databento_marketdata_live_lsg_v0_2_0.text_params = function(text, offset)
  local delimiter, separator, terminator = "|", "=", "\010"
  if text:sub(-#terminator) == terminator then
    text = text:sub(1, -#terminator - 1)
  end
  local params = databento_marketdata_live_lsg_v0_2_0.text_pairs(text, 1, delimiter, separator)
  for _, param in ipairs(params) do
    if param.name ~= nil then
      param.content = text:sub(param.value + 1, param.value + param.size)
      param.token = param.name
    else
      param.token = text:sub(param.offset + 1, param.offset + param.length)
      param.content = ""
      param.alone = true
    end
    param.offset = offset + param.offset
  end
  return params
end

-- Escape sequences a payload writes: the sequence, the character it stands for, and where it is written as itself
databento_marketdata_live_lsg_v0_2_0.text_escapes = {
}

-- Text of a value with its escapes read back, but those written as themselves where the value is
databento_marketdata_live_lsg_v0_2_0.text_unescaped = function(text, where)
  return text
end

-- Text of the first param carrying a token, its escapes read back; nil when none does
databento_marketdata_live_lsg_v0_2_0.text_value = function(params, token, where)
  for _, param in ipairs(params) do
    if param.token == token then
      return databento_marketdata_live_lsg_v0_2_0.text_unescaped(param.content, where)
    end
  end
  return nil
end

-- Read String: text, as sent
databento_marketdata_live_lsg_v0_2_0.text_read_string_ = function(text)
  return text, text
end

-- Read Number: a whole number within its token's minimum and maximum
databento_marketdata_live_lsg_v0_2_0.text_read_number = function(text, tag)
  if not text:match("^[+-]?%d+$") then
    return nil
  end
  local value = tonumber(text)
  if value < tag.minimum or value > tag.maximum then
    return nil
  end
  return value, text
end


-----------------------------------------------------------------------
-- Text Tokens
-----------------------------------------------------------------------

-- Auth (auth): string
-- The authentication response. Generated based on the client API key and the cram challenge sent by the gateway. See authentication for a detailed walkthrough of the process.
databento_marketdata_live_lsg_v0_2_0.authentication_request_auth = { name = "Auth", field = omi_databento_marketdata_live_lsg_v0_2_0.fields.authentication_request_auth, read = databento_marketdata_live_lsg_v0_2_0.text_read_string_ }

-- Compression (compression): string
-- The compression to be used for the data sent by the gateway. Defaults to none.
databento_marketdata_live_lsg_v0_2_0.authentication_request_compression = { name = "Compression", field = omi_databento_marketdata_live_lsg_v0_2_0.fields.authentication_request_compression, read = databento_marketdata_live_lsg_v0_2_0.text_read_string_ }
databento_marketdata_live_lsg_v0_2_0.authentication_request_compression.names = {
  ["none"] = "None",
  ["zstd"] = "Zstd",
}

-- Dataset (dataset): string
-- The dataset code (string identifier). Must be one of the values from metadata.list_datasets.
databento_marketdata_live_lsg_v0_2_0.authentication_request_dataset = { name = "Dataset", field = omi_databento_marketdata_live_lsg_v0_2_0.fields.authentication_request_dataset, read = databento_marketdata_live_lsg_v0_2_0.text_read_string_ }

-- Encoding (encoding): string
-- The encoding to be used for the data sent by the gateway. Defaults to dbn.
databento_marketdata_live_lsg_v0_2_0.authentication_request_encoding = { name = "Encoding", field = omi_databento_marketdata_live_lsg_v0_2_0.fields.authentication_request_encoding, read = databento_marketdata_live_lsg_v0_2_0.text_read_string_ }
databento_marketdata_live_lsg_v0_2_0.authentication_request_encoding.names = {
  ["dbn"] = "Dbn",
  ["json"] = "Json",
}

-- Heartbeat Interval S (heartbeat_interval_s): uint32_t
-- Overrides the interval in seconds at which the gateway will send heartbeat records. Defaults to the gateway's default interval. Must be between 5 and 1800 seconds.
databento_marketdata_live_lsg_v0_2_0.authentication_request_heartbeat_interval_s = { name = "Heartbeat Interval S", field = omi_databento_marketdata_live_lsg_v0_2_0.fields.authentication_request_heartbeat_interval_s, minimum = 0, maximum = 4294967295, read = databento_marketdata_live_lsg_v0_2_0.text_read_number }

-- Pretty Px (pretty_px): int8_t
-- If set to 1, the gateway will format fixed-precision fields as a decimal string. Only applicable for JSON encoding. Defaults to 0.
databento_marketdata_live_lsg_v0_2_0.authentication_request_pretty_px = { name = "Pretty Px", field = omi_databento_marketdata_live_lsg_v0_2_0.fields.authentication_request_pretty_px, minimum = -128, maximum = 127, read = databento_marketdata_live_lsg_v0_2_0.text_read_number }

-- Pretty Ts (pretty_ts): int8_t
-- If set to 1, the gateway will format timestamp fields as ISO 8601 strings. Only applicable for JSON encoding. Defaults to 0.
databento_marketdata_live_lsg_v0_2_0.authentication_request_pretty_ts = { name = "Pretty Ts", field = omi_databento_marketdata_live_lsg_v0_2_0.fields.authentication_request_pretty_ts, minimum = -128, maximum = 127, read = databento_marketdata_live_lsg_v0_2_0.text_read_number }

-- Slow Reader Behavior (slow_reader_behavior): string
-- The slow reader behavior to be used for the session. Defaults to skip.
databento_marketdata_live_lsg_v0_2_0.authentication_request_slow_reader_behavior = { name = "Slow Reader Behavior", field = omi_databento_marketdata_live_lsg_v0_2_0.fields.authentication_request_slow_reader_behavior, read = databento_marketdata_live_lsg_v0_2_0.text_read_string_ }
databento_marketdata_live_lsg_v0_2_0.authentication_request_slow_reader_behavior.names = {
  ["skip"] = "Skip",
  ["warn"] = "Warn",
}

-- Ts Out (ts_out): int8_t
-- If set to 1, the gateway will prepend the timestamp at which the message was processed to every data record. Defaults to 0.
databento_marketdata_live_lsg_v0_2_0.authentication_request_ts_out = { name = "Ts Out", field = omi_databento_marketdata_live_lsg_v0_2_0.fields.authentication_request_ts_out, minimum = -128, maximum = 127, read = databento_marketdata_live_lsg_v0_2_0.text_read_number }

-- Error (error): string
-- A description of the authentication error if the client was not successfully authenticated.
databento_marketdata_live_lsg_v0_2_0.authentication_response_error = { name = "Error", field = omi_databento_marketdata_live_lsg_v0_2_0.fields.authentication_response_error, read = databento_marketdata_live_lsg_v0_2_0.text_read_string_ }

-- Session Id (session_id): string
-- A unique identifier representing the established session.
databento_marketdata_live_lsg_v0_2_0.authentication_response_session_id = { name = "Session Id", field = omi_databento_marketdata_live_lsg_v0_2_0.fields.authentication_response_session_id, read = databento_marketdata_live_lsg_v0_2_0.text_read_string_ }

-- Success (success): string
-- Set to 1 if the client was successfully authenticated, 0 otherwise.
databento_marketdata_live_lsg_v0_2_0.authentication_response_success = { name = "Success", field = omi_databento_marketdata_live_lsg_v0_2_0.fields.authentication_response_success, read = databento_marketdata_live_lsg_v0_2_0.text_read_string_ }
databento_marketdata_live_lsg_v0_2_0.authentication_response_success.names = {
  ["1"] = "Authenticated",
  ["0"] = "Not Authenticated",
}

-- Cram (cram): string
-- A randomly-generated challenge string. Must be encoded by the client into the response.
databento_marketdata_live_lsg_v0_2_0.challenge_request_cram = { name = "Cram", field = omi_databento_marketdata_live_lsg_v0_2_0.fields.challenge_request_cram, read = databento_marketdata_live_lsg_v0_2_0.text_read_string_ }

-- Lsg Version (lsg_version): string
-- The live gateway version.
databento_marketdata_live_lsg_v0_2_0.greeting_lsg_version = { name = "Lsg Version", field = omi_databento_marketdata_live_lsg_v0_2_0.fields.greeting_lsg_version, read = databento_marketdata_live_lsg_v0_2_0.text_read_string_ }

-- Start Session (start_session): ignored
-- The value sent here is irrelevant.
databento_marketdata_live_lsg_v0_2_0.session_start_start_session = { name = "Start Session", field = omi_databento_marketdata_live_lsg_v0_2_0.fields.session_start_start_session, read = databento_marketdata_live_lsg_v0_2_0.text_read_string_ }

-- Id (id): uint32_t
-- A numerical identifier for the subscription.
databento_marketdata_live_lsg_v0_2_0.subscription_request_id = { name = "Id", field = omi_databento_marketdata_live_lsg_v0_2_0.fields.subscription_request_id, minimum = 0, maximum = 4294967295, read = databento_marketdata_live_lsg_v0_2_0.text_read_number }

-- Is Last (is_last): int8_t
-- 0 indicates more requests will be sent with the same parameters other than symbols and the gateway should wait to process the request. is_last=1 is the default and instructs the gateway to process the request immediately.
databento_marketdata_live_lsg_v0_2_0.subscription_request_is_last = { name = "Is Last", field = omi_databento_marketdata_live_lsg_v0_2_0.fields.subscription_request_is_last, minimum = -128, maximum = 127, read = databento_marketdata_live_lsg_v0_2_0.text_read_number }
databento_marketdata_live_lsg_v0_2_0.subscription_request_is_last.names = {
  ["0"] = "More",
  ["1"] = "Last",
}

-- Schema (schema): string
-- The data record schema code (string identifier). Must be one of the values from metadata.list_schemas.
databento_marketdata_live_lsg_v0_2_0.subscription_request_schema = { name = "Schema", field = omi_databento_marketdata_live_lsg_v0_2_0.fields.subscription_request_schema, read = databento_marketdata_live_lsg_v0_2_0.text_read_string_ }

-- Snapshot (snapshot): int8_t
-- Request subscription with snapshot. When snapshot=1, start must be absent.
databento_marketdata_live_lsg_v0_2_0.subscription_request_snapshot = { name = "Snapshot", field = omi_databento_marketdata_live_lsg_v0_2_0.fields.subscription_request_snapshot, minimum = -128, maximum = 127, read = databento_marketdata_live_lsg_v0_2_0.text_read_number }

-- Start (start): string or uint64_t
-- The inclusive start of subscription replay. Filters on ts_event except for CBBO and BBO schemas, which filter on ts_recv. Takes an ISO 8601 string or a UNIX timestamp in nanoseconds. Must be within the last 24 hours. Pass 0 to request all available data. Cannot be specified after the session is started.
databento_marketdata_live_lsg_v0_2_0.subscription_request_start = { name = "Start", field = omi_databento_marketdata_live_lsg_v0_2_0.fields.subscription_request_start, read = databento_marketdata_live_lsg_v0_2_0.text_read_string_ }

-- Stype In (stype_in): string
-- The symbology type of input symbols.
databento_marketdata_live_lsg_v0_2_0.subscription_request_stype_in = { name = "Stype In", field = omi_databento_marketdata_live_lsg_v0_2_0.fields.subscription_request_stype_in, read = databento_marketdata_live_lsg_v0_2_0.text_read_string_ }
databento_marketdata_live_lsg_v0_2_0.subscription_request_stype_in.names = {
  ["raw_symbol"] = "Raw Symbol",
  ["instrument_id"] = "Instrument Id",
  ["continuous"] = "Continuous",
  ["parent"] = "Parent",
}

-- Symbols (symbols): string
-- A comma-separated list of symbols to filter for. Setting this value to ALL_SYMBOLS will subscribe to all the symbols in the dataset.
databento_marketdata_live_lsg_v0_2_0.subscription_request_symbols = { name = "Symbols", field = omi_databento_marketdata_live_lsg_v0_2_0.fields.subscription_request_symbols, read = databento_marketdata_live_lsg_v0_2_0.text_read_string_ }

-- Is Last (is_last): int8_t
-- 0 indicates more requests will be sent with the same parameters other than symbols and the gateway should wait to process the request. is_last=1 is the default and instructs the gateway to process the request immediately.
databento_marketdata_live_lsg_v0_2_0.unsubscribe_request_is_last = { name = "Is Last", field = omi_databento_marketdata_live_lsg_v0_2_0.fields.unsubscribe_request_is_last, minimum = -128, maximum = 127, read = databento_marketdata_live_lsg_v0_2_0.text_read_number }
databento_marketdata_live_lsg_v0_2_0.unsubscribe_request_is_last.names = {
  ["0"] = "More",
  ["1"] = "Last",
}

-- Schema (schema): string
-- The data record schema to unsubscribe from.
databento_marketdata_live_lsg_v0_2_0.unsubscribe_request_schema = { name = "Schema", field = omi_databento_marketdata_live_lsg_v0_2_0.fields.unsubscribe_request_schema, read = databento_marketdata_live_lsg_v0_2_0.text_read_string_ }

-- Stype In (stype_in): string
-- The symbology type of input symbols. Must be one of raw_symbol, parent, or instrument_id.
databento_marketdata_live_lsg_v0_2_0.unsubscribe_request_stype_in = { name = "Stype In", field = omi_databento_marketdata_live_lsg_v0_2_0.fields.unsubscribe_request_stype_in, read = databento_marketdata_live_lsg_v0_2_0.text_read_string_ }
databento_marketdata_live_lsg_v0_2_0.unsubscribe_request_stype_in.names = {
  ["raw_symbol"] = "Raw Symbol",
  ["parent"] = "Parent",
  ["instrument_id"] = "Instrument Id",
}

-- Symbols (symbols): string
-- A comma-separated list of symbols to unsubscribe from. Setting this value to ALL_SYMBOLS will remove every symbol for the schema.
databento_marketdata_live_lsg_v0_2_0.unsubscribe_request_symbols = { name = "Symbols", field = omi_databento_marketdata_live_lsg_v0_2_0.fields.unsubscribe_request_symbols, read = databento_marketdata_live_lsg_v0_2_0.text_read_string_ }

-- Unsubscribe (unsubscribe):
-- Identifies the message as an unsubscribe request. Must be the first field. A value can be given, such as unsubscribe=0, but it's ignored.
databento_marketdata_live_lsg_v0_2_0.unsubscribe_request_unsubscribe = { name = "Unsubscribe", field = omi_databento_marketdata_live_lsg_v0_2_0.fields.unsubscribe_request_unsubscribe, read = databento_marketdata_live_lsg_v0_2_0.text_read_string_ }

-- Dissect the param of a known token: its value read as its type, shown by name, by its bits or by what it reports; an empty value of a nullable type is a null
databento_marketdata_live_lsg_v0_2_0.text_token = function(buffer, param, packet, parent, tag, errors)
  local range = buffer(param.offset, param.length)
  local text = databento_marketdata_live_lsg_v0_2_0.text_unescaped(param.content, tag.where)
  local label = tag.name.." ("..param.token.."): "
  if text == "" and tag.nullable then
    return tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.text_null, range, tag.name, label.."null"), text
  end
  local value, shown = tag.read(text, tag)
  if value == nil then
    local item = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.text_raw, range, text, label..text)
    item:add_proto_expert_info(omi_databento_marketdata_live_lsg_v0_2_0.experts.invalid_value, tag.name.." does not read as its type: "..text)
    return item, text
  end
  local unknown = false
  if tag.names ~= nil then
    local name = tag.names[text]
    if name == nil then
      unknown = true
      shown = "Unknown ("..text..")"
    else
      shown = name.." ("..text..")"
    end
  end
  local item = tree.add(parent, tag.field, range, value, label..shown)
  if unknown then
    item:add_proto_expert_info(omi_databento_marketdata_live_lsg_v0_2_0.experts.unknown_value, tag.name.." value "..text.." is not one the model names")
  end
  return item, text
end


-----------------------------------------------------------------------
-- Text Messages
-----------------------------------------------------------------------

-- Dissect the params of a message: a param that is no token=value pair, and an unknown token, are shown as sent and flagged; a token the message does not carry, and a mandatory token it lacks, are flagged
databento_marketdata_live_lsg_v0_2_0.text_fields = function(buffer, packet, parent, params, message)
  local seen = {}
  for _, param in ipairs(params) do
    local range = buffer(param.offset, param.length)
    local tag = message.tags and message.tags[param.token]
    if tag == nil then
      local text = databento_marketdata_live_lsg_v0_2_0.text_unescaped(param.content, nil)
      local item = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.text_raw, range, text, "Token "..param.token..": "..text)
      if message.tags ~= nil then
        item:add_proto_expert_info(omi_databento_marketdata_live_lsg_v0_2_0.experts.unknown_token, "Unknown token: "..param.token)
      end
    elseif param.alone then
      tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.text_raw, range, param.token, tag.name.." ("..param.token..")")
      seen[param.token] = true
    else
      databento_marketdata_live_lsg_v0_2_0.text_token(buffer, param, packet, parent, tag, message.errors)
      seen[param.token] = true
    end
  end
  if message.mandatory ~= nil then
    for _, token in ipairs(message.mandatory) do
      if not seen[token] then
        parent:add_proto_expert_info(omi_databento_marketdata_live_lsg_v0_2_0.experts.missing_token, "Mandatory token "..message.codes[token].." ("..token..") missing from "..message.name)
      end
    end
  end
end

-- Authentication Request Message (Authentication Request)
-- Authenticates the session against the gateway and sets the dataset for the session.
-- mandatory: Auth (auth), Dataset (dataset)
-- optional: Encoding (encoding), Compression (compression), Ts Out (ts_out), Pretty Px (pretty_px), Pretty Ts (pretty_ts), Heartbeat Interval S (heartbeat_interval_s), Slow Reader Behavior (slow_reader_behavior)
databento_marketdata_live_lsg_v0_2_0.authentication_request_message = {}
databento_marketdata_live_lsg_v0_2_0.authentication_request_message.name = "Authentication Request"

-- Tokens: Authentication Request Message
databento_marketdata_live_lsg_v0_2_0.authentication_request_message.tags = {
  ["auth"] = databento_marketdata_live_lsg_v0_2_0.authentication_request_auth,
  ["dataset"] = databento_marketdata_live_lsg_v0_2_0.authentication_request_dataset,
  ["encoding"] = databento_marketdata_live_lsg_v0_2_0.authentication_request_encoding,
  ["compression"] = databento_marketdata_live_lsg_v0_2_0.authentication_request_compression,
  ["ts_out"] = databento_marketdata_live_lsg_v0_2_0.authentication_request_ts_out,
  ["pretty_px"] = databento_marketdata_live_lsg_v0_2_0.authentication_request_pretty_px,
  ["pretty_ts"] = databento_marketdata_live_lsg_v0_2_0.authentication_request_pretty_ts,
  ["heartbeat_interval_s"] = databento_marketdata_live_lsg_v0_2_0.authentication_request_heartbeat_interval_s,
  ["slow_reader_behavior"] = databento_marketdata_live_lsg_v0_2_0.authentication_request_slow_reader_behavior,
}

-- Codes: Authentication Request Message
databento_marketdata_live_lsg_v0_2_0.authentication_request_message.codes = { ["auth"] = "Auth", ["dataset"] = "Dataset", ["encoding"] = "Encoding", ["compression"] = "Compression", ["ts_out"] = "Ts Out", ["pretty_px"] = "Pretty Px", ["pretty_ts"] = "Pretty Ts", ["heartbeat_interval_s"] = "Heartbeat Interval S", ["slow_reader_behavior"] = "Slow Reader Behavior" }

-- Mandatory: Authentication Request Message
databento_marketdata_live_lsg_v0_2_0.authentication_request_message.mandatory = { "auth", "dataset" }

-- Dissect: Authentication Request Message
databento_marketdata_live_lsg_v0_2_0.authentication_request_message.dissect = function(buffer, offset, size, packet, parent, params)
  parent = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.authentication_request_message, buffer(offset, size), "Authentication Request")
  databento_marketdata_live_lsg_v0_2_0.text_fields(buffer, packet, parent, params, databento_marketdata_live_lsg_v0_2_0.authentication_request_message)
  return offset + size
end

-- Authentication Response Message (Authentication Response)
-- The gateway sends this response following the client's authentication request.
-- mandatory: Success (success)
-- optional: Error (error), Session Id (session_id)
databento_marketdata_live_lsg_v0_2_0.authentication_response_message = {}
databento_marketdata_live_lsg_v0_2_0.authentication_response_message.name = "Authentication Response"

-- Tokens: Authentication Response Message
databento_marketdata_live_lsg_v0_2_0.authentication_response_message.tags = {
  ["success"] = databento_marketdata_live_lsg_v0_2_0.authentication_response_success,
  ["error"] = databento_marketdata_live_lsg_v0_2_0.authentication_response_error,
  ["session_id"] = databento_marketdata_live_lsg_v0_2_0.authentication_response_session_id,
}

-- Codes: Authentication Response Message
databento_marketdata_live_lsg_v0_2_0.authentication_response_message.codes = { ["success"] = "Success", ["error"] = "Error", ["session_id"] = "Session Id" }

-- Mandatory: Authentication Response Message
databento_marketdata_live_lsg_v0_2_0.authentication_response_message.mandatory = { "success" }

-- Dissect: Authentication Response Message
databento_marketdata_live_lsg_v0_2_0.authentication_response_message.dissect = function(buffer, offset, size, packet, parent, params)
  parent = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.authentication_response_message, buffer(offset, size), "Authentication Response")
  databento_marketdata_live_lsg_v0_2_0.text_fields(buffer, packet, parent, params, databento_marketdata_live_lsg_v0_2_0.authentication_response_message)
  return offset + size
end

-- Challenge Request Message (Challenge Request)
-- The gateway sends this message immediately following the greeting message to authenticate the client.
-- mandatory: Cram (cram)
-- optional: none
databento_marketdata_live_lsg_v0_2_0.challenge_request_message = {}
databento_marketdata_live_lsg_v0_2_0.challenge_request_message.name = "Challenge Request"

-- Tokens: Challenge Request Message
databento_marketdata_live_lsg_v0_2_0.challenge_request_message.tags = {
  ["cram"] = databento_marketdata_live_lsg_v0_2_0.challenge_request_cram,
}

-- Codes: Challenge Request Message
databento_marketdata_live_lsg_v0_2_0.challenge_request_message.codes = { ["cram"] = "Cram" }

-- Mandatory: Challenge Request Message
databento_marketdata_live_lsg_v0_2_0.challenge_request_message.mandatory = { "cram" }

-- Dissect: Challenge Request Message
databento_marketdata_live_lsg_v0_2_0.challenge_request_message.dissect = function(buffer, offset, size, packet, parent, params)
  parent = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.challenge_request_message, buffer(offset, size), "Challenge Request")
  databento_marketdata_live_lsg_v0_2_0.text_fields(buffer, packet, parent, params, databento_marketdata_live_lsg_v0_2_0.challenge_request_message)
  return offset + size
end

-- Greeting Message (Greeting)
-- The message sent by the gateway immediately after a client connects.
-- mandatory: Lsg Version (lsg_version)
-- optional: none
databento_marketdata_live_lsg_v0_2_0.greeting_message = {}
databento_marketdata_live_lsg_v0_2_0.greeting_message.name = "Greeting"

-- Tokens: Greeting Message
databento_marketdata_live_lsg_v0_2_0.greeting_message.tags = {
  ["lsg_version"] = databento_marketdata_live_lsg_v0_2_0.greeting_lsg_version,
}

-- Codes: Greeting Message
databento_marketdata_live_lsg_v0_2_0.greeting_message.codes = { ["lsg_version"] = "Lsg Version" }

-- Mandatory: Greeting Message
databento_marketdata_live_lsg_v0_2_0.greeting_message.mandatory = { "lsg_version" }

-- Dissect: Greeting Message
databento_marketdata_live_lsg_v0_2_0.greeting_message.dissect = function(buffer, offset, size, packet, parent, params)
  parent = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.greeting_message, buffer(offset, size), "Greeting")
  databento_marketdata_live_lsg_v0_2_0.text_fields(buffer, packet, parent, params, databento_marketdata_live_lsg_v0_2_0.greeting_message)
  return offset + size
end

-- Session Start Message (Session Start)
-- After receiving this message, the gateway will start streaming data records to the client.
-- mandatory: Start Session (start_session)
-- optional: none
databento_marketdata_live_lsg_v0_2_0.session_start_message = {}
databento_marketdata_live_lsg_v0_2_0.session_start_message.name = "Session Start"

-- Tokens: Session Start Message
databento_marketdata_live_lsg_v0_2_0.session_start_message.tags = {
  ["start_session"] = databento_marketdata_live_lsg_v0_2_0.session_start_start_session,
}

-- Codes: Session Start Message
databento_marketdata_live_lsg_v0_2_0.session_start_message.codes = { ["start_session"] = "Start Session" }

-- Mandatory: Session Start Message
databento_marketdata_live_lsg_v0_2_0.session_start_message.mandatory = { "start_session" }

-- Dissect: Session Start Message
databento_marketdata_live_lsg_v0_2_0.session_start_message.dissect = function(buffer, offset, size, packet, parent, params)
  parent = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.session_start_message, buffer(offset, size), "Session Start")
  databento_marketdata_live_lsg_v0_2_0.text_fields(buffer, packet, parent, params, databento_marketdata_live_lsg_v0_2_0.session_start_message)
  return offset + size
end

-- Subscription Request Message (Subscription Request)
-- Add a new subscription to the session.
-- mandatory: Schema (schema), Stype In (stype_in), Symbols (symbols)
-- optional: Start (start), Snapshot (snapshot), Id (id), Is Last (is_last)
databento_marketdata_live_lsg_v0_2_0.subscription_request_message = {}
databento_marketdata_live_lsg_v0_2_0.subscription_request_message.name = "Subscription Request"

-- Tokens: Subscription Request Message
databento_marketdata_live_lsg_v0_2_0.subscription_request_message.tags = {
  ["schema"] = databento_marketdata_live_lsg_v0_2_0.subscription_request_schema,
  ["stype_in"] = databento_marketdata_live_lsg_v0_2_0.subscription_request_stype_in,
  ["symbols"] = databento_marketdata_live_lsg_v0_2_0.subscription_request_symbols,
  ["start"] = databento_marketdata_live_lsg_v0_2_0.subscription_request_start,
  ["snapshot"] = databento_marketdata_live_lsg_v0_2_0.subscription_request_snapshot,
  ["id"] = databento_marketdata_live_lsg_v0_2_0.subscription_request_id,
  ["is_last"] = databento_marketdata_live_lsg_v0_2_0.subscription_request_is_last,
}

-- Codes: Subscription Request Message
databento_marketdata_live_lsg_v0_2_0.subscription_request_message.codes = { ["schema"] = "Schema", ["stype_in"] = "Stype In", ["symbols"] = "Symbols", ["start"] = "Start", ["snapshot"] = "Snapshot", ["id"] = "Id", ["is_last"] = "Is Last" }

-- Mandatory: Subscription Request Message
databento_marketdata_live_lsg_v0_2_0.subscription_request_message.mandatory = { "schema", "stype_in", "symbols" }

-- Dissect: Subscription Request Message
databento_marketdata_live_lsg_v0_2_0.subscription_request_message.dissect = function(buffer, offset, size, packet, parent, params)
  parent = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.subscription_request_message, buffer(offset, size), "Subscription Request")
  databento_marketdata_live_lsg_v0_2_0.text_fields(buffer, packet, parent, params, databento_marketdata_live_lsg_v0_2_0.subscription_request_message)
  return offset + size
end

-- Unsubscribe Request Message (Unsubscribe Request)
-- Remove the specified symbols from the session's subscriptions for a schema.
-- mandatory: Unsubscribe (unsubscribe), Schema (schema), Stype In (stype_in), Symbols (symbols)
-- optional: Is Last (is_last)
databento_marketdata_live_lsg_v0_2_0.unsubscribe_request_message = {}
databento_marketdata_live_lsg_v0_2_0.unsubscribe_request_message.name = "Unsubscribe Request"

-- Tokens: Unsubscribe Request Message
databento_marketdata_live_lsg_v0_2_0.unsubscribe_request_message.tags = {
  ["unsubscribe"] = databento_marketdata_live_lsg_v0_2_0.unsubscribe_request_unsubscribe,
  ["schema"] = databento_marketdata_live_lsg_v0_2_0.unsubscribe_request_schema,
  ["stype_in"] = databento_marketdata_live_lsg_v0_2_0.unsubscribe_request_stype_in,
  ["symbols"] = databento_marketdata_live_lsg_v0_2_0.unsubscribe_request_symbols,
  ["is_last"] = databento_marketdata_live_lsg_v0_2_0.unsubscribe_request_is_last,
}

-- Codes: Unsubscribe Request Message
databento_marketdata_live_lsg_v0_2_0.unsubscribe_request_message.codes = { ["unsubscribe"] = "Unsubscribe", ["schema"] = "Schema", ["stype_in"] = "Stype In", ["symbols"] = "Symbols", ["is_last"] = "Is Last" }

-- Mandatory: Unsubscribe Request Message
databento_marketdata_live_lsg_v0_2_0.unsubscribe_request_message.mandatory = { "unsubscribe", "schema", "stype_in", "symbols" }

-- Dissect: Unsubscribe Request Message
databento_marketdata_live_lsg_v0_2_0.unsubscribe_request_message.dissect = function(buffer, offset, size, packet, parent, params)
  parent = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.unsubscribe_request_message, buffer(offset, size), "Unsubscribe Request")
  databento_marketdata_live_lsg_v0_2_0.text_fields(buffer, packet, parent, params, databento_marketdata_live_lsg_v0_2_0.unsubscribe_request_message)
  return offset + size
end

databento_marketdata_live_lsg_v0_2_0.text = {}

-- Messages: server, in the order a text is tried for them, each by the token it is known by
databento_marketdata_live_lsg_v0_2_0.text.server = {
  { name = "Greeting", tag = "lsg_version", message = databento_marketdata_live_lsg_v0_2_0.greeting_message },
  { name = "Challenge Request", tag = "cram", message = databento_marketdata_live_lsg_v0_2_0.challenge_request_message },
  { name = "Authentication Response", tag = "success", message = databento_marketdata_live_lsg_v0_2_0.authentication_response_message },
}

-- Messages: client, in the order a text is tried for them, each by the token it is known by
databento_marketdata_live_lsg_v0_2_0.text.client = {
  { name = "Authentication Request", tag = "auth", message = databento_marketdata_live_lsg_v0_2_0.authentication_request_message },
  { name = "Unsubscribe Request", tag = "unsubscribe", message = databento_marketdata_live_lsg_v0_2_0.unsubscribe_request_message },
  { name = "Subscription Request", tag = "schema", message = databento_marketdata_live_lsg_v0_2_0.subscription_request_message },
  { name = "Session Start", tag = "start_session", message = databento_marketdata_live_lsg_v0_2_0.session_start_message },
}

-- Tokens a text's params carry, each with the text of the first carrying it
databento_marketdata_live_lsg_v0_2_0.text.carried = function(params)
  local carried = {}
  for _, param in ipairs(params) do
    if param.token ~= nil and carried[param.token] == nil then
      carried[param.token] = databento_marketdata_live_lsg_v0_2_0.text_unescaped(param.content, nil)
    end
  end
  return carried
end

-- Message of a side that the tokens carried select: the first known by one of them, or by its value; else the one nothing selects
databento_marketdata_live_lsg_v0_2_0.text.message = function(side, carried)
  local valued = false
  for _, entry in ipairs(side) do
    if entry.tag == nil then
      if not valued then
        return entry.message
      end
    elseif carried[entry.tag] ~= nil then
      if entry.value == nil or entry.value == carried[entry.tag] then
        return entry.message
      end
      valued = true
    end
  end
  return nil
end


-----------------------------------------------------------------------
-- Dissect Text
-----------------------------------------------------------------------

-- Dissect: Control Fields, as a text
databento_marketdata_live_lsg_v0_2_0.control_fields.dissect = function(buffer, offset, packet, parent, size)
  size = size or databento_marketdata_live_lsg_v0_2_0.control_fields.size(buffer, offset)
  local params = databento_marketdata_live_lsg_v0_2_0.text_params(buffer(offset, size):raw(), offset)
  if #params == 0 then
    return offset + size
  end

  local name = nil
  local message = databento_marketdata_live_lsg_v0_2_0.text.message(databento_marketdata_live_lsg_v0_2_0.text.side, databento_marketdata_live_lsg_v0_2_0.text.carried(params))
  if message == nil then
    local item = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0.fields.control_fields, buffer(offset, size))
    item:add_proto_expert_info(omi_databento_marketdata_live_lsg_v0_2_0.experts.unknown_message, "No token of the text is one a message is known by")
    name = "Unknown Message"
    databento_marketdata_live_lsg_v0_2_0.text_fields(buffer, packet, item, params, { name = name })
  else
    message.dissect(buffer, offset, size, packet, parent, params)
    name = message.name
  end
  packet.cols.info:append(name.." ")

  return offset + size, name
end

-- Gateway Stream: its text is the server side's
databento_marketdata_live_lsg_v0_2_0.gateway_stream.records = databento_marketdata_live_lsg_v0_2_0.gateway_stream.dissect
databento_marketdata_live_lsg_v0_2_0.gateway_stream.dissect = function(buffer, packet, parent)
  databento_marketdata_live_lsg_v0_2_0.text.side = databento_marketdata_live_lsg_v0_2_0.text.server
  return databento_marketdata_live_lsg_v0_2_0.gateway_stream.records(buffer, packet, parent)
end

-- Client Stream: its text is the client side's
databento_marketdata_live_lsg_v0_2_0.client_stream.records = databento_marketdata_live_lsg_v0_2_0.client_stream.dissect
databento_marketdata_live_lsg_v0_2_0.client_stream.dissect = function(buffer, packet, parent)
  databento_marketdata_live_lsg_v0_2_0.text.side = databento_marketdata_live_lsg_v0_2_0.text.client
  return databento_marketdata_live_lsg_v0_2_0.client_stream.records(buffer, packet, parent)
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_databento_marketdata_live_lsg_v0_2_0.init()
  databento_marketdata_live_lsg_v0_2_0.ts_out.current = nil
  databento_marketdata_live_lsg_v0_2_0.conversation.current = nil
  databento_marketdata_live_lsg_v0_2_0.conversation.flows = {}
end

-- Connection roles for Databento MarketData Live Lsg 0.2.0: Client is the initiator, Server is the acceptor
-- Initiator endpoint of each conversation, recorded from its first frame
local initiators = {}

-- Conversations whose first frame proved to be the acceptor's: the heuristic swaps the sides
local swapped = {}

-- Endpoint key of an address and port
local function endpoint(address, port)
  return tostring(address)..":"..tostring(port)
end


-- Conversation key, the same in both directions
local function conversation(packet)
  local source = endpoint(packet.src, packet.src_port)
  local destination = endpoint(packet.dst, packet.dst_port)

  if source < destination then
    return source.." "..destination
  end

  return destination.." "..source
end


-- Connection role of the frame's sender
databento_marketdata_live_lsg_v0_2_0.role = function(packet, buffer)
  if omi_databento_marketdata_live_lsg_v0_2_0.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_databento_marketdata_live_lsg_v0_2_0.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_databento_marketdata_live_lsg_v0_2_0.prefs.acceptor_port

  if acceptor_port ~= 0 and packet.dst_port == acceptor_port then
    return "initiator"
  end

  if acceptor_port ~= 0 and packet.src_port == acceptor_port then
    return "acceptor"
  end

  local key = conversation(packet)
  local sender = endpoint(packet.src, packet.src_port)

  if initiators[key] == nil then
    initiators[key] = sender
  end

  local sender_initiated = initiators[key] == sender

  if omi_databento_marketdata_live_lsg_v0_2_0.prefs.swap_sides then
    sender_initiated = not sender_initiated
  end

  if swapped[key] then
    sender_initiated = not sender_initiated
  end

  if sender_initiated then
    return "initiator"
  end

  return "acceptor"
end


-- Swap the resolved sides of the frame's conversation
databento_marketdata_live_lsg_v0_2_0.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Databento MarketData Live Lsg 0.2.0
function omi_databento_marketdata_live_lsg_v0_2_0.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_databento_marketdata_live_lsg_v0_2_0.name

  local role = databento_marketdata_live_lsg_v0_2_0.role(packet, buffer)

  if role == "initiator" then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0, buffer(), omi_databento_marketdata_live_lsg_v0_2_0.description, "("..buffer:len().." Bytes)")
    return databento_marketdata_live_lsg_v0_2_0.client_stream.dissect(buffer, packet, protocol)
  end

  -- Dissect protocol
  local protocol = tree.add(parent, omi_databento_marketdata_live_lsg_v0_2_0, buffer(), omi_databento_marketdata_live_lsg_v0_2_0.description, "("..buffer:len().." Bytes)")
  return databento_marketdata_live_lsg_v0_2_0.gateway_stream.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Databento MarketData Live Lsg 0.2.0 (Tcp)
local function omi_databento_marketdata_live_lsg_v0_2_0_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not databento_marketdata_live_lsg_v0_2_0.gateway_stream.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_databento_marketdata_live_lsg_v0_2_0
  omi_databento_marketdata_live_lsg_v0_2_0.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Databento MarketData Live Lsg 0.2.0 (Tcp)
local function omi_databento_marketdata_live_lsg_v0_2_0_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not databento_marketdata_live_lsg_v0_2_0.client_stream.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_databento_marketdata_live_lsg_v0_2_0
  omi_databento_marketdata_live_lsg_v0_2_0.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Databento MarketData Live Lsg 0.2.0 (Tcp): apply the heuristic of the sender's connection role
local function omi_databento_marketdata_live_lsg_v0_2_0_tcp_heuristic(buffer, packet, parent)
  local role = databento_marketdata_live_lsg_v0_2_0.role(packet)
  local initiator = omi_databento_marketdata_live_lsg_v0_2_0_tcp_initiator_heuristic
  local acceptor = omi_databento_marketdata_live_lsg_v0_2_0_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  databento_marketdata_live_lsg_v0_2_0.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  databento_marketdata_live_lsg_v0_2_0.swap(packet)

  return false
end

-- Register Heuristics for Databento MarketData Live Lsg 0.2.0
omi_databento_marketdata_live_lsg_v0_2_0:register_heuristic("tcp", omi_databento_marketdata_live_lsg_v0_2_0_tcp_heuristic)

-- Register Databento MarketData Live Lsg 0.2.0 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_databento_marketdata_live_lsg_v0_2_0)
-- Initiator endpoint of each conversation whose text has told it
local told = {}

-- Role of a text's sender: the side with a message its tags select, nil where both have one or neither does
databento_marketdata_live_lsg_v0_2_0.text.sender = function(buffer)
  local text = buffer:raw(0, math.min(buffer:len(), 4096))
  local terminator = "\010"
  local stop = terminator ~= "" and text:find(terminator, 1, true)
  if stop then
    text = text:sub(1, stop - 1)
  end

  local carried = databento_marketdata_live_lsg_v0_2_0.text.carried(databento_marketdata_live_lsg_v0_2_0.text_params(text, 0))
  local initiator = databento_marketdata_live_lsg_v0_2_0.text.message(databento_marketdata_live_lsg_v0_2_0.text.client, carried) ~= nil
  local acceptor = databento_marketdata_live_lsg_v0_2_0.text.message(databento_marketdata_live_lsg_v0_2_0.text.server, carried) ~= nil
  if initiator == acceptor then
    return nil
  end
  return initiator and "initiator" or "acceptor"
end

-- Connection role of the frame's sender: as the conversation's text told it, unless a preference states it
databento_marketdata_live_lsg_v0_2_0.text.resolve = databento_marketdata_live_lsg_v0_2_0.role
databento_marketdata_live_lsg_v0_2_0.role = function(packet, buffer)
  local prefs = omi_databento_marketdata_live_lsg_v0_2_0.prefs
  if prefs.assume_role ~= 0 or prefs.acceptor_port ~= 0 or prefs.swap_sides then
    return databento_marketdata_live_lsg_v0_2_0.text.resolve(packet, buffer)
  end

  local key = conversation(packet)
  if told[key] == nil and buffer ~= nil then
    local sender = databento_marketdata_live_lsg_v0_2_0.text.sender(buffer)
    if sender == "initiator" then
      told[key] = endpoint(packet.src, packet.src_port)
    elseif sender == "acceptor" then
      told[key] = endpoint(packet.dst, packet.dst_port)
    end
  end

  if told[key] == nil then
    return databento_marketdata_live_lsg_v0_2_0.text.resolve(packet, buffer)
  end
  return told[key] == endpoint(packet.src, packet.src_port) and "initiator" or "acceptor"
end

