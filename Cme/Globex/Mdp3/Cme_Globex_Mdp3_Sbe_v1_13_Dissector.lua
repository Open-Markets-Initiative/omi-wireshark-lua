-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Cme Globex Mdp3 Sbe 1.13 Protocol
local omi_cme_globex_mdp3_sbe_v1_13 = Proto("Omi.Cme.Globex.Mdp3.Sbe.v1.13", "Cme Globex Mdp3 Sbe 1.13")

-- Protocol table
local cme_globex_mdp3_sbe_v1_13 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Cme Globex Mdp3 Sbe 1.13 Fields
omi_cme_globex_mdp3_sbe_v1_13.fields.access_key_id = ProtoField.new("Access Key Id", "cme.globex.mdp3.sbe.v1.13.accesskeyid", ftypes.STRING, nil, nil, nil, "Contains the AccessKeyID assigned to this session on this port")
omi_cme_globex_mdp3_sbe_v1_13.fields.actual = ProtoField.new("Actual", "cme.globex.mdp3.sbe.v1.13.actual", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_cme_globex_mdp3_sbe_v1_13.fields.aggressor_indicator = ProtoField.new("Aggressor Indicator", "cme.globex.mdp3.sbe.v1.13.aggressorindicator", ftypes.UINT8, nil, nil, nil, "Aggressor Indicator 1=Aggressor Order 0=Passive Order")
omi_cme_globex_mdp3_sbe_v1_13.fields.aggressor_side = ProtoField.new("Aggressor Side", "cme.globex.mdp3.sbe.v1.13.aggressorside", ftypes.UINT8, nil, nil, nil, "Indicates which side is the aggressor or if there is no aggressor")
omi_cme_globex_mdp3_sbe_v1_13.fields.alt_min_price_increment = ProtoField.new("Alt Min Price Increment", "cme.globex.mdp3.sbe.v1.13.altminpriceincrement", ftypes.DOUBLE, nil, nil, nil, "New sub-tick which is only available for order entry when certain conditions are met, tick value which corresponds to the Alt Min Quote Life")
omi_cme_globex_mdp3_sbe_v1_13.fields.alt_min_quote_life = ProtoField.new("Alt Min Quote Life", "cme.globex.mdp3.sbe.v1.13.altminquotelife", ftypes.UINT32, nil, nil, nil, "MQL duration in number of microseconds applied to orders at AltMinPriceIncrement")
omi_cme_globex_mdp3_sbe_v1_13.fields.alt_price_increment_constraint = ProtoField.new("Alt Price Increment Constraint", "cme.globex.mdp3.sbe.v1.13.altpriceincrementconstraint", ftypes.DOUBLE, nil, nil, nil, "Minimum price offset better than the best Standard Tick order for an order to be allowed into the market")
omi_cme_globex_mdp3_sbe_v1_13.fields.appl_id = ProtoField.new("Appl Id", "cme.globex.mdp3.sbe.v1.13.applid", ftypes.INT16, nil, nil, nil, "The channel ID as defined in the XML Configuration file")
omi_cme_globex_mdp3_sbe_v1_13.fields.asset = ProtoField.new("Asset", "cme.globex.mdp3.sbe.v1.13.asset", ftypes.STRING, nil, nil, nil, "Product Code within Security Group specified")
omi_cme_globex_mdp3_sbe_v1_13.fields.block_length = ProtoField.new("Block Length", "cme.globex.mdp3.sbe.v1.13.blocklength", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.block_trade_eligible = ProtoField.new("Block Trade Eligible", "cme.globex.mdp3.sbe.v1.13.blocktradeeligible", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000004, "BlockTradeEligible")
omi_cme_globex_mdp3_sbe_v1_13.fields.broken_date_end = ProtoField.new("Broken Date End", "cme.globex.mdp3.sbe.v1.13.brokendateend", ftypes.UINT16, nil, nil, nil, "End date of a broken date period")
omi_cme_globex_mdp3_sbe_v1_13.fields.broken_date_guid = ProtoField.new("Broken Date Guid", "cme.globex.mdp3.sbe.v1.13.brokendateguid", ftypes.UINT64, nil, nil, nil, "External unique broken date Instrument ID")
omi_cme_globex_mdp3_sbe_v1_13.fields.broken_date_security_id = ProtoField.new("Broken Date Security Id", "cme.globex.mdp3.sbe.v1.13.brokendatesecurityid", ftypes.INT32, nil, nil, nil, "Broken date Instrument Globex Security ID")
omi_cme_globex_mdp3_sbe_v1_13.fields.broken_date_start = ProtoField.new("Broken Date Start", "cme.globex.mdp3.sbe.v1.13.brokendatestart", ftypes.UINT16, nil, nil, nil, "Start date of a broken date period")
omi_cme_globex_mdp3_sbe_v1_13.fields.broken_date_term_type = ProtoField.new("Broken Date Term Type", "cme.globex.mdp3.sbe.v1.13.brokendatetermtype", ftypes.UINT8, nil, nil, nil, "Optionally used in tailor made repo contracts and defines the type of broken dates as requested by trader. Null = Not applicable, 0 = Custom, 1 = Quarterly, 2 = Monthly")
omi_cme_globex_mdp3_sbe_v1_13.fields.broken_dates_group = ProtoField.new("Broken Dates Group", "cme.globex.mdp3.sbe.v1.13.brokendatesgroup", ftypes.STRING, nil, nil, nil, "This group indicates the number of broken dates and references individual broken contracts in user defined tailor made repo. Applicable only to tailor made repos requested by traders with broken dates")
omi_cme_globex_mdp3_sbe_v1_13.fields.broken_dates_groups = ProtoField.new("Broken Dates Groups", "cme.globex.mdp3.sbe.v1.13.brokendatesgroups", ftypes.STRING, nil, nil, nil, "NoBrokenDates Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.cfi_code = ProtoField.new("Cfi Code", "cme.globex.mdp3.sbe.v1.13.cficode", ftypes.STRING, nil, nil, nil, "ISO standard instrument categorization code")
omi_cme_globex_mdp3_sbe_v1_13.fields.channel_reset_group = ProtoField.new("Channel Reset Group", "cme.globex.mdp3.sbe.v1.13.channelresetgroup", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message")
omi_cme_globex_mdp3_sbe_v1_13.fields.channel_reset_groups = ProtoField.new("Channel Reset Groups", "cme.globex.mdp3.sbe.v1.13.channelresetgroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.cleared_volume = ProtoField.new("Cleared Volume", "cme.globex.mdp3.sbe.v1.13.clearedvolume", ftypes.INT32, nil, nil, nil, "The total cleared volume of instrument traded during the prior trading session.")
omi_cme_globex_mdp3_sbe_v1_13.fields.collateral_market_price = ProtoField.new("Collateral Market Price", "cme.globex.mdp3.sbe.v1.13.collateralmarketprice", ftypes.DOUBLE, nil, nil, nil, "Market price of the collateral, either from external market sources or a result of trading activity on the platform. Clean price")
omi_cme_globex_mdp3_sbe_v1_13.fields.collateral_market_value_group = ProtoField.new("Collateral Market Value Group", "cme.globex.mdp3.sbe.v1.13.collateralmarketvaluegroup", ftypes.STRING, nil, nil, nil, "Number of data blocks listed in the Incremental message")
omi_cme_globex_mdp3_sbe_v1_13.fields.collateral_market_value_groups = ProtoField.new("Collateral Market Value Groups", "cme.globex.mdp3.sbe.v1.13.collateralmarketvaluegroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.contract_multiplier = ProtoField.new("Contract Multiplier", "cme.globex.mdp3.sbe.v1.13.contractmultiplier", ftypes.INT32, nil, nil, nil, "Number of deliverable units per instrument, e.g., peak days in maturity month or number of calendar days in maturity month")
omi_cme_globex_mdp3_sbe_v1_13.fields.contract_multiplier_unit = ProtoField.new("Contract Multiplier Unit", "cme.globex.mdp3.sbe.v1.13.contractmultiplierunit", ftypes.INT8, nil, nil, nil, "Indicates the type of multiplier being applied to the product. Optionally used in combination with tag 231-ContractMultiplier")
omi_cme_globex_mdp3_sbe_v1_13.fields.country_of_issue = ProtoField.new("Country Of Issue", "cme.globex.mdp3.sbe.v1.13.countryofissue", ftypes.STRING, nil, nil, nil, "Country of Origin, ISO alpha-2 country code")
omi_cme_globex_mdp3_sbe_v1_13.fields.coupon_day_count = ProtoField.new("Coupon Day Count", "cme.globex.mdp3.sbe.v1.13.coupondaycount", ftypes.STRING, nil, nil, nil, "The day count convention used in interest calculations for a bond or an interest bearing security")
omi_cme_globex_mdp3_sbe_v1_13.fields.coupon_frequency_period = ProtoField.new("Coupon Frequency Period", "cme.globex.mdp3.sbe.v1.13.couponfrequencyperiod", ftypes.UINT16, nil, nil, nil, "Time unit multiplier for the frequency of the bond's coupon payment")
omi_cme_globex_mdp3_sbe_v1_13.fields.coupon_frequency_unit = ProtoField.new("Coupon Frequency Unit", "cme.globex.mdp3.sbe.v1.13.couponfrequencyunit", ftypes.STRING, nil, nil, nil, "Time unit associated with the frequency of the bond's coupon payment")
omi_cme_globex_mdp3_sbe_v1_13.fields.coupon_rate = ProtoField.new("Coupon Rate", "cme.globex.mdp3.sbe.v1.13.couponrate", ftypes.DOUBLE, nil, nil, nil, "The rate of interest that, when multiplied by the principal, par value, or face value of a bond, provides the currency amount of the periodic interest payment")
omi_cme_globex_mdp3_sbe_v1_13.fields.currency = ProtoField.new("Currency", "cme.globex.mdp3.sbe.v1.13.currency", ftypes.STRING, nil, nil, nil, "Identifies currency used for price")
omi_cme_globex_mdp3_sbe_v1_13.fields.current_chunk = ProtoField.new("Current Chunk", "cme.globex.mdp3.sbe.v1.13.currentchunk", ftypes.UINT32, nil, nil, nil, "Chunk sequence")
omi_cme_globex_mdp3_sbe_v1_13.fields.daily_product_eligibility = ProtoField.new("Daily Product Eligibility", "cme.globex.mdp3.sbe.v1.13.dailyproducteligibility", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00020000, "DailyProductEligibility")
omi_cme_globex_mdp3_sbe_v1_13.fields.dated_date = ProtoField.new("Dated Date", "cme.globex.mdp3.sbe.v1.13.dateddate", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.day = ProtoField.new("Day", "cme.globex.mdp3.sbe.v1.13.day", ftypes.UINT8, nil, nil, nil, "DD")
omi_cme_globex_mdp3_sbe_v1_13.fields.decay_quantity = ProtoField.new("Decay Quantity", "cme.globex.mdp3.sbe.v1.13.decayquantity", ftypes.INT32, nil, nil, nil, "Indicates the quantity that a contract will decay daily by once the decay start date is reached")
omi_cme_globex_mdp3_sbe_v1_13.fields.decay_start_date = ProtoField.new("Decay Start Date", "cme.globex.mdp3.sbe.v1.13.decaystartdate", ftypes.UINT16, nil, nil, nil, "Indicates the date at which a decaying contract will begin to decay")
omi_cme_globex_mdp3_sbe_v1_13.fields.decaying_product_eligibility = ProtoField.new("Decaying Product Eligibility", "cme.globex.mdp3.sbe.v1.13.decayingproducteligibility", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00008000, "DecayingProductEligibility")
omi_cme_globex_mdp3_sbe_v1_13.fields.dirty_price = ProtoField.new("Dirty Price", "cme.globex.mdp3.sbe.v1.13.dirtyprice", ftypes.DOUBLE)
omi_cme_globex_mdp3_sbe_v1_13.fields.display_factor = ProtoField.new("Display Factor", "cme.globex.mdp3.sbe.v1.13.displayfactor", ftypes.DOUBLE, nil, nil, nil, "Contains the multiplier to convert the CME Globex display price to the conventional price")
omi_cme_globex_mdp3_sbe_v1_13.fields.ebf_eligible = ProtoField.new("Ebf Eligible", "cme.globex.mdp3.sbe.v1.13.ebfeligible", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000010, "EBFEligible")
omi_cme_globex_mdp3_sbe_v1_13.fields.efix_instrument = ProtoField.new("Efix Instrument", "cme.globex.mdp3.sbe.v1.13.efixinstrument", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x04000000, "eFIXInstrument")
omi_cme_globex_mdp3_sbe_v1_13.fields.efp_eligible = ProtoField.new("Efp Eligible", "cme.globex.mdp3.sbe.v1.13.efpeligible", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000008, "EFPEligible")
omi_cme_globex_mdp3_sbe_v1_13.fields.efr_eligible = ProtoField.new("Efr Eligible", "cme.globex.mdp3.sbe.v1.13.efreligible", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000040, "EFREligible")
omi_cme_globex_mdp3_sbe_v1_13.fields.efs_eligible = ProtoField.new("Efs Eligible", "cme.globex.mdp3.sbe.v1.13.efseligible", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000020, "EFSEligible")
omi_cme_globex_mdp3_sbe_v1_13.fields.electronic_match_eligible = ProtoField.new("Electronic Match Eligible", "cme.globex.mdp3.sbe.v1.13.electronicmatcheligible", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000001, "ElectronicMatchEligible")
omi_cme_globex_mdp3_sbe_v1_13.fields.encoding_type = ProtoField.new("Encoding Type", "cme.globex.mdp3.sbe.v1.13.encodingtype", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.end_date = ProtoField.new("End Date", "cme.globex.mdp3.sbe.v1.13.enddate", ftypes.UINT16, nil, nil, nil, "End date of a financing deal, i.e. the date the seller reimburses the buyer and takes back control of the collateral")
omi_cme_globex_mdp3_sbe_v1_13.fields.end_of_event = ProtoField.new("End Of Event", "cme.globex.mdp3.sbe.v1.13.endofevent", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "EndOfEvent")
omi_cme_globex_mdp3_sbe_v1_13.fields.error_codes = ProtoField.new("Error Codes", "cme.globex.mdp3.sbe.v1.13.errorcodes", ftypes.UINT8, nil, nil, nil, "Error code for reject reason")
omi_cme_globex_mdp3_sbe_v1_13.fields.event_time_utc = ProtoField.new("Event Time", "cme.globex.mdp3.sbe.v1.13.eventtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date and Time of instument Activation or Expiration event sent as number of nanoseconds since Unix epoch")
omi_cme_globex_mdp3_sbe_v1_13.fields.event_time = ProtoField.new("Event Time", "cme.globex.mdp3.sbe.v1.13.eventtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date and Time of instument Activation or Expiration event sent as number of nanoseconds since Unix epoch")
omi_cme_globex_mdp3_sbe_v1_13.fields.event_type = ProtoField.new("Event Type", "cme.globex.mdp3.sbe.v1.13.eventtype", ftypes.UINT8, nil, nil, nil, "Code to represent the type of event")
omi_cme_globex_mdp3_sbe_v1_13.fields.events_group = ProtoField.new("Events Group", "cme.globex.mdp3.sbe.v1.13.eventsgroup", ftypes.STRING, nil, nil, nil, "Number of repeating EventType entries")
omi_cme_globex_mdp3_sbe_v1_13.fields.events_groups = ProtoField.new("Events Groups", "cme.globex.mdp3.sbe.v1.13.eventsgroups", ftypes.STRING, nil, nil, nil, "NoEvents Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.feed_types_group = ProtoField.new("Feed Types Group", "cme.globex.mdp3.sbe.v1.13.feedtypesgroup", ftypes.STRING, nil, nil, nil, "Number of repeating FeedType entries")
omi_cme_globex_mdp3_sbe_v1_13.fields.feed_types_groups = ProtoField.new("Feed Types Groups", "cme.globex.mdp3.sbe.v1.13.feedtypesgroups", ftypes.STRING, nil, nil, nil, "NoMDFeedTypes Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.final_daily = ProtoField.new("Final Daily", "cme.globex.mdp3.sbe.v1.13.finaldaily", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "FinalDaily")
omi_cme_globex_mdp3_sbe_v1_13.fields.financial_instrument_full_name = ProtoField.new("Financial Instrument Full Name", "cme.globex.mdp3.sbe.v1.13.financialinstrumentfullname", ftypes.STRING, nil, nil, nil, "Long name of the instrument")
omi_cme_globex_mdp3_sbe_v1_13.fields.firm = ProtoField.new("Firm", "cme.globex.mdp3.sbe.v1.13.firm", ftypes.STRING, nil, nil, nil, "Firm ID")
omi_cme_globex_mdp3_sbe_v1_13.fields.fix_rate_local_time = ProtoField.new("Fix Rate Local Time", "cme.globex.mdp3.sbe.v1.13.fixratelocaltime", ftypes.STRING, nil, nil, nil, "Fixing Rate Local Time, denoted in HH:MM:SS format")
omi_cme_globex_mdp3_sbe_v1_13.fields.fix_rate_local_time_zone = ProtoField.new("Fix Rate Local Time Zone", "cme.globex.mdp3.sbe.v1.13.fixratelocaltimezone", ftypes.STRING, nil, nil, nil, "Fixing Rate Local Time Zone corresponding to Fixing Local Time.")
omi_cme_globex_mdp3_sbe_v1_13.fields.flow_schedule_type = ProtoField.new("Flow Schedule Type", "cme.globex.mdp3.sbe.v1.13.flowscheduletype", ftypes.INT8, nil, nil, nil, "The schedule according to which the electricity is delivered in a physical contract, or priced in a financial contract. Specifies whether the contract is defined according to the Easter Peak, Eastern Off-Peak, Western Peak or Western Off-Peak.")
omi_cme_globex_mdp3_sbe_v1_13.fields.fx_benchmark_rate_fix = ProtoField.new("Fx Benchmark Rate Fix", "cme.globex.mdp3.sbe.v1.13.fxbenchmarkratefix", ftypes.STRING, nil, nil, nil, "Fixing Rate Description")
omi_cme_globex_mdp3_sbe_v1_13.fields.fx_currency_symbol = ProtoField.new("Fx Currency Symbol", "cme.globex.mdp3.sbe.v1.13.fxcurrencysymbol", ftypes.STRING, nil, nil, nil, "Base/Local. Denotes the currency pair in CCY1/CCY2 convention")
omi_cme_globex_mdp3_sbe_v1_13.fields.fx_lot_type_rules_group = ProtoField.new("Fx Lot Type Rules Group", "cme.globex.mdp3.sbe.v1.13.fxlottyperulesgroup", ftypes.STRING, nil, nil, nil, "Number of LotTypeRules entries")
omi_cme_globex_mdp3_sbe_v1_13.fields.fx_lot_type_rules_groups = ProtoField.new("Fx Lot Type Rules Groups", "cme.globex.mdp3.sbe.v1.13.fxlottyperulesgroups", ftypes.STRING, nil, nil, nil, "NoLotTypeRules Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.fx_min_lot_size = ProtoField.new("Fx Min Lot Size", "cme.globex.mdp3.sbe.v1.13.fxminlotsize", ftypes.UINT64, nil, nil, nil, "For FX instruments in the repeating group with Tag 1093-LotType=2, Tag 1231-MinLotSize provides a Regular Amount - a default order size on the Workstation screen. With tag 1093-LotType= 5, Tag 1231-MinLotSize value represents standard min order qty increment. With tag 1093-LotType=6 tag 1231-MinLotSize contains SizePriorityQty for instruments trading with Match Algorithm = P (Size Priority)")
omi_cme_globex_mdp3_sbe_v1_13.fields.group_size = ProtoField.new("Group Size", "cme.globex.mdp3.sbe.v1.13.groupsize", ftypes.STRING, nil, nil, nil, "Repeating group dimensions")
omi_cme_globex_mdp3_sbe_v1_13.fields.group_size_8_byte = ProtoField.new("Group Size 8 Byte", "cme.globex.mdp3.sbe.v1.13.groupsize8byte", ftypes.STRING, nil, nil, nil, "8 Byte aligned repeating group dimensions")
omi_cme_globex_mdp3_sbe_v1_13.fields.gt_orders_eligibility = ProtoField.new("Gt Orders Eligibility", "cme.globex.mdp3.sbe.v1.13.gtorderseligibility", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00040000, "GTOrdersEligibility")
omi_cme_globex_mdp3_sbe_v1_13.fields.halt_reason = ProtoField.new("Halt Reason", "cme.globex.mdp3.sbe.v1.13.haltreason", ftypes.UINT8, nil, nil, nil, "Identifies the reason for the status change")
omi_cme_globex_mdp3_sbe_v1_13.fields.heart_bt_int = ProtoField.new("Heart Bt Int", "cme.globex.mdp3.sbe.v1.13.heartbtint", ftypes.INT8, nil, nil, nil, "Heartbeat interval (seconds)")
omi_cme_globex_mdp3_sbe_v1_13.fields.hedge_instrument = ProtoField.new("Hedge Instrument", "cme.globex.mdp3.sbe.v1.13.hedgeinstrument", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x08000000, "HedgeInstrument")
omi_cme_globex_mdp3_sbe_v1_13.fields.high_limit_price = ProtoField.new("High Limit Price", "cme.globex.mdp3.sbe.v1.13.highlimitprice", ftypes.DOUBLE, nil, nil, nil, "Upper price threshold for the instrument")
omi_cme_globex_mdp3_sbe_v1_13.fields.hmac_signature = ProtoField.new("Hmac Signature", "cme.globex.mdp3.sbe.v1.13.hmacsignature", ftypes.STRING, nil, nil, nil, "Contains the HMAC signature")
omi_cme_globex_mdp3_sbe_v1_13.fields.ilink_indicative_mass_quoting_eligible = ProtoField.new("ILink Indicative Mass Quoting Eligible", "cme.globex.mdp3.sbe.v1.13.ilinkindicativemassquotingeligible", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000100, "iLinkIndicativeMassQuotingEligible")
omi_cme_globex_mdp3_sbe_v1_13.fields.implied_matching_eligibility = ProtoField.new("Implied Matching Eligibility", "cme.globex.mdp3.sbe.v1.13.impliedmatchingeligibility", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00080000, "ImpliedMatchingEligibility")
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_book_group = ProtoField.new("Incremental Refresh Book Group", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshbookgroup", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message")
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_book_groups = ProtoField.new("Incremental Refresh Book Groups", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshbookgroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_book_long_group = ProtoField.new("Incremental Refresh Book Long Group", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshbooklonggroup", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message.")
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_book_long_groups = ProtoField.new("Incremental Refresh Book Long Groups", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshbooklonggroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_book_long_order_id_group = ProtoField.new("Incremental Refresh Book Long Order Id Group", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshbooklongorderidgroup", ftypes.STRING, nil, nil, nil, "Number of OrderID entries")
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_book_long_order_id_groups = ProtoField.new("Incremental Refresh Book Long Order Id Groups", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshbooklongorderidgroups", ftypes.STRING, nil, nil, nil, "NoOrderIDEntries Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_book_order_id_group = ProtoField.new("Incremental Refresh Book Order Id Group", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshbookorderidgroup", ftypes.STRING, nil, nil, nil, "Number of OrderID entries")
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_book_order_id_groups = ProtoField.new("Incremental Refresh Book Order Id Groups", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshbookorderidgroups", ftypes.STRING, nil, nil, nil, "NoOrderIDEntries Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_daily_statistics_group = ProtoField.new("Incremental Refresh Daily Statistics Group", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshdailystatisticsgroup", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message")
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_daily_statistics_groups = ProtoField.new("Incremental Refresh Daily Statistics Groups", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshdailystatisticsgroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_limits_banding_group = ProtoField.new("Incremental Refresh Limits Banding Group", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshlimitsbandinggroup", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message")
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_limits_banding_groups = ProtoField.new("Incremental Refresh Limits Banding Groups", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshlimitsbandinggroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_order_book_group = ProtoField.new("Incremental Refresh Order Book Group", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshorderbookgroup", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message")
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_order_book_groups = ProtoField.new("Incremental Refresh Order Book Groups", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshorderbookgroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_session_statistics_group = ProtoField.new("Incremental Refresh Session Statistics Group", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshsessionstatisticsgroup", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message")
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_session_statistics_groups = ProtoField.new("Incremental Refresh Session Statistics Groups", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshsessionstatisticsgroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_session_statistics_long_group = ProtoField.new("Incremental Refresh Session Statistics Long Group", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshsessionstatisticslonggroup", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message")
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_session_statistics_long_groups = ProtoField.new("Incremental Refresh Session Statistics Long Groups", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshsessionstatisticslonggroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_trade_summary_group = ProtoField.new("Incremental Refresh Trade Summary Group", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshtradesummarygroup", ftypes.STRING, nil, nil, nil, "Number of Trade Summary entries")
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_trade_summary_groups = ProtoField.new("Incremental Refresh Trade Summary Groups", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshtradesummarygroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_trade_summary_long_group = ProtoField.new("Incremental Refresh Trade Summary Long Group", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshtradesummarylonggroup", ftypes.STRING, nil, nil, nil, "Number of Trade Summary entries")
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_trade_summary_long_groups = ProtoField.new("Incremental Refresh Trade Summary Long Groups", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshtradesummarylonggroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_trade_summary_long_order_id_group = ProtoField.new("Incremental Refresh Trade Summary Long Order Id Group", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshtradesummarylongorderidgroup", ftypes.STRING, nil, nil, nil, "Number of OrderID and LastQty entries in Trade Summary message")
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_trade_summary_long_order_id_groups = ProtoField.new("Incremental Refresh Trade Summary Long Order Id Groups", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshtradesummarylongorderidgroups", ftypes.STRING, nil, nil, nil, "NoOrderIDEntries Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_trade_summary_order_id_group = ProtoField.new("Incremental Refresh Trade Summary Order Id Group", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshtradesummaryorderidgroup", ftypes.STRING, nil, nil, nil, "Number of OrderID entries")
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_trade_summary_order_id_groups = ProtoField.new("Incremental Refresh Trade Summary Order Id Groups", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshtradesummaryorderidgroups", ftypes.STRING, nil, nil, nil, "NoOrderIDEntries Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_volume_group = ProtoField.new("Incremental Refresh Volume Group", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshvolumegroup", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message")
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_volume_groups = ProtoField.new("Incremental Refresh Volume Groups", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshvolumegroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_volume_long_group = ProtoField.new("Incremental Refresh Volume Long Group", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshvolumelonggroup", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message")
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_volume_long_groups = ProtoField.new("Incremental Refresh Volume Long Groups", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshvolumelonggroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.inst_attrib_group = ProtoField.new("Inst Attrib Group", "cme.globex.mdp3.sbe.v1.13.instattribgroup", ftypes.STRING, nil, nil, nil, "Number of repeating InstrAttribType entries")
omi_cme_globex_mdp3_sbe_v1_13.fields.inst_attrib_groups = ProtoField.new("Inst Attrib Groups", "cme.globex.mdp3.sbe.v1.13.instattribgroups", ftypes.STRING, nil, nil, nil, "NoInstAttrib Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.inst_attrib_value = ProtoField.new("Inst Attrib Value", "cme.globex.mdp3.sbe.v1.13.instattribvalue", ftypes.STRING, nil, nil, nil, "InstAttribValue bit set")
omi_cme_globex_mdp3_sbe_v1_13.fields.instrument_guid = ProtoField.new("Instrument Guid", "cme.globex.mdp3.sbe.v1.13.instrumentguid", ftypes.UINT64, nil, nil, nil, "External unique instrument ID")
omi_cme_globex_mdp3_sbe_v1_13.fields.intervening_days = ProtoField.new("Intervening Days", "cme.globex.mdp3.sbe.v1.13.interveningdays", ftypes.UINT16, nil, nil, nil, "For SPOT, number of business days between trade date and value (settlement) date. For NDF, number of business days between NDF valuation (fixing) and settlement")
omi_cme_globex_mdp3_sbe_v1_13.fields.intraday = ProtoField.new("Intraday", "cme.globex.mdp3.sbe.v1.13.intraday", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_cme_globex_mdp3_sbe_v1_13.fields.inverted_book = ProtoField.new("Inverted Book", "cme.globex.mdp3.sbe.v1.13.invertedbook", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00400000, "InvertedBook")
omi_cme_globex_mdp3_sbe_v1_13.fields.is_aon_instrument = ProtoField.new("Is Aon Instrument", "cme.globex.mdp3.sbe.v1.13.isaoninstrument", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00800000, "IsAoNInstrument")
omi_cme_globex_mdp3_sbe_v1_13.fields.is_fractional = ProtoField.new("Is Fractional", "cme.globex.mdp3.sbe.v1.13.isfractional", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000800, "IsFractional")
omi_cme_globex_mdp3_sbe_v1_13.fields.issue_date = ProtoField.new("Issue Date", "cme.globex.mdp3.sbe.v1.13.issuedate", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.issuer = ProtoField.new("Issuer", "cme.globex.mdp3.sbe.v1.13.issuer", ftypes.STRING, nil, nil, nil, "Name of security issuer or the Legal Entity Identifier (LEI - the International ISO standard 17442)")
omi_cme_globex_mdp3_sbe_v1_13.fields.last_implied_msg = ProtoField.new("Last Implied Msg", "cme.globex.mdp3.sbe.v1.13.lastimpliedmsg", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10, "LastImpliedMsg")
omi_cme_globex_mdp3_sbe_v1_13.fields.last_msg_seq_num_processed = ProtoField.new("Last Msg Seq Num Processed", "cme.globex.mdp3.sbe.v1.13.lastmsgseqnumprocessed", ftypes.UINT32, nil, nil, nil, "Sequence number of the last Incremental feed packet processed. This value is used to synchronize the snapshot loop with the real-time feed")
omi_cme_globex_mdp3_sbe_v1_13.fields.last_qty = ProtoField.new("Last Qty", "cme.globex.mdp3.sbe.v1.13.lastqty", ftypes.INT32, nil, nil, nil, "Quantity bought or sold on this last fill")
omi_cme_globex_mdp3_sbe_v1_13.fields.last_quote_msg = ProtoField.new("Last Quote Msg", "cme.globex.mdp3.sbe.v1.13.lastquotemsg", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "LastQuoteMsg")
omi_cme_globex_mdp3_sbe_v1_13.fields.last_stats_msg = ProtoField.new("Last Stats Msg", "cme.globex.mdp3.sbe.v1.13.laststatsmsg", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "LastStatsMsg")
omi_cme_globex_mdp3_sbe_v1_13.fields.last_trade_msg = ProtoField.new("Last Trade Msg", "cme.globex.mdp3.sbe.v1.13.lasttrademsg", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "LastTradeMsg")
omi_cme_globex_mdp3_sbe_v1_13.fields.last_update_time_utc = ProtoField.new("Last Update Time", "cme.globex.mdp3.sbe.v1.13.lastupdatetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "UTC Date and time of last Security Definition add, update or delete on a given Market Data channel")
omi_cme_globex_mdp3_sbe_v1_13.fields.last_update_time = ProtoField.new("Last Update Time", "cme.globex.mdp3.sbe.v1.13.lastupdatetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "UTC Date and time of last Security Definition add, update or delete on a given Market Data channel")
omi_cme_globex_mdp3_sbe_v1_13.fields.last_volume_msg = ProtoField.new("Last Volume Msg", "cme.globex.mdp3.sbe.v1.13.lastvolumemsg", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "LastVolumeMsg")
omi_cme_globex_mdp3_sbe_v1_13.fields.leg_option_delta = ProtoField.new("Leg Option Delta", "cme.globex.mdp3.sbe.v1.13.legoptiondelta", ftypes.DOUBLE, nil, nil, nil, "Delta used to calculate the quantity of futures used to cover the option or option strategy")
omi_cme_globex_mdp3_sbe_v1_13.fields.leg_price = ProtoField.new("Leg Price", "cme.globex.mdp3.sbe.v1.13.legprice", ftypes.DOUBLE, nil, nil, nil, "Price for the future leg of a UDS Covered instrument")
omi_cme_globex_mdp3_sbe_v1_13.fields.leg_ratio_qty = ProtoField.new("Leg Ratio Qty", "cme.globex.mdp3.sbe.v1.13.legratioqty", ftypes.INT8, nil, nil, nil, "Leg ratio of quantity for this individual leg relative to the entire multi-leg instrument")
omi_cme_globex_mdp3_sbe_v1_13.fields.leg_security_id = ProtoField.new("Leg Security Id", "cme.globex.mdp3.sbe.v1.13.legsecurityid", ftypes.INT32)
omi_cme_globex_mdp3_sbe_v1_13.fields.leg_side = ProtoField.new("Leg Side", "cme.globex.mdp3.sbe.v1.13.legside", ftypes.UINT8)
omi_cme_globex_mdp3_sbe_v1_13.fields.legs_group = ProtoField.new("Legs Group", "cme.globex.mdp3.sbe.v1.13.legsgroup", ftypes.STRING, nil, nil, nil, "Number of Leg entries")
omi_cme_globex_mdp3_sbe_v1_13.fields.legs_groups = ProtoField.new("Legs Groups", "cme.globex.mdp3.sbe.v1.13.legsgroups", ftypes.STRING, nil, nil, nil, "NoLegs Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.logout_text = ProtoField.new("Logout Text", "cme.globex.mdp3.sbe.v1.13.logouttext", ftypes.STRING, nil, nil, nil, "Free format text string. May include logout confirmation or reason for logout")
omi_cme_globex_mdp3_sbe_v1_13.fields.lot_type = ProtoField.new("Lot Type", "cme.globex.mdp3.sbe.v1.13.lottype", ftypes.INT8, nil, nil, nil, "This tag is required to interpret the value in tag 1231-MinLotSize")
omi_cme_globex_mdp3_sbe_v1_13.fields.lot_type_rules_group = ProtoField.new("Lot Type Rules Group", "cme.globex.mdp3.sbe.v1.13.lottyperulesgroup", ftypes.STRING, nil, nil, nil, "Number of entries")
omi_cme_globex_mdp3_sbe_v1_13.fields.lot_type_rules_groups = ProtoField.new("Lot Type Rules Groups", "cme.globex.mdp3.sbe.v1.13.lottyperulesgroups", ftypes.STRING, nil, nil, nil, "NoLotTypeRules Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.low_limit_price = ProtoField.new("Low Limit Price", "cme.globex.mdp3.sbe.v1.13.lowlimitprice", ftypes.DOUBLE, nil, nil, nil, "Lower price threshold for the instrument")
omi_cme_globex_mdp3_sbe_v1_13.fields.main_fraction = ProtoField.new("Main Fraction", "cme.globex.mdp3.sbe.v1.13.mainfraction", ftypes.UINT8, nil, nil, nil, "Price Denominator of Main Fraction")
omi_cme_globex_mdp3_sbe_v1_13.fields.market_data_request_related_symbol_group = ProtoField.new("Market Data Request Related Symbol Group", "cme.globex.mdp3.sbe.v1.13.marketdatarequestrelatedsymbolgroup", ftypes.STRING, nil, nil, nil, "Number of instruments requested. When NoSecurityGroups > 0 specified in the request, the NoRelatedSym should be equal 0")
omi_cme_globex_mdp3_sbe_v1_13.fields.market_data_request_related_symbol_groups = ProtoField.new("Market Data Request Related Symbol Groups", "cme.globex.mdp3.sbe.v1.13.marketdatarequestrelatedsymbolgroups", ftypes.STRING, nil, nil, nil, "NoRelatedSym Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.market_data_request_security_group = ProtoField.new("Market Data Request Security Group", "cme.globex.mdp3.sbe.v1.13.marketdatarequestsecuritygroup", ftypes.STRING, nil, nil, nil, "Number of SecurityGroups specified in subscription request. Should be equal 0, when subscription is requested for all groups on the segment or individual Security IDs are listed in the criteria for subscription")
omi_cme_globex_mdp3_sbe_v1_13.fields.market_data_request_security_groups = ProtoField.new("Market Data Request Security Groups", "cme.globex.mdp3.sbe.v1.13.marketdatarequestsecuritygroups", ftypes.STRING, nil, nil, nil, "NoSecurityGroups Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.market_depth = ProtoField.new("Market Depth", "cme.globex.mdp3.sbe.v1.13.marketdepth", ftypes.INT8, nil, nil, nil, "Book depth")
omi_cme_globex_mdp3_sbe_v1_13.fields.market_segment_id = ProtoField.new("Market Segment Id", "cme.globex.mdp3.sbe.v1.13.marketsegmentid", ftypes.UINT8, nil, nil, nil, "Identifies the market segment, populated for all CME Globex instruments")
omi_cme_globex_mdp3_sbe_v1_13.fields.market_set = ProtoField.new("Market Set", "cme.globex.mdp3.sbe.v1.13.marketset", ftypes.STRING, nil, nil, nil, "Market Set defines the bilateral relationship and Self Match Prevention configuration for eligible markets")
omi_cme_globex_mdp3_sbe_v1_13.fields.match_algorithm = ProtoField.new("Match Algorithm", "cme.globex.mdp3.sbe.v1.13.matchalgorithm", ftypes.STRING, nil, nil, nil, "Matching algorithm")
omi_cme_globex_mdp3_sbe_v1_13.fields.match_event_indicator = ProtoField.new("Match Event Indicator", "cme.globex.mdp3.sbe.v1.13.matcheventindicator", ftypes.STRING, nil, nil, nil, "MatchEventIndicator bit set")
omi_cme_globex_mdp3_sbe_v1_13.fields.maturity_date = ProtoField.new("Maturity Date", "cme.globex.mdp3.sbe.v1.13.maturitydate", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.maturity_month_year = ProtoField.new("Maturity Month Year", "cme.globex.mdp3.sbe.v1.13.maturitymonthyear", ftypes.STRING, nil, nil, nil, "MDInstrumentDefinitionFuture")
omi_cme_globex_mdp3_sbe_v1_13.fields.max_bid_ask_constraint = ProtoField.new("Max Bid Ask Constraint", "cme.globex.mdp3.sbe.v1.13.maxbidaskconstraint", ftypes.DOUBLE, nil, nil, nil, "Maximum bid/ask spread for which sub-tick orders will be accepted (Sub tick orders will be rejected if bid/ask spread is greater than this value)")
omi_cme_globex_mdp3_sbe_v1_13.fields.max_no_of_substitutions = ProtoField.new("Max No Of Substitutions", "cme.globex.mdp3.sbe.v1.13.maxnoofsubstitutions", ftypes.UINT8, nil, nil, nil, "Max number of substitutions allowed. The value of 0 indicates that substitutions are not allowed")
omi_cme_globex_mdp3_sbe_v1_13.fields.max_price_discretion_offset = ProtoField.new("Max Price Discretion Offset", "cme.globex.mdp3.sbe.v1.13.maxpricediscretionoffset", ftypes.DOUBLE, nil, nil, nil, "Max allowed discretionary offset from Limit order price. When the value in this field = 0, discretionary price cannot be submitted for the instrument")
omi_cme_globex_mdp3_sbe_v1_13.fields.max_price_variation = ProtoField.new("Max Price Variation", "cme.globex.mdp3.sbe.v1.13.maxpricevariation", ftypes.DOUBLE, nil, nil, nil, "Differential value for price banding")
omi_cme_globex_mdp3_sbe_v1_13.fields.max_trade_vol = ProtoField.new("Max Trade Vol", "cme.globex.mdp3.sbe.v1.13.maxtradevol", ftypes.UINT32, nil, nil, nil, "The maximum trading volume for a security")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_display_qty = ProtoField.new("Md Display Qty", "cme.globex.mdp3.sbe.v1.13.mddisplayqty", ftypes.INT32, nil, nil, nil, "Visible order qty")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_display_qty_optional = ProtoField.new("Md Display Qty Optional", "cme.globex.mdp3.sbe.v1.13.mddisplayqtyoptional", ftypes.INT32, nil, nil, nil, "Visible qty of order")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_entry_px_ex = ProtoField.new("Md Entry Px Ex", "cme.globex.mdp3.sbe.v1.13.mdentrypxex", ftypes.DOUBLE, nil, nil, nil, "Trade price")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_entry_px_optional_ex = ProtoField.new("Md Entry Px Optional Ex", "cme.globex.mdp3.sbe.v1.13.mdentrypxoptionalex", ftypes.DOUBLE, nil, nil, nil, "Workup price")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_entry_size = ProtoField.new("Md Entry Size", "cme.globex.mdp3.sbe.v1.13.mdentrysize", ftypes.UINT64, nil, nil, nil, "Consolidated trade quantity, notional")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_entry_size_optional = ProtoField.new("Md Entry Size Optional", "cme.globex.mdp3.sbe.v1.13.mdentrysizeoptional", ftypes.UINT64, nil, nil, nil, "Aggregate booked qty at price level, notional")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_entry_size_short = ProtoField.new("Md Entry Size Short", "cme.globex.mdp3.sbe.v1.13.mdentrysizeshort", ftypes.INT32, nil, nil, nil, "Cumulative traded volume")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_entry_size_short_optional = ProtoField.new("Md Entry Size Short Optional", "cme.globex.mdp3.sbe.v1.13.mdentrysizeshortoptional", ftypes.INT32, nil, nil, nil, "Market Data entry size")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_entry_type = ProtoField.new("Md Entry Type", "cme.globex.mdp3.sbe.v1.13.mdentrytype", ftypes.STRING, nil, nil, nil, "Market Data entry type")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_entry_type_book = ProtoField.new("Md Entry Type Book", "cme.globex.mdp3.sbe.v1.13.mdentrytypebook", ftypes.STRING, nil, nil, nil, "Market Data entry type")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_entry_type_daily_statistics = ProtoField.new("Md Entry Type Daily Statistics", "cme.globex.mdp3.sbe.v1.13.mdentrytypedailystatistics", ftypes.STRING, nil, nil, nil, "Market Data entry type")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_entry_type_statistics = ProtoField.new("Md Entry Type Statistics", "cme.globex.mdp3.sbe.v1.13.mdentrytypestatistics", ftypes.STRING, nil, nil, nil, "Market Data entry type")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_feed_type = ProtoField.new("Md Feed Type", "cme.globex.mdp3.sbe.v1.13.mdfeedtype", ftypes.STRING, nil, nil, nil, "Describes a class of service for a given data feed. GBX- Real Book, GBI-Implied Book")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_order_priority = ProtoField.new("Md Order Priority", "cme.globex.mdp3.sbe.v1.13.mdorderpriority", ftypes.UINT64, nil, nil, nil, "Order priority for execution on the order book")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_order_priority_optional = ProtoField.new("Md Order Priority Optional", "cme.globex.mdp3.sbe.v1.13.mdorderpriorityoptional", ftypes.UINT64, nil, nil, nil, "Order priority for execution on the order book")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_price_level = ProtoField.new("Md Price Level", "cme.globex.mdp3.sbe.v1.13.mdpricelevel", ftypes.UINT8, nil, nil, nil, "Aggregate book level")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_price_level_optional = ProtoField.new("Md Price Level Optional", "cme.globex.mdp3.sbe.v1.13.mdpriceleveloptional", ftypes.INT8, nil, nil, nil, "Aggregate book position")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_price_level_unsigned_optional = ProtoField.new("Md Price Level Unsigned Optional", "cme.globex.mdp3.sbe.v1.13.mdpricelevelunsignedoptional", ftypes.UINT8, nil, nil, nil, "Aggregate book level")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_req_id = ProtoField.new("Md Req Id", "cme.globex.mdp3.sbe.v1.13.mdreqid", ftypes.UINT32, nil, nil, nil, "Unique identifier for Market Data Request. Must be unique per session so it can be referenced in Request Ack or Request Reject responses from the exchange")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_req_id_optional = ProtoField.new("Md Req Id Optional", "cme.globex.mdp3.sbe.v1.13.mdreqidoptional", ftypes.UINT32, nil, nil, nil, "Unique identifier for Market Data Request")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_req_id_status = ProtoField.new("Md Req Id Status", "cme.globex.mdp3.sbe.v1.13.mdreqidstatus", ftypes.UINT8, nil, nil, nil, "Status of the request acknowledgement")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_req_rej_reason = ProtoField.new("Md Req Rej Reason", "cme.globex.mdp3.sbe.v1.13.mdreqrejreason", ftypes.UINT8, nil, nil, nil, "Market Data Request Reject reason code")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_security_trading_status = ProtoField.new("Md Security Trading Status", "cme.globex.mdp3.sbe.v1.13.mdsecuritytradingstatus", ftypes.UINT8, nil, nil, nil, "Identifies the current trading state of the instrument")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_stream_id = ProtoField.new("Md Stream Id", "cme.globex.mdp3.sbe.v1.13.mdstreamid", ftypes.UINT8, nil, nil, nil, "Source of the Clean Price")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_trade_entry = ProtoField.new("Md Trade Entry", "cme.globex.mdp3.sbe.v1.13.mdtradeentry", ftypes.UINT32, nil, nil, nil, "Market Data Trade Entry ID")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_trade_entry_optional = ProtoField.new("Md Trade Entry Optional", "cme.globex.mdp3.sbe.v1.13.mdtradeentryoptional", ftypes.UINT32, nil, nil, nil, "Market Data Trade entry ID")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_update_action = ProtoField.new("Md Update Action", "cme.globex.mdp3.sbe.v1.13.mdupdateaction", ftypes.UINT8, nil, nil, nil, "Market Data update action")
omi_cme_globex_mdp3_sbe_v1_13.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "cme.globex.mdp3.sbe.v1.13.messagesequencenumber", ftypes.UINT32, nil, nil, nil, "Packet Sequence Number")
omi_cme_globex_mdp3_sbe_v1_13.fields.message_size = ProtoField.new("Message Size", "cme.globex.mdp3.sbe.v1.13.messagesize", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.min_cab_price = ProtoField.new("Min Cab Price", "cme.globex.mdp3.sbe.v1.13.mincabprice", ftypes.DOUBLE, nil, nil, nil, "Defines cabinet price for outright options products")
omi_cme_globex_mdp3_sbe_v1_13.fields.min_lot_size = ProtoField.new("Min Lot Size", "cme.globex.mdp3.sbe.v1.13.minlotsize", ftypes.DOUBLE, nil, nil, nil, "Minimum quantity accepted for order entry. If tag 1093-LotType=4, this value is the minimum quantity for order entry expressed in the applicable units, specified in tag 996-UnitOfMeasure, e.g. megawatts")
omi_cme_globex_mdp3_sbe_v1_13.fields.min_price_increment_amount = ProtoField.new("Min Price Increment Amount", "cme.globex.mdp3.sbe.v1.13.minpriceincrementamount", ftypes.DOUBLE, nil, nil, nil, "Monetary value equivalent to the minimum price fluctuation")
omi_cme_globex_mdp3_sbe_v1_13.fields.min_price_increment_ex = ProtoField.new("Min Price Increment Ex", "cme.globex.mdp3.sbe.v1.13.minpriceincrementex", ftypes.DOUBLE, nil, nil, nil, "Minimum constant tick for the instrument, sent only if instrument is non-VTT (Variable Tick table) eligible")
omi_cme_globex_mdp3_sbe_v1_13.fields.min_price_increment_optional_ex = ProtoField.new("Min Price Increment Optional Ex", "cme.globex.mdp3.sbe.v1.13.minpriceincrementoptionalex", ftypes.DOUBLE, nil, nil, nil, "Minimum constant tick for the instrument")
omi_cme_globex_mdp3_sbe_v1_13.fields.min_quote_life = ProtoField.new("Min Quote Life", "cme.globex.mdp3.sbe.v1.13.minquotelife", ftypes.UINT32, nil, nil, nil, "Minimum Quote Life in number of microseconds")
omi_cme_globex_mdp3_sbe_v1_13.fields.min_trade_vol = ProtoField.new("Min Trade Vol", "cme.globex.mdp3.sbe.v1.13.mintradevol", ftypes.UINT32, nil, nil, nil, "The minimum trading volume for a security")
omi_cme_globex_mdp3_sbe_v1_13.fields.money_or_par = ProtoField.new("Money Or Par", "cme.globex.mdp3.sbe.v1.13.moneyorpar", ftypes.UINT8, nil, nil, nil, "Money or Par indicates if the GC is filled by par amount or by money amount")
omi_cme_globex_mdp3_sbe_v1_13.fields.month = ProtoField.new("Month", "cme.globex.mdp3.sbe.v1.13.month", ftypes.UINT8, nil, nil, nil, "MM")
omi_cme_globex_mdp3_sbe_v1_13.fields.mtf_regulated = ProtoField.new("Mtf Regulated", "cme.globex.mdp3.sbe.v1.13.mtfregulated", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x02000000, "MTFRegulated")
omi_cme_globex_mdp3_sbe_v1_13.fields.negative_price_outright_eligible = ProtoField.new("Negative Price Outright Eligible", "cme.globex.mdp3.sbe.v1.13.negativepriceoutrighteligible", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000400, "NegativePriceOutrightEligible")
omi_cme_globex_mdp3_sbe_v1_13.fields.negative_strike_eligible = ProtoField.new("Negative Strike Eligible", "cme.globex.mdp3.sbe.v1.13.negativestrikeeligible", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000200, "NegativeStrikeEligible")
omi_cme_globex_mdp3_sbe_v1_13.fields.no_chunks = ProtoField.new("No Chunks", "cme.globex.mdp3.sbe.v1.13.nochunks", ftypes.UINT32, nil, nil, nil, "Total number of packets that constitutes a single instrument order book")
omi_cme_globex_mdp3_sbe_v1_13.fields.null_value = ProtoField.new("Null Value", "cme.globex.mdp3.sbe.v1.13.nullvalue", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "NullValue")
omi_cme_globex_mdp3_sbe_v1_13.fields.num_in_group = ProtoField.new("Num In Group", "cme.globex.mdp3.sbe.v1.13.numingroup", ftypes.UINT8)
omi_cme_globex_mdp3_sbe_v1_13.fields.number_of_orders = ProtoField.new("Number Of Orders", "cme.globex.mdp3.sbe.v1.13.numberoforders", ftypes.INT32, nil, nil, nil, "The total number of real orders per instrument that participated in a match step within a match event")
omi_cme_globex_mdp3_sbe_v1_13.fields.number_of_orders_optional = ProtoField.new("Number Of Orders Optional", "cme.globex.mdp3.sbe.v1.13.numberofordersoptional", ftypes.INT32, nil, nil, nil, "In Book entry - aggregate number of orders at given price level")
omi_cme_globex_mdp3_sbe_v1_13.fields.open_close_settl_flag = ProtoField.new("Open Close Settl Flag", "cme.globex.mdp3.sbe.v1.13.openclosesettlflag", ftypes.UINT8, nil, nil, nil, "Flag describing IOP and Open Price entries")
omi_cme_globex_mdp3_sbe_v1_13.fields.open_interest_qty = ProtoField.new("Open Interest Qty", "cme.globex.mdp3.sbe.v1.13.openinterestqty", ftypes.INT32, nil, nil, nil, "The total open interest for the market at the close of the prior trading session.")
omi_cme_globex_mdp3_sbe_v1_13.fields.option_related_instruments_group = ProtoField.new("Option Related Instruments Group", "cme.globex.mdp3.sbe.v1.13.optionrelatedinstrumentsgroup", ftypes.STRING, nil, nil, nil, "Number of related instruments group")
omi_cme_globex_mdp3_sbe_v1_13.fields.option_related_instruments_groups = ProtoField.new("Option Related Instruments Groups", "cme.globex.mdp3.sbe.v1.13.optionrelatedinstrumentsgroups", ftypes.STRING, nil, nil, nil, "NoRelatedInstruments Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.option_underlyings_group = ProtoField.new("Option Underlyings Group", "cme.globex.mdp3.sbe.v1.13.optionunderlyingsgroup", ftypes.STRING, nil, nil, nil, "Number of underlying instruments")
omi_cme_globex_mdp3_sbe_v1_13.fields.option_underlyings_groups = ProtoField.new("Option Underlyings Groups", "cme.globex.mdp3.sbe.v1.13.optionunderlyingsgroups", ftypes.STRING, nil, nil, nil, "NoUnderlyings Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.order_cross_eligible = ProtoField.new("Order Cross Eligible", "cme.globex.mdp3.sbe.v1.13.ordercrosseligible", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000002, "OrderCrossEligible")
omi_cme_globex_mdp3_sbe_v1_13.fields.order_id = ProtoField.new("Order Id", "cme.globex.mdp3.sbe.v1.13.orderid", ftypes.UINT64, nil, nil, nil, "Unique Order ID")
omi_cme_globex_mdp3_sbe_v1_13.fields.order_id_optional = ProtoField.new("Order Id Optional", "cme.globex.mdp3.sbe.v1.13.orderidoptional", ftypes.UINT64, nil, nil, nil, "Order ID")
omi_cme_globex_mdp3_sbe_v1_13.fields.order_qty = ProtoField.new("Order Qty", "cme.globex.mdp3.sbe.v1.13.orderqty", ftypes.INT32, nil, nil, nil, "Quantity requested")
omi_cme_globex_mdp3_sbe_v1_13.fields.order_update_action = ProtoField.new("Order Update Action", "cme.globex.mdp3.sbe.v1.13.orderupdateaction", ftypes.UINT8, nil, nil, nil, "Order book update action to be applied to the order referenced by OrderID")
omi_cme_globex_mdp3_sbe_v1_13.fields.original_contract_size = ProtoField.new("Original Contract Size", "cme.globex.mdp3.sbe.v1.13.originalcontractsize", ftypes.INT32, nil, nil, nil, "Fixed contract value assigned to each product")
omi_cme_globex_mdp3_sbe_v1_13.fields.otc_eligible = ProtoField.new("Otc Eligible", "cme.globex.mdp3.sbe.v1.13.otceligible", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000080, "OTCEligible")
omi_cme_globex_mdp3_sbe_v1_13.fields.packet_sequence_number = ProtoField.new("Packet Sequence Number", "cme.globex.mdp3.sbe.v1.13.packetsequencenumber", ftypes.UINT32)
omi_cme_globex_mdp3_sbe_v1_13.fields.padding_1 = ProtoField.new("Padding 1", "cme.globex.mdp3.sbe.v1.13.padding1", ftypes.BYTES, nil, nil, nil, "1 bytes padding")
omi_cme_globex_mdp3_sbe_v1_13.fields.padding_2 = ProtoField.new("Padding 2", "cme.globex.mdp3.sbe.v1.13.padding2", ftypes.BYTES, nil, nil, nil, "2 bytes padding")
omi_cme_globex_mdp3_sbe_v1_13.fields.padding_3 = ProtoField.new("Padding 3", "cme.globex.mdp3.sbe.v1.13.padding3", ftypes.BYTES, nil, nil, nil, "3 bytes padding")
omi_cme_globex_mdp3_sbe_v1_13.fields.padding_4 = ProtoField.new("Padding 4", "cme.globex.mdp3.sbe.v1.13.padding4", ftypes.BYTES, nil, nil, nil, "4 bytes padding")
omi_cme_globex_mdp3_sbe_v1_13.fields.padding_5 = ProtoField.new("Padding 5", "cme.globex.mdp3.sbe.v1.13.padding5", ftypes.BYTES, nil, nil, nil, "5 bytes padding")
omi_cme_globex_mdp3_sbe_v1_13.fields.padding_6 = ProtoField.new("Padding 6", "cme.globex.mdp3.sbe.v1.13.padding6", ftypes.BYTES, nil, nil, nil, "6 bytes padding")
omi_cme_globex_mdp3_sbe_v1_13.fields.padding_7 = ProtoField.new("Padding 7", "cme.globex.mdp3.sbe.v1.13.padding7", ftypes.BYTES, nil, nil, nil, "7 bytes padding")
omi_cme_globex_mdp3_sbe_v1_13.fields.par_value = ProtoField.new("Par Value", "cme.globex.mdp3.sbe.v1.13.parvalue", ftypes.DOUBLE)
omi_cme_globex_mdp3_sbe_v1_13.fields.party_role_clearing_org = ProtoField.new("Party Role Clearing Org", "cme.globex.mdp3.sbe.v1.13.partyroleclearingorg", ftypes.STRING, nil, nil, nil, "Clearing organization")
omi_cme_globex_mdp3_sbe_v1_13.fields.price_display_format = ProtoField.new("Price Display Format", "cme.globex.mdp3.sbe.v1.13.pricedisplayformat", ftypes.UINT8, nil, nil, nil, "Number of decimals in fractional display price")
omi_cme_globex_mdp3_sbe_v1_13.fields.price_precision = ProtoField.new("Price Precision", "cme.globex.mdp3.sbe.v1.13.priceprecision", ftypes.UINT8, nil, nil, nil, "Specifies price decimal precision for EBS instrument")
omi_cme_globex_mdp3_sbe_v1_13.fields.price_quote_currency = ProtoField.new("Price Quote Currency", "cme.globex.mdp3.sbe.v1.13.pricequotecurrency", ftypes.STRING, nil, nil, nil, "Local (counter) currency")
omi_cme_globex_mdp3_sbe_v1_13.fields.price_quote_method = ProtoField.new("Price Quote Method", "cme.globex.mdp3.sbe.v1.13.pricequotemethod", ftypes.STRING, nil, nil, nil, "Price quotation method")
omi_cme_globex_mdp3_sbe_v1_13.fields.price_ratio = ProtoField.new("Price Ratio", "cme.globex.mdp3.sbe.v1.13.priceratio", ftypes.DOUBLE, nil, nil, nil, "Used for price calculation in spread and leg pricing")
omi_cme_globex_mdp3_sbe_v1_13.fields.put_or_call = ProtoField.new("Put Or Call", "cme.globex.mdp3.sbe.v1.13.putorcall", ftypes.UINT8, nil, nil, nil, "Indicates whether an option instrument is a put or call")
omi_cme_globex_mdp3_sbe_v1_13.fields.quote_req_id = ProtoField.new("Quote Req Id", "cme.globex.mdp3.sbe.v1.13.quotereqid", ftypes.STRING, nil, nil, nil, "Quote Request ID defined by the exchange")
omi_cme_globex_mdp3_sbe_v1_13.fields.quote_type = ProtoField.new("Quote Type", "cme.globex.mdp3.sbe.v1.13.quotetype", ftypes.INT8, nil, nil, nil, "Type of quote requested")
omi_cme_globex_mdp3_sbe_v1_13.fields.rate_source = ProtoField.new("Rate Source", "cme.globex.mdp3.sbe.v1.13.ratesource", ftypes.STRING, nil, nil, nil, "Fixing Rate Source")
omi_cme_globex_mdp3_sbe_v1_13.fields.reason = ProtoField.new("Reason", "cme.globex.mdp3.sbe.v1.13.reason", ftypes.STRING, nil, nil, nil, "Reject reason details")
omi_cme_globex_mdp3_sbe_v1_13.fields.recovery_msg = ProtoField.new("Recovery Msg", "cme.globex.mdp3.sbe.v1.13.recoverymsg", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20, "RecoveryMsg")
omi_cme_globex_mdp3_sbe_v1_13.fields.reference_id = ProtoField.new("Reference Id", "cme.globex.mdp3.sbe.v1.13.referenceid", ftypes.UINT8, nil, nil, nil, "Reference to corresponding Price and Security ID, sequence of MD entry in the message")
omi_cme_globex_mdp3_sbe_v1_13.fields.related_instrument_guid = ProtoField.new("Related Instrument Guid", "cme.globex.mdp3.sbe.v1.13.relatedinstrumentguid", ftypes.UINT64)
omi_cme_globex_mdp3_sbe_v1_13.fields.related_security_id = ProtoField.new("Related Security Id", "cme.globex.mdp3.sbe.v1.13.relatedsecurityid", ftypes.INT32)
omi_cme_globex_mdp3_sbe_v1_13.fields.related_sym_group = ProtoField.new("Related Sym Group", "cme.globex.mdp3.sbe.v1.13.relatedsymgroup", ftypes.STRING, nil, nil, nil, "Indicates the number of repeating symbols specified")
omi_cme_globex_mdp3_sbe_v1_13.fields.related_sym_groups = ProtoField.new("Related Sym Groups", "cme.globex.mdp3.sbe.v1.13.relatedsymgroups", ftypes.STRING, nil, nil, nil, "NoRelatedSym Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.related_symbol = ProtoField.new("Related Symbol", "cme.globex.mdp3.sbe.v1.13.relatedsymbol", ftypes.STRING, nil, nil, nil, "Related instrument Symbol")
omi_cme_globex_mdp3_sbe_v1_13.fields.repo_related_instruments_group = ProtoField.new("Repo Related Instruments Group", "cme.globex.mdp3.sbe.v1.13.reporelatedinstrumentsgroup", ftypes.STRING, nil, nil, nil, "Number of related instruments group")
omi_cme_globex_mdp3_sbe_v1_13.fields.repo_related_instruments_groups = ProtoField.new("Repo Related Instruments Groups", "cme.globex.mdp3.sbe.v1.13.reporelatedinstrumentsgroups", ftypes.STRING, nil, nil, nil, "NoRelatedInstruments Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.repo_sub_type = ProtoField.new("Repo Sub Type", "cme.globex.mdp3.sbe.v1.13.reposubtype", ftypes.UINT8, nil, nil, nil, "Repo Sub Security Type")
omi_cme_globex_mdp3_sbe_v1_13.fields.repo_underlyings_group = ProtoField.new("Repo Underlyings Group", "cme.globex.mdp3.sbe.v1.13.repounderlyingsgroup", ftypes.STRING, nil, nil, nil, "Number of underlying entries")
omi_cme_globex_mdp3_sbe_v1_13.fields.repo_underlyings_groups = ProtoField.new("Repo Underlyings Groups", "cme.globex.mdp3.sbe.v1.13.repounderlyingsgroups", ftypes.STRING, nil, nil, nil, "NoUnderlyings Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.request_ack_related_symbol_group = ProtoField.new("Request Ack Related Symbol Group", "cme.globex.mdp3.sbe.v1.13.requestackrelatedsymbolgroup", ftypes.STRING, nil, nil, nil, "Number of securities acknowledged")
omi_cme_globex_mdp3_sbe_v1_13.fields.request_ack_related_symbol_groups = ProtoField.new("Request Ack Related Symbol Groups", "cme.globex.mdp3.sbe.v1.13.requestackrelatedsymbolgroups", ftypes.STRING, nil, nil, nil, "NoRelatedSym Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.request_ack_security_group = ProtoField.new("Request Ack Security Group", "cme.globex.mdp3.sbe.v1.13.requestacksecuritygroup", ftypes.STRING, nil, nil, nil, "Number of SecurityGroups acknowledged")
omi_cme_globex_mdp3_sbe_v1_13.fields.request_ack_security_groups = ProtoField.new("Request Ack Security Groups", "cme.globex.mdp3.sbe.v1.13.requestacksecuritygroups", ftypes.STRING, nil, nil, nil, "NoSecurityGroups Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.request_timestamp_utc = ProtoField.new("Request Timestamp", "cme.globex.mdp3.sbe.v1.13.requesttimestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time of request, recommended to use timestamp as number of nanoseconds since Unix epoch")
omi_cme_globex_mdp3_sbe_v1_13.fields.request_timestamp = ProtoField.new("Request Timestamp", "cme.globex.mdp3.sbe.v1.13.requesttimestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time of request, recommended to use timestamp as number of nanoseconds since Unix epoch")
omi_cme_globex_mdp3_sbe_v1_13.fields.reserved_29_to_32 = ProtoField.new("Reserved 29 To 32", "cme.globex.mdp3.sbe.v1.13.reserved29to32", ftypes.UINT32, nil, base.DEC, 0xF0000000, "4 reserved bits")
omi_cme_globex_mdp3_sbe_v1_13.fields.reserved_5_to_7 = ProtoField.new("Reserved 5 To 7", "cme.globex.mdp3.sbe.v1.13.reserved5to7", ftypes.UINT8, nil, base.DEC, 0x70, "3 reserved bits")
omi_cme_globex_mdp3_sbe_v1_13.fields.reserved_7 = ProtoField.new("Reserved 7", "cme.globex.mdp3.sbe.v1.13.reserved7", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40, "1 reserved bit")
omi_cme_globex_mdp3_sbe_v1_13.fields.rfq_cross_eligible = ProtoField.new("Rfq Cross Eligible", "cme.globex.mdp3.sbe.v1.13.rfqcrosseligible", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00002000, "RFQCrossEligible")
omi_cme_globex_mdp3_sbe_v1_13.fields.risk_set = ProtoField.new("Risk Set", "cme.globex.mdp3.sbe.v1.13.riskset", ftypes.STRING, nil, nil, nil, "Risk Set identifies the list of instruments sharing credit limits set up")
omi_cme_globex_mdp3_sbe_v1_13.fields.rounded = ProtoField.new("Rounded", "cme.globex.mdp3.sbe.v1.13.rounded", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_cme_globex_mdp3_sbe_v1_13.fields.rpt_seq = ProtoField.new("Rpt Seq", "cme.globex.mdp3.sbe.v1.13.rptseq", ftypes.UINT32, nil, nil, nil, "Sequence number of the last Market Data entry processed for the instrument")
omi_cme_globex_mdp3_sbe_v1_13.fields.schema_id = ProtoField.new("Schema Id", "cme.globex.mdp3.sbe.v1.13.schemaid", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.secret_key_secure_id_expiration = ProtoField.new("Secret Key Secure Id Expiration", "cme.globex.mdp3.sbe.v1.13.secretkeysecureidexpiration", ftypes.UINT16, nil, nil, nil, "This indicates in how many days the HMAC secret key will expire")
omi_cme_globex_mdp3_sbe_v1_13.fields.security_alt_id = ProtoField.new("Security Alt Id", "cme.globex.mdp3.sbe.v1.13.securityaltid", ftypes.STRING, nil, nil, nil, "Expanded instrument description. Will contain either ISIN or CUSIP")
omi_cme_globex_mdp3_sbe_v1_13.fields.security_alt_id_source = ProtoField.new("Security Alt Id Source", "cme.globex.mdp3.sbe.v1.13.securityaltidsource", ftypes.UINT8, nil, nil, nil, "Identifies class or source of the SecurityAltID (455) value")
omi_cme_globex_mdp3_sbe_v1_13.fields.security_exchange = ProtoField.new("Security Exchange", "cme.globex.mdp3.sbe.v1.13.securityexchange", ftypes.STRING, nil, nil, nil, "Exchange used to identify a security")
omi_cme_globex_mdp3_sbe_v1_13.fields.security_group = ProtoField.new("Security Group", "cme.globex.mdp3.sbe.v1.13.securitygroup", ftypes.STRING)
omi_cme_globex_mdp3_sbe_v1_13.fields.security_id = ProtoField.new("Security Id", "cme.globex.mdp3.sbe.v1.13.securityid", ftypes.INT32)
omi_cme_globex_mdp3_sbe_v1_13.fields.security_id_optional = ProtoField.new("Security Id Optional", "cme.globex.mdp3.sbe.v1.13.securityidoptional", ftypes.INT32, nil, nil, nil, "If this tag is present, 35=f message is sent for the instrument")
omi_cme_globex_mdp3_sbe_v1_13.fields.security_list_request_related_symbol_group = ProtoField.new("Security List Request Related Symbol Group", "cme.globex.mdp3.sbe.v1.13.securitylistrequestrelatedsymbolgroup", ftypes.STRING, nil, nil, nil, "Number of instruments requested. When NoSecurityGroups > 0 specified in the request, the NoRelatedSym should be equal 0")
omi_cme_globex_mdp3_sbe_v1_13.fields.security_list_request_related_symbol_groups = ProtoField.new("Security List Request Related Symbol Groups", "cme.globex.mdp3.sbe.v1.13.securitylistrequestrelatedsymbolgroups", ftypes.STRING, nil, nil, nil, "NoRelatedSym Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.security_list_request_security_group = ProtoField.new("Security List Request Security Group", "cme.globex.mdp3.sbe.v1.13.securitylistrequestsecuritygroup", ftypes.STRING, nil, nil, nil, "Number of SecurityGroups specified in subscription request. Should be equal 0, when subscription is requested for all groups on the segment or individual Security IDs are listed in the criteria for subscription")
omi_cme_globex_mdp3_sbe_v1_13.fields.security_list_request_security_groups = ProtoField.new("Security List Request Security Groups", "cme.globex.mdp3.sbe.v1.13.securitylistrequestsecuritygroups", ftypes.STRING, nil, nil, nil, "NoSecurityGroups Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.security_status_request_related_symbol_group = ProtoField.new("Security Status Request Related Symbol Group", "cme.globex.mdp3.sbe.v1.13.securitystatusrequestrelatedsymbolgroup", ftypes.STRING, nil, nil, nil, "Number of instruments requested. When NoSecurityGroups > 0 specified in the request, the NoRelatedSym should be equal 0")
omi_cme_globex_mdp3_sbe_v1_13.fields.security_status_request_related_symbol_groups = ProtoField.new("Security Status Request Related Symbol Groups", "cme.globex.mdp3.sbe.v1.13.securitystatusrequestrelatedsymbolgroups", ftypes.STRING, nil, nil, nil, "NoRelatedSym Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.security_status_request_security_group = ProtoField.new("Security Status Request Security Group", "cme.globex.mdp3.sbe.v1.13.securitystatusrequestsecuritygroup", ftypes.STRING, nil, nil, nil, "Number of SecurityGroups specified in subscription request. Should be equal 0, when subscription is requested for all groups on the segment or individual Security IDs are listed in the criteria for subscription")
omi_cme_globex_mdp3_sbe_v1_13.fields.security_status_request_security_groups = ProtoField.new("Security Status Request Security Groups", "cme.globex.mdp3.sbe.v1.13.securitystatusrequestsecuritygroups", ftypes.STRING, nil, nil, nil, "NoSecurityGroups Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.security_status_workup_group = ProtoField.new("Security Status Workup Group", "cme.globex.mdp3.sbe.v1.13.securitystatusworkupgroup", ftypes.STRING, nil, nil, nil, "Number of OrderID entries")
omi_cme_globex_mdp3_sbe_v1_13.fields.security_status_workup_groups = ProtoField.new("Security Status Workup Groups", "cme.globex.mdp3.sbe.v1.13.securitystatusworkupgroups", ftypes.STRING, nil, nil, nil, "NoOrderIDEntries Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.security_sub_type = ProtoField.new("Security Sub Type", "cme.globex.mdp3.sbe.v1.13.securitysubtype", ftypes.STRING, nil, nil, nil, "Strategy type")
omi_cme_globex_mdp3_sbe_v1_13.fields.security_trading_event = ProtoField.new("Security Trading Event", "cme.globex.mdp3.sbe.v1.13.securitytradingevent", ftypes.UINT8, nil, nil, nil, "Identifies an additional event or a rule related to the status")
omi_cme_globex_mdp3_sbe_v1_13.fields.security_trading_status = ProtoField.new("Security Trading Status", "cme.globex.mdp3.sbe.v1.13.securitytradingstatus", ftypes.UINT8, nil, nil, nil, "Identifies the trading status applicable to the instrument or Security Group")
omi_cme_globex_mdp3_sbe_v1_13.fields.security_type = ProtoField.new("Security Type", "cme.globex.mdp3.sbe.v1.13.securitytype", ftypes.STRING)
omi_cme_globex_mdp3_sbe_v1_13.fields.security_update_action = ProtoField.new("Security Update Action", "cme.globex.mdp3.sbe.v1.13.securityupdateaction", ftypes.STRING, nil, nil, nil, "Last Security update action on Incremental feed, 'D' or 'M' is used when a mid-week deletion or modification (i.e. extension) occurs")
omi_cme_globex_mdp3_sbe_v1_13.fields.sef_regulated = ProtoField.new("Sef Regulated", "cme.globex.mdp3.sbe.v1.13.sefregulated", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x01000000, "SEFRegulated")
omi_cme_globex_mdp3_sbe_v1_13.fields.sending_time_utc = ProtoField.new("Sending Time", "cme.globex.mdp3.sbe.v1.13.sendingtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Packet Sending Time")
omi_cme_globex_mdp3_sbe_v1_13.fields.sending_time = ProtoField.new("Sending Time", "cme.globex.mdp3.sbe.v1.13.sendingtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Packet Sending Time")
omi_cme_globex_mdp3_sbe_v1_13.fields.session = ProtoField.new("Session", "cme.globex.mdp3.sbe.v1.13.session", ftypes.STRING, nil, nil, nil, "Session ID")
omi_cme_globex_mdp3_sbe_v1_13.fields.session_text = ProtoField.new("Session Text", "cme.globex.mdp3.sbe.v1.13.sessiontext", ftypes.STRING, nil, nil, nil, "Reject reason details")
omi_cme_globex_mdp3_sbe_v1_13.fields.settl_currency = ProtoField.new("Settl Currency", "cme.globex.mdp3.sbe.v1.13.settlcurrency", ftypes.STRING, nil, nil, nil, "Identifies currency used for settlement, if different from trading currency")
omi_cme_globex_mdp3_sbe_v1_13.fields.settl_date = ProtoField.new("Settl Date", "cme.globex.mdp3.sbe.v1.13.settldate", ftypes.UINT16, nil, nil, nil, "Settle (Value) Date corresponding to Trade Date")
omi_cme_globex_mdp3_sbe_v1_13.fields.settl_price_type = ProtoField.new("Settl Price Type", "cme.globex.mdp3.sbe.v1.13.settlpricetype", ftypes.STRING, nil, nil, nil, "SettlPriceType bit set")
omi_cme_globex_mdp3_sbe_v1_13.fields.settl_type = ProtoField.new("Settl Type", "cme.globex.mdp3.sbe.v1.13.settltype", ftypes.STRING, nil, nil, nil, "For SPOTs will contain 0. For Fixed date NDFs will contain the value 'B'. For the standard NDFs tenors expressed using Dx, Mx, Wx, and Yx values, where 'x' does not denote business days, but calendar days")
omi_cme_globex_mdp3_sbe_v1_13.fields.settlement_locale = ProtoField.new("Settlement Locale", "cme.globex.mdp3.sbe.v1.13.settlementlocale", ftypes.STRING, nil, nil, nil, "Settlement Locale. Optionally used to differentiate settlement location")
omi_cme_globex_mdp3_sbe_v1_13.fields.side = ProtoField.new("Side", "cme.globex.mdp3.sbe.v1.13.side", ftypes.UINT8, nil, nil, nil, "Side of order")
omi_cme_globex_mdp3_sbe_v1_13.fields.side_optional = ProtoField.new("Side Optional", "cme.globex.mdp3.sbe.v1.13.sideoptional", ftypes.INT8, nil, nil, nil, "Side requested")
omi_cme_globex_mdp3_sbe_v1_13.fields.simple_binary_header = ProtoField.new("Simple Binary Header", "cme.globex.mdp3.sbe.v1.13.simplebinaryheader", ftypes.STRING, nil, nil, nil, "Template ID and length of message root")
omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_full_refresh_group = ProtoField.new("Snapshot Full Refresh Group", "cme.globex.mdp3.sbe.v1.13.snapshotfullrefreshgroup", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message")
omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_full_refresh_groups = ProtoField.new("Snapshot Full Refresh Groups", "cme.globex.mdp3.sbe.v1.13.snapshotfullrefreshgroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_full_refresh_long_group = ProtoField.new("Snapshot Full Refresh Long Group", "cme.globex.mdp3.sbe.v1.13.snapshotfullrefreshlonggroup", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message")
omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_full_refresh_long_groups = ProtoField.new("Snapshot Full Refresh Long Groups", "cme.globex.mdp3.sbe.v1.13.snapshotfullrefreshlonggroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_full_refresh_order_book_group = ProtoField.new("Snapshot Full Refresh Order Book Group", "cme.globex.mdp3.sbe.v1.13.snapshotfullrefreshorderbookgroup", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message")
omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_full_refresh_order_book_groups = ProtoField.new("Snapshot Full Refresh Order Book Groups", "cme.globex.mdp3.sbe.v1.13.snapshotfullrefreshorderbookgroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_full_refresh_tcp_group = ProtoField.new("Snapshot Full Refresh Tcp Group", "cme.globex.mdp3.sbe.v1.13.snapshotfullrefreshtcpgroup", ftypes.STRING, nil, nil, nil, "Number of data blocks listed in the Incremental message")
omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_full_refresh_tcp_groups = ProtoField.new("Snapshot Full Refresh Tcp Groups", "cme.globex.mdp3.sbe.v1.13.snapshotfullrefreshtcpgroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_refresh_top_orders_group = ProtoField.new("Snapshot Refresh Top Orders Group", "cme.globex.mdp3.sbe.v1.13.snapshotrefreshtopordersgroup", ftypes.STRING, nil, nil, nil, "Number of data blocks following")
omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_refresh_top_orders_groups = ProtoField.new("Snapshot Refresh Top Orders Groups", "cme.globex.mdp3.sbe.v1.13.snapshotrefreshtopordersgroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.snapshotfull_refresh_tcp_long_group = ProtoField.new("Snapshotfull Refresh Tcp Long Group", "cme.globex.mdp3.sbe.v1.13.snapshotfullrefreshtcplonggroup", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message")
omi_cme_globex_mdp3_sbe_v1_13.fields.snapshotfull_refresh_tcp_long_groups = ProtoField.new("Snapshotfull Refresh Tcp Long Groups", "cme.globex.mdp3.sbe.v1.13.snapshotfullrefreshtcplonggroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.start_date = ProtoField.new("Start Date", "cme.globex.mdp3.sbe.v1.13.startdate", ftypes.UINT16, nil, nil, nil, "Start date of a financing deal, i.e. the date the buyer pays the seller cash and takes control of the collateral")
omi_cme_globex_mdp3_sbe_v1_13.fields.strike_currency = ProtoField.new("Strike Currency", "cme.globex.mdp3.sbe.v1.13.strikecurrency", ftypes.STRING, nil, nil, nil, "Currency in which the StrikePrice is denominated")
omi_cme_globex_mdp3_sbe_v1_13.fields.strike_price = ProtoField.new("Strike Price", "cme.globex.mdp3.sbe.v1.13.strikeprice", ftypes.DOUBLE, nil, nil, nil, "Strike Price for an option instrument")
omi_cme_globex_mdp3_sbe_v1_13.fields.sub_fraction = ProtoField.new("Sub Fraction", "cme.globex.mdp3.sbe.v1.13.subfraction", ftypes.UINT8, nil, nil, nil, "Price Denominator of Sub Fraction")
omi_cme_globex_mdp3_sbe_v1_13.fields.subscription_req_type = ProtoField.new("Subscription Req Type", "cme.globex.mdp3.sbe.v1.13.subscriptionreqtype", ftypes.UINT8, nil, nil, nil, "Subscription Request Type indicates to the type of response expected")
omi_cme_globex_mdp3_sbe_v1_13.fields.symbol = ProtoField.new("Symbol", "cme.globex.mdp3.sbe.v1.13.symbol", ftypes.STRING, nil, nil, nil, "Instrument Name or Symbol")
omi_cme_globex_mdp3_sbe_v1_13.fields.tcp_sending_time_utc = ProtoField.new("Tcp Sending Time", "cme.globex.mdp3.sbe.v1.13.tcpsendingtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Packet Sending Time, nanoseconds since the Unix epoch")
omi_cme_globex_mdp3_sbe_v1_13.fields.tcp_sending_time = ProtoField.new("Tcp Sending Time", "cme.globex.mdp3.sbe.v1.13.tcpsendingtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Packet Sending Time, nanoseconds since the Unix epoch")
omi_cme_globex_mdp3_sbe_v1_13.fields.template_id = ProtoField.new("Template Id", "cme.globex.mdp3.sbe.v1.13.templateid", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.term_code = ProtoField.new("Term Code", "cme.globex.mdp3.sbe.v1.13.termcode", ftypes.STRING, nil, nil, nil, "Full Repo Term Code")
omi_cme_globex_mdp3_sbe_v1_13.fields.termination_type = ProtoField.new("Termination Type", "cme.globex.mdp3.sbe.v1.13.terminationtype", ftypes.STRING, nil, nil, nil, "For Repos the timing or method for terminating the agreement. Term code")
omi_cme_globex_mdp3_sbe_v1_13.fields.tick_rule = ProtoField.new("Tick Rule", "cme.globex.mdp3.sbe.v1.13.tickrule", ftypes.INT8, nil, nil, nil, "VTT code referencing variable tick table")
omi_cme_globex_mdp3_sbe_v1_13.fields.tot_num_reports = ProtoField.new("Tot Num Reports", "cme.globex.mdp3.sbe.v1.13.totnumreports", ftypes.UINT32, nil, nil, nil, "Total number of messages replayed in the loop")
omi_cme_globex_mdp3_sbe_v1_13.fields.tot_num_reports_optional = ProtoField.new("Tot Num Reports Optional", "cme.globex.mdp3.sbe.v1.13.totnumreportsoptional", ftypes.UINT32, nil, nil, nil, "Total number of instruments in the Replay loop. Used on Replay Feed only")
omi_cme_globex_mdp3_sbe_v1_13.fields.trade_date = ProtoField.new("Trade Date", "cme.globex.mdp3.sbe.v1.13.tradedate", ftypes.UINT16, nil, nil, nil, "Trade Session Date")
omi_cme_globex_mdp3_sbe_v1_13.fields.trade_link_id = ProtoField.new("Trade Link Id", "cme.globex.mdp3.sbe.v1.13.tradelinkid", ftypes.UINT32, nil, nil, nil, "Contains the workup ID; unique per instrument per day")
omi_cme_globex_mdp3_sbe_v1_13.fields.tradeable_size = ProtoField.new("Tradeable Size", "cme.globex.mdp3.sbe.v1.13.tradeablesize", ftypes.INT32, nil, nil, nil, "Tradeable qty")
omi_cme_globex_mdp3_sbe_v1_13.fields.trading_reference_date = ProtoField.new("Trading Reference Date", "cme.globex.mdp3.sbe.v1.13.tradingreferencedate", ftypes.UINT16, nil, nil, nil, "Indicates session date corresponding to the settlement price in tag 1150-TradingReferencePrice")
omi_cme_globex_mdp3_sbe_v1_13.fields.trading_reference_price = ProtoField.new("Trading Reference Price", "cme.globex.mdp3.sbe.v1.13.tradingreferenceprice", ftypes.DOUBLE, nil, nil, nil, "Reference price for prelisted instruments or the last calculated Settlement whether it be Theoretical, Preliminary or a Final Settle of the session.")
omi_cme_globex_mdp3_sbe_v1_13.fields.trading_sessions_group = ProtoField.new("Trading Sessions Group", "cme.globex.mdp3.sbe.v1.13.tradingsessionsgroup", ftypes.STRING, nil, nil, nil, "Number of scheduled Trading Dates")
omi_cme_globex_mdp3_sbe_v1_13.fields.trading_sessions_groups = ProtoField.new("Trading Sessions Groups", "cme.globex.mdp3.sbe.v1.13.tradingsessionsgroups", ftypes.STRING, nil, nil, nil, "NoTradingSessions Block")
omi_cme_globex_mdp3_sbe_v1_13.fields.transact_time_utc = ProtoField.new("Transact Time", "cme.globex.mdp3.sbe.v1.13.transacttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Start of event processing time in number of nanoseconds since Unix epoch")
omi_cme_globex_mdp3_sbe_v1_13.fields.transact_time = ProtoField.new("Transact Time", "cme.globex.mdp3.sbe.v1.13.transacttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Start of event processing time in number of nanoseconds since Unix epoch")
omi_cme_globex_mdp3_sbe_v1_13.fields.triangulation_eligible = ProtoField.new("Triangulation Eligible", "cme.globex.mdp3.sbe.v1.13.triangulationeligible", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00100000, "TriangulationEligible")
omi_cme_globex_mdp3_sbe_v1_13.fields.underlying_country_of_issue = ProtoField.new("Underlying Country Of Issue", "cme.globex.mdp3.sbe.v1.13.underlyingcountryofissue", ftypes.STRING, nil, nil, nil, "Underlying Security's CountryOfIssue. See CountryOfIssue (470) field for description")
omi_cme_globex_mdp3_sbe_v1_13.fields.underlying_financial_instrument_full_name = ProtoField.new("Underlying Financial Instrument Full Name", "cme.globex.mdp3.sbe.v1.13.underlyingfinancialinstrumentfullname", ftypes.STRING, nil, nil, nil, "Long Name of the Underlying Instrument. For the instruments listed on Globex this value will be the same as of that contained in Security Definition Tag 2714-FinancialInstrumentFullName")
omi_cme_globex_mdp3_sbe_v1_13.fields.underlying_instrument_guid = ProtoField.new("Underlying Instrument Guid", "cme.globex.mdp3.sbe.v1.13.underlyinginstrumentguid", ftypes.UINT64, nil, nil, nil, "Underlying Instrument GUID. Collateral security identifier in REF Data API services")
omi_cme_globex_mdp3_sbe_v1_13.fields.underlying_instrument_guid_optional = ProtoField.new("Underlying Instrument Guid Optional", "cme.globex.mdp3.sbe.v1.13.underlyinginstrumentguidoptional", ftypes.UINT64, nil, nil, nil, "Underlying GUID. For Repo specials populated with individual instrument GUID of the underlying security")
omi_cme_globex_mdp3_sbe_v1_13.fields.underlying_issuer = ProtoField.new("Underlying Issuer", "cme.globex.mdp3.sbe.v1.13.underlyingissuer", ftypes.STRING, nil, nil, nil, "Underlying Security's Issuer. See Tag 106-Issuer field for description")
omi_cme_globex_mdp3_sbe_v1_13.fields.underlying_maturity_date = ProtoField.new("Underlying Maturity Date", "cme.globex.mdp3.sbe.v1.13.underlyingmaturitydate", ftypes.UINT16, nil, nil, nil, "Underlying Security's Maturity Date. Will be populated with Maturity Date of the underlying security instrument for Repo Specials only")
omi_cme_globex_mdp3_sbe_v1_13.fields.underlying_max_life_time = ProtoField.new("Underlying Max Life Time", "cme.globex.mdp3.sbe.v1.13.underlyingmaxlifetime", ftypes.UINT8, nil, nil, nil, "Max life time of the underlying instruments qualifying for the GC basket in number of year. Will contain null value for Repo specials")
omi_cme_globex_mdp3_sbe_v1_13.fields.underlying_min_days_to_maturity = ProtoField.new("Underlying Min Days To Maturity", "cme.globex.mdp3.sbe.v1.13.underlyingmindaystomaturity", ftypes.UINT16, nil, nil, nil, "Minimum days to maturity remaining of the underlying instruments to qualify for GC basket. Will contain null value for Repo specials")
omi_cme_globex_mdp3_sbe_v1_13.fields.underlying_product = ProtoField.new("Underlying Product", "cme.globex.mdp3.sbe.v1.13.underlyingproduct", ftypes.UINT8, nil, nil, nil, "Product complex")
omi_cme_globex_mdp3_sbe_v1_13.fields.underlying_product_optional = ProtoField.new("Underlying Product Optional", "cme.globex.mdp3.sbe.v1.13.underlyingproductoptional", ftypes.UINT8, nil, nil, nil, "Product complex")
omi_cme_globex_mdp3_sbe_v1_13.fields.underlying_security_alt_id = ProtoField.new("Underlying Security Alt Id", "cme.globex.mdp3.sbe.v1.13.underlyingsecurityaltid", ftypes.STRING, nil, nil, nil, "Underlying Alternate Security identifier value as qualified by Tag 305-UnderlyingSecuityAltIDSource (e.g. CUSIP, ISIN, etc). For Repo special will contain underlying CUSIP or ISIN. For GC Repo may contain a synthetic CUSIP or ISIN representing a basket")
omi_cme_globex_mdp3_sbe_v1_13.fields.underlying_security_alt_id_source = ProtoField.new("Underlying Security Alt Id Source", "cme.globex.mdp3.sbe.v1.13.underlyingsecurityaltidsource", ftypes.UINT8, nil, nil, nil, "Identifies class or source of the UnderlyingSecurityAltID (458) value")
omi_cme_globex_mdp3_sbe_v1_13.fields.underlying_security_id = ProtoField.new("Underlying Security Id", "cme.globex.mdp3.sbe.v1.13.underlyingsecurityid", ftypes.INT32, nil, nil, nil, "Unique Instrument ID as qualified by the exchange per tag 305-UnderlyingSecurityIDSource")
omi_cme_globex_mdp3_sbe_v1_13.fields.underlying_security_id_optional = ProtoField.new("Underlying Security Id Optional", "cme.globex.mdp3.sbe.v1.13.underlyingsecurityidoptional", ftypes.INT32, nil, nil, nil, "Underlying Security ID as qualified by tag 305-UnderlyingSecurityIDSource. Provided only if the underlying is a Globex listed instrument, this value will be the same as that contained in Security Definition Tag 48-SecurityID.")
omi_cme_globex_mdp3_sbe_v1_13.fields.underlying_security_type = ProtoField.new("Underlying Security Type", "cme.globex.mdp3.sbe.v1.13.underlyingsecuritytype", ftypes.STRING)
omi_cme_globex_mdp3_sbe_v1_13.fields.underlying_symbol = ProtoField.new("Underlying Symbol", "cme.globex.mdp3.sbe.v1.13.underlyingsymbol", ftypes.STRING, nil, nil, nil, "Underlying Instrument Symbol (Contract Name)")
omi_cme_globex_mdp3_sbe_v1_13.fields.unit_of_measure = ProtoField.new("Unit Of Measure", "cme.globex.mdp3.sbe.v1.13.unitofmeasure", ftypes.STRING, nil, nil, nil, "Unit of measure for the products' original contract size. This will be populated for all products listed on CME Globex")
omi_cme_globex_mdp3_sbe_v1_13.fields.unit_of_measure_qty = ProtoField.new("Unit Of Measure Qty", "cme.globex.mdp3.sbe.v1.13.unitofmeasureqty", ftypes.DOUBLE, nil, nil, nil, "This field contains the contract size for each instrument. Used in combination with tag 996-UnitofMeasure")
omi_cme_globex_mdp3_sbe_v1_13.fields.user_defined_instrument = ProtoField.new("User Defined Instrument", "cme.globex.mdp3.sbe.v1.13.userdefinedinstrument", ftypes.STRING, nil, nil, nil, "User-defined instruments flag")
omi_cme_globex_mdp3_sbe_v1_13.fields.uuid = ProtoField.new("Uuid", "cme.globex.mdp3.sbe.v1.13.uuid", ftypes.UINT64, nil, nil, nil, "Session Identifier defined as type long uInt64, recommended to use timestamp as number of microseconds since Unix epoch")
omi_cme_globex_mdp3_sbe_v1_13.fields.variable_cab_eligible = ProtoField.new("Variable Cab Eligible", "cme.globex.mdp3.sbe.v1.13.variablecabeligible", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00200000, "VariableCabEligible")
omi_cme_globex_mdp3_sbe_v1_13.fields.variable_product_eligibility = ProtoField.new("Variable Product Eligibility", "cme.globex.mdp3.sbe.v1.13.variableproducteligibility", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00010000, "VariableProductEligibility")
omi_cme_globex_mdp3_sbe_v1_13.fields.version = ProtoField.new("Version", "cme.globex.mdp3.sbe.v1.13.version", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.volatility_quoted_option = ProtoField.new("Volatility Quoted Option", "cme.globex.mdp3.sbe.v1.13.volatilityquotedoption", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00001000, "VolatilityQuotedOption")
omi_cme_globex_mdp3_sbe_v1_13.fields.week = ProtoField.new("Week", "cme.globex.mdp3.sbe.v1.13.week", ftypes.UINT8, nil, nil, nil, "WW")
omi_cme_globex_mdp3_sbe_v1_13.fields.workup_trading_status = ProtoField.new("Workup Trading Status", "cme.globex.mdp3.sbe.v1.13.workuptradingstatus", ftypes.UINT8, nil, nil, nil, "Identifies the trading status applicable to the instrument")
omi_cme_globex_mdp3_sbe_v1_13.fields.year = ProtoField.new("Year", "cme.globex.mdp3.sbe.v1.13.year", ftypes.UINT16, nil, nil, nil, "YYYY")
omi_cme_globex_mdp3_sbe_v1_13.fields.zero_price_outright_eligible = ProtoField.new("Zero Price Outright Eligible", "cme.globex.mdp3.sbe.v1.13.zeropriceoutrighteligible", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00004000, "ZeroPriceOutrightEligible")

-- Cme Globex Mdp3 Sbe 1.13 Framing
omi_cme_globex_mdp3_sbe_v1_13.fields.binary_packet_header = ProtoField.new("Binary Packet Header", "cme.globex.mdp3.sbe.v1.13.binarypacketheader", ftypes.STRING, nil, nil, nil, "Cme Mdp Packet Header")
omi_cme_globex_mdp3_sbe_v1_13.fields.client_tcp_frame = ProtoField.new("Client Tcp Frame", "cme.globex.mdp3.sbe.v1.13.clienttcpframe", ftypes.STRING, nil, nil, nil, "One technical header and the message it carries: the unit the wire repeats")
omi_cme_globex_mdp3_sbe_v1_13.fields.client_tcp_message = ProtoField.new("Client Tcp Message", "cme.globex.mdp3.sbe.v1.13.clienttcpmessage", ftypes.STRING, nil, nil, nil, "Cme Tcp Message sent by the firm to Cme")
omi_cme_globex_mdp3_sbe_v1_13.fields.client_tcp_packet = ProtoField.new("Client Tcp Packet", "cme.globex.mdp3.sbe.v1.13.clienttcppacket", ftypes.STRING, nil, nil, nil, "Cme Sbe Tcp Packet sent by the firm to Cme")
omi_cme_globex_mdp3_sbe_v1_13.fields.client_technical_header = ProtoField.new("Client Technical Header", "cme.globex.mdp3.sbe.v1.13.clienttechnicalheader", ftypes.STRING, nil, nil, nil, "Cme Technical Header sent by the firm to Cme")
omi_cme_globex_mdp3_sbe_v1_13.fields.mdp3_message = ProtoField.new("Mdp3 Message", "cme.globex.mdp3.sbe.v1.13.mdp3message", ftypes.STRING, nil, nil, nil, "Cme Market Data Message")
omi_cme_globex_mdp3_sbe_v1_13.fields.message_header = ProtoField.new("Message Header", "cme.globex.mdp3.sbe.v1.13.messageheader", ftypes.STRING, nil, nil, nil, "Message Size followed by the Simple Binary Header")
omi_cme_globex_mdp3_sbe_v1_13.fields.server_tcp_frame = ProtoField.new("Server Tcp Frame", "cme.globex.mdp3.sbe.v1.13.servertcpframe", ftypes.STRING, nil, nil, nil, "One technical header and the message it carries: the unit the wire repeats")
omi_cme_globex_mdp3_sbe_v1_13.fields.server_tcp_message = ProtoField.new("Server Tcp Message", "cme.globex.mdp3.sbe.v1.13.servertcpmessage", ftypes.STRING, nil, nil, nil, "Cme Tcp Message sent by Cme to the firm")
omi_cme_globex_mdp3_sbe_v1_13.fields.server_tcp_packet = ProtoField.new("Server Tcp Packet", "cme.globex.mdp3.sbe.v1.13.servertcppacket", ftypes.STRING, nil, nil, nil, "Cme Sbe Tcp Packet sent by Cme to the firm")
omi_cme_globex_mdp3_sbe_v1_13.fields.server_technical_header = ProtoField.new("Server Technical Header", "cme.globex.mdp3.sbe.v1.13.servertechnicalheader", ftypes.STRING, nil, nil, nil, "Cme Technical Header sent by Cme to the firm")
omi_cme_globex_mdp3_sbe_v1_13.fields.udp_packet = ProtoField.new("Udp Packet", "cme.globex.mdp3.sbe.v1.13.udppacket", ftypes.STRING, nil, nil, nil, "Cme Mdp Packet")

-- Cme Globex Mdp3 1.13 Session Messages
omi_cme_globex_mdp3_sbe_v1_13.fields.admin_heartbeat = ProtoField.new("Admin Heartbeat", "cme.globex.mdp3.sbe.v1.13.adminheartbeat", ftypes.BYTES, nil, nil, nil, "AdminHeartbeat")
omi_cme_globex_mdp3_sbe_v1_13.fields.subscriber_heartbeat = ProtoField.new("Subscriber Heartbeat", "cme.globex.mdp3.sbe.v1.13.subscriberheartbeat", ftypes.BYTES, nil, nil, nil, "SubscriberHeartbeat")

-- Cme Globex Mdp3 1.13 Application Messages
omi_cme_globex_mdp3_sbe_v1_13.fields.admin_login = ProtoField.new("Admin Login", "cme.globex.mdp3.sbe.v1.13.adminlogin", ftypes.STRING, nil, nil, nil, "AdminLogin")
omi_cme_globex_mdp3_sbe_v1_13.fields.admin_logout = ProtoField.new("Admin Logout", "cme.globex.mdp3.sbe.v1.13.adminlogout", ftypes.STRING, nil, nil, nil, "AdminLogout")
omi_cme_globex_mdp3_sbe_v1_13.fields.channel_reset = ProtoField.new("Channel Reset", "cme.globex.mdp3.sbe.v1.13.channelreset", ftypes.STRING, nil, nil, nil, "ChannelReset")
omi_cme_globex_mdp3_sbe_v1_13.fields.collateral_market_value = ProtoField.new("Collateral Market Value", "cme.globex.mdp3.sbe.v1.13.collateralmarketvalue", ftypes.STRING, nil, nil, nil, "CollateralMarketValue")
omi_cme_globex_mdp3_sbe_v1_13.fields.market_data_request = ProtoField.new("Market Data Request", "cme.globex.mdp3.sbe.v1.13.marketdatarequest", ftypes.STRING, nil, nil, nil, "MarketDataRequest")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_incremental_refresh_book = ProtoField.new("Md Incremental Refresh Book", "cme.globex.mdp3.sbe.v1.13.mdincrementalrefreshbook", ftypes.STRING, nil, nil, nil, "MDIncrementalRefreshBook")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_incremental_refresh_book_long_qty = ProtoField.new("Md Incremental Refresh Book Long Qty", "cme.globex.mdp3.sbe.v1.13.mdincrementalrefreshbooklongqty", ftypes.STRING, nil, nil, nil, "MDIncrementalRefreshBookLongQty")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_incremental_refresh_daily_statistics = ProtoField.new("Md Incremental Refresh Daily Statistics", "cme.globex.mdp3.sbe.v1.13.mdincrementalrefreshdailystatistics", ftypes.STRING, nil, nil, nil, "MDIncrementalRefreshDailyStatistics")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_incremental_refresh_limits_banding = ProtoField.new("Md Incremental Refresh Limits Banding", "cme.globex.mdp3.sbe.v1.13.mdincrementalrefreshlimitsbanding", ftypes.STRING, nil, nil, nil, "MDIncrementalRefreshLimitsBanding")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_incremental_refresh_order_book = ProtoField.new("Md Incremental Refresh Order Book", "cme.globex.mdp3.sbe.v1.13.mdincrementalrefreshorderbook", ftypes.STRING, nil, nil, nil, "MDIncrementalRefreshOrderBook")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_incremental_refresh_session_statistics = ProtoField.new("Md Incremental Refresh Session Statistics", "cme.globex.mdp3.sbe.v1.13.mdincrementalrefreshsessionstatistics", ftypes.STRING, nil, nil, nil, "MDIncrementalRefreshSessionStatistics")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_incremental_refresh_session_statistics_long_qty = ProtoField.new("Md Incremental Refresh Session Statistics Long Qty", "cme.globex.mdp3.sbe.v1.13.mdincrementalrefreshsessionstatisticslongqty", ftypes.STRING, nil, nil, nil, "MDIncrementalRefreshSessionStatisticsLongQty")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_incremental_refresh_trade_summary = ProtoField.new("Md Incremental Refresh Trade Summary", "cme.globex.mdp3.sbe.v1.13.mdincrementalrefreshtradesummary", ftypes.STRING, nil, nil, nil, "MDIncrementalRefreshTradeSummary")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_incremental_refresh_trade_summary_long_qty = ProtoField.new("Md Incremental Refresh Trade Summary Long Qty", "cme.globex.mdp3.sbe.v1.13.mdincrementalrefreshtradesummarylongqty", ftypes.STRING, nil, nil, nil, "MDIncrementalRefreshTradeSummaryLongQty")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_incremental_refresh_volume = ProtoField.new("Md Incremental Refresh Volume", "cme.globex.mdp3.sbe.v1.13.mdincrementalrefreshvolume", ftypes.STRING, nil, nil, nil, "MDIncrementalRefreshVolume")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_incremental_refresh_volume_long_qty = ProtoField.new("Md Incremental Refresh Volume Long Qty", "cme.globex.mdp3.sbe.v1.13.mdincrementalrefreshvolumelongqty", ftypes.STRING, nil, nil, nil, "MDIncrementalRefreshVolumeLongQty")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_instrument_definition_fixed_income = ProtoField.new("Md Instrument Definition Fixed Income", "cme.globex.mdp3.sbe.v1.13.mdinstrumentdefinitionfixedincome", ftypes.STRING, nil, nil, nil, "MDInstrumentDefinitionFixedIncome")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_instrument_definition_future = ProtoField.new("Md Instrument Definition Future", "cme.globex.mdp3.sbe.v1.13.mdinstrumentdefinitionfuture", ftypes.STRING, nil, nil, nil, "MDInstrumentDefinitionFuture")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_instrument_definition_fx = ProtoField.new("Md Instrument Definition Fx", "cme.globex.mdp3.sbe.v1.13.mdinstrumentdefinitionfx", ftypes.STRING, nil, nil, nil, "MDInstrumentDefinitionFX")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_instrument_definition_option = ProtoField.new("Md Instrument Definition Option", "cme.globex.mdp3.sbe.v1.13.mdinstrumentdefinitionoption", ftypes.STRING, nil, nil, nil, "MDInstrumentDefinitionOption")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_instrument_definition_repo = ProtoField.new("Md Instrument Definition Repo", "cme.globex.mdp3.sbe.v1.13.mdinstrumentdefinitionrepo", ftypes.STRING, nil, nil, nil, "MDInstrumentDefinitionRepo")
omi_cme_globex_mdp3_sbe_v1_13.fields.md_instrument_definition_spread = ProtoField.new("Md Instrument Definition Spread", "cme.globex.mdp3.sbe.v1.13.mdinstrumentdefinitionspread", ftypes.STRING, nil, nil, nil, "MDInstrumentDefinitionSpread")
omi_cme_globex_mdp3_sbe_v1_13.fields.negotiate = ProtoField.new("Negotiate", "cme.globex.mdp3.sbe.v1.13.negotiate", ftypes.STRING)
omi_cme_globex_mdp3_sbe_v1_13.fields.negotiation_reject = ProtoField.new("Negotiation Reject", "cme.globex.mdp3.sbe.v1.13.negotiationreject", ftypes.STRING, nil, nil, nil, "NegotiationReject")
omi_cme_globex_mdp3_sbe_v1_13.fields.negotiation_response = ProtoField.new("Negotiation Response", "cme.globex.mdp3.sbe.v1.13.negotiationresponse", ftypes.STRING, nil, nil, nil, "NegotiationResponse")
omi_cme_globex_mdp3_sbe_v1_13.fields.quote_request = ProtoField.new("Quote Request", "cme.globex.mdp3.sbe.v1.13.quoterequest", ftypes.STRING, nil, nil, nil, "QuoteRequest")
omi_cme_globex_mdp3_sbe_v1_13.fields.request_ack = ProtoField.new("Request Ack", "cme.globex.mdp3.sbe.v1.13.requestack", ftypes.STRING, nil, nil, nil, "RequestAck")
omi_cme_globex_mdp3_sbe_v1_13.fields.request_reject = ProtoField.new("Request Reject", "cme.globex.mdp3.sbe.v1.13.requestreject", ftypes.STRING, nil, nil, nil, "RequestReject")
omi_cme_globex_mdp3_sbe_v1_13.fields.security_list_request = ProtoField.new("Security List Request", "cme.globex.mdp3.sbe.v1.13.securitylistrequest", ftypes.STRING, nil, nil, nil, "SecurityListRequest")
omi_cme_globex_mdp3_sbe_v1_13.fields.security_status = ProtoField.new("Security Status", "cme.globex.mdp3.sbe.v1.13.securitystatus", ftypes.STRING, nil, nil, nil, "SecurityStatus")
omi_cme_globex_mdp3_sbe_v1_13.fields.security_status_request = ProtoField.new("Security Status Request", "cme.globex.mdp3.sbe.v1.13.securitystatusrequest", ftypes.STRING, nil, nil, nil, "SecurityStatusRequest")
omi_cme_globex_mdp3_sbe_v1_13.fields.security_status_workup = ProtoField.new("Security Status Workup", "cme.globex.mdp3.sbe.v1.13.securitystatusworkup", ftypes.STRING, nil, nil, nil, "SecurityStatusWorkup")
omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_full_refresh = ProtoField.new("Snapshot Full Refresh", "cme.globex.mdp3.sbe.v1.13.snapshotfullrefresh", ftypes.STRING, nil, nil, nil, "SnapshotFullRefresh")
omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_full_refresh_long_qty = ProtoField.new("Snapshot Full Refresh Long Qty", "cme.globex.mdp3.sbe.v1.13.snapshotfullrefreshlongqty", ftypes.STRING, nil, nil, nil, "SnapshotFullRefreshLongQty")
omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_full_refresh_order_book = ProtoField.new("Snapshot Full Refresh Order Book", "cme.globex.mdp3.sbe.v1.13.snapshotfullrefreshorderbook", ftypes.STRING, nil, nil, nil, "SnapshotFullRefreshOrderBook")
omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_full_refresh_tcp = ProtoField.new("Snapshot Full Refresh Tcp", "cme.globex.mdp3.sbe.v1.13.snapshotfullrefreshtcp", ftypes.STRING, nil, nil, nil, "SnapshotFullRefreshTCP")
omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_full_refresh_tcp_long_qty = ProtoField.new("Snapshot Full Refresh Tcp Long Qty", "cme.globex.mdp3.sbe.v1.13.snapshotfullrefreshtcplongqty", ftypes.STRING, nil, nil, nil, "SnapshotFullRefreshTCPLongQty")
omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_refresh_top_orders = ProtoField.new("Snapshot Refresh Top Orders", "cme.globex.mdp3.sbe.v1.13.snapshotrefreshtoporders", ftypes.STRING, nil, nil, nil, "SnapshotRefreshTopOrders")
omi_cme_globex_mdp3_sbe_v1_13.fields.terminate = ProtoField.new("Terminate", "cme.globex.mdp3.sbe.v1.13.terminate", ftypes.STRING)

-- Cme Globex Mdp3 1.13 Schema Messages
omi_cme_globex_mdp3_sbe_v1_13.fields.mdpsessionmgmt_message = ProtoField.new("Mdpsessionmgmt Message", "cme.globex.mdp3.sbe.v1.13.mdpsessionmgmtmessage", ftypes.STRING, nil, nil, nil, "Message of sbe schema mdpsessionmgmt (schema id 2)")
omi_cme_globex_mdp3_sbe_v1_13.fields.mktdata_message = ProtoField.new("Mktdata Message", "cme.globex.mdp3.sbe.v1.13.mktdatamessage", ftypes.STRING, nil, nil, nil, "Message of sbe schema mktdata (schema id 1)")

-- Cme Globex Mdp3 Sbe 1.13 Generated Fields
omi_cme_globex_mdp3_sbe_v1_13.fields.broken_dates_group_index = ProtoField.new("Broken Dates Group Index", "cme.globex.mdp3.sbe.v1.13.brokendatesgroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.channel_reset_group_index = ProtoField.new("Channel Reset Group Index", "cme.globex.mdp3.sbe.v1.13.channelresetgroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.collateral_market_value_group_index = ProtoField.new("Collateral Market Value Group Index", "cme.globex.mdp3.sbe.v1.13.collateralmarketvaluegroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.events_group_index = ProtoField.new("Events Group Index", "cme.globex.mdp3.sbe.v1.13.eventsgroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.feed_types_group_index = ProtoField.new("Feed Types Group Index", "cme.globex.mdp3.sbe.v1.13.feedtypesgroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.fx_lot_type_rules_group_index = ProtoField.new("Fx Lot Type Rules Group Index", "cme.globex.mdp3.sbe.v1.13.fxlottyperulesgroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_book_group_index = ProtoField.new("Incremental Refresh Book Group Index", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshbookgroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_book_long_group_index = ProtoField.new("Incremental Refresh Book Long Group Index", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshbooklonggroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_book_long_order_id_group_index = ProtoField.new("Incremental Refresh Book Long Order Id Group Index", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshbooklongorderidgroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_book_order_id_group_index = ProtoField.new("Incremental Refresh Book Order Id Group Index", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshbookorderidgroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_daily_statistics_group_index = ProtoField.new("Incremental Refresh Daily Statistics Group Index", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshdailystatisticsgroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_limits_banding_group_index = ProtoField.new("Incremental Refresh Limits Banding Group Index", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshlimitsbandinggroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_order_book_group_index = ProtoField.new("Incremental Refresh Order Book Group Index", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshorderbookgroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_session_statistics_group_index = ProtoField.new("Incremental Refresh Session Statistics Group Index", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshsessionstatisticsgroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_session_statistics_long_group_index = ProtoField.new("Incremental Refresh Session Statistics Long Group Index", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshsessionstatisticslonggroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_trade_summary_group_index = ProtoField.new("Incremental Refresh Trade Summary Group Index", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshtradesummarygroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_trade_summary_long_group_index = ProtoField.new("Incremental Refresh Trade Summary Long Group Index", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshtradesummarylonggroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_trade_summary_long_order_id_group_index = ProtoField.new("Incremental Refresh Trade Summary Long Order Id Group Index", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshtradesummarylongorderidgroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_trade_summary_order_id_group_index = ProtoField.new("Incremental Refresh Trade Summary Order Id Group Index", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshtradesummaryorderidgroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_volume_group_index = ProtoField.new("Incremental Refresh Volume Group Index", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshvolumegroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_volume_long_group_index = ProtoField.new("Incremental Refresh Volume Long Group Index", "cme.globex.mdp3.sbe.v1.13.incrementalrefreshvolumelonggroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.inst_attrib_group_index = ProtoField.new("Inst Attrib Group Index", "cme.globex.mdp3.sbe.v1.13.instattribgroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.legs_group_index = ProtoField.new("Legs Group Index", "cme.globex.mdp3.sbe.v1.13.legsgroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.lot_type_rules_group_index = ProtoField.new("Lot Type Rules Group Index", "cme.globex.mdp3.sbe.v1.13.lottyperulesgroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.market_data_request_related_symbol_group_index = ProtoField.new("Market Data Request Related Symbol Group Index", "cme.globex.mdp3.sbe.v1.13.marketdatarequestrelatedsymbolgroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.market_data_request_security_group_index = ProtoField.new("Market Data Request Security Group Index", "cme.globex.mdp3.sbe.v1.13.marketdatarequestsecuritygroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.option_related_instruments_group_index = ProtoField.new("Option Related Instruments Group Index", "cme.globex.mdp3.sbe.v1.13.optionrelatedinstrumentsgroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.option_underlyings_group_index = ProtoField.new("Option Underlyings Group Index", "cme.globex.mdp3.sbe.v1.13.optionunderlyingsgroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.related_sym_group_index = ProtoField.new("Related Sym Group Index", "cme.globex.mdp3.sbe.v1.13.relatedsymgroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.repo_related_instruments_group_index = ProtoField.new("Repo Related Instruments Group Index", "cme.globex.mdp3.sbe.v1.13.reporelatedinstrumentsgroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.repo_underlyings_group_index = ProtoField.new("Repo Underlyings Group Index", "cme.globex.mdp3.sbe.v1.13.repounderlyingsgroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.request_ack_related_symbol_group_index = ProtoField.new("Request Ack Related Symbol Group Index", "cme.globex.mdp3.sbe.v1.13.requestackrelatedsymbolgroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.request_ack_security_group_index = ProtoField.new("Request Ack Security Group Index", "cme.globex.mdp3.sbe.v1.13.requestacksecuritygroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.security_list_request_related_symbol_group_index = ProtoField.new("Security List Request Related Symbol Group Index", "cme.globex.mdp3.sbe.v1.13.securitylistrequestrelatedsymbolgroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.security_list_request_security_group_index = ProtoField.new("Security List Request Security Group Index", "cme.globex.mdp3.sbe.v1.13.securitylistrequestsecuritygroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.security_status_request_related_symbol_group_index = ProtoField.new("Security Status Request Related Symbol Group Index", "cme.globex.mdp3.sbe.v1.13.securitystatusrequestrelatedsymbolgroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.security_status_request_security_group_index = ProtoField.new("Security Status Request Security Group Index", "cme.globex.mdp3.sbe.v1.13.securitystatusrequestsecuritygroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.security_status_workup_group_index = ProtoField.new("Security Status Workup Group Index", "cme.globex.mdp3.sbe.v1.13.securitystatusworkupgroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_full_refresh_group_index = ProtoField.new("Snapshot Full Refresh Group Index", "cme.globex.mdp3.sbe.v1.13.snapshotfullrefreshgroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_full_refresh_long_group_index = ProtoField.new("Snapshot Full Refresh Long Group Index", "cme.globex.mdp3.sbe.v1.13.snapshotfullrefreshlonggroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_full_refresh_order_book_group_index = ProtoField.new("Snapshot Full Refresh Order Book Group Index", "cme.globex.mdp3.sbe.v1.13.snapshotfullrefreshorderbookgroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_full_refresh_tcp_group_index = ProtoField.new("Snapshot Full Refresh Tcp Group Index", "cme.globex.mdp3.sbe.v1.13.snapshotfullrefreshtcpgroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_refresh_top_orders_group_index = ProtoField.new("Snapshot Refresh Top Orders Group Index", "cme.globex.mdp3.sbe.v1.13.snapshotrefreshtopordersgroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.snapshotfull_refresh_tcp_long_group_index = ProtoField.new("Snapshotfull Refresh Tcp Long Group Index", "cme.globex.mdp3.sbe.v1.13.snapshotfullrefreshtcplonggroupindex", ftypes.UINT16)
omi_cme_globex_mdp3_sbe_v1_13.fields.trading_sessions_group_index = ProtoField.new("Trading Sessions Group Index", "cme.globex.mdp3.sbe.v1.13.tradingsessionsgroupindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_cme_globex_mdp3_sbe_v1_13.experts.undecoded = ProtoExpert.new("cme.globex.mdp3.sbe.v1.13.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_cme_globex_mdp3_sbe_v1_13.experts.trailing_bytes = ProtoExpert.new("cme.globex.mdp3.sbe.v1.13.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_cme_globex_mdp3_sbe_v1_13.experts.message_size_too_small = ProtoExpert.new("cme.globex.mdp3.sbe.v1.13.messagesizetoosmall", "Message Size too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Cme Globex Mdp3 Sbe 1.13 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
cme_globex_mdp3_sbe_v1_13.timestamp_format = 3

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

-- Cme Globex Mdp3 Sbe 1.13 Element Dissection Options
show.application_messages = true
show.headers = true
show.repeating_groups = true
show.structs = true
show.schema_messages = true
show.padding = false
show.indexes = true

-- Register Cme Globex Mdp3 Sbe 1.13 Show Options
omi_cme_globex_mdp3_sbe_v1_13.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_cme_globex_mdp3_sbe_v1_13.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_cme_globex_mdp3_sbe_v1_13.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_cme_globex_mdp3_sbe_v1_13.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_cme_globex_mdp3_sbe_v1_13.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_cme_globex_mdp3_sbe_v1_13.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_cme_globex_mdp3_sbe_v1_13.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_cme_globex_mdp3_sbe_v1_13.prefs.show_schema_messages = Pref.bool("Show Schema Messages", show.schema_messages, "Parse and add Schema Messages to protocol tree")
omi_cme_globex_mdp3_sbe_v1_13.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_cme_globex_mdp3_sbe_v1_13.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_cme_globex_mdp3_sbe_v1_13.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_cme_globex_mdp3_sbe_v1_13.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_cme_globex_mdp3_sbe_v1_13.prefs.show_application_messages then
    show.application_messages = omi_cme_globex_mdp3_sbe_v1_13.prefs.show_application_messages
  end
  if show.headers ~= omi_cme_globex_mdp3_sbe_v1_13.prefs.show_headers then
    show.headers = omi_cme_globex_mdp3_sbe_v1_13.prefs.show_headers
  end
  if show.padding ~= omi_cme_globex_mdp3_sbe_v1_13.prefs.show_padding then
    show.padding = omi_cme_globex_mdp3_sbe_v1_13.prefs.show_padding
  end
  if show.repeating_groups ~= omi_cme_globex_mdp3_sbe_v1_13.prefs.show_repeating_groups then
    show.repeating_groups = omi_cme_globex_mdp3_sbe_v1_13.prefs.show_repeating_groups
  end
  if show.schema_messages ~= omi_cme_globex_mdp3_sbe_v1_13.prefs.show_schema_messages then
    show.schema_messages = omi_cme_globex_mdp3_sbe_v1_13.prefs.show_schema_messages
  end
  if show.structs ~= omi_cme_globex_mdp3_sbe_v1_13.prefs.show_structs then
    show.structs = omi_cme_globex_mdp3_sbe_v1_13.prefs.show_structs
  end
  if show.indexes ~= omi_cme_globex_mdp3_sbe_v1_13.prefs.show_indexes then
    show.indexes = omi_cme_globex_mdp3_sbe_v1_13.prefs.show_indexes
  end
  if cme_globex_mdp3_sbe_v1_13.timestamp_format ~= omi_cme_globex_mdp3_sbe_v1_13.prefs.timestamp_format then
    cme_globex_mdp3_sbe_v1_13.timestamp_format = omi_cme_globex_mdp3_sbe_v1_13.prefs.timestamp_format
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


-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Cme Globex Mdp3 Sbe 1.13 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Access Key Id: Contains the AccessKeyID assigned to this session on this port

cme_globex_mdp3_sbe_v1_13.access_key_id = {}

-- Size: Access Key Id
cme_globex_mdp3_sbe_v1_13.access_key_id.size = 20

-- Display: Access Key Id
cme_globex_mdp3_sbe_v1_13.access_key_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Access Key Id: No Value"
  end

  return "Access Key Id: "..value
end

-- Dissect: Access Key Id
cme_globex_mdp3_sbe_v1_13.access_key_id.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.access_key_id.size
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

  local display = cme_globex_mdp3_sbe_v1_13.access_key_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.access_key_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Aggressor Indicator: Aggressor Indicator 1=Aggressor Order 0=Passive Order

cme_globex_mdp3_sbe_v1_13.aggressor_indicator = {}

-- Size: Aggressor Indicator
cme_globex_mdp3_sbe_v1_13.aggressor_indicator.size = 1

-- Parse: Aggressor Indicator
cme_globex_mdp3_sbe_v1_13.aggressor_indicator.parse = TvbRange.uint

-- Display: Aggressor Indicator
cme_globex_mdp3_sbe_v1_13.aggressor_indicator.display = function(value)
  if value == 255 then
    return "Aggressor Indicator: No Value"
  end
  if value == 0 then
    return "Aggressor Indicator: Not Aggressor (0)"
  end
  if value == 1 then
    return "Aggressor Indicator: Aggressor (1)"
  end

  return "Aggressor Indicator: Unknown("..value..")"
end

-- Dissect: Aggressor Indicator
cme_globex_mdp3_sbe_v1_13.aggressor_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.aggressor_indicator.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.aggressor_indicator.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.aggressor_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.aggressor_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Aggressor Side: Indicates which side is the aggressor or if there is no aggressor

cme_globex_mdp3_sbe_v1_13.aggressor_side = {}

-- Size: Aggressor Side
cme_globex_mdp3_sbe_v1_13.aggressor_side.size = 1

-- Parse: Aggressor Side
cme_globex_mdp3_sbe_v1_13.aggressor_side.parse = TvbRange.uint

-- Display: Aggressor Side
cme_globex_mdp3_sbe_v1_13.aggressor_side.display = function(value)
  if value == 255 then
    return "Aggressor Side: No Value"
  end
  if value == 0 then
    return "Aggressor Side: No Aggressor (0)"
  end
  if value == 1 then
    return "Aggressor Side: Buy (1)"
  end
  if value == 2 then
    return "Aggressor Side: Sell (2)"
  end

  return "Aggressor Side: Unknown("..value..")"
end

-- Dissect: Aggressor Side
cme_globex_mdp3_sbe_v1_13.aggressor_side.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.aggressor_side.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.aggressor_side.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.aggressor_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.aggressor_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Alt Min Price Increment: New sub-tick which is only available for order entry when certain
-- conditions are met, tick value which corresponds to the Alt Min Quote Life

cme_globex_mdp3_sbe_v1_13.alt_min_price_increment = {}

-- Size: Alt Min Price Increment
cme_globex_mdp3_sbe_v1_13.alt_min_price_increment.size = 8

-- Parse: Alt Min Price Increment
cme_globex_mdp3_sbe_v1_13.alt_min_price_increment.parse = TvbRange.le_int64

-- Display: Alt Min Price Increment
cme_globex_mdp3_sbe_v1_13.alt_min_price_increment.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Alt Min Price Increment: No Value"
  end

  return "Alt Min Price Increment: "..value
end

-- Translate: Alt Min Price Increment
cme_globex_mdp3_sbe_v1_13.alt_min_price_increment.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Alt Min Price Increment
cme_globex_mdp3_sbe_v1_13.alt_min_price_increment.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.alt_min_price_increment.size
  local range = buffer(offset, length)
  local raw = cme_globex_mdp3_sbe_v1_13.alt_min_price_increment.parse(range)
  local value = cme_globex_mdp3_sbe_v1_13.alt_min_price_increment.translate(raw)
  local display = cme_globex_mdp3_sbe_v1_13.alt_min_price_increment.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.alt_min_price_increment, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Alt Min Quote Life: MQL duration in number of microseconds applied to orders at
-- AltMinPriceIncrement

cme_globex_mdp3_sbe_v1_13.alt_min_quote_life = {}

-- Size: Alt Min Quote Life
cme_globex_mdp3_sbe_v1_13.alt_min_quote_life.size = 4

-- Parse: Alt Min Quote Life
cme_globex_mdp3_sbe_v1_13.alt_min_quote_life.parse = TvbRange.le_uint

-- Display: Alt Min Quote Life
cme_globex_mdp3_sbe_v1_13.alt_min_quote_life.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Alt Min Quote Life: No Value"
  end

  return "Alt Min Quote Life: "..value
end

-- Dissect: Alt Min Quote Life
cme_globex_mdp3_sbe_v1_13.alt_min_quote_life.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.alt_min_quote_life.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.alt_min_quote_life.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.alt_min_quote_life.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.alt_min_quote_life, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Alt Price Increment Constraint: Minimum price offset better than the best Standard Tick order for
-- an order to be allowed into the market

cme_globex_mdp3_sbe_v1_13.alt_price_increment_constraint = {}

-- Size: Alt Price Increment Constraint
cme_globex_mdp3_sbe_v1_13.alt_price_increment_constraint.size = 8

-- Parse: Alt Price Increment Constraint
cme_globex_mdp3_sbe_v1_13.alt_price_increment_constraint.parse = TvbRange.le_int64

-- Display: Alt Price Increment Constraint
cme_globex_mdp3_sbe_v1_13.alt_price_increment_constraint.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Alt Price Increment Constraint: No Value"
  end

  return "Alt Price Increment Constraint: "..value
end

-- Translate: Alt Price Increment Constraint
cme_globex_mdp3_sbe_v1_13.alt_price_increment_constraint.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Alt Price Increment Constraint
cme_globex_mdp3_sbe_v1_13.alt_price_increment_constraint.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.alt_price_increment_constraint.size
  local range = buffer(offset, length)
  local raw = cme_globex_mdp3_sbe_v1_13.alt_price_increment_constraint.parse(range)
  local value = cme_globex_mdp3_sbe_v1_13.alt_price_increment_constraint.translate(raw)
  local display = cme_globex_mdp3_sbe_v1_13.alt_price_increment_constraint.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.alt_price_increment_constraint, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Appl Id: The channel ID as defined in the XML Configuration file

cme_globex_mdp3_sbe_v1_13.appl_id = {}

-- Size: Appl Id
cme_globex_mdp3_sbe_v1_13.appl_id.size = 2

-- Parse: Appl Id
cme_globex_mdp3_sbe_v1_13.appl_id.parse = TvbRange.le_int

-- Display: Appl Id
cme_globex_mdp3_sbe_v1_13.appl_id.display = function(value)
  return "Appl Id: "..value
end

-- Dissect: Appl Id
cme_globex_mdp3_sbe_v1_13.appl_id.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.appl_id.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.appl_id.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.appl_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.appl_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Asset: Product Code within Security Group specified

cme_globex_mdp3_sbe_v1_13.asset = {}

-- Size: Asset
cme_globex_mdp3_sbe_v1_13.asset.size = 6

-- Display: Asset
cme_globex_mdp3_sbe_v1_13.asset.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Asset: No Value"
  end

  return "Asset: "..value
end

-- Dissect: Asset
cme_globex_mdp3_sbe_v1_13.asset.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.asset.size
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

  local display = cme_globex_mdp3_sbe_v1_13.asset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.asset, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Length

cme_globex_mdp3_sbe_v1_13.block_length = {}

-- Size: Block Length
cme_globex_mdp3_sbe_v1_13.block_length.size = 2

-- Parse: Block Length
cme_globex_mdp3_sbe_v1_13.block_length.parse = TvbRange.le_uint

-- Display: Block Length
cme_globex_mdp3_sbe_v1_13.block_length.display = function(value)
  return "Block Length: "..value
end

-- Dissect: Block Length
cme_globex_mdp3_sbe_v1_13.block_length.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.block_length.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.block_length.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.block_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.block_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Broken Date End: End date of a broken date period

cme_globex_mdp3_sbe_v1_13.broken_date_end = {}

-- Size: Broken Date End
cme_globex_mdp3_sbe_v1_13.broken_date_end.size = 2

-- Parse: Broken Date End
cme_globex_mdp3_sbe_v1_13.broken_date_end.parse = TvbRange.le_uint

-- Display: Broken Date End
cme_globex_mdp3_sbe_v1_13.broken_date_end.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Broken Date End: No Value"
  end

  return string.format("Broken Date End: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Broken Date End
cme_globex_mdp3_sbe_v1_13.broken_date_end.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.broken_date_end.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.broken_date_end.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.broken_date_end.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.broken_date_end, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Broken Date Guid: External unique broken date Instrument ID

cme_globex_mdp3_sbe_v1_13.broken_date_guid = {}

-- Size: Broken Date Guid
cme_globex_mdp3_sbe_v1_13.broken_date_guid.size = 8

-- Parse: Broken Date Guid
cme_globex_mdp3_sbe_v1_13.broken_date_guid.parse = TvbRange.le_uint64

-- Display: Broken Date Guid
cme_globex_mdp3_sbe_v1_13.broken_date_guid.display = function(value)
  return "Broken Date Guid: "..value
end

-- Dissect: Broken Date Guid
cme_globex_mdp3_sbe_v1_13.broken_date_guid.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.broken_date_guid.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.broken_date_guid.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.broken_date_guid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.broken_date_guid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Broken Date Security Id: Broken date Instrument Globex Security ID

cme_globex_mdp3_sbe_v1_13.broken_date_security_id = {}

-- Size: Broken Date Security Id
cme_globex_mdp3_sbe_v1_13.broken_date_security_id.size = 4

-- Parse: Broken Date Security Id
cme_globex_mdp3_sbe_v1_13.broken_date_security_id.parse = TvbRange.le_int

-- Display: Broken Date Security Id
cme_globex_mdp3_sbe_v1_13.broken_date_security_id.display = function(value)
  return "Broken Date Security Id: "..value
end

-- Dissect: Broken Date Security Id
cme_globex_mdp3_sbe_v1_13.broken_date_security_id.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.broken_date_security_id.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.broken_date_security_id.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.broken_date_security_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.broken_date_security_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Broken Date Start: Start date of a broken date period

cme_globex_mdp3_sbe_v1_13.broken_date_start = {}

-- Size: Broken Date Start
cme_globex_mdp3_sbe_v1_13.broken_date_start.size = 2

-- Parse: Broken Date Start
cme_globex_mdp3_sbe_v1_13.broken_date_start.parse = TvbRange.le_uint

-- Display: Broken Date Start
cme_globex_mdp3_sbe_v1_13.broken_date_start.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Broken Date Start: No Value"
  end

  return string.format("Broken Date Start: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Broken Date Start
cme_globex_mdp3_sbe_v1_13.broken_date_start.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.broken_date_start.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.broken_date_start.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.broken_date_start.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.broken_date_start, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Broken Date Term Type: Optionally used in tailor made repo contracts and defines the type of
-- broken dates as requested by trader. Null = Not applicable, 0 = Custom, 1 = Quarterly, 2 =
-- Monthly

cme_globex_mdp3_sbe_v1_13.broken_date_term_type = {}

-- Size: Broken Date Term Type
cme_globex_mdp3_sbe_v1_13.broken_date_term_type.size = 1

-- Parse: Broken Date Term Type
cme_globex_mdp3_sbe_v1_13.broken_date_term_type.parse = TvbRange.uint

-- Display: Broken Date Term Type
cme_globex_mdp3_sbe_v1_13.broken_date_term_type.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Broken Date Term Type: No Value"
  end

  return "Broken Date Term Type: "..value
end

-- Dissect: Broken Date Term Type
cme_globex_mdp3_sbe_v1_13.broken_date_term_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.broken_date_term_type.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.broken_date_term_type.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.broken_date_term_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.broken_date_term_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cfi Code: ISO standard instrument categorization code

cme_globex_mdp3_sbe_v1_13.cfi_code = {}

-- Size: Cfi Code
cme_globex_mdp3_sbe_v1_13.cfi_code.size = 6

-- Display: Cfi Code
cme_globex_mdp3_sbe_v1_13.cfi_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Cfi Code: No Value"
  end

  return "Cfi Code: "..value
end

-- Dissect: Cfi Code
cme_globex_mdp3_sbe_v1_13.cfi_code.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.cfi_code.size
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

  local display = cme_globex_mdp3_sbe_v1_13.cfi_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.cfi_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cleared Volume: The total cleared volume of instrument traded during the prior trading session.

cme_globex_mdp3_sbe_v1_13.cleared_volume = {}

-- Size: Cleared Volume
cme_globex_mdp3_sbe_v1_13.cleared_volume.size = 4

-- Parse: Cleared Volume
cme_globex_mdp3_sbe_v1_13.cleared_volume.parse = TvbRange.le_int

-- Display: Cleared Volume
cme_globex_mdp3_sbe_v1_13.cleared_volume.display = function(value)
  -- Check if field has value
  if value == 2147483647 then
    return "Cleared Volume: No Value"
  end

  return "Cleared Volume: "..value
end

-- Dissect: Cleared Volume
cme_globex_mdp3_sbe_v1_13.cleared_volume.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.cleared_volume.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.cleared_volume.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.cleared_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.cleared_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Collateral Market Price: Market price of the collateral, either from external market sources or a
-- result of trading activity on the platform. Clean price

cme_globex_mdp3_sbe_v1_13.collateral_market_price = {}

-- Size: Collateral Market Price
cme_globex_mdp3_sbe_v1_13.collateral_market_price.size = 8

-- Parse: Collateral Market Price
cme_globex_mdp3_sbe_v1_13.collateral_market_price.parse = TvbRange.le_int64

-- Display: Collateral Market Price
cme_globex_mdp3_sbe_v1_13.collateral_market_price.display = function(value)
  return "Collateral Market Price: "..value
end

-- Translate: Collateral Market Price
cme_globex_mdp3_sbe_v1_13.collateral_market_price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Collateral Market Price
cme_globex_mdp3_sbe_v1_13.collateral_market_price.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.collateral_market_price.size
  local range = buffer(offset, length)
  local raw = cme_globex_mdp3_sbe_v1_13.collateral_market_price.parse(range)
  local value = cme_globex_mdp3_sbe_v1_13.collateral_market_price.translate(raw)
  local display = cme_globex_mdp3_sbe_v1_13.collateral_market_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.collateral_market_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contract Multiplier: Number of deliverable units per instrument, e.g., peak days in maturity
-- month or number of calendar days in maturity month

cme_globex_mdp3_sbe_v1_13.contract_multiplier = {}

-- Size: Contract Multiplier
cme_globex_mdp3_sbe_v1_13.contract_multiplier.size = 4

-- Parse: Contract Multiplier
cme_globex_mdp3_sbe_v1_13.contract_multiplier.parse = TvbRange.le_int

-- Display: Contract Multiplier
cme_globex_mdp3_sbe_v1_13.contract_multiplier.display = function(value)
  -- Check if field has value
  if value == 2147483647 then
    return "Contract Multiplier: No Value"
  end

  return "Contract Multiplier: "..value
end

-- Dissect: Contract Multiplier
cme_globex_mdp3_sbe_v1_13.contract_multiplier.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.contract_multiplier.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.contract_multiplier.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.contract_multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.contract_multiplier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contract Multiplier Unit: Indicates the type of multiplier being applied to the product.
-- Optionally used in combination with tag 231-ContractMultiplier

cme_globex_mdp3_sbe_v1_13.contract_multiplier_unit = {}

-- Size: Contract Multiplier Unit
cme_globex_mdp3_sbe_v1_13.contract_multiplier_unit.size = 1

-- Parse: Contract Multiplier Unit
cme_globex_mdp3_sbe_v1_13.contract_multiplier_unit.parse = TvbRange.int

-- Display: Contract Multiplier Unit
cme_globex_mdp3_sbe_v1_13.contract_multiplier_unit.display = function(value)
  -- Check if field has value
  if value == 127 then
    return "Contract Multiplier Unit: No Value"
  end

  return "Contract Multiplier Unit: "..value
end

-- Dissect: Contract Multiplier Unit
cme_globex_mdp3_sbe_v1_13.contract_multiplier_unit.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.contract_multiplier_unit.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.contract_multiplier_unit.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.contract_multiplier_unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.contract_multiplier_unit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Country Of Issue: Country of Origin, ISO alpha-2 country code

cme_globex_mdp3_sbe_v1_13.country_of_issue = {}

-- Size: Country Of Issue
cme_globex_mdp3_sbe_v1_13.country_of_issue.size = 2

-- Display: Country Of Issue
cme_globex_mdp3_sbe_v1_13.country_of_issue.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Country Of Issue: No Value"
  end

  return "Country Of Issue: "..value
end

-- Dissect: Country Of Issue
cme_globex_mdp3_sbe_v1_13.country_of_issue.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.country_of_issue.size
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

  local display = cme_globex_mdp3_sbe_v1_13.country_of_issue.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.country_of_issue, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Coupon Day Count: The day count convention used in interest calculations for a bond or an
-- interest bearing security

cme_globex_mdp3_sbe_v1_13.coupon_day_count = {}

-- Size: Coupon Day Count
cme_globex_mdp3_sbe_v1_13.coupon_day_count.size = 20

-- Display: Coupon Day Count
cme_globex_mdp3_sbe_v1_13.coupon_day_count.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Coupon Day Count: No Value"
  end

  return "Coupon Day Count: "..value
end

-- Dissect: Coupon Day Count
cme_globex_mdp3_sbe_v1_13.coupon_day_count.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.coupon_day_count.size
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

  local display = cme_globex_mdp3_sbe_v1_13.coupon_day_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.coupon_day_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Coupon Frequency Period: Time unit multiplier for the frequency of the bond's coupon payment

cme_globex_mdp3_sbe_v1_13.coupon_frequency_period = {}

-- Size: Coupon Frequency Period
cme_globex_mdp3_sbe_v1_13.coupon_frequency_period.size = 2

-- Parse: Coupon Frequency Period
cme_globex_mdp3_sbe_v1_13.coupon_frequency_period.parse = TvbRange.le_uint

-- Display: Coupon Frequency Period
cme_globex_mdp3_sbe_v1_13.coupon_frequency_period.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Coupon Frequency Period: No Value"
  end

  return "Coupon Frequency Period: "..value
end

-- Dissect: Coupon Frequency Period
cme_globex_mdp3_sbe_v1_13.coupon_frequency_period.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.coupon_frequency_period.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.coupon_frequency_period.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.coupon_frequency_period.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.coupon_frequency_period, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Coupon Frequency Unit: Time unit associated with the frequency of the bond's coupon payment

cme_globex_mdp3_sbe_v1_13.coupon_frequency_unit = {}

-- Size: Coupon Frequency Unit
cme_globex_mdp3_sbe_v1_13.coupon_frequency_unit.size = 3

-- Display: Coupon Frequency Unit
cme_globex_mdp3_sbe_v1_13.coupon_frequency_unit.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Coupon Frequency Unit: No Value"
  end

  return "Coupon Frequency Unit: "..value
end

-- Dissect: Coupon Frequency Unit
cme_globex_mdp3_sbe_v1_13.coupon_frequency_unit.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.coupon_frequency_unit.size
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

  local display = cme_globex_mdp3_sbe_v1_13.coupon_frequency_unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.coupon_frequency_unit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Coupon Rate: The rate of interest that, when multiplied by the principal, par value, or face
-- value of a bond, provides the currency amount of the periodic interest payment

cme_globex_mdp3_sbe_v1_13.coupon_rate = {}

-- Size: Coupon Rate
cme_globex_mdp3_sbe_v1_13.coupon_rate.size = 8

-- Parse: Coupon Rate
cme_globex_mdp3_sbe_v1_13.coupon_rate.parse = TvbRange.le_int64

-- Display: Coupon Rate
cme_globex_mdp3_sbe_v1_13.coupon_rate.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Coupon Rate: No Value"
  end

  return "Coupon Rate: "..value
end

-- Translate: Coupon Rate
cme_globex_mdp3_sbe_v1_13.coupon_rate.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Coupon Rate
cme_globex_mdp3_sbe_v1_13.coupon_rate.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.coupon_rate.size
  local range = buffer(offset, length)
  local raw = cme_globex_mdp3_sbe_v1_13.coupon_rate.parse(range)
  local value = cme_globex_mdp3_sbe_v1_13.coupon_rate.translate(raw)
  local display = cme_globex_mdp3_sbe_v1_13.coupon_rate.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.coupon_rate, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Currency: Identifies currency used for price

cme_globex_mdp3_sbe_v1_13.currency = {}

-- Size: Currency
cme_globex_mdp3_sbe_v1_13.currency.size = 3

-- Display: Currency
cme_globex_mdp3_sbe_v1_13.currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Currency: No Value"
  end

  return "Currency: "..value
end

-- Dissect: Currency
cme_globex_mdp3_sbe_v1_13.currency.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.currency.size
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

  local display = cme_globex_mdp3_sbe_v1_13.currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Chunk: Chunk sequence

cme_globex_mdp3_sbe_v1_13.current_chunk = {}

-- Size: Current Chunk
cme_globex_mdp3_sbe_v1_13.current_chunk.size = 4

-- Parse: Current Chunk
cme_globex_mdp3_sbe_v1_13.current_chunk.parse = TvbRange.le_uint

-- Display: Current Chunk
cme_globex_mdp3_sbe_v1_13.current_chunk.display = function(value)
  return "Current Chunk: "..value
end

-- Dissect: Current Chunk
cme_globex_mdp3_sbe_v1_13.current_chunk.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.current_chunk.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.current_chunk.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.current_chunk.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.current_chunk, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Dated Date

cme_globex_mdp3_sbe_v1_13.dated_date = {}

-- Size: Dated Date
cme_globex_mdp3_sbe_v1_13.dated_date.size = 2

-- Parse: Dated Date
cme_globex_mdp3_sbe_v1_13.dated_date.parse = TvbRange.le_uint

-- Display: Dated Date
cme_globex_mdp3_sbe_v1_13.dated_date.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Dated Date: No Value"
  end

  return string.format("Dated Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Dated Date
cme_globex_mdp3_sbe_v1_13.dated_date.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.dated_date.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.dated_date.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.dated_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.dated_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Day: DD

cme_globex_mdp3_sbe_v1_13.day = {}

-- Size: Day
cme_globex_mdp3_sbe_v1_13.day.size = 1

-- Parse: Day
cme_globex_mdp3_sbe_v1_13.day.parse = TvbRange.uint

-- Display: Day
cme_globex_mdp3_sbe_v1_13.day.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Day: No Value"
  end

  return "Day: "..value
end

-- Dissect: Day
cme_globex_mdp3_sbe_v1_13.day.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.day.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.day.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.day.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.day, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Decay Quantity: Indicates the quantity that a contract will decay daily by once the decay start
-- date is reached

cme_globex_mdp3_sbe_v1_13.decay_quantity = {}

-- Size: Decay Quantity
cme_globex_mdp3_sbe_v1_13.decay_quantity.size = 4

-- Parse: Decay Quantity
cme_globex_mdp3_sbe_v1_13.decay_quantity.parse = TvbRange.le_int

-- Display: Decay Quantity
cme_globex_mdp3_sbe_v1_13.decay_quantity.display = function(value)
  -- Check if field has value
  if value == 2147483647 then
    return "Decay Quantity: No Value"
  end

  return "Decay Quantity: "..value
end

-- Dissect: Decay Quantity
cme_globex_mdp3_sbe_v1_13.decay_quantity.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.decay_quantity.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.decay_quantity.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.decay_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.decay_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Decay Start Date: Indicates the date at which a decaying contract will begin to decay

cme_globex_mdp3_sbe_v1_13.decay_start_date = {}

-- Size: Decay Start Date
cme_globex_mdp3_sbe_v1_13.decay_start_date.size = 2

-- Parse: Decay Start Date
cme_globex_mdp3_sbe_v1_13.decay_start_date.parse = TvbRange.le_uint

-- Display: Decay Start Date
cme_globex_mdp3_sbe_v1_13.decay_start_date.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Decay Start Date: No Value"
  end

  return string.format("Decay Start Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Decay Start Date
cme_globex_mdp3_sbe_v1_13.decay_start_date.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.decay_start_date.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.decay_start_date.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.decay_start_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.decay_start_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Dirty Price

cme_globex_mdp3_sbe_v1_13.dirty_price = {}

-- Size: Dirty Price
cme_globex_mdp3_sbe_v1_13.dirty_price.size = 8

-- Parse: Dirty Price
cme_globex_mdp3_sbe_v1_13.dirty_price.parse = TvbRange.le_int64

-- Display: Dirty Price
cme_globex_mdp3_sbe_v1_13.dirty_price.display = function(value)
  return "Dirty Price: "..value
end

-- Translate: Dirty Price
cme_globex_mdp3_sbe_v1_13.dirty_price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Dirty Price
cme_globex_mdp3_sbe_v1_13.dirty_price.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.dirty_price.size
  local range = buffer(offset, length)
  local raw = cme_globex_mdp3_sbe_v1_13.dirty_price.parse(range)
  local value = cme_globex_mdp3_sbe_v1_13.dirty_price.translate(raw)
  local display = cme_globex_mdp3_sbe_v1_13.dirty_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.dirty_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Display Factor: Contains the multiplier to convert the CME Globex display price to the
-- conventional price

cme_globex_mdp3_sbe_v1_13.display_factor = {}

-- Size: Display Factor
cme_globex_mdp3_sbe_v1_13.display_factor.size = 8

-- Parse: Display Factor
cme_globex_mdp3_sbe_v1_13.display_factor.parse = TvbRange.le_int64

-- Display: Display Factor
cme_globex_mdp3_sbe_v1_13.display_factor.display = function(value)
  return "Display Factor: "..value
end

-- Translate: Display Factor
cme_globex_mdp3_sbe_v1_13.display_factor.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Display Factor
cme_globex_mdp3_sbe_v1_13.display_factor.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.display_factor.size
  local range = buffer(offset, length)
  local raw = cme_globex_mdp3_sbe_v1_13.display_factor.parse(range)
  local value = cme_globex_mdp3_sbe_v1_13.display_factor.translate(raw)
  local display = cme_globex_mdp3_sbe_v1_13.display_factor.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.display_factor, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Encoding Type

cme_globex_mdp3_sbe_v1_13.encoding_type = {}

-- Size: Encoding Type
cme_globex_mdp3_sbe_v1_13.encoding_type.size = 2

-- Parse: Encoding Type
cme_globex_mdp3_sbe_v1_13.encoding_type.parse = TvbRange.le_uint

-- Display: Encoding Type
cme_globex_mdp3_sbe_v1_13.encoding_type.display = function(value)
  if value == 51966 then
    return "Encoding Type: Cme Sbe Message (51966)"
  end

  return "Encoding Type: Unknown("..value..")"
end

-- Dissect: Encoding Type
cme_globex_mdp3_sbe_v1_13.encoding_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.encoding_type.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.encoding_type.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.encoding_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.encoding_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- End Date: End date of a financing deal, i.e. the date the seller reimburses the buyer and takes
-- back control of the collateral

cme_globex_mdp3_sbe_v1_13.end_date = {}

-- Size: End Date
cme_globex_mdp3_sbe_v1_13.end_date.size = 2

-- Parse: End Date
cme_globex_mdp3_sbe_v1_13.end_date.parse = TvbRange.le_uint

-- Display: End Date
cme_globex_mdp3_sbe_v1_13.end_date.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "End Date: No Value"
  end

  return string.format("End Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: End Date
cme_globex_mdp3_sbe_v1_13.end_date.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.end_date.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.end_date.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.end_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.end_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Error Codes: Error code for reject reason

cme_globex_mdp3_sbe_v1_13.error_codes = {}

-- Size: Error Codes
cme_globex_mdp3_sbe_v1_13.error_codes.size = 1

-- Parse: Error Codes
cme_globex_mdp3_sbe_v1_13.error_codes.parse = TvbRange.uint

-- Display: Error Codes
cme_globex_mdp3_sbe_v1_13.error_codes.labels = {
  [0] = "Error Codes: Hmac Reject (0)",
  [1] = "Error Codes: Invalid Value (1)",
  [2] = "Error Codes: Slow Connection (2)",
  [3] = "Error Codes: Other (3)",
}

cme_globex_mdp3_sbe_v1_13.error_codes.display = function(value)
  return cme_globex_mdp3_sbe_v1_13.error_codes.labels[value] or "Error Codes: Unknown("..value..")"
end

-- Dissect: Error Codes
cme_globex_mdp3_sbe_v1_13.error_codes.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.error_codes.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.error_codes.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.error_codes.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.error_codes, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Time: Date and Time of instument Activation or Expiration event sent as number of
-- nanoseconds since Unix epoch

cme_globex_mdp3_sbe_v1_13.event_time = {}

-- Size: Event Time
cme_globex_mdp3_sbe_v1_13.event_time.size = 8

-- Parse: Event Time
cme_globex_mdp3_sbe_v1_13.event_time.parse = TvbRange.le_uint64

-- Dissect: Event Time
cme_globex_mdp3_sbe_v1_13.event_time.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.event_time.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.event_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cme_globex_mdp3_sbe_v1_13.fields.event_time
  if cme_globex_mdp3_sbe_v1_13.timestamp_format == 3 then field = omi_cme_globex_mdp3_sbe_v1_13.fields.event_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Event Type: Code to represent the type of event

cme_globex_mdp3_sbe_v1_13.event_type = {}

-- Size: Event Type
cme_globex_mdp3_sbe_v1_13.event_type.size = 1

-- Parse: Event Type
cme_globex_mdp3_sbe_v1_13.event_type.parse = TvbRange.uint

-- Display: Event Type
cme_globex_mdp3_sbe_v1_13.event_type.labels = {
  [5] = "Event Type: Activation (5)",
  [7] = "Event Type: Last Eligible Trade Date (7)",
}

cme_globex_mdp3_sbe_v1_13.event_type.display = function(value)
  return cme_globex_mdp3_sbe_v1_13.event_type.labels[value] or "Event Type: Unknown("..value..")"
end

-- Dissect: Event Type
cme_globex_mdp3_sbe_v1_13.event_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.event_type.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.event_type.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.event_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.event_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Financial Instrument Full Name: Long name of the instrument

cme_globex_mdp3_sbe_v1_13.financial_instrument_full_name = {}

-- Size: Financial Instrument Full Name
cme_globex_mdp3_sbe_v1_13.financial_instrument_full_name.size = 35

-- Display: Financial Instrument Full Name
cme_globex_mdp3_sbe_v1_13.financial_instrument_full_name.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Financial Instrument Full Name: No Value"
  end

  return "Financial Instrument Full Name: "..value
end

-- Dissect: Financial Instrument Full Name
cme_globex_mdp3_sbe_v1_13.financial_instrument_full_name.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.financial_instrument_full_name.size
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

  local display = cme_globex_mdp3_sbe_v1_13.financial_instrument_full_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.financial_instrument_full_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Firm: Firm ID

cme_globex_mdp3_sbe_v1_13.firm = {}

-- Size: Firm
cme_globex_mdp3_sbe_v1_13.firm.size = 5

-- Display: Firm
cme_globex_mdp3_sbe_v1_13.firm.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Firm: No Value"
  end

  return "Firm: "..value
end

-- Dissect: Firm
cme_globex_mdp3_sbe_v1_13.firm.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.firm.size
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

  local display = cme_globex_mdp3_sbe_v1_13.firm.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.firm, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fix Rate Local Time: Fixing Rate Local Time, denoted in HH:MM:SS format

cme_globex_mdp3_sbe_v1_13.fix_rate_local_time = {}

-- Size: Fix Rate Local Time
cme_globex_mdp3_sbe_v1_13.fix_rate_local_time.size = 8

-- Display: Fix Rate Local Time
cme_globex_mdp3_sbe_v1_13.fix_rate_local_time.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Fix Rate Local Time: No Value"
  end

  return "Fix Rate Local Time: "..value
end

-- Dissect: Fix Rate Local Time
cme_globex_mdp3_sbe_v1_13.fix_rate_local_time.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.fix_rate_local_time.size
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

  local display = cme_globex_mdp3_sbe_v1_13.fix_rate_local_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.fix_rate_local_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fix Rate Local Time Zone: Fixing Rate Local Time Zone corresponding to Fixing Local Time.

cme_globex_mdp3_sbe_v1_13.fix_rate_local_time_zone = {}

-- Size: Fix Rate Local Time Zone
cme_globex_mdp3_sbe_v1_13.fix_rate_local_time_zone.size = 20

-- Display: Fix Rate Local Time Zone
cme_globex_mdp3_sbe_v1_13.fix_rate_local_time_zone.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Fix Rate Local Time Zone: No Value"
  end

  return "Fix Rate Local Time Zone: "..value
end

-- Dissect: Fix Rate Local Time Zone
cme_globex_mdp3_sbe_v1_13.fix_rate_local_time_zone.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.fix_rate_local_time_zone.size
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

  local display = cme_globex_mdp3_sbe_v1_13.fix_rate_local_time_zone.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.fix_rate_local_time_zone, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Flow Schedule Type: The schedule according to which the electricity is delivered in a physical
-- contract, or priced in a financial contract. Specifies whether the contract is defined according
-- to the Easter Peak, Eastern Off-Peak, Western Peak or Western Off-Peak.

cme_globex_mdp3_sbe_v1_13.flow_schedule_type = {}

-- Size: Flow Schedule Type
cme_globex_mdp3_sbe_v1_13.flow_schedule_type.size = 1

-- Parse: Flow Schedule Type
cme_globex_mdp3_sbe_v1_13.flow_schedule_type.parse = TvbRange.int

-- Display: Flow Schedule Type
cme_globex_mdp3_sbe_v1_13.flow_schedule_type.display = function(value)
  -- Check if field has value
  if value == 127 then
    return "Flow Schedule Type: No Value"
  end

  return "Flow Schedule Type: "..value
end

-- Dissect: Flow Schedule Type
cme_globex_mdp3_sbe_v1_13.flow_schedule_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.flow_schedule_type.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.flow_schedule_type.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.flow_schedule_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.flow_schedule_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fx Benchmark Rate Fix: Fixing Rate Description

cme_globex_mdp3_sbe_v1_13.fx_benchmark_rate_fix = {}

-- Size: Fx Benchmark Rate Fix
cme_globex_mdp3_sbe_v1_13.fx_benchmark_rate_fix.size = 20

-- Display: Fx Benchmark Rate Fix
cme_globex_mdp3_sbe_v1_13.fx_benchmark_rate_fix.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Fx Benchmark Rate Fix: No Value"
  end

  return "Fx Benchmark Rate Fix: "..value
end

-- Dissect: Fx Benchmark Rate Fix
cme_globex_mdp3_sbe_v1_13.fx_benchmark_rate_fix.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.fx_benchmark_rate_fix.size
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

  local display = cme_globex_mdp3_sbe_v1_13.fx_benchmark_rate_fix.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.fx_benchmark_rate_fix, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fx Currency Symbol: Base/Local. Denotes the currency pair in CCY1/CCY2 convention

cme_globex_mdp3_sbe_v1_13.fx_currency_symbol = {}

-- Size: Fx Currency Symbol
cme_globex_mdp3_sbe_v1_13.fx_currency_symbol.size = 7

-- Display: Fx Currency Symbol
cme_globex_mdp3_sbe_v1_13.fx_currency_symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Fx Currency Symbol: No Value"
  end

  return "Fx Currency Symbol: "..value
end

-- Dissect: Fx Currency Symbol
cme_globex_mdp3_sbe_v1_13.fx_currency_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.fx_currency_symbol.size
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

  local display = cme_globex_mdp3_sbe_v1_13.fx_currency_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.fx_currency_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fx Min Lot Size: For FX instruments in the repeating group with Tag 1093-LotType=2, Tag
-- 1231-MinLotSize provides a Regular Amount - a default order size on the Workstation screen. With
-- tag 1093-LotType= 5, Tag 1231-MinLotSize value represents standard min order qty increment. With
-- tag 1093-LotType=6 tag 1231-MinLotSize contains SizePriorityQty for instruments trading with
-- Match Algorithm = P (Size Priority)

cme_globex_mdp3_sbe_v1_13.fx_min_lot_size = {}

-- Size: Fx Min Lot Size
cme_globex_mdp3_sbe_v1_13.fx_min_lot_size.size = 8

-- Parse: Fx Min Lot Size
cme_globex_mdp3_sbe_v1_13.fx_min_lot_size.parse = TvbRange.le_uint64

-- Display: Fx Min Lot Size
cme_globex_mdp3_sbe_v1_13.fx_min_lot_size.display = function(value)
  return "Fx Min Lot Size: "..value
end

-- Dissect: Fx Min Lot Size
cme_globex_mdp3_sbe_v1_13.fx_min_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.fx_min_lot_size.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.fx_min_lot_size.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.fx_min_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.fx_min_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Halt Reason: Identifies the reason for the status change

cme_globex_mdp3_sbe_v1_13.halt_reason = {}

-- Size: Halt Reason
cme_globex_mdp3_sbe_v1_13.halt_reason.size = 1

-- Parse: Halt Reason
cme_globex_mdp3_sbe_v1_13.halt_reason.parse = TvbRange.uint

-- Display: Halt Reason
cme_globex_mdp3_sbe_v1_13.halt_reason.labels = {
  [0] = "Halt Reason: Group Schedule (0)",
  [1] = "Halt Reason: Surveillance Intervention (1)",
  [2] = "Halt Reason: Market Event (2)",
  [3] = "Halt Reason: Instrument Activation (3)",
  [4] = "Halt Reason: Instrument Expiration (4)",
  [5] = "Halt Reason: Unknown (5)",
  [6] = "Halt Reason: Recovery In Process (6)",
  [7] = "Halt Reason: Trade Date Roll (7)",
}

cme_globex_mdp3_sbe_v1_13.halt_reason.display = function(value)
  return cme_globex_mdp3_sbe_v1_13.halt_reason.labels[value] or "Halt Reason: Unknown("..value..")"
end

-- Dissect: Halt Reason
cme_globex_mdp3_sbe_v1_13.halt_reason.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.halt_reason.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.halt_reason.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.halt_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.halt_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Heart Bt Int: Heartbeat interval (seconds)

cme_globex_mdp3_sbe_v1_13.heart_bt_int = {}

-- Size: Heart Bt Int
cme_globex_mdp3_sbe_v1_13.heart_bt_int.size = 1

-- Parse: Heart Bt Int
cme_globex_mdp3_sbe_v1_13.heart_bt_int.parse = TvbRange.int

-- Display: Heart Bt Int
cme_globex_mdp3_sbe_v1_13.heart_bt_int.display = function(value)
  return "Heart Bt Int: "..value
end

-- Dissect: Heart Bt Int
cme_globex_mdp3_sbe_v1_13.heart_bt_int.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.heart_bt_int.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.heart_bt_int.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.heart_bt_int.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.heart_bt_int, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- High Limit Price: Upper price threshold for the instrument

cme_globex_mdp3_sbe_v1_13.high_limit_price = {}

-- Size: High Limit Price
cme_globex_mdp3_sbe_v1_13.high_limit_price.size = 8

-- Parse: High Limit Price
cme_globex_mdp3_sbe_v1_13.high_limit_price.parse = TvbRange.le_int64

-- Display: High Limit Price
cme_globex_mdp3_sbe_v1_13.high_limit_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "High Limit Price: No Value"
  end

  return "High Limit Price: "..value
end

-- Translate: High Limit Price
cme_globex_mdp3_sbe_v1_13.high_limit_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: High Limit Price
cme_globex_mdp3_sbe_v1_13.high_limit_price.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.high_limit_price.size
  local range = buffer(offset, length)
  local raw = cme_globex_mdp3_sbe_v1_13.high_limit_price.parse(range)
  local value = cme_globex_mdp3_sbe_v1_13.high_limit_price.translate(raw)
  local display = cme_globex_mdp3_sbe_v1_13.high_limit_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.high_limit_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Hmac Signature: Contains the HMAC signature

cme_globex_mdp3_sbe_v1_13.hmac_signature = {}

-- Size: Hmac Signature
cme_globex_mdp3_sbe_v1_13.hmac_signature.size = 32

-- Display: Hmac Signature
cme_globex_mdp3_sbe_v1_13.hmac_signature.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Hmac Signature: No Value"
  end

  return "Hmac Signature: "..value
end

-- Dissect: Hmac Signature
cme_globex_mdp3_sbe_v1_13.hmac_signature.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.hmac_signature.size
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

  local display = cme_globex_mdp3_sbe_v1_13.hmac_signature.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.hmac_signature, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Guid: External unique instrument ID

cme_globex_mdp3_sbe_v1_13.instrument_guid = {}

-- Size: Instrument Guid
cme_globex_mdp3_sbe_v1_13.instrument_guid.size = 8

-- Parse: Instrument Guid
cme_globex_mdp3_sbe_v1_13.instrument_guid.parse = TvbRange.le_uint64

-- Display: Instrument Guid
cme_globex_mdp3_sbe_v1_13.instrument_guid.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Instrument Guid: No Value"
  end

  return "Instrument Guid: "..value
end

-- Dissect: Instrument Guid
cme_globex_mdp3_sbe_v1_13.instrument_guid.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.instrument_guid.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.instrument_guid.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.instrument_guid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.instrument_guid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Intervening Days: For SPOT, number of business days between trade date and value (settlement)
-- date. For NDF, number of business days between NDF valuation (fixing) and settlement

cme_globex_mdp3_sbe_v1_13.intervening_days = {}

-- Size: Intervening Days
cme_globex_mdp3_sbe_v1_13.intervening_days.size = 2

-- Parse: Intervening Days
cme_globex_mdp3_sbe_v1_13.intervening_days.parse = TvbRange.le_uint

-- Display: Intervening Days
cme_globex_mdp3_sbe_v1_13.intervening_days.display = function(value)
  return "Intervening Days: "..value
end

-- Dissect: Intervening Days
cme_globex_mdp3_sbe_v1_13.intervening_days.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.intervening_days.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.intervening_days.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.intervening_days.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.intervening_days, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issue Date

cme_globex_mdp3_sbe_v1_13.issue_date = {}

-- Size: Issue Date
cme_globex_mdp3_sbe_v1_13.issue_date.size = 2

-- Parse: Issue Date
cme_globex_mdp3_sbe_v1_13.issue_date.parse = TvbRange.le_uint

-- Display: Issue Date
cme_globex_mdp3_sbe_v1_13.issue_date.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Issue Date: No Value"
  end

  return string.format("Issue Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Issue Date
cme_globex_mdp3_sbe_v1_13.issue_date.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.issue_date.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.issue_date.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.issue_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.issue_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issuer: Name of security issuer or the Legal Entity Identifier (LEI - the International ISO
-- standard 17442)

cme_globex_mdp3_sbe_v1_13.issuer = {}

-- Size: Issuer
cme_globex_mdp3_sbe_v1_13.issuer.size = 25

-- Display: Issuer
cme_globex_mdp3_sbe_v1_13.issuer.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Issuer: No Value"
  end

  return "Issuer: "..value
end

-- Dissect: Issuer
cme_globex_mdp3_sbe_v1_13.issuer.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.issuer.size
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

  local display = cme_globex_mdp3_sbe_v1_13.issuer.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.issuer, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Msg Seq Num Processed: Sequence number of the last Incremental feed packet processed. This
-- value is used to synchronize the snapshot loop with the real-time feed

cme_globex_mdp3_sbe_v1_13.last_msg_seq_num_processed = {}

-- Size: Last Msg Seq Num Processed
cme_globex_mdp3_sbe_v1_13.last_msg_seq_num_processed.size = 4

-- Parse: Last Msg Seq Num Processed
cme_globex_mdp3_sbe_v1_13.last_msg_seq_num_processed.parse = TvbRange.le_uint

-- Display: Last Msg Seq Num Processed
cme_globex_mdp3_sbe_v1_13.last_msg_seq_num_processed.display = function(value)
  return "Last Msg Seq Num Processed: "..value
end

-- Dissect: Last Msg Seq Num Processed
cme_globex_mdp3_sbe_v1_13.last_msg_seq_num_processed.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.last_msg_seq_num_processed.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.last_msg_seq_num_processed.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.last_msg_seq_num_processed.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.last_msg_seq_num_processed, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Qty: Quantity bought or sold on this last fill

cme_globex_mdp3_sbe_v1_13.last_qty = {}

-- Size: Last Qty
cme_globex_mdp3_sbe_v1_13.last_qty.size = 4

-- Parse: Last Qty
cme_globex_mdp3_sbe_v1_13.last_qty.parse = TvbRange.le_int

-- Display: Last Qty
cme_globex_mdp3_sbe_v1_13.last_qty.display = function(value)
  return "Last Qty: "..value
end

-- Dissect: Last Qty
cme_globex_mdp3_sbe_v1_13.last_qty.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.last_qty.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.last_qty.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.last_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.last_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Update Time: UTC Date and time of last Security Definition add, update or delete on a given
-- Market Data channel

cme_globex_mdp3_sbe_v1_13.last_update_time = {}

-- Size: Last Update Time
cme_globex_mdp3_sbe_v1_13.last_update_time.size = 8

-- Parse: Last Update Time
cme_globex_mdp3_sbe_v1_13.last_update_time.parse = TvbRange.le_uint64

-- Dissect: Last Update Time
cme_globex_mdp3_sbe_v1_13.last_update_time.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.last_update_time.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.last_update_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cme_globex_mdp3_sbe_v1_13.fields.last_update_time
  if cme_globex_mdp3_sbe_v1_13.timestamp_format == 3 then field = omi_cme_globex_mdp3_sbe_v1_13.fields.last_update_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Leg Option Delta: Delta used to calculate the quantity of futures used to cover the option or
-- option strategy

cme_globex_mdp3_sbe_v1_13.leg_option_delta = {}

-- Size: Leg Option Delta
cme_globex_mdp3_sbe_v1_13.leg_option_delta.size = 4

-- Parse: Leg Option Delta
cme_globex_mdp3_sbe_v1_13.leg_option_delta.parse = TvbRange.le_int

-- Display: Leg Option Delta
cme_globex_mdp3_sbe_v1_13.leg_option_delta.display = function(raw, value)
  -- Check null sentinel value
  if raw == 2147483647 then
    return "Leg Option Delta: No Value"
  end

  return "Leg Option Delta: "..value
end

-- Translate: Leg Option Delta
cme_globex_mdp3_sbe_v1_13.leg_option_delta.translate = function(raw)
  -- Check null sentinel value
  if raw == 2147483647 then
    return 0/0
  end

  return raw/10000
end

-- Dissect: Leg Option Delta
cme_globex_mdp3_sbe_v1_13.leg_option_delta.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.leg_option_delta.size
  local range = buffer(offset, length)
  local raw = cme_globex_mdp3_sbe_v1_13.leg_option_delta.parse(range)
  local value = cme_globex_mdp3_sbe_v1_13.leg_option_delta.translate(raw)
  local display = cme_globex_mdp3_sbe_v1_13.leg_option_delta.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.leg_option_delta, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Price: Price for the future leg of a UDS Covered instrument

cme_globex_mdp3_sbe_v1_13.leg_price = {}

-- Size: Leg Price
cme_globex_mdp3_sbe_v1_13.leg_price.size = 8

-- Parse: Leg Price
cme_globex_mdp3_sbe_v1_13.leg_price.parse = TvbRange.le_int64

-- Display: Leg Price
cme_globex_mdp3_sbe_v1_13.leg_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Leg Price: No Value"
  end

  return "Leg Price: "..value
end

-- Translate: Leg Price
cme_globex_mdp3_sbe_v1_13.leg_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Leg Price
cme_globex_mdp3_sbe_v1_13.leg_price.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.leg_price.size
  local range = buffer(offset, length)
  local raw = cme_globex_mdp3_sbe_v1_13.leg_price.parse(range)
  local value = cme_globex_mdp3_sbe_v1_13.leg_price.translate(raw)
  local display = cme_globex_mdp3_sbe_v1_13.leg_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.leg_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Ratio Qty: Leg ratio of quantity for this individual leg relative to the entire multi-leg
-- instrument

cme_globex_mdp3_sbe_v1_13.leg_ratio_qty = {}

-- Size: Leg Ratio Qty
cme_globex_mdp3_sbe_v1_13.leg_ratio_qty.size = 1

-- Parse: Leg Ratio Qty
cme_globex_mdp3_sbe_v1_13.leg_ratio_qty.parse = TvbRange.int

-- Display: Leg Ratio Qty
cme_globex_mdp3_sbe_v1_13.leg_ratio_qty.display = function(value)
  return "Leg Ratio Qty: "..value
end

-- Dissect: Leg Ratio Qty
cme_globex_mdp3_sbe_v1_13.leg_ratio_qty.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.leg_ratio_qty.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.leg_ratio_qty.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.leg_ratio_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.leg_ratio_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Security Id

cme_globex_mdp3_sbe_v1_13.leg_security_id = {}

-- Size: Leg Security Id
cme_globex_mdp3_sbe_v1_13.leg_security_id.size = 4

-- Parse: Leg Security Id
cme_globex_mdp3_sbe_v1_13.leg_security_id.parse = TvbRange.le_int

-- Display: Leg Security Id
cme_globex_mdp3_sbe_v1_13.leg_security_id.display = function(value)
  return "Leg Security Id: "..value
end

-- Dissect: Leg Security Id
cme_globex_mdp3_sbe_v1_13.leg_security_id.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.leg_security_id.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.leg_security_id.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.leg_security_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.leg_security_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Side

cme_globex_mdp3_sbe_v1_13.leg_side = {}

-- Size: Leg Side
cme_globex_mdp3_sbe_v1_13.leg_side.size = 1

-- Parse: Leg Side
cme_globex_mdp3_sbe_v1_13.leg_side.parse = TvbRange.uint

-- Display: Leg Side
cme_globex_mdp3_sbe_v1_13.leg_side.labels = {
  [1] = "Leg Side: Buy Side (1)",
  [2] = "Leg Side: Sell Side (2)",
}

cme_globex_mdp3_sbe_v1_13.leg_side.display = function(value)
  return cme_globex_mdp3_sbe_v1_13.leg_side.labels[value] or "Leg Side: Unknown("..value..")"
end

-- Dissect: Leg Side
cme_globex_mdp3_sbe_v1_13.leg_side.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.leg_side.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.leg_side.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.leg_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.leg_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Logout Text: Free format text string. May include logout confirmation or reason for logout

cme_globex_mdp3_sbe_v1_13.logout_text = {}

-- Size: Logout Text
cme_globex_mdp3_sbe_v1_13.logout_text.size = 180

-- Display: Logout Text
cme_globex_mdp3_sbe_v1_13.logout_text.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Logout Text: No Value"
  end

  return "Logout Text: "..value
end

-- Dissect: Logout Text
cme_globex_mdp3_sbe_v1_13.logout_text.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.logout_text.size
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

  local display = cme_globex_mdp3_sbe_v1_13.logout_text.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.logout_text, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lot Type: This tag is required to interpret the value in tag 1231-MinLotSize

cme_globex_mdp3_sbe_v1_13.lot_type = {}

-- Size: Lot Type
cme_globex_mdp3_sbe_v1_13.lot_type.size = 1

-- Parse: Lot Type
cme_globex_mdp3_sbe_v1_13.lot_type.parse = TvbRange.int

-- Display: Lot Type
cme_globex_mdp3_sbe_v1_13.lot_type.display = function(value)
  return "Lot Type: "..value
end

-- Dissect: Lot Type
cme_globex_mdp3_sbe_v1_13.lot_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.lot_type.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.lot_type.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.lot_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.lot_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Low Limit Price: Lower price threshold for the instrument

cme_globex_mdp3_sbe_v1_13.low_limit_price = {}

-- Size: Low Limit Price
cme_globex_mdp3_sbe_v1_13.low_limit_price.size = 8

-- Parse: Low Limit Price
cme_globex_mdp3_sbe_v1_13.low_limit_price.parse = TvbRange.le_int64

-- Display: Low Limit Price
cme_globex_mdp3_sbe_v1_13.low_limit_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Low Limit Price: No Value"
  end

  return "Low Limit Price: "..value
end

-- Translate: Low Limit Price
cme_globex_mdp3_sbe_v1_13.low_limit_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Low Limit Price
cme_globex_mdp3_sbe_v1_13.low_limit_price.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.low_limit_price.size
  local range = buffer(offset, length)
  local raw = cme_globex_mdp3_sbe_v1_13.low_limit_price.parse(range)
  local value = cme_globex_mdp3_sbe_v1_13.low_limit_price.translate(raw)
  local display = cme_globex_mdp3_sbe_v1_13.low_limit_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.low_limit_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Main Fraction: Price Denominator of Main Fraction

cme_globex_mdp3_sbe_v1_13.main_fraction = {}

-- Size: Main Fraction
cme_globex_mdp3_sbe_v1_13.main_fraction.size = 1

-- Parse: Main Fraction
cme_globex_mdp3_sbe_v1_13.main_fraction.parse = TvbRange.uint

-- Display: Main Fraction
cme_globex_mdp3_sbe_v1_13.main_fraction.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Main Fraction: No Value"
  end

  return "Main Fraction: "..value
end

-- Dissect: Main Fraction
cme_globex_mdp3_sbe_v1_13.main_fraction.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.main_fraction.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.main_fraction.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.main_fraction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.main_fraction, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Depth: Book depth

cme_globex_mdp3_sbe_v1_13.market_depth = {}

-- Size: Market Depth
cme_globex_mdp3_sbe_v1_13.market_depth.size = 1

-- Parse: Market Depth
cme_globex_mdp3_sbe_v1_13.market_depth.parse = TvbRange.int

-- Display: Market Depth
cme_globex_mdp3_sbe_v1_13.market_depth.display = function(value)
  return "Market Depth: "..value
end

-- Dissect: Market Depth
cme_globex_mdp3_sbe_v1_13.market_depth.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.market_depth.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.market_depth.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.market_depth.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.market_depth, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Segment Id: Identifies the market segment, populated for all CME Globex instruments

cme_globex_mdp3_sbe_v1_13.market_segment_id = {}

-- Size: Market Segment Id
cme_globex_mdp3_sbe_v1_13.market_segment_id.size = 1

-- Parse: Market Segment Id
cme_globex_mdp3_sbe_v1_13.market_segment_id.parse = TvbRange.uint

-- Display: Market Segment Id
cme_globex_mdp3_sbe_v1_13.market_segment_id.display = function(value)
  return "Market Segment Id: "..value
end

-- Dissect: Market Segment Id
cme_globex_mdp3_sbe_v1_13.market_segment_id.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.market_segment_id.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.market_segment_id.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.market_segment_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.market_segment_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Set: Market Set defines the bilateral relationship and Self Match Prevention configuration
-- for eligible markets

cme_globex_mdp3_sbe_v1_13.market_set = {}

-- Size: Market Set
cme_globex_mdp3_sbe_v1_13.market_set.size = 6

-- Display: Market Set
cme_globex_mdp3_sbe_v1_13.market_set.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Market Set: No Value"
  end

  return "Market Set: "..value
end

-- Dissect: Market Set
cme_globex_mdp3_sbe_v1_13.market_set.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.market_set.size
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

  local display = cme_globex_mdp3_sbe_v1_13.market_set.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.market_set, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Algorithm: Matching algorithm

cme_globex_mdp3_sbe_v1_13.match_algorithm = {}

-- Size: Match Algorithm
cme_globex_mdp3_sbe_v1_13.match_algorithm.size = 1

-- Display: Match Algorithm
cme_globex_mdp3_sbe_v1_13.match_algorithm.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Match Algorithm: No Value"
  end

  return "Match Algorithm: "..value
end

-- Dissect: Match Algorithm
cme_globex_mdp3_sbe_v1_13.match_algorithm.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.match_algorithm.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cme_globex_mdp3_sbe_v1_13.match_algorithm.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.match_algorithm, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Maturity Date

cme_globex_mdp3_sbe_v1_13.maturity_date = {}

-- Size: Maturity Date
cme_globex_mdp3_sbe_v1_13.maturity_date.size = 2

-- Parse: Maturity Date
cme_globex_mdp3_sbe_v1_13.maturity_date.parse = TvbRange.le_uint

-- Display: Maturity Date
cme_globex_mdp3_sbe_v1_13.maturity_date.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Maturity Date: No Value"
  end

  return string.format("Maturity Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Maturity Date
cme_globex_mdp3_sbe_v1_13.maturity_date.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.maturity_date.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.maturity_date.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.maturity_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.maturity_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Max Bid Ask Constraint: Maximum bid/ask spread for which sub-tick orders will be accepted (Sub
-- tick orders will be rejected if bid/ask spread is greater than this value)

cme_globex_mdp3_sbe_v1_13.max_bid_ask_constraint = {}

-- Size: Max Bid Ask Constraint
cme_globex_mdp3_sbe_v1_13.max_bid_ask_constraint.size = 8

-- Parse: Max Bid Ask Constraint
cme_globex_mdp3_sbe_v1_13.max_bid_ask_constraint.parse = TvbRange.le_int64

-- Display: Max Bid Ask Constraint
cme_globex_mdp3_sbe_v1_13.max_bid_ask_constraint.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Max Bid Ask Constraint: No Value"
  end

  return "Max Bid Ask Constraint: "..value
end

-- Translate: Max Bid Ask Constraint
cme_globex_mdp3_sbe_v1_13.max_bid_ask_constraint.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Max Bid Ask Constraint
cme_globex_mdp3_sbe_v1_13.max_bid_ask_constraint.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.max_bid_ask_constraint.size
  local range = buffer(offset, length)
  local raw = cme_globex_mdp3_sbe_v1_13.max_bid_ask_constraint.parse(range)
  local value = cme_globex_mdp3_sbe_v1_13.max_bid_ask_constraint.translate(raw)
  local display = cme_globex_mdp3_sbe_v1_13.max_bid_ask_constraint.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.max_bid_ask_constraint, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Max No Of Substitutions: Max number of substitutions allowed. The value of 0 indicates that
-- substitutions are not allowed

cme_globex_mdp3_sbe_v1_13.max_no_of_substitutions = {}

-- Size: Max No Of Substitutions
cme_globex_mdp3_sbe_v1_13.max_no_of_substitutions.size = 1

-- Parse: Max No Of Substitutions
cme_globex_mdp3_sbe_v1_13.max_no_of_substitutions.parse = TvbRange.uint

-- Display: Max No Of Substitutions
cme_globex_mdp3_sbe_v1_13.max_no_of_substitutions.display = function(value)
  return "Max No Of Substitutions: "..value
end

-- Dissect: Max No Of Substitutions
cme_globex_mdp3_sbe_v1_13.max_no_of_substitutions.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.max_no_of_substitutions.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.max_no_of_substitutions.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.max_no_of_substitutions.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.max_no_of_substitutions, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Max Price Discretion Offset: Max allowed discretionary offset from Limit order price. When the
-- value in this field = 0, discretionary price cannot be submitted for the instrument

cme_globex_mdp3_sbe_v1_13.max_price_discretion_offset = {}

-- Size: Max Price Discretion Offset
cme_globex_mdp3_sbe_v1_13.max_price_discretion_offset.size = 8

-- Parse: Max Price Discretion Offset
cme_globex_mdp3_sbe_v1_13.max_price_discretion_offset.parse = TvbRange.le_int64

-- Display: Max Price Discretion Offset
cme_globex_mdp3_sbe_v1_13.max_price_discretion_offset.display = function(value)
  return "Max Price Discretion Offset: "..value
end

-- Translate: Max Price Discretion Offset
cme_globex_mdp3_sbe_v1_13.max_price_discretion_offset.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Max Price Discretion Offset
cme_globex_mdp3_sbe_v1_13.max_price_discretion_offset.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.max_price_discretion_offset.size
  local range = buffer(offset, length)
  local raw = cme_globex_mdp3_sbe_v1_13.max_price_discretion_offset.parse(range)
  local value = cme_globex_mdp3_sbe_v1_13.max_price_discretion_offset.translate(raw)
  local display = cme_globex_mdp3_sbe_v1_13.max_price_discretion_offset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.max_price_discretion_offset, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Max Price Variation: Differential value for price banding

cme_globex_mdp3_sbe_v1_13.max_price_variation = {}

-- Size: Max Price Variation
cme_globex_mdp3_sbe_v1_13.max_price_variation.size = 8

-- Parse: Max Price Variation
cme_globex_mdp3_sbe_v1_13.max_price_variation.parse = TvbRange.le_int64

-- Display: Max Price Variation
cme_globex_mdp3_sbe_v1_13.max_price_variation.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Max Price Variation: No Value"
  end

  return "Max Price Variation: "..value
end

-- Translate: Max Price Variation
cme_globex_mdp3_sbe_v1_13.max_price_variation.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Max Price Variation
cme_globex_mdp3_sbe_v1_13.max_price_variation.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.max_price_variation.size
  local range = buffer(offset, length)
  local raw = cme_globex_mdp3_sbe_v1_13.max_price_variation.parse(range)
  local value = cme_globex_mdp3_sbe_v1_13.max_price_variation.translate(raw)
  local display = cme_globex_mdp3_sbe_v1_13.max_price_variation.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.max_price_variation, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Max Trade Vol: The maximum trading volume for a security

cme_globex_mdp3_sbe_v1_13.max_trade_vol = {}

-- Size: Max Trade Vol
cme_globex_mdp3_sbe_v1_13.max_trade_vol.size = 4

-- Parse: Max Trade Vol
cme_globex_mdp3_sbe_v1_13.max_trade_vol.parse = TvbRange.le_uint

-- Display: Max Trade Vol
cme_globex_mdp3_sbe_v1_13.max_trade_vol.display = function(value)
  return "Max Trade Vol: "..value
end

-- Dissect: Max Trade Vol
cme_globex_mdp3_sbe_v1_13.max_trade_vol.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.max_trade_vol.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.max_trade_vol.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.max_trade_vol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.max_trade_vol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Display Qty: Visible order qty

cme_globex_mdp3_sbe_v1_13.md_display_qty = {}

-- Size: Md Display Qty
cme_globex_mdp3_sbe_v1_13.md_display_qty.size = 4

-- Parse: Md Display Qty
cme_globex_mdp3_sbe_v1_13.md_display_qty.parse = TvbRange.le_int

-- Display: Md Display Qty
cme_globex_mdp3_sbe_v1_13.md_display_qty.display = function(value)
  return "Md Display Qty: "..value
end

-- Dissect: Md Display Qty
cme_globex_mdp3_sbe_v1_13.md_display_qty.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.md_display_qty.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.md_display_qty.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.md_display_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_display_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Display Qty Optional: Visible qty of order

cme_globex_mdp3_sbe_v1_13.md_display_qty_optional = {}

-- Size: Md Display Qty Optional
cme_globex_mdp3_sbe_v1_13.md_display_qty_optional.size = 4

-- Parse: Md Display Qty Optional
cme_globex_mdp3_sbe_v1_13.md_display_qty_optional.parse = TvbRange.le_int

-- Display: Md Display Qty Optional
cme_globex_mdp3_sbe_v1_13.md_display_qty_optional.display = function(value)
  -- Check if field has value
  if value == 2147483647 then
    return "Md Display Qty Optional: No Value"
  end

  return "Md Display Qty Optional: "..value
end

-- Dissect: Md Display Qty Optional
cme_globex_mdp3_sbe_v1_13.md_display_qty_optional.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.md_display_qty_optional.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.md_display_qty_optional.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.md_display_qty_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_display_qty_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Px Ex: Trade price

cme_globex_mdp3_sbe_v1_13.md_entry_px_ex = {}

-- Size: Md Entry Px Ex
cme_globex_mdp3_sbe_v1_13.md_entry_px_ex.size = 8

-- Parse: Md Entry Px Ex
cme_globex_mdp3_sbe_v1_13.md_entry_px_ex.parse = TvbRange.le_int64

-- Display: Md Entry Px Ex
cme_globex_mdp3_sbe_v1_13.md_entry_px_ex.display = function(value)
  return "Md Entry Px Ex: "..value
end

-- Translate: Md Entry Px Ex
cme_globex_mdp3_sbe_v1_13.md_entry_px_ex.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Md Entry Px Ex
cme_globex_mdp3_sbe_v1_13.md_entry_px_ex.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.md_entry_px_ex.size
  local range = buffer(offset, length)
  local raw = cme_globex_mdp3_sbe_v1_13.md_entry_px_ex.parse(range)
  local value = cme_globex_mdp3_sbe_v1_13.md_entry_px_ex.translate(raw)
  local display = cme_globex_mdp3_sbe_v1_13.md_entry_px_ex.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_entry_px_ex, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Px Optional Ex: Workup price

cme_globex_mdp3_sbe_v1_13.md_entry_px_optional_ex = {}

-- Size: Md Entry Px Optional Ex
cme_globex_mdp3_sbe_v1_13.md_entry_px_optional_ex.size = 8

-- Parse: Md Entry Px Optional Ex
cme_globex_mdp3_sbe_v1_13.md_entry_px_optional_ex.parse = TvbRange.le_int64

-- Display: Md Entry Px Optional Ex
cme_globex_mdp3_sbe_v1_13.md_entry_px_optional_ex.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Md Entry Px Optional Ex: No Value"
  end

  return "Md Entry Px Optional Ex: "..value
end

-- Translate: Md Entry Px Optional Ex
cme_globex_mdp3_sbe_v1_13.md_entry_px_optional_ex.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Md Entry Px Optional Ex
cme_globex_mdp3_sbe_v1_13.md_entry_px_optional_ex.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.md_entry_px_optional_ex.size
  local range = buffer(offset, length)
  local raw = cme_globex_mdp3_sbe_v1_13.md_entry_px_optional_ex.parse(range)
  local value = cme_globex_mdp3_sbe_v1_13.md_entry_px_optional_ex.translate(raw)
  local display = cme_globex_mdp3_sbe_v1_13.md_entry_px_optional_ex.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_entry_px_optional_ex, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Size: Consolidated trade quantity, notional

cme_globex_mdp3_sbe_v1_13.md_entry_size = {}

-- Size: Md Entry Size
cme_globex_mdp3_sbe_v1_13.md_entry_size.size = 8

-- Parse: Md Entry Size
cme_globex_mdp3_sbe_v1_13.md_entry_size.parse = TvbRange.le_uint64

-- Display: Md Entry Size
cme_globex_mdp3_sbe_v1_13.md_entry_size.display = function(value)
  return "Md Entry Size: "..value
end

-- Dissect: Md Entry Size
cme_globex_mdp3_sbe_v1_13.md_entry_size.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.md_entry_size.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.md_entry_size.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.md_entry_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_entry_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Size Optional: Aggregate booked qty at price level, notional

cme_globex_mdp3_sbe_v1_13.md_entry_size_optional = {}

-- Size: Md Entry Size Optional
cme_globex_mdp3_sbe_v1_13.md_entry_size_optional.size = 8

-- Parse: Md Entry Size Optional
cme_globex_mdp3_sbe_v1_13.md_entry_size_optional.parse = TvbRange.le_uint64

-- Display: Md Entry Size Optional
cme_globex_mdp3_sbe_v1_13.md_entry_size_optional.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Md Entry Size Optional: No Value"
  end

  return "Md Entry Size Optional: "..value
end

-- Dissect: Md Entry Size Optional
cme_globex_mdp3_sbe_v1_13.md_entry_size_optional.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.md_entry_size_optional.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.md_entry_size_optional.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.md_entry_size_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_entry_size_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Size Short: Cumulative traded volume

cme_globex_mdp3_sbe_v1_13.md_entry_size_short = {}

-- Size: Md Entry Size Short
cme_globex_mdp3_sbe_v1_13.md_entry_size_short.size = 4

-- Parse: Md Entry Size Short
cme_globex_mdp3_sbe_v1_13.md_entry_size_short.parse = TvbRange.le_int

-- Display: Md Entry Size Short
cme_globex_mdp3_sbe_v1_13.md_entry_size_short.display = function(value)
  return "Md Entry Size Short: "..value
end

-- Dissect: Md Entry Size Short
cme_globex_mdp3_sbe_v1_13.md_entry_size_short.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.md_entry_size_short.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.md_entry_size_short.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.md_entry_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_entry_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Size Short Optional: Market Data entry size

cme_globex_mdp3_sbe_v1_13.md_entry_size_short_optional = {}

-- Size: Md Entry Size Short Optional
cme_globex_mdp3_sbe_v1_13.md_entry_size_short_optional.size = 4

-- Parse: Md Entry Size Short Optional
cme_globex_mdp3_sbe_v1_13.md_entry_size_short_optional.parse = TvbRange.le_int

-- Display: Md Entry Size Short Optional
cme_globex_mdp3_sbe_v1_13.md_entry_size_short_optional.display = function(value)
  -- Check if field has value
  if value == 2147483647 then
    return "Md Entry Size Short Optional: No Value"
  end

  return "Md Entry Size Short Optional: "..value
end

-- Dissect: Md Entry Size Short Optional
cme_globex_mdp3_sbe_v1_13.md_entry_size_short_optional.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.md_entry_size_short_optional.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.md_entry_size_short_optional.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.md_entry_size_short_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_entry_size_short_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Type: Market Data entry type

cme_globex_mdp3_sbe_v1_13.md_entry_type = {}

-- Size: Md Entry Type
cme_globex_mdp3_sbe_v1_13.md_entry_type.size = 1

-- Display: Md Entry Type
cme_globex_mdp3_sbe_v1_13.md_entry_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Md Entry Type: No Value"
  end

  if value == "0" then
    return "Md Entry Type: Bid (0)"
  end
  if value == "1" then
    return "Md Entry Type: Offer (1)"
  end
  if value == "2" then
    return "Md Entry Type: Trade (2)"
  end
  if value == "4" then
    return "Md Entry Type: Open Price (4)"
  end
  if value == "6" then
    return "Md Entry Type: Settlement Price (6)"
  end
  if value == "7" then
    return "Md Entry Type: Trading Session High Price (7)"
  end
  if value == "8" then
    return "Md Entry Type: Trading Session Low Price (8)"
  end
  if value == "9" then
    return "Md Entry Type: Vwap (9)"
  end
  if value == "B" then
    return "Md Entry Type: Cleared Volume (B)"
  end
  if value == "C" then
    return "Md Entry Type: Open Interest (C)"
  end
  if value == "E" then
    return "Md Entry Type: Implied Bid (E)"
  end
  if value == "F" then
    return "Md Entry Type: Implied Offer (F)"
  end
  if value == "J" then
    return "Md Entry Type: Book Reset (J)"
  end
  if value == "N" then
    return "Md Entry Type: Session High Bid (N)"
  end
  if value == "O" then
    return "Md Entry Type: Session Low Offer (O)"
  end
  if value == "W" then
    return "Md Entry Type: Fixing Price (W)"
  end
  if value == "e" then
    return "Md Entry Type: Electronic Volume (e)"
  end
  if value == "g" then
    return "Md Entry Type: Threshold Limitsand Price Band Variation (g)"
  end
  if value == "w" then
    return "Md Entry Type: Market Best Offer (w)"
  end
  if value == "x" then
    return "Md Entry Type: Market Best Bid (x)"
  end

  return "Md Entry Type: Unknown("..value..")"
end

-- Dissect: Md Entry Type
cme_globex_mdp3_sbe_v1_13.md_entry_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.md_entry_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cme_globex_mdp3_sbe_v1_13.md_entry_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_entry_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Type Book: Market Data entry type

cme_globex_mdp3_sbe_v1_13.md_entry_type_book = {}

-- Size: Md Entry Type Book
cme_globex_mdp3_sbe_v1_13.md_entry_type_book.size = 1

-- Display: Md Entry Type Book
cme_globex_mdp3_sbe_v1_13.md_entry_type_book.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Md Entry Type Book: No Value"
  end

  if value == "0" then
    return "Md Entry Type Book: Bid (0)"
  end
  if value == "1" then
    return "Md Entry Type Book: Offer (1)"
  end
  if value == "E" then
    return "Md Entry Type Book: Implied Bid (E)"
  end
  if value == "F" then
    return "Md Entry Type Book: Implied Offer (F)"
  end
  if value == "J" then
    return "Md Entry Type Book: Book Reset (J)"
  end
  if value == "w" then
    return "Md Entry Type Book: Market Best Offer (w)"
  end
  if value == "x" then
    return "Md Entry Type Book: Market Best Bid (x)"
  end

  return "Md Entry Type Book: Unknown("..value..")"
end

-- Dissect: Md Entry Type Book
cme_globex_mdp3_sbe_v1_13.md_entry_type_book.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.md_entry_type_book.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cme_globex_mdp3_sbe_v1_13.md_entry_type_book.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_entry_type_book, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Type Daily Statistics: Market Data entry type

cme_globex_mdp3_sbe_v1_13.md_entry_type_daily_statistics = {}

-- Size: Md Entry Type Daily Statistics
cme_globex_mdp3_sbe_v1_13.md_entry_type_daily_statistics.size = 1

-- Display: Md Entry Type Daily Statistics
cme_globex_mdp3_sbe_v1_13.md_entry_type_daily_statistics.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Md Entry Type Daily Statistics: No Value"
  end

  if value == "6" then
    return "Md Entry Type Daily Statistics: Settlement Price (6)"
  end
  if value == "B" then
    return "Md Entry Type Daily Statistics: Cleared Volume (B)"
  end
  if value == "C" then
    return "Md Entry Type Daily Statistics: Open Interest (C)"
  end
  if value == "W" then
    return "Md Entry Type Daily Statistics: Fixing Price (W)"
  end

  return "Md Entry Type Daily Statistics: Unknown("..value..")"
end

-- Dissect: Md Entry Type Daily Statistics
cme_globex_mdp3_sbe_v1_13.md_entry_type_daily_statistics.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.md_entry_type_daily_statistics.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cme_globex_mdp3_sbe_v1_13.md_entry_type_daily_statistics.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_entry_type_daily_statistics, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Type Statistics: Market Data entry type

cme_globex_mdp3_sbe_v1_13.md_entry_type_statistics = {}

-- Size: Md Entry Type Statistics
cme_globex_mdp3_sbe_v1_13.md_entry_type_statistics.size = 1

-- Display: Md Entry Type Statistics
cme_globex_mdp3_sbe_v1_13.md_entry_type_statistics.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Md Entry Type Statistics: No Value"
  end

  if value == "4" then
    return "Md Entry Type Statistics: Open Price (4)"
  end
  if value == "7" then
    return "Md Entry Type Statistics: High Trade (7)"
  end
  if value == "8" then
    return "Md Entry Type Statistics: Low Trade (8)"
  end
  if value == "9" then
    return "Md Entry Type Statistics: Vwap (9)"
  end
  if value == "N" then
    return "Md Entry Type Statistics: Highest Bid (N)"
  end
  if value == "O" then
    return "Md Entry Type Statistics: Lowest Offer (O)"
  end

  return "Md Entry Type Statistics: Unknown("..value..")"
end

-- Dissect: Md Entry Type Statistics
cme_globex_mdp3_sbe_v1_13.md_entry_type_statistics.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.md_entry_type_statistics.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cme_globex_mdp3_sbe_v1_13.md_entry_type_statistics.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_entry_type_statistics, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Feed Type: Describes a class of service for a given data feed. GBX- Real Book, GBI-Implied
-- Book

cme_globex_mdp3_sbe_v1_13.md_feed_type = {}

-- Size: Md Feed Type
cme_globex_mdp3_sbe_v1_13.md_feed_type.size = 3

-- Display: Md Feed Type
cme_globex_mdp3_sbe_v1_13.md_feed_type.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Md Feed Type: No Value"
  end

  return "Md Feed Type: "..value
end

-- Dissect: Md Feed Type
cme_globex_mdp3_sbe_v1_13.md_feed_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.md_feed_type.size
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

  local display = cme_globex_mdp3_sbe_v1_13.md_feed_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_feed_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Order Priority: Order priority for execution on the order book

cme_globex_mdp3_sbe_v1_13.md_order_priority = {}

-- Size: Md Order Priority
cme_globex_mdp3_sbe_v1_13.md_order_priority.size = 8

-- Parse: Md Order Priority
cme_globex_mdp3_sbe_v1_13.md_order_priority.parse = TvbRange.le_uint64

-- Display: Md Order Priority
cme_globex_mdp3_sbe_v1_13.md_order_priority.display = function(value)
  return "Md Order Priority: "..value
end

-- Dissect: Md Order Priority
cme_globex_mdp3_sbe_v1_13.md_order_priority.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.md_order_priority.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.md_order_priority.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.md_order_priority.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_order_priority, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Order Priority Optional: Order priority for execution on the order book

cme_globex_mdp3_sbe_v1_13.md_order_priority_optional = {}

-- Size: Md Order Priority Optional
cme_globex_mdp3_sbe_v1_13.md_order_priority_optional.size = 8

-- Parse: Md Order Priority Optional
cme_globex_mdp3_sbe_v1_13.md_order_priority_optional.parse = TvbRange.le_uint64

-- Display: Md Order Priority Optional
cme_globex_mdp3_sbe_v1_13.md_order_priority_optional.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Md Order Priority Optional: No Value"
  end

  return "Md Order Priority Optional: "..value
end

-- Dissect: Md Order Priority Optional
cme_globex_mdp3_sbe_v1_13.md_order_priority_optional.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.md_order_priority_optional.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.md_order_priority_optional.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.md_order_priority_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_order_priority_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Price Level: Aggregate book level

cme_globex_mdp3_sbe_v1_13.md_price_level = {}

-- Size: Md Price Level
cme_globex_mdp3_sbe_v1_13.md_price_level.size = 1

-- Parse: Md Price Level
cme_globex_mdp3_sbe_v1_13.md_price_level.parse = TvbRange.uint

-- Display: Md Price Level
cme_globex_mdp3_sbe_v1_13.md_price_level.display = function(value)
  return "Md Price Level: "..value
end

-- Dissect: Md Price Level
cme_globex_mdp3_sbe_v1_13.md_price_level.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.md_price_level.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.md_price_level.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.md_price_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_price_level, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Price Level Optional: Aggregate book position

cme_globex_mdp3_sbe_v1_13.md_price_level_optional = {}

-- Size: Md Price Level Optional
cme_globex_mdp3_sbe_v1_13.md_price_level_optional.size = 1

-- Parse: Md Price Level Optional
cme_globex_mdp3_sbe_v1_13.md_price_level_optional.parse = TvbRange.int

-- Display: Md Price Level Optional
cme_globex_mdp3_sbe_v1_13.md_price_level_optional.display = function(value)
  -- Check if field has value
  if value == 127 then
    return "Md Price Level Optional: No Value"
  end

  return "Md Price Level Optional: "..value
end

-- Dissect: Md Price Level Optional
cme_globex_mdp3_sbe_v1_13.md_price_level_optional.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.md_price_level_optional.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.md_price_level_optional.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.md_price_level_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_price_level_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Price Level Unsigned Optional: Aggregate book level

cme_globex_mdp3_sbe_v1_13.md_price_level_unsigned_optional = {}

-- Size: Md Price Level Unsigned Optional
cme_globex_mdp3_sbe_v1_13.md_price_level_unsigned_optional.size = 1

-- Parse: Md Price Level Unsigned Optional
cme_globex_mdp3_sbe_v1_13.md_price_level_unsigned_optional.parse = TvbRange.uint

-- Display: Md Price Level Unsigned Optional
cme_globex_mdp3_sbe_v1_13.md_price_level_unsigned_optional.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Md Price Level Unsigned Optional: No Value"
  end

  return "Md Price Level Unsigned Optional: "..value
end

-- Dissect: Md Price Level Unsigned Optional
cme_globex_mdp3_sbe_v1_13.md_price_level_unsigned_optional.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.md_price_level_unsigned_optional.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.md_price_level_unsigned_optional.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.md_price_level_unsigned_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_price_level_unsigned_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Req Id: Unique identifier for Market Data Request. Must be unique per session so it can be
-- referenced in Request Ack or Request Reject responses from the exchange

cme_globex_mdp3_sbe_v1_13.md_req_id = {}

-- Size: Md Req Id
cme_globex_mdp3_sbe_v1_13.md_req_id.size = 4

-- Parse: Md Req Id
cme_globex_mdp3_sbe_v1_13.md_req_id.parse = TvbRange.le_uint

-- Display: Md Req Id
cme_globex_mdp3_sbe_v1_13.md_req_id.display = function(value)
  return "Md Req Id: "..value
end

-- Dissect: Md Req Id
cme_globex_mdp3_sbe_v1_13.md_req_id.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.md_req_id.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.md_req_id.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.md_req_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_req_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Req Id Optional: Unique identifier for Market Data Request

cme_globex_mdp3_sbe_v1_13.md_req_id_optional = {}

-- Size: Md Req Id Optional
cme_globex_mdp3_sbe_v1_13.md_req_id_optional.size = 4

-- Parse: Md Req Id Optional
cme_globex_mdp3_sbe_v1_13.md_req_id_optional.parse = TvbRange.le_uint

-- Display: Md Req Id Optional
cme_globex_mdp3_sbe_v1_13.md_req_id_optional.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Md Req Id Optional: No Value"
  end

  return "Md Req Id Optional: "..value
end

-- Dissect: Md Req Id Optional
cme_globex_mdp3_sbe_v1_13.md_req_id_optional.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.md_req_id_optional.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.md_req_id_optional.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.md_req_id_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_req_id_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Req Id Status: Status of the request acknowledgement

cme_globex_mdp3_sbe_v1_13.md_req_id_status = {}

-- Size: Md Req Id Status
cme_globex_mdp3_sbe_v1_13.md_req_id_status.size = 1

-- Parse: Md Req Id Status
cme_globex_mdp3_sbe_v1_13.md_req_id_status.parse = TvbRange.uint

-- Display: Md Req Id Status
cme_globex_mdp3_sbe_v1_13.md_req_id_status.labels = {
  [0] = "Md Req Id Status: Full Ack (0)",
  [1] = "Md Req Id Status: Partial Ack (1)",
}

cme_globex_mdp3_sbe_v1_13.md_req_id_status.display = function(value)
  return cme_globex_mdp3_sbe_v1_13.md_req_id_status.labels[value] or "Md Req Id Status: Unknown("..value..")"
end

-- Dissect: Md Req Id Status
cme_globex_mdp3_sbe_v1_13.md_req_id_status.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.md_req_id_status.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.md_req_id_status.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.md_req_id_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_req_id_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Req Rej Reason: Market Data Request Reject reason code

cme_globex_mdp3_sbe_v1_13.md_req_rej_reason = {}

-- Size: Md Req Rej Reason
cme_globex_mdp3_sbe_v1_13.md_req_rej_reason.size = 1

-- Parse: Md Req Rej Reason
cme_globex_mdp3_sbe_v1_13.md_req_rej_reason.parse = TvbRange.uint

-- Display: Md Req Rej Reason
cme_globex_mdp3_sbe_v1_13.md_req_rej_reason.labels = {
  [0] = "Md Req Rej Reason: Unknown Security (0)",
  [1] = "Md Req Rej Reason: Unknown Message (1)",
  [2] = "Md Req Rej Reason: Unsupported Scope (2)",
  [3] = "Md Req Rej Reason: Other (3)",
}

cme_globex_mdp3_sbe_v1_13.md_req_rej_reason.display = function(value)
  return cme_globex_mdp3_sbe_v1_13.md_req_rej_reason.labels[value] or "Md Req Rej Reason: Unknown("..value..")"
end

-- Dissect: Md Req Rej Reason
cme_globex_mdp3_sbe_v1_13.md_req_rej_reason.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.md_req_rej_reason.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.md_req_rej_reason.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.md_req_rej_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_req_rej_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Security Trading Status: Identifies the current trading state of the instrument

cme_globex_mdp3_sbe_v1_13.md_security_trading_status = {}

-- Size: Md Security Trading Status
cme_globex_mdp3_sbe_v1_13.md_security_trading_status.size = 1

-- Parse: Md Security Trading Status
cme_globex_mdp3_sbe_v1_13.md_security_trading_status.parse = TvbRange.uint

-- Display: Md Security Trading Status
cme_globex_mdp3_sbe_v1_13.md_security_trading_status.display = function(value)
  if value == 255 then
    return "Md Security Trading Status: No Value"
  end
  if value == 2 then
    return "Md Security Trading Status: Trading Halt (2)"
  end
  if value == 4 then
    return "Md Security Trading Status: Close (4)"
  end
  if value == 15 then
    return "Md Security Trading Status: New Price Indication (15)"
  end
  if value == 17 then
    return "Md Security Trading Status: Ready To Trade (17)"
  end
  if value == 18 then
    return "Md Security Trading Status: Not Available For Trading (18)"
  end
  if value == 20 then
    return "Md Security Trading Status: Unknown Or Invalid (20)"
  end
  if value == 21 then
    return "Md Security Trading Status: Pre Open (21)"
  end
  if value == 24 then
    return "Md Security Trading Status: Pre Cross (24)"
  end
  if value == 25 then
    return "Md Security Trading Status: Cross (25)"
  end
  if value == 26 then
    return "Md Security Trading Status: Post Close (26)"
  end
  if value == 103 then
    return "Md Security Trading Status: No Change (103)"
  end
  if value == 201 then
    return "Md Security Trading Status: Private Workup (201)"
  end
  if value == 202 then
    return "Md Security Trading Status: Public Workup (202)"
  end

  return "Md Security Trading Status: Unknown("..value..")"
end

-- Dissect: Md Security Trading Status
cme_globex_mdp3_sbe_v1_13.md_security_trading_status.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.md_security_trading_status.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.md_security_trading_status.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.md_security_trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_security_trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Stream Id: Source of the Clean Price

cme_globex_mdp3_sbe_v1_13.md_stream_id = {}

-- Size: Md Stream Id
cme_globex_mdp3_sbe_v1_13.md_stream_id.size = 1

-- Parse: Md Stream Id
cme_globex_mdp3_sbe_v1_13.md_stream_id.parse = TvbRange.uint

-- Display: Md Stream Id
cme_globex_mdp3_sbe_v1_13.md_stream_id.display = function(value)
  if value == 255 then
    return "Md Stream Id: No Value"
  end
  if value == 0 then
    return "Md Stream Id: Market Place Assistant (0)"
  end
  if value == 1 then
    return "Md Stream Id: Globex (1)"
  end
  if value == 2 then
    return "Md Stream Id: Refinitiv (2)"
  end
  if value == 3 then
    return "Md Stream Id: Icap (3)"
  end

  return "Md Stream Id: Unknown("..value..")"
end

-- Dissect: Md Stream Id
cme_globex_mdp3_sbe_v1_13.md_stream_id.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.md_stream_id.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.md_stream_id.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.md_stream_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_stream_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Trade Entry: Market Data Trade Entry ID

cme_globex_mdp3_sbe_v1_13.md_trade_entry = {}

-- Size: Md Trade Entry
cme_globex_mdp3_sbe_v1_13.md_trade_entry.size = 4

-- Parse: Md Trade Entry
cme_globex_mdp3_sbe_v1_13.md_trade_entry.parse = TvbRange.le_uint

-- Display: Md Trade Entry
cme_globex_mdp3_sbe_v1_13.md_trade_entry.display = function(value)
  return "Md Trade Entry: "..value
end

-- Dissect: Md Trade Entry
cme_globex_mdp3_sbe_v1_13.md_trade_entry.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.md_trade_entry.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.md_trade_entry.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.md_trade_entry.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_trade_entry, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Trade Entry Optional: Market Data Trade entry ID

cme_globex_mdp3_sbe_v1_13.md_trade_entry_optional = {}

-- Size: Md Trade Entry Optional
cme_globex_mdp3_sbe_v1_13.md_trade_entry_optional.size = 4

-- Parse: Md Trade Entry Optional
cme_globex_mdp3_sbe_v1_13.md_trade_entry_optional.parse = TvbRange.le_uint

-- Display: Md Trade Entry Optional
cme_globex_mdp3_sbe_v1_13.md_trade_entry_optional.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Md Trade Entry Optional: No Value"
  end

  return "Md Trade Entry Optional: "..value
end

-- Dissect: Md Trade Entry Optional
cme_globex_mdp3_sbe_v1_13.md_trade_entry_optional.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.md_trade_entry_optional.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.md_trade_entry_optional.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.md_trade_entry_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_trade_entry_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Update Action: Market Data update action

cme_globex_mdp3_sbe_v1_13.md_update_action = {}

-- Size: Md Update Action
cme_globex_mdp3_sbe_v1_13.md_update_action.size = 1

-- Parse: Md Update Action
cme_globex_mdp3_sbe_v1_13.md_update_action.parse = TvbRange.uint

-- Display: Md Update Action
cme_globex_mdp3_sbe_v1_13.md_update_action.labels = {
  [0] = "Md Update Action: New (0)",
  [1] = "Md Update Action: Change (1)",
  [2] = "Md Update Action: Delete (2)",
  [3] = "Md Update Action: Delete Thru (3)",
  [4] = "Md Update Action: Delete From (4)",
  [5] = "Md Update Action: Overlay (5)",
}

cme_globex_mdp3_sbe_v1_13.md_update_action.display = function(value)
  return cme_globex_mdp3_sbe_v1_13.md_update_action.labels[value] or "Md Update Action: Unknown("..value..")"
end

-- Dissect: Md Update Action
cme_globex_mdp3_sbe_v1_13.md_update_action.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.md_update_action.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.md_update_action.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.md_update_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_update_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Sequence Number: Packet Sequence Number

cme_globex_mdp3_sbe_v1_13.message_sequence_number = {}

-- Size: Message Sequence Number
cme_globex_mdp3_sbe_v1_13.message_sequence_number.size = 4

-- Parse: Message Sequence Number
cme_globex_mdp3_sbe_v1_13.message_sequence_number.parse = TvbRange.le_uint

-- Display: Message Sequence Number
cme_globex_mdp3_sbe_v1_13.message_sequence_number.display = function(value)
  return "Message Sequence Number: "..value
end

-- Dissect: Message Sequence Number
cme_globex_mdp3_sbe_v1_13.message_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.message_sequence_number.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.message_sequence_number.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.message_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.message_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Size

cme_globex_mdp3_sbe_v1_13.message_size = {}

-- Size: Message Size
cme_globex_mdp3_sbe_v1_13.message_size.size = 2

-- Parse: Message Size
cme_globex_mdp3_sbe_v1_13.message_size.parse = TvbRange.le_uint

-- Display: Message Size
cme_globex_mdp3_sbe_v1_13.message_size.display = function(value)
  return "Message Size: "..value
end

-- Dissect: Message Size
cme_globex_mdp3_sbe_v1_13.message_size.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.message_size.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.message_size.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.message_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.message_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Min Cab Price: Defines cabinet price for outright options products

cme_globex_mdp3_sbe_v1_13.min_cab_price = {}

-- Size: Min Cab Price
cme_globex_mdp3_sbe_v1_13.min_cab_price.size = 8

-- Parse: Min Cab Price
cme_globex_mdp3_sbe_v1_13.min_cab_price.parse = TvbRange.le_int64

-- Display: Min Cab Price
cme_globex_mdp3_sbe_v1_13.min_cab_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Min Cab Price: No Value"
  end

  return "Min Cab Price: "..value
end

-- Translate: Min Cab Price
cme_globex_mdp3_sbe_v1_13.min_cab_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Min Cab Price
cme_globex_mdp3_sbe_v1_13.min_cab_price.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.min_cab_price.size
  local range = buffer(offset, length)
  local raw = cme_globex_mdp3_sbe_v1_13.min_cab_price.parse(range)
  local value = cme_globex_mdp3_sbe_v1_13.min_cab_price.translate(raw)
  local display = cme_globex_mdp3_sbe_v1_13.min_cab_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.min_cab_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Min Lot Size: Minimum quantity accepted for order entry. If tag 1093-LotType=4, this value is the
-- minimum quantity for order entry expressed in the applicable units, specified in tag
-- 996-UnitOfMeasure, e.g. megawatts

cme_globex_mdp3_sbe_v1_13.min_lot_size = {}

-- Size: Min Lot Size
cme_globex_mdp3_sbe_v1_13.min_lot_size.size = 4

-- Parse: Min Lot Size
cme_globex_mdp3_sbe_v1_13.min_lot_size.parse = TvbRange.le_int

-- Display: Min Lot Size
cme_globex_mdp3_sbe_v1_13.min_lot_size.display = function(raw, value)
  -- Check null sentinel value
  if raw == 2147483647 then
    return "Min Lot Size: No Value"
  end

  return "Min Lot Size: "..value
end

-- Translate: Min Lot Size
cme_globex_mdp3_sbe_v1_13.min_lot_size.translate = function(raw)
  -- Check null sentinel value
  if raw == 2147483647 then
    return 0/0
  end

  return raw/10000
end

-- Dissect: Min Lot Size
cme_globex_mdp3_sbe_v1_13.min_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.min_lot_size.size
  local range = buffer(offset, length)
  local raw = cme_globex_mdp3_sbe_v1_13.min_lot_size.parse(range)
  local value = cme_globex_mdp3_sbe_v1_13.min_lot_size.translate(raw)
  local display = cme_globex_mdp3_sbe_v1_13.min_lot_size.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.min_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Min Price Increment Amount: Monetary value equivalent to the minimum price fluctuation

cme_globex_mdp3_sbe_v1_13.min_price_increment_amount = {}

-- Size: Min Price Increment Amount
cme_globex_mdp3_sbe_v1_13.min_price_increment_amount.size = 8

-- Parse: Min Price Increment Amount
cme_globex_mdp3_sbe_v1_13.min_price_increment_amount.parse = TvbRange.le_int64

-- Display: Min Price Increment Amount
cme_globex_mdp3_sbe_v1_13.min_price_increment_amount.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Min Price Increment Amount: No Value"
  end

  return "Min Price Increment Amount: "..value
end

-- Translate: Min Price Increment Amount
cme_globex_mdp3_sbe_v1_13.min_price_increment_amount.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Min Price Increment Amount
cme_globex_mdp3_sbe_v1_13.min_price_increment_amount.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.min_price_increment_amount.size
  local range = buffer(offset, length)
  local raw = cme_globex_mdp3_sbe_v1_13.min_price_increment_amount.parse(range)
  local value = cme_globex_mdp3_sbe_v1_13.min_price_increment_amount.translate(raw)
  local display = cme_globex_mdp3_sbe_v1_13.min_price_increment_amount.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.min_price_increment_amount, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Min Price Increment Ex: Minimum constant tick for the instrument, sent only if instrument is
-- non-VTT (Variable Tick table) eligible

cme_globex_mdp3_sbe_v1_13.min_price_increment_ex = {}

-- Size: Min Price Increment Ex
cme_globex_mdp3_sbe_v1_13.min_price_increment_ex.size = 8

-- Parse: Min Price Increment Ex
cme_globex_mdp3_sbe_v1_13.min_price_increment_ex.parse = TvbRange.le_int64

-- Display: Min Price Increment Ex
cme_globex_mdp3_sbe_v1_13.min_price_increment_ex.display = function(value)
  return "Min Price Increment Ex: "..value
end

-- Translate: Min Price Increment Ex
cme_globex_mdp3_sbe_v1_13.min_price_increment_ex.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Min Price Increment Ex
cme_globex_mdp3_sbe_v1_13.min_price_increment_ex.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.min_price_increment_ex.size
  local range = buffer(offset, length)
  local raw = cme_globex_mdp3_sbe_v1_13.min_price_increment_ex.parse(range)
  local value = cme_globex_mdp3_sbe_v1_13.min_price_increment_ex.translate(raw)
  local display = cme_globex_mdp3_sbe_v1_13.min_price_increment_ex.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.min_price_increment_ex, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Min Price Increment Optional Ex: Minimum constant tick for the instrument

cme_globex_mdp3_sbe_v1_13.min_price_increment_optional_ex = {}

-- Size: Min Price Increment Optional Ex
cme_globex_mdp3_sbe_v1_13.min_price_increment_optional_ex.size = 8

-- Parse: Min Price Increment Optional Ex
cme_globex_mdp3_sbe_v1_13.min_price_increment_optional_ex.parse = TvbRange.le_int64

-- Display: Min Price Increment Optional Ex
cme_globex_mdp3_sbe_v1_13.min_price_increment_optional_ex.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Min Price Increment Optional Ex: No Value"
  end

  return "Min Price Increment Optional Ex: "..value
end

-- Translate: Min Price Increment Optional Ex
cme_globex_mdp3_sbe_v1_13.min_price_increment_optional_ex.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Min Price Increment Optional Ex
cme_globex_mdp3_sbe_v1_13.min_price_increment_optional_ex.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.min_price_increment_optional_ex.size
  local range = buffer(offset, length)
  local raw = cme_globex_mdp3_sbe_v1_13.min_price_increment_optional_ex.parse(range)
  local value = cme_globex_mdp3_sbe_v1_13.min_price_increment_optional_ex.translate(raw)
  local display = cme_globex_mdp3_sbe_v1_13.min_price_increment_optional_ex.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.min_price_increment_optional_ex, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Min Quote Life: Minimum Quote Life in number of microseconds

cme_globex_mdp3_sbe_v1_13.min_quote_life = {}

-- Size: Min Quote Life
cme_globex_mdp3_sbe_v1_13.min_quote_life.size = 4

-- Parse: Min Quote Life
cme_globex_mdp3_sbe_v1_13.min_quote_life.parse = TvbRange.le_uint

-- Display: Min Quote Life
cme_globex_mdp3_sbe_v1_13.min_quote_life.display = function(value)
  return "Min Quote Life: "..value
end

-- Dissect: Min Quote Life
cme_globex_mdp3_sbe_v1_13.min_quote_life.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.min_quote_life.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.min_quote_life.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.min_quote_life.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.min_quote_life, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Min Trade Vol: The minimum trading volume for a security

cme_globex_mdp3_sbe_v1_13.min_trade_vol = {}

-- Size: Min Trade Vol
cme_globex_mdp3_sbe_v1_13.min_trade_vol.size = 4

-- Parse: Min Trade Vol
cme_globex_mdp3_sbe_v1_13.min_trade_vol.parse = TvbRange.le_uint

-- Display: Min Trade Vol
cme_globex_mdp3_sbe_v1_13.min_trade_vol.display = function(value)
  return "Min Trade Vol: "..value
end

-- Dissect: Min Trade Vol
cme_globex_mdp3_sbe_v1_13.min_trade_vol.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.min_trade_vol.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.min_trade_vol.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.min_trade_vol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.min_trade_vol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Money Or Par: Money or Par indicates if the GC is filled by par amount or by money amount

cme_globex_mdp3_sbe_v1_13.money_or_par = {}

-- Size: Money Or Par
cme_globex_mdp3_sbe_v1_13.money_or_par.size = 1

-- Parse: Money Or Par
cme_globex_mdp3_sbe_v1_13.money_or_par.parse = TvbRange.uint

-- Display: Money Or Par
cme_globex_mdp3_sbe_v1_13.money_or_par.display = function(value)
  if value == 255 then
    return "Money Or Par: No Value"
  end
  if value == 1 then
    return "Money Or Par: Money (1)"
  end
  if value == 2 then
    return "Money Or Par: Par (2)"
  end

  return "Money Or Par: Unknown("..value..")"
end

-- Dissect: Money Or Par
cme_globex_mdp3_sbe_v1_13.money_or_par.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.money_or_par.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.money_or_par.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.money_or_par.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.money_or_par, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Month: MM

cme_globex_mdp3_sbe_v1_13.month = {}

-- Size: Month
cme_globex_mdp3_sbe_v1_13.month.size = 1

-- Parse: Month
cme_globex_mdp3_sbe_v1_13.month.parse = TvbRange.uint

-- Display: Month
cme_globex_mdp3_sbe_v1_13.month.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Month: No Value"
  end

  return "Month: "..value
end

-- Dissect: Month
cme_globex_mdp3_sbe_v1_13.month.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.month.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.month.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.month.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.month, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- No Chunks: Total number of packets that constitutes a single instrument order book

cme_globex_mdp3_sbe_v1_13.no_chunks = {}

-- Size: No Chunks
cme_globex_mdp3_sbe_v1_13.no_chunks.size = 4

-- Parse: No Chunks
cme_globex_mdp3_sbe_v1_13.no_chunks.parse = TvbRange.le_uint

-- Display: No Chunks
cme_globex_mdp3_sbe_v1_13.no_chunks.display = function(value)
  return "No Chunks: "..value
end

-- Dissect: No Chunks
cme_globex_mdp3_sbe_v1_13.no_chunks.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.no_chunks.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.no_chunks.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.no_chunks.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.no_chunks, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Num In Group

cme_globex_mdp3_sbe_v1_13.num_in_group = {}

-- Size: Num In Group
cme_globex_mdp3_sbe_v1_13.num_in_group.size = 1

-- Parse: Num In Group
cme_globex_mdp3_sbe_v1_13.num_in_group.parse = TvbRange.uint

-- Display: Num In Group
cme_globex_mdp3_sbe_v1_13.num_in_group.display = function(value)
  return "Num In Group: "..value
end

-- Dissect: Num In Group
cme_globex_mdp3_sbe_v1_13.num_in_group.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.num_in_group.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.num_in_group.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.num_in_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.num_in_group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Orders: The total number of real orders per instrument that participated in a match
-- step within a match event

cme_globex_mdp3_sbe_v1_13.number_of_orders = {}

-- Size: Number Of Orders
cme_globex_mdp3_sbe_v1_13.number_of_orders.size = 4

-- Parse: Number Of Orders
cme_globex_mdp3_sbe_v1_13.number_of_orders.parse = TvbRange.le_int

-- Display: Number Of Orders
cme_globex_mdp3_sbe_v1_13.number_of_orders.display = function(value)
  return "Number Of Orders: "..value
end

-- Dissect: Number Of Orders
cme_globex_mdp3_sbe_v1_13.number_of_orders.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.number_of_orders.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.number_of_orders.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.number_of_orders.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.number_of_orders, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Orders Optional: In Book entry - aggregate number of orders at given price level

cme_globex_mdp3_sbe_v1_13.number_of_orders_optional = {}

-- Size: Number Of Orders Optional
cme_globex_mdp3_sbe_v1_13.number_of_orders_optional.size = 4

-- Parse: Number Of Orders Optional
cme_globex_mdp3_sbe_v1_13.number_of_orders_optional.parse = TvbRange.le_int

-- Display: Number Of Orders Optional
cme_globex_mdp3_sbe_v1_13.number_of_orders_optional.display = function(value)
  -- Check if field has value
  if value == 2147483647 then
    return "Number Of Orders Optional: No Value"
  end

  return "Number Of Orders Optional: "..value
end

-- Dissect: Number Of Orders Optional
cme_globex_mdp3_sbe_v1_13.number_of_orders_optional.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.number_of_orders_optional.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.number_of_orders_optional.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.number_of_orders_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.number_of_orders_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Close Settl Flag: Flag describing IOP and Open Price entries

cme_globex_mdp3_sbe_v1_13.open_close_settl_flag = {}

-- Size: Open Close Settl Flag
cme_globex_mdp3_sbe_v1_13.open_close_settl_flag.size = 1

-- Parse: Open Close Settl Flag
cme_globex_mdp3_sbe_v1_13.open_close_settl_flag.parse = TvbRange.uint

-- Display: Open Close Settl Flag
cme_globex_mdp3_sbe_v1_13.open_close_settl_flag.display = function(value)
  if value == 255 then
    return "Open Close Settl Flag: No Value"
  end
  if value == 0 then
    return "Open Close Settl Flag: Daily Open Price (0)"
  end
  if value == 5 then
    return "Open Close Settl Flag: Indicative Opening Price (5)"
  end
  if value == 100 then
    return "Open Close Settl Flag: Intraday Vwap (100)"
  end
  if value == 101 then
    return "Open Close Settl Flag: Repo Average 830 Am (101)"
  end
  if value == 102 then
    return "Open Close Settl Flag: Repo Average 10 Am (102)"
  end
  if value == 103 then
    return "Open Close Settl Flag: Prev Session Repo Average 10 Am (103)"
  end

  return "Open Close Settl Flag: Unknown("..value..")"
end

-- Dissect: Open Close Settl Flag
cme_globex_mdp3_sbe_v1_13.open_close_settl_flag.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.open_close_settl_flag.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.open_close_settl_flag.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.open_close_settl_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.open_close_settl_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Interest Qty: The total open interest for the market at the close of the prior trading
-- session.

cme_globex_mdp3_sbe_v1_13.open_interest_qty = {}

-- Size: Open Interest Qty
cme_globex_mdp3_sbe_v1_13.open_interest_qty.size = 4

-- Parse: Open Interest Qty
cme_globex_mdp3_sbe_v1_13.open_interest_qty.parse = TvbRange.le_int

-- Display: Open Interest Qty
cme_globex_mdp3_sbe_v1_13.open_interest_qty.display = function(value)
  -- Check if field has value
  if value == 2147483647 then
    return "Open Interest Qty: No Value"
  end

  return "Open Interest Qty: "..value
end

-- Dissect: Open Interest Qty
cme_globex_mdp3_sbe_v1_13.open_interest_qty.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.open_interest_qty.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.open_interest_qty.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.open_interest_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.open_interest_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: Unique Order ID

cme_globex_mdp3_sbe_v1_13.order_id = {}

-- Size: Order Id
cme_globex_mdp3_sbe_v1_13.order_id.size = 8

-- Parse: Order Id
cme_globex_mdp3_sbe_v1_13.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
cme_globex_mdp3_sbe_v1_13.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
cme_globex_mdp3_sbe_v1_13.order_id.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.order_id.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.order_id.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id Optional: Order ID

cme_globex_mdp3_sbe_v1_13.order_id_optional = {}

-- Size: Order Id Optional
cme_globex_mdp3_sbe_v1_13.order_id_optional.size = 8

-- Parse: Order Id Optional
cme_globex_mdp3_sbe_v1_13.order_id_optional.parse = TvbRange.le_uint64

-- Display: Order Id Optional
cme_globex_mdp3_sbe_v1_13.order_id_optional.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Order Id Optional: No Value"
  end

  return "Order Id Optional: "..value
end

-- Dissect: Order Id Optional
cme_globex_mdp3_sbe_v1_13.order_id_optional.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.order_id_optional.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.order_id_optional.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.order_id_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.order_id_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Qty: Quantity requested

cme_globex_mdp3_sbe_v1_13.order_qty = {}

-- Size: Order Qty
cme_globex_mdp3_sbe_v1_13.order_qty.size = 4

-- Parse: Order Qty
cme_globex_mdp3_sbe_v1_13.order_qty.parse = TvbRange.le_int

-- Display: Order Qty
cme_globex_mdp3_sbe_v1_13.order_qty.display = function(value)
  -- Check if field has value
  if value == 2147483647 then
    return "Order Qty: No Value"
  end

  return "Order Qty: "..value
end

-- Dissect: Order Qty
cme_globex_mdp3_sbe_v1_13.order_qty.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.order_qty.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.order_qty.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.order_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.order_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Update Action: Order book update action to be applied to the order referenced by OrderID

cme_globex_mdp3_sbe_v1_13.order_update_action = {}

-- Size: Order Update Action
cme_globex_mdp3_sbe_v1_13.order_update_action.size = 1

-- Parse: Order Update Action
cme_globex_mdp3_sbe_v1_13.order_update_action.parse = TvbRange.uint

-- Display: Order Update Action
cme_globex_mdp3_sbe_v1_13.order_update_action.labels = {
  [0] = "Order Update Action: New (0)",
  [1] = "Order Update Action: Update (1)",
  [2] = "Order Update Action: Delete (2)",
}

cme_globex_mdp3_sbe_v1_13.order_update_action.display = function(value)
  return cme_globex_mdp3_sbe_v1_13.order_update_action.labels[value] or "Order Update Action: Unknown("..value..")"
end

-- Dissect: Order Update Action
cme_globex_mdp3_sbe_v1_13.order_update_action.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.order_update_action.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.order_update_action.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.order_update_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.order_update_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Contract Size: Fixed contract value assigned to each product

cme_globex_mdp3_sbe_v1_13.original_contract_size = {}

-- Size: Original Contract Size
cme_globex_mdp3_sbe_v1_13.original_contract_size.size = 4

-- Parse: Original Contract Size
cme_globex_mdp3_sbe_v1_13.original_contract_size.parse = TvbRange.le_int

-- Display: Original Contract Size
cme_globex_mdp3_sbe_v1_13.original_contract_size.display = function(value)
  -- Check if field has value
  if value == 2147483647 then
    return "Original Contract Size: No Value"
  end

  return "Original Contract Size: "..value
end

-- Dissect: Original Contract Size
cme_globex_mdp3_sbe_v1_13.original_contract_size.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.original_contract_size.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.original_contract_size.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.original_contract_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.original_contract_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Sequence Number

cme_globex_mdp3_sbe_v1_13.packet_sequence_number = {}

-- Size: Packet Sequence Number
cme_globex_mdp3_sbe_v1_13.packet_sequence_number.size = 4

-- Parse: Packet Sequence Number
cme_globex_mdp3_sbe_v1_13.packet_sequence_number.parse = TvbRange.le_uint

-- Display: Packet Sequence Number
cme_globex_mdp3_sbe_v1_13.packet_sequence_number.display = function(value)
  return "Packet Sequence Number: "..value
end

-- Dissect: Packet Sequence Number
cme_globex_mdp3_sbe_v1_13.packet_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.packet_sequence_number.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.packet_sequence_number.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.packet_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.packet_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Padding 1: 1 bytes padding

cme_globex_mdp3_sbe_v1_13.padding_1 = {}

-- Size: Padding 1
cme_globex_mdp3_sbe_v1_13.padding_1.size = 1

-- Parse: Padding 1
cme_globex_mdp3_sbe_v1_13.padding_1.parse = TvbRange.bytes

-- Display: Padding 1
cme_globex_mdp3_sbe_v1_13.padding_1.display = function(value)
  return "Padding 1: "..value
end

-- Dissect: Padding 1
cme_globex_mdp3_sbe_v1_13.padding_1.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.padding_1.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.padding_1.parse(range):tohex(false, " ")
  local display = cme_globex_mdp3_sbe_v1_13.padding_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.padding_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Padding 2: 2 bytes padding

cme_globex_mdp3_sbe_v1_13.padding_2 = {}

-- Size: Padding 2
cme_globex_mdp3_sbe_v1_13.padding_2.size = 2

-- Parse: Padding 2
cme_globex_mdp3_sbe_v1_13.padding_2.parse = TvbRange.bytes

-- Display: Padding 2
cme_globex_mdp3_sbe_v1_13.padding_2.display = function(value)
  return "Padding 2: "..value
end

-- Dissect: Padding 2
cme_globex_mdp3_sbe_v1_13.padding_2.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.padding_2.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.padding_2.parse(range):tohex(false, " ")
  local display = cme_globex_mdp3_sbe_v1_13.padding_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.padding_2, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Padding 3: 3 bytes padding

cme_globex_mdp3_sbe_v1_13.padding_3 = {}

-- Size: Padding 3
cme_globex_mdp3_sbe_v1_13.padding_3.size = 3

-- Parse: Padding 3
cme_globex_mdp3_sbe_v1_13.padding_3.parse = TvbRange.bytes

-- Display: Padding 3
cme_globex_mdp3_sbe_v1_13.padding_3.display = function(value)
  return "Padding 3: "..value
end

-- Dissect: Padding 3
cme_globex_mdp3_sbe_v1_13.padding_3.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.padding_3.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.padding_3.parse(range):tohex(false, " ")
  local display = cme_globex_mdp3_sbe_v1_13.padding_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.padding_3, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Padding 4: 4 bytes padding

cme_globex_mdp3_sbe_v1_13.padding_4 = {}

-- Size: Padding 4
cme_globex_mdp3_sbe_v1_13.padding_4.size = 4

-- Parse: Padding 4
cme_globex_mdp3_sbe_v1_13.padding_4.parse = TvbRange.bytes

-- Display: Padding 4
cme_globex_mdp3_sbe_v1_13.padding_4.display = function(value)
  return "Padding 4: "..value
end

-- Dissect: Padding 4
cme_globex_mdp3_sbe_v1_13.padding_4.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.padding_4.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.padding_4.parse(range):tohex(false, " ")
  local display = cme_globex_mdp3_sbe_v1_13.padding_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.padding_4, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Padding 5: 5 bytes padding

cme_globex_mdp3_sbe_v1_13.padding_5 = {}

-- Size: Padding 5
cme_globex_mdp3_sbe_v1_13.padding_5.size = 5

-- Parse: Padding 5
cme_globex_mdp3_sbe_v1_13.padding_5.parse = TvbRange.bytes

-- Display: Padding 5
cme_globex_mdp3_sbe_v1_13.padding_5.display = function(value)
  return "Padding 5: "..value
end

-- Dissect: Padding 5
cme_globex_mdp3_sbe_v1_13.padding_5.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.padding_5.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.padding_5.parse(range):tohex(false, " ")
  local display = cme_globex_mdp3_sbe_v1_13.padding_5.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.padding_5, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Padding 6: 6 bytes padding

cme_globex_mdp3_sbe_v1_13.padding_6 = {}

-- Size: Padding 6
cme_globex_mdp3_sbe_v1_13.padding_6.size = 6

-- Parse: Padding 6
cme_globex_mdp3_sbe_v1_13.padding_6.parse = TvbRange.bytes

-- Display: Padding 6
cme_globex_mdp3_sbe_v1_13.padding_6.display = function(value)
  return "Padding 6: "..value
end

-- Dissect: Padding 6
cme_globex_mdp3_sbe_v1_13.padding_6.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.padding_6.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.padding_6.parse(range):tohex(false, " ")
  local display = cme_globex_mdp3_sbe_v1_13.padding_6.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.padding_6, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Padding 7: 7 bytes padding

cme_globex_mdp3_sbe_v1_13.padding_7 = {}

-- Size: Padding 7
cme_globex_mdp3_sbe_v1_13.padding_7.size = 7

-- Parse: Padding 7
cme_globex_mdp3_sbe_v1_13.padding_7.parse = TvbRange.bytes

-- Display: Padding 7
cme_globex_mdp3_sbe_v1_13.padding_7.display = function(value)
  return "Padding 7: "..value
end

-- Dissect: Padding 7
cme_globex_mdp3_sbe_v1_13.padding_7.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.padding_7.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.padding_7.parse(range):tohex(false, " ")
  local display = cme_globex_mdp3_sbe_v1_13.padding_7.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.padding_7, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Par Value

cme_globex_mdp3_sbe_v1_13.par_value = {}

-- Size: Par Value
cme_globex_mdp3_sbe_v1_13.par_value.size = 8

-- Parse: Par Value
cme_globex_mdp3_sbe_v1_13.par_value.parse = TvbRange.le_int64

-- Display: Par Value
cme_globex_mdp3_sbe_v1_13.par_value.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Par Value: No Value"
  end

  return "Par Value: "..value
end

-- Translate: Par Value
cme_globex_mdp3_sbe_v1_13.par_value.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Par Value
cme_globex_mdp3_sbe_v1_13.par_value.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.par_value.size
  local range = buffer(offset, length)
  local raw = cme_globex_mdp3_sbe_v1_13.par_value.parse(range)
  local value = cme_globex_mdp3_sbe_v1_13.par_value.translate(raw)
  local display = cme_globex_mdp3_sbe_v1_13.par_value.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.par_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Party Role Clearing Org: Clearing organization

cme_globex_mdp3_sbe_v1_13.party_role_clearing_org = {}

-- Size: Party Role Clearing Org
cme_globex_mdp3_sbe_v1_13.party_role_clearing_org.size = 5

-- Display: Party Role Clearing Org
cme_globex_mdp3_sbe_v1_13.party_role_clearing_org.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Party Role Clearing Org: No Value"
  end

  return "Party Role Clearing Org: "..value
end

-- Dissect: Party Role Clearing Org
cme_globex_mdp3_sbe_v1_13.party_role_clearing_org.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.party_role_clearing_org.size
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

  local display = cme_globex_mdp3_sbe_v1_13.party_role_clearing_org.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.party_role_clearing_org, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Display Format: Number of decimals in fractional display price

cme_globex_mdp3_sbe_v1_13.price_display_format = {}

-- Size: Price Display Format
cme_globex_mdp3_sbe_v1_13.price_display_format.size = 1

-- Parse: Price Display Format
cme_globex_mdp3_sbe_v1_13.price_display_format.parse = TvbRange.uint

-- Display: Price Display Format
cme_globex_mdp3_sbe_v1_13.price_display_format.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Price Display Format: No Value"
  end

  return "Price Display Format: "..value
end

-- Dissect: Price Display Format
cme_globex_mdp3_sbe_v1_13.price_display_format.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.price_display_format.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.price_display_format.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.price_display_format.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.price_display_format, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Precision: Specifies price decimal precision for EBS instrument

cme_globex_mdp3_sbe_v1_13.price_precision = {}

-- Size: Price Precision
cme_globex_mdp3_sbe_v1_13.price_precision.size = 1

-- Parse: Price Precision
cme_globex_mdp3_sbe_v1_13.price_precision.parse = TvbRange.uint

-- Display: Price Precision
cme_globex_mdp3_sbe_v1_13.price_precision.display = function(value)
  return "Price Precision: "..value
end

-- Dissect: Price Precision
cme_globex_mdp3_sbe_v1_13.price_precision.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.price_precision.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.price_precision.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.price_precision.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.price_precision, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Quote Currency: Local (counter) currency

cme_globex_mdp3_sbe_v1_13.price_quote_currency = {}

-- Size: Price Quote Currency
cme_globex_mdp3_sbe_v1_13.price_quote_currency.size = 3

-- Display: Price Quote Currency
cme_globex_mdp3_sbe_v1_13.price_quote_currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Price Quote Currency: No Value"
  end

  return "Price Quote Currency: "..value
end

-- Dissect: Price Quote Currency
cme_globex_mdp3_sbe_v1_13.price_quote_currency.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.price_quote_currency.size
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

  local display = cme_globex_mdp3_sbe_v1_13.price_quote_currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.price_quote_currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Quote Method: Price quotation method

cme_globex_mdp3_sbe_v1_13.price_quote_method = {}

-- Size: Price Quote Method
cme_globex_mdp3_sbe_v1_13.price_quote_method.size = 5

-- Display: Price Quote Method
cme_globex_mdp3_sbe_v1_13.price_quote_method.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Price Quote Method: No Value"
  end

  return "Price Quote Method: "..value
end

-- Dissect: Price Quote Method
cme_globex_mdp3_sbe_v1_13.price_quote_method.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.price_quote_method.size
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

  local display = cme_globex_mdp3_sbe_v1_13.price_quote_method.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.price_quote_method, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Ratio: Used for price calculation in spread and leg pricing

cme_globex_mdp3_sbe_v1_13.price_ratio = {}

-- Size: Price Ratio
cme_globex_mdp3_sbe_v1_13.price_ratio.size = 8

-- Parse: Price Ratio
cme_globex_mdp3_sbe_v1_13.price_ratio.parse = TvbRange.le_int64

-- Display: Price Ratio
cme_globex_mdp3_sbe_v1_13.price_ratio.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Price Ratio: No Value"
  end

  return "Price Ratio: "..value
end

-- Translate: Price Ratio
cme_globex_mdp3_sbe_v1_13.price_ratio.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Price Ratio
cme_globex_mdp3_sbe_v1_13.price_ratio.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.price_ratio.size
  local range = buffer(offset, length)
  local raw = cme_globex_mdp3_sbe_v1_13.price_ratio.parse(range)
  local value = cme_globex_mdp3_sbe_v1_13.price_ratio.translate(raw)
  local display = cme_globex_mdp3_sbe_v1_13.price_ratio.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.price_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Put Or Call: Indicates whether an option instrument is a put or call

cme_globex_mdp3_sbe_v1_13.put_or_call = {}

-- Size: Put Or Call
cme_globex_mdp3_sbe_v1_13.put_or_call.size = 1

-- Parse: Put Or Call
cme_globex_mdp3_sbe_v1_13.put_or_call.parse = TvbRange.uint

-- Display: Put Or Call
cme_globex_mdp3_sbe_v1_13.put_or_call.labels = {
  [0] = "Put Or Call: Put (0)",
  [1] = "Put Or Call: Call (1)",
}

cme_globex_mdp3_sbe_v1_13.put_or_call.display = function(value)
  return cme_globex_mdp3_sbe_v1_13.put_or_call.labels[value] or "Put Or Call: Unknown("..value..")"
end

-- Dissect: Put Or Call
cme_globex_mdp3_sbe_v1_13.put_or_call.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.put_or_call.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.put_or_call.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.put_or_call.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.put_or_call, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Req Id: Quote Request ID defined by the exchange

cme_globex_mdp3_sbe_v1_13.quote_req_id = {}

-- Size: Quote Req Id
cme_globex_mdp3_sbe_v1_13.quote_req_id.size = 23

-- Display: Quote Req Id
cme_globex_mdp3_sbe_v1_13.quote_req_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Quote Req Id: No Value"
  end

  return "Quote Req Id: "..value
end

-- Dissect: Quote Req Id
cme_globex_mdp3_sbe_v1_13.quote_req_id.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.quote_req_id.size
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

  local display = cme_globex_mdp3_sbe_v1_13.quote_req_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.quote_req_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Type: Type of quote requested

cme_globex_mdp3_sbe_v1_13.quote_type = {}

-- Size: Quote Type
cme_globex_mdp3_sbe_v1_13.quote_type.size = 1

-- Parse: Quote Type
cme_globex_mdp3_sbe_v1_13.quote_type.parse = TvbRange.int

-- Display: Quote Type
cme_globex_mdp3_sbe_v1_13.quote_type.display = function(value)
  return "Quote Type: "..value
end

-- Dissect: Quote Type
cme_globex_mdp3_sbe_v1_13.quote_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.quote_type.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.quote_type.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.quote_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.quote_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Rate Source: Fixing Rate Source

cme_globex_mdp3_sbe_v1_13.rate_source = {}

-- Size: Rate Source
cme_globex_mdp3_sbe_v1_13.rate_source.size = 12

-- Display: Rate Source
cme_globex_mdp3_sbe_v1_13.rate_source.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Rate Source: No Value"
  end

  return "Rate Source: "..value
end

-- Dissect: Rate Source
cme_globex_mdp3_sbe_v1_13.rate_source.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.rate_source.size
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

  local display = cme_globex_mdp3_sbe_v1_13.rate_source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.rate_source, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reason: Reject reason details

cme_globex_mdp3_sbe_v1_13.reason = {}

-- Size: Reason
cme_globex_mdp3_sbe_v1_13.reason.size = 48

-- Display: Reason
cme_globex_mdp3_sbe_v1_13.reason.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Reason: No Value"
  end

  return "Reason: "..value
end

-- Dissect: Reason
cme_globex_mdp3_sbe_v1_13.reason.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.reason.size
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

  local display = cme_globex_mdp3_sbe_v1_13.reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Id: Reference to corresponding Price and Security ID, sequence of MD entry in the
-- message

cme_globex_mdp3_sbe_v1_13.reference_id = {}

-- Size: Reference Id
cme_globex_mdp3_sbe_v1_13.reference_id.size = 1

-- Parse: Reference Id
cme_globex_mdp3_sbe_v1_13.reference_id.parse = TvbRange.uint

-- Display: Reference Id
cme_globex_mdp3_sbe_v1_13.reference_id.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Reference Id: No Value"
  end

  return "Reference Id: "..value
end

-- Dissect: Reference Id
cme_globex_mdp3_sbe_v1_13.reference_id.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.reference_id.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.reference_id.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.reference_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.reference_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Related Instrument Guid

cme_globex_mdp3_sbe_v1_13.related_instrument_guid = {}

-- Size: Related Instrument Guid
cme_globex_mdp3_sbe_v1_13.related_instrument_guid.size = 8

-- Parse: Related Instrument Guid
cme_globex_mdp3_sbe_v1_13.related_instrument_guid.parse = TvbRange.le_uint64

-- Display: Related Instrument Guid
cme_globex_mdp3_sbe_v1_13.related_instrument_guid.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Related Instrument Guid: No Value"
  end

  return "Related Instrument Guid: "..value
end

-- Dissect: Related Instrument Guid
cme_globex_mdp3_sbe_v1_13.related_instrument_guid.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.related_instrument_guid.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.related_instrument_guid.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.related_instrument_guid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.related_instrument_guid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Related Security Id

cme_globex_mdp3_sbe_v1_13.related_security_id = {}

-- Size: Related Security Id
cme_globex_mdp3_sbe_v1_13.related_security_id.size = 4

-- Parse: Related Security Id
cme_globex_mdp3_sbe_v1_13.related_security_id.parse = TvbRange.le_int

-- Display: Related Security Id
cme_globex_mdp3_sbe_v1_13.related_security_id.display = function(value)
  return "Related Security Id: "..value
end

-- Dissect: Related Security Id
cme_globex_mdp3_sbe_v1_13.related_security_id.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.related_security_id.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.related_security_id.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.related_security_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.related_security_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Related Symbol: Related instrument Symbol

cme_globex_mdp3_sbe_v1_13.related_symbol = {}

-- Size: Related Symbol
cme_globex_mdp3_sbe_v1_13.related_symbol.size = 20

-- Display: Related Symbol
cme_globex_mdp3_sbe_v1_13.related_symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Related Symbol: No Value"
  end

  return "Related Symbol: "..value
end

-- Dissect: Related Symbol
cme_globex_mdp3_sbe_v1_13.related_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.related_symbol.size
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

  local display = cme_globex_mdp3_sbe_v1_13.related_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.related_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Repo Sub Type: Repo Sub Security Type

cme_globex_mdp3_sbe_v1_13.repo_sub_type = {}

-- Size: Repo Sub Type
cme_globex_mdp3_sbe_v1_13.repo_sub_type.size = 1

-- Parse: Repo Sub Type
cme_globex_mdp3_sbe_v1_13.repo_sub_type.parse = TvbRange.uint

-- Display: Repo Sub Type
cme_globex_mdp3_sbe_v1_13.repo_sub_type.labels = {
  [0] = "Repo Sub Type: Special (0)",
  [1] = "Repo Sub Type: Gc (1)",
  [2] = "Repo Sub Type: Gc For Dbv (2)",
}

cme_globex_mdp3_sbe_v1_13.repo_sub_type.display = function(value)
  return cme_globex_mdp3_sbe_v1_13.repo_sub_type.labels[value] or "Repo Sub Type: Unknown("..value..")"
end

-- Dissect: Repo Sub Type
cme_globex_mdp3_sbe_v1_13.repo_sub_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.repo_sub_type.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.repo_sub_type.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.repo_sub_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.repo_sub_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Request Timestamp: Time of request, recommended to use timestamp as number of nanoseconds since
-- Unix epoch

cme_globex_mdp3_sbe_v1_13.request_timestamp = {}

-- Size: Request Timestamp
cme_globex_mdp3_sbe_v1_13.request_timestamp.size = 8

-- Parse: Request Timestamp
cme_globex_mdp3_sbe_v1_13.request_timestamp.parse = TvbRange.le_uint64

-- Dissect: Request Timestamp
cme_globex_mdp3_sbe_v1_13.request_timestamp.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.request_timestamp.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.request_timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cme_globex_mdp3_sbe_v1_13.fields.request_timestamp
  if cme_globex_mdp3_sbe_v1_13.timestamp_format == 3 then field = omi_cme_globex_mdp3_sbe_v1_13.fields.request_timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Risk Set: Risk Set identifies the list of instruments sharing credit limits set up

cme_globex_mdp3_sbe_v1_13.risk_set = {}

-- Size: Risk Set
cme_globex_mdp3_sbe_v1_13.risk_set.size = 6

-- Display: Risk Set
cme_globex_mdp3_sbe_v1_13.risk_set.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Risk Set: No Value"
  end

  return "Risk Set: "..value
end

-- Dissect: Risk Set
cme_globex_mdp3_sbe_v1_13.risk_set.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.risk_set.size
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

  local display = cme_globex_mdp3_sbe_v1_13.risk_set.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.risk_set, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Rpt Seq: Sequence number of the last Market Data entry processed for the instrument

cme_globex_mdp3_sbe_v1_13.rpt_seq = {}

-- Size: Rpt Seq
cme_globex_mdp3_sbe_v1_13.rpt_seq.size = 4

-- Parse: Rpt Seq
cme_globex_mdp3_sbe_v1_13.rpt_seq.parse = TvbRange.le_uint

-- Display: Rpt Seq
cme_globex_mdp3_sbe_v1_13.rpt_seq.display = function(value)
  return "Rpt Seq: "..value
end

-- Dissect: Rpt Seq
cme_globex_mdp3_sbe_v1_13.rpt_seq.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.rpt_seq.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.rpt_seq.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.rpt_seq.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.rpt_seq, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Schema Id

cme_globex_mdp3_sbe_v1_13.schema_id = {}

-- Size: Schema Id
cme_globex_mdp3_sbe_v1_13.schema_id.size = 2

-- Parse: Schema Id
cme_globex_mdp3_sbe_v1_13.schema_id.parse = TvbRange.le_uint

-- Display: Schema Id
cme_globex_mdp3_sbe_v1_13.schema_id.labels = {
  [1] = "Schema Id: Mktdata (1)",
  [2] = "Schema Id: Mdpsessionmgmt (2)",
}

cme_globex_mdp3_sbe_v1_13.schema_id.display = function(value)
  return cme_globex_mdp3_sbe_v1_13.schema_id.labels[value] or "Schema Id: Unknown("..value..")"
end

-- Dissect: Schema Id
cme_globex_mdp3_sbe_v1_13.schema_id.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.schema_id.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.schema_id.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.schema_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.schema_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Secret Key Secure Id Expiration: This indicates in how many days the HMAC secret key will expire

cme_globex_mdp3_sbe_v1_13.secret_key_secure_id_expiration = {}

-- Size: Secret Key Secure Id Expiration
cme_globex_mdp3_sbe_v1_13.secret_key_secure_id_expiration.size = 2

-- Parse: Secret Key Secure Id Expiration
cme_globex_mdp3_sbe_v1_13.secret_key_secure_id_expiration.parse = TvbRange.le_uint

-- Display: Secret Key Secure Id Expiration
cme_globex_mdp3_sbe_v1_13.secret_key_secure_id_expiration.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Secret Key Secure Id Expiration: No Value"
  end

  return "Secret Key Secure Id Expiration: "..value
end

-- Dissect: Secret Key Secure Id Expiration
cme_globex_mdp3_sbe_v1_13.secret_key_secure_id_expiration.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.secret_key_secure_id_expiration.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.secret_key_secure_id_expiration.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.secret_key_secure_id_expiration.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.secret_key_secure_id_expiration, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Alt Id: Expanded instrument description. Will contain either ISIN or CUSIP

cme_globex_mdp3_sbe_v1_13.security_alt_id = {}

-- Size: Security Alt Id
cme_globex_mdp3_sbe_v1_13.security_alt_id.size = 12

-- Display: Security Alt Id
cme_globex_mdp3_sbe_v1_13.security_alt_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Alt Id: No Value"
  end

  return "Security Alt Id: "..value
end

-- Dissect: Security Alt Id
cme_globex_mdp3_sbe_v1_13.security_alt_id.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.security_alt_id.size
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

  local display = cme_globex_mdp3_sbe_v1_13.security_alt_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.security_alt_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Alt Id Source: Identifies class or source of the SecurityAltID (455) value

cme_globex_mdp3_sbe_v1_13.security_alt_id_source = {}

-- Size: Security Alt Id Source
cme_globex_mdp3_sbe_v1_13.security_alt_id_source.size = 1

-- Parse: Security Alt Id Source
cme_globex_mdp3_sbe_v1_13.security_alt_id_source.parse = TvbRange.uint

-- Display: Security Alt Id Source
cme_globex_mdp3_sbe_v1_13.security_alt_id_source.display = function(value)
  if value == 255 then
    return "Security Alt Id Source: No Value"
  end
  if value == 1 then
    return "Security Alt Id Source: Cusip (1)"
  end
  if value == 4 then
    return "Security Alt Id Source: Isin (4)"
  end

  return "Security Alt Id Source: Unknown("..value..")"
end

-- Dissect: Security Alt Id Source
cme_globex_mdp3_sbe_v1_13.security_alt_id_source.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.security_alt_id_source.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.security_alt_id_source.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.security_alt_id_source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.security_alt_id_source, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Exchange: Exchange used to identify a security

cme_globex_mdp3_sbe_v1_13.security_exchange = {}

-- Size: Security Exchange
cme_globex_mdp3_sbe_v1_13.security_exchange.size = 4

-- Display: Security Exchange
cme_globex_mdp3_sbe_v1_13.security_exchange.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Exchange: No Value"
  end

  return "Security Exchange: "..value
end

-- Dissect: Security Exchange
cme_globex_mdp3_sbe_v1_13.security_exchange.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.security_exchange.size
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

  local display = cme_globex_mdp3_sbe_v1_13.security_exchange.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.security_exchange, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Group

cme_globex_mdp3_sbe_v1_13.security_group = {}

-- Size: Security Group
cme_globex_mdp3_sbe_v1_13.security_group.size = 6

-- Display: Security Group
cme_globex_mdp3_sbe_v1_13.security_group.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Group: No Value"
  end

  return "Security Group: "..value
end

-- Dissect: Security Group
cme_globex_mdp3_sbe_v1_13.security_group.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.security_group.size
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

  local display = cme_globex_mdp3_sbe_v1_13.security_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.security_group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Id

cme_globex_mdp3_sbe_v1_13.security_id = {}

-- Size: Security Id
cme_globex_mdp3_sbe_v1_13.security_id.size = 4

-- Parse: Security Id
cme_globex_mdp3_sbe_v1_13.security_id.parse = TvbRange.le_int

-- Display: Security Id
cme_globex_mdp3_sbe_v1_13.security_id.display = function(value)
  return "Security Id: "..value
end

-- Dissect: Security Id
cme_globex_mdp3_sbe_v1_13.security_id.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.security_id.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.security_id.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.security_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.security_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Id Optional: If this tag is present, 35=f message is sent for the instrument

cme_globex_mdp3_sbe_v1_13.security_id_optional = {}

-- Size: Security Id Optional
cme_globex_mdp3_sbe_v1_13.security_id_optional.size = 4

-- Parse: Security Id Optional
cme_globex_mdp3_sbe_v1_13.security_id_optional.parse = TvbRange.le_int

-- Display: Security Id Optional
cme_globex_mdp3_sbe_v1_13.security_id_optional.display = function(value)
  -- Check if field has value
  if value == 2147483647 then
    return "Security Id Optional: No Value"
  end

  return "Security Id Optional: "..value
end

-- Dissect: Security Id Optional
cme_globex_mdp3_sbe_v1_13.security_id_optional.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.security_id_optional.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.security_id_optional.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.security_id_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.security_id_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Sub Type: Strategy type

cme_globex_mdp3_sbe_v1_13.security_sub_type = {}

-- Size: Security Sub Type
cme_globex_mdp3_sbe_v1_13.security_sub_type.size = 5

-- Display: Security Sub Type
cme_globex_mdp3_sbe_v1_13.security_sub_type.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Sub Type: No Value"
  end

  return "Security Sub Type: "..value
end

-- Dissect: Security Sub Type
cme_globex_mdp3_sbe_v1_13.security_sub_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.security_sub_type.size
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

  local display = cme_globex_mdp3_sbe_v1_13.security_sub_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.security_sub_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Trading Event: Identifies an additional event or a rule related to the status

cme_globex_mdp3_sbe_v1_13.security_trading_event = {}

-- Size: Security Trading Event
cme_globex_mdp3_sbe_v1_13.security_trading_event.size = 1

-- Parse: Security Trading Event
cme_globex_mdp3_sbe_v1_13.security_trading_event.parse = TvbRange.uint

-- Display: Security Trading Event
cme_globex_mdp3_sbe_v1_13.security_trading_event.labels = {
  [0] = "Security Trading Event: No Event (0)",
  [1] = "Security Trading Event: No Cancel (1)",
  [4] = "Security Trading Event: Reset Statistics (4)",
  [5] = "Security Trading Event: Implied Matching On (5)",
  [6] = "Security Trading Event: Implied Matching Off (6)",
  [7] = "Security Trading Event: End Of Workup (7)",
}

cme_globex_mdp3_sbe_v1_13.security_trading_event.display = function(value)
  return cme_globex_mdp3_sbe_v1_13.security_trading_event.labels[value] or "Security Trading Event: Unknown("..value..")"
end

-- Dissect: Security Trading Event
cme_globex_mdp3_sbe_v1_13.security_trading_event.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.security_trading_event.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.security_trading_event.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.security_trading_event.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.security_trading_event, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Trading Status: Identifies the trading status applicable to the instrument or Security
-- Group

cme_globex_mdp3_sbe_v1_13.security_trading_status = {}

-- Size: Security Trading Status
cme_globex_mdp3_sbe_v1_13.security_trading_status.size = 1

-- Parse: Security Trading Status
cme_globex_mdp3_sbe_v1_13.security_trading_status.parse = TvbRange.uint

-- Display: Security Trading Status
cme_globex_mdp3_sbe_v1_13.security_trading_status.display = function(value)
  if value == 255 then
    return "Security Trading Status: No Value"
  end
  if value == 2 then
    return "Security Trading Status: Trading Halt (2)"
  end
  if value == 4 then
    return "Security Trading Status: Close (4)"
  end
  if value == 15 then
    return "Security Trading Status: New Price Indication (15)"
  end
  if value == 17 then
    return "Security Trading Status: Ready To Trade (17)"
  end
  if value == 18 then
    return "Security Trading Status: Not Available For Trading (18)"
  end
  if value == 20 then
    return "Security Trading Status: Unknownor Invalid (20)"
  end
  if value == 21 then
    return "Security Trading Status: Pre Open (21)"
  end
  if value == 24 then
    return "Security Trading Status: Pre Cross (24)"
  end
  if value == 25 then
    return "Security Trading Status: Cross (25)"
  end
  if value == 26 then
    return "Security Trading Status: Post Close (26)"
  end
  if value == 103 then
    return "Security Trading Status: No Change (103)"
  end
  if value == 201 then
    return "Security Trading Status: Private Workup (201)"
  end
  if value == 202 then
    return "Security Trading Status: Public Workup (202)"
  end

  return "Security Trading Status: Unknown("..value..")"
end

-- Dissect: Security Trading Status
cme_globex_mdp3_sbe_v1_13.security_trading_status.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.security_trading_status.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.security_trading_status.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.security_trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.security_trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Type

cme_globex_mdp3_sbe_v1_13.security_type = {}

-- Size: Security Type
cme_globex_mdp3_sbe_v1_13.security_type.size = 6

-- Display: Security Type
cme_globex_mdp3_sbe_v1_13.security_type.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Type: No Value"
  end

  return "Security Type: "..value
end

-- Dissect: Security Type
cme_globex_mdp3_sbe_v1_13.security_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.security_type.size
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

  local display = cme_globex_mdp3_sbe_v1_13.security_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.security_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Update Action: Last Security update action on Incremental feed, 'D' or 'M' is used when
-- a mid-week deletion or modification (i.e. extension) occurs

cme_globex_mdp3_sbe_v1_13.security_update_action = {}

-- Size: Security Update Action
cme_globex_mdp3_sbe_v1_13.security_update_action.size = 1

-- Display: Security Update Action
cme_globex_mdp3_sbe_v1_13.security_update_action.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Security Update Action: No Value"
  end

  if value == "A" then
    return "Security Update Action: Add (A)"
  end
  if value == "D" then
    return "Security Update Action: Delete (D)"
  end
  if value == "M" then
    return "Security Update Action: Modify (M)"
  end

  return "Security Update Action: Unknown("..value..")"
end

-- Dissect: Security Update Action
cme_globex_mdp3_sbe_v1_13.security_update_action.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.security_update_action.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cme_globex_mdp3_sbe_v1_13.security_update_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.security_update_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sending Time: Packet Sending Time

cme_globex_mdp3_sbe_v1_13.sending_time = {}

-- Size: Sending Time
cme_globex_mdp3_sbe_v1_13.sending_time.size = 8

-- Parse: Sending Time
cme_globex_mdp3_sbe_v1_13.sending_time.parse = TvbRange.le_uint64

-- Dissect: Sending Time
cme_globex_mdp3_sbe_v1_13.sending_time.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.sending_time.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.sending_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cme_globex_mdp3_sbe_v1_13.fields.sending_time
  if cme_globex_mdp3_sbe_v1_13.timestamp_format == 3 then field = omi_cme_globex_mdp3_sbe_v1_13.fields.sending_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Session: Session ID

cme_globex_mdp3_sbe_v1_13.session = {}

-- Size: Session
cme_globex_mdp3_sbe_v1_13.session.size = 5

-- Display: Session
cme_globex_mdp3_sbe_v1_13.session.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Session: No Value"
  end

  return "Session: "..value
end

-- Dissect: Session
cme_globex_mdp3_sbe_v1_13.session.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.session.size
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

  local display = cme_globex_mdp3_sbe_v1_13.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Text: Reject reason details

cme_globex_mdp3_sbe_v1_13.session_text = {}

-- Size: Session Text
cme_globex_mdp3_sbe_v1_13.session_text.size = 100

-- Display: Session Text
cme_globex_mdp3_sbe_v1_13.session_text.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Session Text: No Value"
  end

  return "Session Text: "..value
end

-- Dissect: Session Text
cme_globex_mdp3_sbe_v1_13.session_text.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.session_text.size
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

  local display = cme_globex_mdp3_sbe_v1_13.session_text.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.session_text, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settl Currency: Identifies currency used for settlement, if different from trading currency

cme_globex_mdp3_sbe_v1_13.settl_currency = {}

-- Size: Settl Currency
cme_globex_mdp3_sbe_v1_13.settl_currency.size = 3

-- Display: Settl Currency
cme_globex_mdp3_sbe_v1_13.settl_currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Settl Currency: No Value"
  end

  return "Settl Currency: "..value
end

-- Dissect: Settl Currency
cme_globex_mdp3_sbe_v1_13.settl_currency.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.settl_currency.size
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

  local display = cme_globex_mdp3_sbe_v1_13.settl_currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.settl_currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settl Date: Settle (Value) Date corresponding to Trade Date

cme_globex_mdp3_sbe_v1_13.settl_date = {}

-- Size: Settl Date
cme_globex_mdp3_sbe_v1_13.settl_date.size = 2

-- Parse: Settl Date
cme_globex_mdp3_sbe_v1_13.settl_date.parse = TvbRange.le_uint

-- Display: Settl Date
cme_globex_mdp3_sbe_v1_13.settl_date.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Settl Date: No Value"
  end

  return string.format("Settl Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Settl Date
cme_globex_mdp3_sbe_v1_13.settl_date.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.settl_date.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.settl_date.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.settl_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.settl_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settl Type: For SPOTs will contain 0. For Fixed date NDFs will contain the value 'B'. For the
-- standard NDFs tenors expressed using Dx, Mx, Wx, and Yx values, where 'x' does not denote
-- business days, but calendar days

cme_globex_mdp3_sbe_v1_13.settl_type = {}

-- Size: Settl Type
cme_globex_mdp3_sbe_v1_13.settl_type.size = 3

-- Display: Settl Type
cme_globex_mdp3_sbe_v1_13.settl_type.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Settl Type: No Value"
  end

  return "Settl Type: "..value
end

-- Dissect: Settl Type
cme_globex_mdp3_sbe_v1_13.settl_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.settl_type.size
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

  local display = cme_globex_mdp3_sbe_v1_13.settl_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.settl_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Locale: Settlement Locale. Optionally used to differentiate settlement location

cme_globex_mdp3_sbe_v1_13.settlement_locale = {}

-- Size: Settlement Locale
cme_globex_mdp3_sbe_v1_13.settlement_locale.size = 8

-- Display: Settlement Locale
cme_globex_mdp3_sbe_v1_13.settlement_locale.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Settlement Locale: No Value"
  end

  return "Settlement Locale: "..value
end

-- Dissect: Settlement Locale
cme_globex_mdp3_sbe_v1_13.settlement_locale.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.settlement_locale.size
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

  local display = cme_globex_mdp3_sbe_v1_13.settlement_locale.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.settlement_locale, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: Side of order

cme_globex_mdp3_sbe_v1_13.side = {}

-- Size: Side
cme_globex_mdp3_sbe_v1_13.side.size = 1

-- Parse: Side
cme_globex_mdp3_sbe_v1_13.side.parse = TvbRange.uint

-- Display: Side
cme_globex_mdp3_sbe_v1_13.side.labels = {
  [1] = "Side: Buy (1)",
  [2] = "Side: Sell (2)",
}

cme_globex_mdp3_sbe_v1_13.side.display = function(value)
  return cme_globex_mdp3_sbe_v1_13.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
cme_globex_mdp3_sbe_v1_13.side.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.side.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.side.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side Optional: Side requested

cme_globex_mdp3_sbe_v1_13.side_optional = {}

-- Size: Side Optional
cme_globex_mdp3_sbe_v1_13.side_optional.size = 1

-- Parse: Side Optional
cme_globex_mdp3_sbe_v1_13.side_optional.parse = TvbRange.int

-- Display: Side Optional
cme_globex_mdp3_sbe_v1_13.side_optional.display = function(value)
  -- Check if field has value
  if value == 127 then
    return "Side Optional: No Value"
  end

  return "Side Optional: "..value
end

-- Dissect: Side Optional
cme_globex_mdp3_sbe_v1_13.side_optional.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.side_optional.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.side_optional.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.side_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.side_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Start Date: Start date of a financing deal, i.e. the date the buyer pays the seller cash and
-- takes control of the collateral

cme_globex_mdp3_sbe_v1_13.start_date = {}

-- Size: Start Date
cme_globex_mdp3_sbe_v1_13.start_date.size = 2

-- Parse: Start Date
cme_globex_mdp3_sbe_v1_13.start_date.parse = TvbRange.le_uint

-- Display: Start Date
cme_globex_mdp3_sbe_v1_13.start_date.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Start Date: No Value"
  end

  return string.format("Start Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Start Date
cme_globex_mdp3_sbe_v1_13.start_date.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.start_date.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.start_date.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.start_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.start_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Currency: Currency in which the StrikePrice is denominated

cme_globex_mdp3_sbe_v1_13.strike_currency = {}

-- Size: Strike Currency
cme_globex_mdp3_sbe_v1_13.strike_currency.size = 3

-- Display: Strike Currency
cme_globex_mdp3_sbe_v1_13.strike_currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Strike Currency: No Value"
  end

  return "Strike Currency: "..value
end

-- Dissect: Strike Currency
cme_globex_mdp3_sbe_v1_13.strike_currency.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.strike_currency.size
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

  local display = cme_globex_mdp3_sbe_v1_13.strike_currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.strike_currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price: Strike Price for an option instrument

cme_globex_mdp3_sbe_v1_13.strike_price = {}

-- Size: Strike Price
cme_globex_mdp3_sbe_v1_13.strike_price.size = 8

-- Parse: Strike Price
cme_globex_mdp3_sbe_v1_13.strike_price.parse = TvbRange.le_int64

-- Display: Strike Price
cme_globex_mdp3_sbe_v1_13.strike_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Strike Price: No Value"
  end

  return "Strike Price: "..value
end

-- Translate: Strike Price
cme_globex_mdp3_sbe_v1_13.strike_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Strike Price
cme_globex_mdp3_sbe_v1_13.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.strike_price.size
  local range = buffer(offset, length)
  local raw = cme_globex_mdp3_sbe_v1_13.strike_price.parse(range)
  local value = cme_globex_mdp3_sbe_v1_13.strike_price.translate(raw)
  local display = cme_globex_mdp3_sbe_v1_13.strike_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sub Fraction: Price Denominator of Sub Fraction

cme_globex_mdp3_sbe_v1_13.sub_fraction = {}

-- Size: Sub Fraction
cme_globex_mdp3_sbe_v1_13.sub_fraction.size = 1

-- Parse: Sub Fraction
cme_globex_mdp3_sbe_v1_13.sub_fraction.parse = TvbRange.uint

-- Display: Sub Fraction
cme_globex_mdp3_sbe_v1_13.sub_fraction.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Sub Fraction: No Value"
  end

  return "Sub Fraction: "..value
end

-- Dissect: Sub Fraction
cme_globex_mdp3_sbe_v1_13.sub_fraction.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.sub_fraction.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.sub_fraction.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.sub_fraction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.sub_fraction, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Subscription Req Type: Subscription Request Type indicates to the type of response expected

cme_globex_mdp3_sbe_v1_13.subscription_req_type = {}

-- Size: Subscription Req Type
cme_globex_mdp3_sbe_v1_13.subscription_req_type.size = 1

-- Parse: Subscription Req Type
cme_globex_mdp3_sbe_v1_13.subscription_req_type.parse = TvbRange.uint

-- Display: Subscription Req Type
cme_globex_mdp3_sbe_v1_13.subscription_req_type.labels = {
  [0] = "Subscription Req Type: Snapshot (0)",
  [1] = "Subscription Req Type: Snapshot And Updates (1)",
  [2] = "Subscription Req Type: Unsubscribe (2)",
}

cme_globex_mdp3_sbe_v1_13.subscription_req_type.display = function(value)
  return cme_globex_mdp3_sbe_v1_13.subscription_req_type.labels[value] or "Subscription Req Type: Unknown("..value..")"
end

-- Dissect: Subscription Req Type
cme_globex_mdp3_sbe_v1_13.subscription_req_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.subscription_req_type.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.subscription_req_type.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.subscription_req_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.subscription_req_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Instrument Name or Symbol

cme_globex_mdp3_sbe_v1_13.symbol = {}

-- Size: Symbol
cme_globex_mdp3_sbe_v1_13.symbol.size = 20

-- Display: Symbol
cme_globex_mdp3_sbe_v1_13.symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol: No Value"
  end

  return "Symbol: "..value
end

-- Dissect: Symbol
cme_globex_mdp3_sbe_v1_13.symbol.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.symbol.size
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

  local display = cme_globex_mdp3_sbe_v1_13.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tcp Sending Time: Packet Sending Time, nanoseconds since the Unix epoch

cme_globex_mdp3_sbe_v1_13.tcp_sending_time = {}

-- Size: Tcp Sending Time
cme_globex_mdp3_sbe_v1_13.tcp_sending_time.size = 8

-- Parse: Tcp Sending Time
cme_globex_mdp3_sbe_v1_13.tcp_sending_time.parse = TvbRange.le_uint64

-- Dissect: Tcp Sending Time
cme_globex_mdp3_sbe_v1_13.tcp_sending_time.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.tcp_sending_time.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.tcp_sending_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cme_globex_mdp3_sbe_v1_13.fields.tcp_sending_time
  if cme_globex_mdp3_sbe_v1_13.timestamp_format == 3 then field = omi_cme_globex_mdp3_sbe_v1_13.fields.tcp_sending_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Template Id

cme_globex_mdp3_sbe_v1_13.template_id = {}

-- Size: Template Id
cme_globex_mdp3_sbe_v1_13.template_id.size = 2

-- Parse: Template Id
cme_globex_mdp3_sbe_v1_13.template_id.parse = TvbRange.le_uint

-- Display: Template Id
cme_globex_mdp3_sbe_v1_13.template_id.labels = {
  [4] = "Template Id: Channel Reset (4)",
  [12] = "Template Id: Admin Heartbeat (12)",
  [15] = "Template Id: Admin Login (15)",
  [16] = "Template Id: Admin Logout (16)",
  [30] = "Template Id: Security Status (30)",
  [37] = "Template Id: Md Incremental Refresh Volume (37)",
  [39] = "Template Id: Quote Request (39)",
  [46] = "Template Id: Md Incremental Refresh Book (46)",
  [47] = "Template Id: Md Incremental Refresh Order Book (47)",
  [48] = "Template Id: Md Incremental Refresh Trade Summary (48)",
  [49] = "Template Id: Md Incremental Refresh Daily Statistics (49)",
  [50] = "Template Id: Md Incremental Refresh Limits Banding (50)",
  [51] = "Template Id: Md Incremental Refresh Session Statistics (51)",
  [52] = "Template Id: Snapshot Full Refresh (52)",
  [53] = "Template Id: Snapshot Full Refresh Order Book (53)",
  [54] = "Template Id: Md Instrument Definition Future (54)",
  [55] = "Template Id: Md Instrument Definition Option (55)",
  [56] = "Template Id: Md Instrument Definition Spread (56)",
  [57] = "Template Id: Md Instrument Definition Fixed Income (57)",
  [58] = "Template Id: Md Instrument Definition Repo (58)",
  [59] = "Template Id: Snapshot Refresh Top Orders (59)",
  [60] = "Template Id: Security Status Workup (60)",
  [61] = "Template Id: Snapshot Full Refresh Tcp (61)",
  [62] = "Template Id: Collateral Market Value (62)",
  [63] = "Template Id: Md Instrument Definition Fx (63)",
  [64] = "Template Id: Md Incremental Refresh Book Long Qty (64)",
  [65] = "Template Id: Md Incremental Refresh Trade Summary Long Qty (65)",
  [66] = "Template Id: Md Incremental Refresh Volume Long Qty (66)",
  [67] = "Template Id: Md Incremental Refresh Session Statistics Long Qty (67)",
  [68] = "Template Id: Snapshot Full Refresh Tcp Long Qty (68)",
  [69] = "Template Id: Snapshot Full Refresh Long Qty (69)",
  [200] = "Template Id: Negotiate (200)",
  [201] = "Template Id: Negotiation Reject (201)",
  [202] = "Template Id: Negotiation Response (202)",
  [203] = "Template Id: Terminate (203)",
  [205] = "Template Id: Market Data Request (205)",
  [206] = "Template Id: Request Ack (206)",
  [207] = "Template Id: Request Reject (207)",
  [208] = "Template Id: Security List Request (208)",
  [209] = "Template Id: Security Status Request (209)",
  [210] = "Template Id: Subscriber Heartbeat (210)",
}

cme_globex_mdp3_sbe_v1_13.template_id.display = function(value)
  return cme_globex_mdp3_sbe_v1_13.template_id.labels[value] or "Template Id: Unknown("..value..")"
end

-- Dissect: Template Id
cme_globex_mdp3_sbe_v1_13.template_id.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.template_id.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.template_id.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.template_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.template_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Term Code: Full Repo Term Code

cme_globex_mdp3_sbe_v1_13.term_code = {}

-- Size: Term Code
cme_globex_mdp3_sbe_v1_13.term_code.size = 20

-- Display: Term Code
cme_globex_mdp3_sbe_v1_13.term_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Term Code: No Value"
  end

  return "Term Code: "..value
end

-- Dissect: Term Code
cme_globex_mdp3_sbe_v1_13.term_code.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.term_code.size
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

  local display = cme_globex_mdp3_sbe_v1_13.term_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.term_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Termination Type: For Repos the timing or method for terminating the agreement. Term code

cme_globex_mdp3_sbe_v1_13.termination_type = {}

-- Size: Termination Type
cme_globex_mdp3_sbe_v1_13.termination_type.size = 8

-- Display: Termination Type
cme_globex_mdp3_sbe_v1_13.termination_type.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Termination Type: No Value"
  end

  return "Termination Type: "..value
end

-- Dissect: Termination Type
cme_globex_mdp3_sbe_v1_13.termination_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.termination_type.size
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

  local display = cme_globex_mdp3_sbe_v1_13.termination_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.termination_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tick Rule: VTT code referencing variable tick table

cme_globex_mdp3_sbe_v1_13.tick_rule = {}

-- Size: Tick Rule
cme_globex_mdp3_sbe_v1_13.tick_rule.size = 1

-- Parse: Tick Rule
cme_globex_mdp3_sbe_v1_13.tick_rule.parse = TvbRange.int

-- Display: Tick Rule
cme_globex_mdp3_sbe_v1_13.tick_rule.display = function(value)
  -- Check if field has value
  if value == 127 then
    return "Tick Rule: No Value"
  end

  return "Tick Rule: "..value
end

-- Dissect: Tick Rule
cme_globex_mdp3_sbe_v1_13.tick_rule.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.tick_rule.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.tick_rule.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.tick_rule.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.tick_rule, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tot Num Reports: Total number of messages replayed in the loop

cme_globex_mdp3_sbe_v1_13.tot_num_reports = {}

-- Size: Tot Num Reports
cme_globex_mdp3_sbe_v1_13.tot_num_reports.size = 4

-- Parse: Tot Num Reports
cme_globex_mdp3_sbe_v1_13.tot_num_reports.parse = TvbRange.le_uint

-- Display: Tot Num Reports
cme_globex_mdp3_sbe_v1_13.tot_num_reports.display = function(value)
  return "Tot Num Reports: "..value
end

-- Dissect: Tot Num Reports
cme_globex_mdp3_sbe_v1_13.tot_num_reports.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.tot_num_reports.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.tot_num_reports.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.tot_num_reports.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.tot_num_reports, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tot Num Reports Optional: Total number of instruments in the Replay loop. Used on Replay Feed
-- only

cme_globex_mdp3_sbe_v1_13.tot_num_reports_optional = {}

-- Size: Tot Num Reports Optional
cme_globex_mdp3_sbe_v1_13.tot_num_reports_optional.size = 4

-- Parse: Tot Num Reports Optional
cme_globex_mdp3_sbe_v1_13.tot_num_reports_optional.parse = TvbRange.le_uint

-- Display: Tot Num Reports Optional
cme_globex_mdp3_sbe_v1_13.tot_num_reports_optional.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Tot Num Reports Optional: No Value"
  end

  return "Tot Num Reports Optional: "..value
end

-- Dissect: Tot Num Reports Optional
cme_globex_mdp3_sbe_v1_13.tot_num_reports_optional.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.tot_num_reports_optional.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.tot_num_reports_optional.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.tot_num_reports_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.tot_num_reports_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Date: Trade Session Date

cme_globex_mdp3_sbe_v1_13.trade_date = {}

-- Size: Trade Date
cme_globex_mdp3_sbe_v1_13.trade_date.size = 2

-- Parse: Trade Date
cme_globex_mdp3_sbe_v1_13.trade_date.parse = TvbRange.le_uint

-- Display: Trade Date
cme_globex_mdp3_sbe_v1_13.trade_date.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Trade Date: No Value"
  end

  return string.format("Trade Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Trade Date
cme_globex_mdp3_sbe_v1_13.trade_date.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.trade_date.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.trade_date.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.trade_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.trade_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Link Id: Contains the workup ID; unique per instrument per day

cme_globex_mdp3_sbe_v1_13.trade_link_id = {}

-- Size: Trade Link Id
cme_globex_mdp3_sbe_v1_13.trade_link_id.size = 4

-- Parse: Trade Link Id
cme_globex_mdp3_sbe_v1_13.trade_link_id.parse = TvbRange.le_uint

-- Display: Trade Link Id
cme_globex_mdp3_sbe_v1_13.trade_link_id.display = function(value)
  return "Trade Link Id: "..value
end

-- Dissect: Trade Link Id
cme_globex_mdp3_sbe_v1_13.trade_link_id.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.trade_link_id.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.trade_link_id.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.trade_link_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.trade_link_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tradeable Size: Tradeable qty

cme_globex_mdp3_sbe_v1_13.tradeable_size = {}

-- Size: Tradeable Size
cme_globex_mdp3_sbe_v1_13.tradeable_size.size = 4

-- Parse: Tradeable Size
cme_globex_mdp3_sbe_v1_13.tradeable_size.parse = TvbRange.le_int

-- Display: Tradeable Size
cme_globex_mdp3_sbe_v1_13.tradeable_size.display = function(value)
  -- Check if field has value
  if value == 2147483647 then
    return "Tradeable Size: No Value"
  end

  return "Tradeable Size: "..value
end

-- Dissect: Tradeable Size
cme_globex_mdp3_sbe_v1_13.tradeable_size.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.tradeable_size.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.tradeable_size.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.tradeable_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.tradeable_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Reference Date: Indicates session date corresponding to the settlement price in tag
-- 1150-TradingReferencePrice

cme_globex_mdp3_sbe_v1_13.trading_reference_date = {}

-- Size: Trading Reference Date
cme_globex_mdp3_sbe_v1_13.trading_reference_date.size = 2

-- Parse: Trading Reference Date
cme_globex_mdp3_sbe_v1_13.trading_reference_date.parse = TvbRange.le_uint

-- Display: Trading Reference Date
cme_globex_mdp3_sbe_v1_13.trading_reference_date.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Trading Reference Date: No Value"
  end

  return string.format("Trading Reference Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Trading Reference Date
cme_globex_mdp3_sbe_v1_13.trading_reference_date.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.trading_reference_date.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.trading_reference_date.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.trading_reference_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.trading_reference_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Reference Price: Reference price for prelisted instruments or the last calculated
-- Settlement whether it be Theoretical, Preliminary or a Final Settle of the session.

cme_globex_mdp3_sbe_v1_13.trading_reference_price = {}

-- Size: Trading Reference Price
cme_globex_mdp3_sbe_v1_13.trading_reference_price.size = 8

-- Parse: Trading Reference Price
cme_globex_mdp3_sbe_v1_13.trading_reference_price.parse = TvbRange.le_int64

-- Display: Trading Reference Price
cme_globex_mdp3_sbe_v1_13.trading_reference_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Trading Reference Price: No Value"
  end

  return "Trading Reference Price: "..value
end

-- Translate: Trading Reference Price
cme_globex_mdp3_sbe_v1_13.trading_reference_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Trading Reference Price
cme_globex_mdp3_sbe_v1_13.trading_reference_price.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.trading_reference_price.size
  local range = buffer(offset, length)
  local raw = cme_globex_mdp3_sbe_v1_13.trading_reference_price.parse(range)
  local value = cme_globex_mdp3_sbe_v1_13.trading_reference_price.translate(raw)
  local display = cme_globex_mdp3_sbe_v1_13.trading_reference_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.trading_reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transact Time: Start of event processing time in number of nanoseconds since Unix epoch

cme_globex_mdp3_sbe_v1_13.transact_time = {}

-- Size: Transact Time
cme_globex_mdp3_sbe_v1_13.transact_time.size = 8

-- Parse: Transact Time
cme_globex_mdp3_sbe_v1_13.transact_time.parse = TvbRange.le_uint64

-- Dissect: Transact Time
cme_globex_mdp3_sbe_v1_13.transact_time.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.transact_time.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.transact_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cme_globex_mdp3_sbe_v1_13.fields.transact_time
  if cme_globex_mdp3_sbe_v1_13.timestamp_format == 3 then field = omi_cme_globex_mdp3_sbe_v1_13.fields.transact_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Country Of Issue: Underlying Security's CountryOfIssue. See CountryOfIssue (470) field
-- for description

cme_globex_mdp3_sbe_v1_13.underlying_country_of_issue = {}

-- Size: Underlying Country Of Issue
cme_globex_mdp3_sbe_v1_13.underlying_country_of_issue.size = 2

-- Display: Underlying Country Of Issue
cme_globex_mdp3_sbe_v1_13.underlying_country_of_issue.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying Country Of Issue: No Value"
  end

  return "Underlying Country Of Issue: "..value
end

-- Dissect: Underlying Country Of Issue
cme_globex_mdp3_sbe_v1_13.underlying_country_of_issue.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.underlying_country_of_issue.size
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

  local display = cme_globex_mdp3_sbe_v1_13.underlying_country_of_issue.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.underlying_country_of_issue, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Financial Instrument Full Name: Long Name of the Underlying Instrument. For the
-- instruments listed on Globex this value will be the same as of that contained in Security
-- Definition Tag 2714-FinancialInstrumentFullName

cme_globex_mdp3_sbe_v1_13.underlying_financial_instrument_full_name = {}

-- Size: Underlying Financial Instrument Full Name
cme_globex_mdp3_sbe_v1_13.underlying_financial_instrument_full_name.size = 35

-- Display: Underlying Financial Instrument Full Name
cme_globex_mdp3_sbe_v1_13.underlying_financial_instrument_full_name.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying Financial Instrument Full Name: No Value"
  end

  return "Underlying Financial Instrument Full Name: "..value
end

-- Dissect: Underlying Financial Instrument Full Name
cme_globex_mdp3_sbe_v1_13.underlying_financial_instrument_full_name.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.underlying_financial_instrument_full_name.size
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

  local display = cme_globex_mdp3_sbe_v1_13.underlying_financial_instrument_full_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.underlying_financial_instrument_full_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Instrument Guid: Underlying Instrument GUID. Collateral security identifier in REF
-- Data API services

cme_globex_mdp3_sbe_v1_13.underlying_instrument_guid = {}

-- Size: Underlying Instrument Guid
cme_globex_mdp3_sbe_v1_13.underlying_instrument_guid.size = 8

-- Parse: Underlying Instrument Guid
cme_globex_mdp3_sbe_v1_13.underlying_instrument_guid.parse = TvbRange.le_uint64

-- Display: Underlying Instrument Guid
cme_globex_mdp3_sbe_v1_13.underlying_instrument_guid.display = function(value)
  return "Underlying Instrument Guid: "..value
end

-- Dissect: Underlying Instrument Guid
cme_globex_mdp3_sbe_v1_13.underlying_instrument_guid.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.underlying_instrument_guid.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.underlying_instrument_guid.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.underlying_instrument_guid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.underlying_instrument_guid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Instrument Guid Optional: Underlying GUID. For Repo specials populated with individual
-- instrument GUID of the underlying security

cme_globex_mdp3_sbe_v1_13.underlying_instrument_guid_optional = {}

-- Size: Underlying Instrument Guid Optional
cme_globex_mdp3_sbe_v1_13.underlying_instrument_guid_optional.size = 8

-- Parse: Underlying Instrument Guid Optional
cme_globex_mdp3_sbe_v1_13.underlying_instrument_guid_optional.parse = TvbRange.le_uint64

-- Display: Underlying Instrument Guid Optional
cme_globex_mdp3_sbe_v1_13.underlying_instrument_guid_optional.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Underlying Instrument Guid Optional: No Value"
  end

  return "Underlying Instrument Guid Optional: "..value
end

-- Dissect: Underlying Instrument Guid Optional
cme_globex_mdp3_sbe_v1_13.underlying_instrument_guid_optional.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.underlying_instrument_guid_optional.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.underlying_instrument_guid_optional.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.underlying_instrument_guid_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.underlying_instrument_guid_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Issuer: Underlying Security's Issuer. See Tag 106-Issuer field for description

cme_globex_mdp3_sbe_v1_13.underlying_issuer = {}

-- Size: Underlying Issuer
cme_globex_mdp3_sbe_v1_13.underlying_issuer.size = 25

-- Display: Underlying Issuer
cme_globex_mdp3_sbe_v1_13.underlying_issuer.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying Issuer: No Value"
  end

  return "Underlying Issuer: "..value
end

-- Dissect: Underlying Issuer
cme_globex_mdp3_sbe_v1_13.underlying_issuer.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.underlying_issuer.size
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

  local display = cme_globex_mdp3_sbe_v1_13.underlying_issuer.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.underlying_issuer, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Maturity Date: Underlying Security's Maturity Date. Will be populated with Maturity
-- Date of the underlying security instrument for Repo Specials only

cme_globex_mdp3_sbe_v1_13.underlying_maturity_date = {}

-- Size: Underlying Maturity Date
cme_globex_mdp3_sbe_v1_13.underlying_maturity_date.size = 2

-- Parse: Underlying Maturity Date
cme_globex_mdp3_sbe_v1_13.underlying_maturity_date.parse = TvbRange.le_uint

-- Display: Underlying Maturity Date
cme_globex_mdp3_sbe_v1_13.underlying_maturity_date.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Underlying Maturity Date: No Value"
  end

  return string.format("Underlying Maturity Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Underlying Maturity Date
cme_globex_mdp3_sbe_v1_13.underlying_maturity_date.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.underlying_maturity_date.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.underlying_maturity_date.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.underlying_maturity_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.underlying_maturity_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Max Life Time: Max life time of the underlying instruments qualifying for the GC
-- basket in number of year. Will contain null value for Repo specials

cme_globex_mdp3_sbe_v1_13.underlying_max_life_time = {}

-- Size: Underlying Max Life Time
cme_globex_mdp3_sbe_v1_13.underlying_max_life_time.size = 1

-- Parse: Underlying Max Life Time
cme_globex_mdp3_sbe_v1_13.underlying_max_life_time.parse = TvbRange.uint

-- Display: Underlying Max Life Time
cme_globex_mdp3_sbe_v1_13.underlying_max_life_time.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Underlying Max Life Time: No Value"
  end

  return "Underlying Max Life Time: "..value
end

-- Dissect: Underlying Max Life Time
cme_globex_mdp3_sbe_v1_13.underlying_max_life_time.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.underlying_max_life_time.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.underlying_max_life_time.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.underlying_max_life_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.underlying_max_life_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Min Days To Maturity: Minimum days to maturity remaining of the underlying instruments
-- to qualify for GC basket. Will contain null value for Repo specials

cme_globex_mdp3_sbe_v1_13.underlying_min_days_to_maturity = {}

-- Size: Underlying Min Days To Maturity
cme_globex_mdp3_sbe_v1_13.underlying_min_days_to_maturity.size = 2

-- Parse: Underlying Min Days To Maturity
cme_globex_mdp3_sbe_v1_13.underlying_min_days_to_maturity.parse = TvbRange.le_uint

-- Display: Underlying Min Days To Maturity
cme_globex_mdp3_sbe_v1_13.underlying_min_days_to_maturity.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Underlying Min Days To Maturity: No Value"
  end

  return "Underlying Min Days To Maturity: "..value
end

-- Dissect: Underlying Min Days To Maturity
cme_globex_mdp3_sbe_v1_13.underlying_min_days_to_maturity.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.underlying_min_days_to_maturity.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.underlying_min_days_to_maturity.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.underlying_min_days_to_maturity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.underlying_min_days_to_maturity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Product: Product complex

cme_globex_mdp3_sbe_v1_13.underlying_product = {}

-- Size: Underlying Product
cme_globex_mdp3_sbe_v1_13.underlying_product.size = 1

-- Parse: Underlying Product
cme_globex_mdp3_sbe_v1_13.underlying_product.parse = TvbRange.uint

-- Display: Underlying Product
cme_globex_mdp3_sbe_v1_13.underlying_product.display = function(value)
  return "Underlying Product: "..value
end

-- Dissect: Underlying Product
cme_globex_mdp3_sbe_v1_13.underlying_product.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.underlying_product.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.underlying_product.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.underlying_product.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.underlying_product, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Product Optional: Product complex

cme_globex_mdp3_sbe_v1_13.underlying_product_optional = {}

-- Size: Underlying Product Optional
cme_globex_mdp3_sbe_v1_13.underlying_product_optional.size = 1

-- Parse: Underlying Product Optional
cme_globex_mdp3_sbe_v1_13.underlying_product_optional.parse = TvbRange.uint

-- Display: Underlying Product Optional
cme_globex_mdp3_sbe_v1_13.underlying_product_optional.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Underlying Product Optional: No Value"
  end

  return "Underlying Product Optional: "..value
end

-- Dissect: Underlying Product Optional
cme_globex_mdp3_sbe_v1_13.underlying_product_optional.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.underlying_product_optional.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.underlying_product_optional.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.underlying_product_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.underlying_product_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Security Alt Id: Underlying Alternate Security identifier value as qualified by Tag
-- 305-UnderlyingSecuityAltIDSource (e.g. CUSIP, ISIN, etc). For Repo special will contain
-- underlying CUSIP or ISIN. For GC Repo may contain a synthetic CUSIP or ISIN representing a basket

cme_globex_mdp3_sbe_v1_13.underlying_security_alt_id = {}

-- Size: Underlying Security Alt Id
cme_globex_mdp3_sbe_v1_13.underlying_security_alt_id.size = 12

-- Display: Underlying Security Alt Id
cme_globex_mdp3_sbe_v1_13.underlying_security_alt_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying Security Alt Id: No Value"
  end

  return "Underlying Security Alt Id: "..value
end

-- Dissect: Underlying Security Alt Id
cme_globex_mdp3_sbe_v1_13.underlying_security_alt_id.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.underlying_security_alt_id.size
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

  local display = cme_globex_mdp3_sbe_v1_13.underlying_security_alt_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.underlying_security_alt_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Security Alt Id Source: Identifies class or source of the UnderlyingSecurityAltID
-- (458) value

cme_globex_mdp3_sbe_v1_13.underlying_security_alt_id_source = {}

-- Size: Underlying Security Alt Id Source
cme_globex_mdp3_sbe_v1_13.underlying_security_alt_id_source.size = 1

-- Parse: Underlying Security Alt Id Source
cme_globex_mdp3_sbe_v1_13.underlying_security_alt_id_source.parse = TvbRange.uint

-- Display: Underlying Security Alt Id Source
cme_globex_mdp3_sbe_v1_13.underlying_security_alt_id_source.display = function(value)
  if value == 255 then
    return "Underlying Security Alt Id Source: No Value"
  end
  if value == 1 then
    return "Underlying Security Alt Id Source: Cusip (1)"
  end
  if value == 4 then
    return "Underlying Security Alt Id Source: Isin (4)"
  end

  return "Underlying Security Alt Id Source: Unknown("..value..")"
end

-- Dissect: Underlying Security Alt Id Source
cme_globex_mdp3_sbe_v1_13.underlying_security_alt_id_source.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.underlying_security_alt_id_source.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.underlying_security_alt_id_source.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.underlying_security_alt_id_source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.underlying_security_alt_id_source, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Security Id: Unique Instrument ID as qualified by the exchange per tag
-- 305-UnderlyingSecurityIDSource

cme_globex_mdp3_sbe_v1_13.underlying_security_id = {}

-- Size: Underlying Security Id
cme_globex_mdp3_sbe_v1_13.underlying_security_id.size = 4

-- Parse: Underlying Security Id
cme_globex_mdp3_sbe_v1_13.underlying_security_id.parse = TvbRange.le_int

-- Display: Underlying Security Id
cme_globex_mdp3_sbe_v1_13.underlying_security_id.display = function(value)
  return "Underlying Security Id: "..value
end

-- Dissect: Underlying Security Id
cme_globex_mdp3_sbe_v1_13.underlying_security_id.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.underlying_security_id.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.underlying_security_id.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.underlying_security_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.underlying_security_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Security Id Optional: Underlying Security ID as qualified by tag
-- 305-UnderlyingSecurityIDSource. Provided only if the underlying is a Globex listed instrument,
-- this value will be the same as that contained in Security Definition Tag 48-SecurityID.

cme_globex_mdp3_sbe_v1_13.underlying_security_id_optional = {}

-- Size: Underlying Security Id Optional
cme_globex_mdp3_sbe_v1_13.underlying_security_id_optional.size = 4

-- Parse: Underlying Security Id Optional
cme_globex_mdp3_sbe_v1_13.underlying_security_id_optional.parse = TvbRange.le_int

-- Display: Underlying Security Id Optional
cme_globex_mdp3_sbe_v1_13.underlying_security_id_optional.display = function(value)
  -- Check if field has value
  if value == 2147483647 then
    return "Underlying Security Id Optional: No Value"
  end

  return "Underlying Security Id Optional: "..value
end

-- Dissect: Underlying Security Id Optional
cme_globex_mdp3_sbe_v1_13.underlying_security_id_optional.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.underlying_security_id_optional.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.underlying_security_id_optional.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.underlying_security_id_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.underlying_security_id_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Security Type

cme_globex_mdp3_sbe_v1_13.underlying_security_type = {}

-- Size: Underlying Security Type
cme_globex_mdp3_sbe_v1_13.underlying_security_type.size = 6

-- Display: Underlying Security Type
cme_globex_mdp3_sbe_v1_13.underlying_security_type.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying Security Type: No Value"
  end

  return "Underlying Security Type: "..value
end

-- Dissect: Underlying Security Type
cme_globex_mdp3_sbe_v1_13.underlying_security_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.underlying_security_type.size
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

  local display = cme_globex_mdp3_sbe_v1_13.underlying_security_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.underlying_security_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Symbol: Underlying Instrument Symbol (Contract Name)

cme_globex_mdp3_sbe_v1_13.underlying_symbol = {}

-- Size: Underlying Symbol
cme_globex_mdp3_sbe_v1_13.underlying_symbol.size = 20

-- Display: Underlying Symbol
cme_globex_mdp3_sbe_v1_13.underlying_symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying Symbol: No Value"
  end

  return "Underlying Symbol: "..value
end

-- Dissect: Underlying Symbol
cme_globex_mdp3_sbe_v1_13.underlying_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.underlying_symbol.size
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

  local display = cme_globex_mdp3_sbe_v1_13.underlying_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.underlying_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unit Of Measure: Unit of measure for the products' original contract size. This will be populated
-- for all products listed on CME Globex

cme_globex_mdp3_sbe_v1_13.unit_of_measure = {}

-- Size: Unit Of Measure
cme_globex_mdp3_sbe_v1_13.unit_of_measure.size = 30

-- Display: Unit Of Measure
cme_globex_mdp3_sbe_v1_13.unit_of_measure.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Unit Of Measure: No Value"
  end

  return "Unit Of Measure: "..value
end

-- Dissect: Unit Of Measure
cme_globex_mdp3_sbe_v1_13.unit_of_measure.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.unit_of_measure.size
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

  local display = cme_globex_mdp3_sbe_v1_13.unit_of_measure.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.unit_of_measure, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unit Of Measure Qty: This field contains the contract size for each instrument. Used in
-- combination with tag 996-UnitofMeasure

cme_globex_mdp3_sbe_v1_13.unit_of_measure_qty = {}

-- Size: Unit Of Measure Qty
cme_globex_mdp3_sbe_v1_13.unit_of_measure_qty.size = 8

-- Parse: Unit Of Measure Qty
cme_globex_mdp3_sbe_v1_13.unit_of_measure_qty.parse = TvbRange.le_int64

-- Display: Unit Of Measure Qty
cme_globex_mdp3_sbe_v1_13.unit_of_measure_qty.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Unit Of Measure Qty: No Value"
  end

  return "Unit Of Measure Qty: "..value
end

-- Translate: Unit Of Measure Qty
cme_globex_mdp3_sbe_v1_13.unit_of_measure_qty.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Unit Of Measure Qty
cme_globex_mdp3_sbe_v1_13.unit_of_measure_qty.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.unit_of_measure_qty.size
  local range = buffer(offset, length)
  local raw = cme_globex_mdp3_sbe_v1_13.unit_of_measure_qty.parse(range)
  local value = cme_globex_mdp3_sbe_v1_13.unit_of_measure_qty.translate(raw)
  local display = cme_globex_mdp3_sbe_v1_13.unit_of_measure_qty.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.unit_of_measure_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- User Defined Instrument: User-defined instruments flag

cme_globex_mdp3_sbe_v1_13.user_defined_instrument = {}

-- Size: User Defined Instrument
cme_globex_mdp3_sbe_v1_13.user_defined_instrument.size = 1

-- Display: User Defined Instrument
cme_globex_mdp3_sbe_v1_13.user_defined_instrument.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "User Defined Instrument: No Value"
  end

  return "User Defined Instrument: "..value
end

-- Dissect: User Defined Instrument
cme_globex_mdp3_sbe_v1_13.user_defined_instrument.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.user_defined_instrument.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cme_globex_mdp3_sbe_v1_13.user_defined_instrument.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.user_defined_instrument, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Uuid: Session Identifier defined as type long uInt64, recommended to use timestamp as number of
-- microseconds since Unix epoch

cme_globex_mdp3_sbe_v1_13.uuid = {}

-- Size: Uuid
cme_globex_mdp3_sbe_v1_13.uuid.size = 8

-- Parse: Uuid
cme_globex_mdp3_sbe_v1_13.uuid.parse = TvbRange.le_uint64

-- Display: Uuid
cme_globex_mdp3_sbe_v1_13.uuid.display = function(value)
  return "Uuid: "..value
end

-- Dissect: Uuid
cme_globex_mdp3_sbe_v1_13.uuid.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.uuid.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.uuid.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.uuid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.uuid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version

cme_globex_mdp3_sbe_v1_13.version = {}

-- Size: Version
cme_globex_mdp3_sbe_v1_13.version.size = 2

-- Parse: Version
cme_globex_mdp3_sbe_v1_13.version.parse = TvbRange.le_uint

-- Display: Version
cme_globex_mdp3_sbe_v1_13.version.display = function(value)
  if value == 13 then
    return "Version: 13"
  end
  if value == 0 then
    return "Version: 0"
  end

  return "Version: Unknown("..value..")"
end

-- Dissect: Version
cme_globex_mdp3_sbe_v1_13.version.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.version.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.version.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Week: WW

cme_globex_mdp3_sbe_v1_13.week = {}

-- Size: Week
cme_globex_mdp3_sbe_v1_13.week.size = 1

-- Parse: Week
cme_globex_mdp3_sbe_v1_13.week.parse = TvbRange.uint

-- Display: Week
cme_globex_mdp3_sbe_v1_13.week.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Week: No Value"
  end

  return "Week: "..value
end

-- Dissect: Week
cme_globex_mdp3_sbe_v1_13.week.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.week.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.week.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.week.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.week, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Workup Trading Status: Identifies the trading status applicable to the instrument

cme_globex_mdp3_sbe_v1_13.workup_trading_status = {}

-- Size: Workup Trading Status
cme_globex_mdp3_sbe_v1_13.workup_trading_status.size = 1

-- Parse: Workup Trading Status
cme_globex_mdp3_sbe_v1_13.workup_trading_status.parse = TvbRange.uint

-- Display: Workup Trading Status
cme_globex_mdp3_sbe_v1_13.workup_trading_status.labels = {
  [17] = "Workup Trading Status: Ready To Trade (17)",
  [18] = "Workup Trading Status: Not Available For Trading (18)",
  [201] = "Workup Trading Status: Private Workup (201)",
  [202] = "Workup Trading Status: Public Workup (202)",
}

cme_globex_mdp3_sbe_v1_13.workup_trading_status.display = function(value)
  return cme_globex_mdp3_sbe_v1_13.workup_trading_status.labels[value] or "Workup Trading Status: Unknown("..value..")"
end

-- Dissect: Workup Trading Status
cme_globex_mdp3_sbe_v1_13.workup_trading_status.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.workup_trading_status.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.workup_trading_status.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.workup_trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.workup_trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Year: YYYY

cme_globex_mdp3_sbe_v1_13.year = {}

-- Size: Year
cme_globex_mdp3_sbe_v1_13.year.size = 2

-- Parse: Year
cme_globex_mdp3_sbe_v1_13.year.parse = TvbRange.le_uint

-- Display: Year
cme_globex_mdp3_sbe_v1_13.year.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Year: No Value"
  end

  return "Year: "..value
end

-- Dissect: Year
cme_globex_mdp3_sbe_v1_13.year.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_mdp3_sbe_v1_13.year.size
  local range = buffer(offset, length)
  local value = cme_globex_mdp3_sbe_v1_13.year.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.year.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.year, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Cme Globex Mdp3 Sbe 1.13
-----------------------------------------------------------------------

-- ***********************************************************************
-- Request Reject

cme_globex_mdp3_sbe_v1_13.request_reject = {}

-- Size: Request Reject
cme_globex_mdp3_sbe_v1_13.request_reject.size =
  cme_globex_mdp3_sbe_v1_13.md_req_id_optional.size + 
  cme_globex_mdp3_sbe_v1_13.md_req_rej_reason.size + 
  cme_globex_mdp3_sbe_v1_13.session_text.size

-- Display: Request Reject
cme_globex_mdp3_sbe_v1_13.request_reject.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Request Reject
cme_globex_mdp3_sbe_v1_13.request_reject.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Req Id Optional: uInt32NULL
  index, md_req_id_optional = cme_globex_mdp3_sbe_v1_13.md_req_id_optional.dissect(buffer, index, packet, parent)

  -- Md Req Rej Reason: MDReqRejReason
  index, md_req_rej_reason = cme_globex_mdp3_sbe_v1_13.md_req_rej_reason.dissect(buffer, index, packet, parent)

  -- Session Text: String100
  index, session_text = cme_globex_mdp3_sbe_v1_13.session_text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Request Reject
cme_globex_mdp3_sbe_v1_13.request_reject.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.request_reject, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.request_reject.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.request_reject.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.request_reject.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Request Ack Related Symbol Group: Number of securities acknowledged

cme_globex_mdp3_sbe_v1_13.request_ack_related_symbol_group = {}

-- Size: Request Ack Related Symbol Group
cme_globex_mdp3_sbe_v1_13.request_ack_related_symbol_group.size =
  cme_globex_mdp3_sbe_v1_13.security_id.size

-- Display: Request Ack Related Symbol Group
cme_globex_mdp3_sbe_v1_13.request_ack_related_symbol_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Request Ack Related Symbol Group
cme_globex_mdp3_sbe_v1_13.request_ack_related_symbol_group.fields = function(buffer, offset, packet, parent, request_ack_related_symbol_group_index)
  local index = offset

  -- Implicit Request Ack Related Symbol Group Index
  if request_ack_related_symbol_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.request_ack_related_symbol_group_index, request_ack_related_symbol_group_index)
    tree.set_generated(iteration)
  end

  -- Security Id: Int32
  index, security_id = cme_globex_mdp3_sbe_v1_13.security_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Request Ack Related Symbol Group
cme_globex_mdp3_sbe_v1_13.request_ack_related_symbol_group.dissect = function(buffer, offset, packet, parent, request_ack_related_symbol_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.request_ack_related_symbol_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.request_ack_related_symbol_group.fields(buffer, offset, packet, parent, request_ack_related_symbol_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.request_ack_related_symbol_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.request_ack_related_symbol_group.fields(buffer, offset, packet, parent, request_ack_related_symbol_group_index)
  end
end

-- ***********************************************************************
-- Group Size: Repeating group dimensions

cme_globex_mdp3_sbe_v1_13.group_size = {}

-- Size: Group Size
cme_globex_mdp3_sbe_v1_13.group_size.size =
  cme_globex_mdp3_sbe_v1_13.block_length.size + 
  cme_globex_mdp3_sbe_v1_13.num_in_group.size

-- Display: Group Size
cme_globex_mdp3_sbe_v1_13.group_size.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Group Size
cme_globex_mdp3_sbe_v1_13.group_size.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length: uint16
  index, block_length = cme_globex_mdp3_sbe_v1_13.block_length.dissect(buffer, index, packet, parent)

  -- Num In Group: uint8
  index, num_in_group = cme_globex_mdp3_sbe_v1_13.num_in_group.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Group Size
cme_globex_mdp3_sbe_v1_13.group_size.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.group_size, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.group_size.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.group_size.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.group_size.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Request Ack Related Symbol Groups: NoRelatedSym Block

cme_globex_mdp3_sbe_v1_13.request_ack_related_symbol_groups = {}

-- Calculate size of: Request Ack Related Symbol Groups
cme_globex_mdp3_sbe_v1_13.request_ack_related_symbol_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local request_ack_related_symbol_group_count = buffer(offset + index - 1, 1):uint()
  index = index + request_ack_related_symbol_group_count * 4

  return index
end

-- Display: Request Ack Related Symbol Groups
cme_globex_mdp3_sbe_v1_13.request_ack_related_symbol_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Request Ack Related Symbol Groups
cme_globex_mdp3_sbe_v1_13.request_ack_related_symbol_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Request Ack Related Symbol Group
  for request_ack_related_symbol_group_index = 1, num_in_group do
    index, request_ack_related_symbol_group = cme_globex_mdp3_sbe_v1_13.request_ack_related_symbol_group.dissect(buffer, index, packet, parent, request_ack_related_symbol_group_index)
  end

  return index
end

-- Dissect: Request Ack Related Symbol Groups
cme_globex_mdp3_sbe_v1_13.request_ack_related_symbol_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.request_ack_related_symbol_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.request_ack_related_symbol_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.request_ack_related_symbol_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.request_ack_related_symbol_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Request Ack Security Group: Number of SecurityGroups acknowledged

cme_globex_mdp3_sbe_v1_13.request_ack_security_group = {}

-- Size: Request Ack Security Group
cme_globex_mdp3_sbe_v1_13.request_ack_security_group.size =
  cme_globex_mdp3_sbe_v1_13.security_group.size

-- Display: Request Ack Security Group
cme_globex_mdp3_sbe_v1_13.request_ack_security_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Request Ack Security Group
cme_globex_mdp3_sbe_v1_13.request_ack_security_group.fields = function(buffer, offset, packet, parent, request_ack_security_group_index)
  local index = offset

  -- Implicit Request Ack Security Group Index
  if request_ack_security_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.request_ack_security_group_index, request_ack_security_group_index)
    tree.set_generated(iteration)
  end

  -- Security Group: SecurityGroup
  index, security_group = cme_globex_mdp3_sbe_v1_13.security_group.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Request Ack Security Group
cme_globex_mdp3_sbe_v1_13.request_ack_security_group.dissect = function(buffer, offset, packet, parent, request_ack_security_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.request_ack_security_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.request_ack_security_group.fields(buffer, offset, packet, parent, request_ack_security_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.request_ack_security_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.request_ack_security_group.fields(buffer, offset, packet, parent, request_ack_security_group_index)
  end
end

-- ***********************************************************************
-- Request Ack Security Groups: NoSecurityGroups Block

cme_globex_mdp3_sbe_v1_13.request_ack_security_groups = {}

-- Calculate size of: Request Ack Security Groups
cme_globex_mdp3_sbe_v1_13.request_ack_security_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local request_ack_security_group_count = buffer(offset + index - 1, 1):uint()
  index = index + request_ack_security_group_count * 6

  return index
end

-- Display: Request Ack Security Groups
cme_globex_mdp3_sbe_v1_13.request_ack_security_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Request Ack Security Groups
cme_globex_mdp3_sbe_v1_13.request_ack_security_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Request Ack Security Group
  for request_ack_security_group_index = 1, num_in_group do
    index, request_ack_security_group = cme_globex_mdp3_sbe_v1_13.request_ack_security_group.dissect(buffer, index, packet, parent, request_ack_security_group_index)
  end

  return index
end

-- Dissect: Request Ack Security Groups
cme_globex_mdp3_sbe_v1_13.request_ack_security_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.request_ack_security_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.request_ack_security_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.request_ack_security_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.request_ack_security_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Request Ack

cme_globex_mdp3_sbe_v1_13.request_ack = {}

-- Calculate size of: Request Ack
cme_globex_mdp3_sbe_v1_13.request_ack.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.md_req_id.size

  index = index + cme_globex_mdp3_sbe_v1_13.subscription_req_type.size

  index = index + cme_globex_mdp3_sbe_v1_13.md_req_id_status.size

  index = index + cme_globex_mdp3_sbe_v1_13.request_ack_security_groups.size(buffer, offset + index)

  index = index + cme_globex_mdp3_sbe_v1_13.request_ack_related_symbol_groups.size(buffer, offset + index)

  return index
end

-- Display: Request Ack
cme_globex_mdp3_sbe_v1_13.request_ack.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Request Ack
cme_globex_mdp3_sbe_v1_13.request_ack.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Req Id: uInt32
  index, md_req_id = cme_globex_mdp3_sbe_v1_13.md_req_id.dissect(buffer, index, packet, parent)

  -- Subscription Req Type: SubscriptionReqType
  index, subscription_req_type = cme_globex_mdp3_sbe_v1_13.subscription_req_type.dissect(buffer, index, packet, parent)

  -- Md Req Id Status: RequestIDStatus
  index, md_req_id_status = cme_globex_mdp3_sbe_v1_13.md_req_id_status.dissect(buffer, index, packet, parent)

  -- Request Ack Security Groups: Struct of 2 fields
  index, request_ack_security_groups = cme_globex_mdp3_sbe_v1_13.request_ack_security_groups.dissect(buffer, index, packet, parent)

  -- Request Ack Related Symbol Groups: Struct of 2 fields
  index, request_ack_related_symbol_groups = cme_globex_mdp3_sbe_v1_13.request_ack_related_symbol_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Request Ack
cme_globex_mdp3_sbe_v1_13.request_ack.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.request_ack, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.request_ack.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.request_ack.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.request_ack.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Terminate

cme_globex_mdp3_sbe_v1_13.terminate = {}

-- Size: Terminate
cme_globex_mdp3_sbe_v1_13.terminate.size =
  cme_globex_mdp3_sbe_v1_13.reason.size + 
  cme_globex_mdp3_sbe_v1_13.uuid.size + 
  cme_globex_mdp3_sbe_v1_13.request_timestamp.size + 
  cme_globex_mdp3_sbe_v1_13.error_codes.size + 
  cme_globex_mdp3_sbe_v1_13.padding_5.size

-- Display: Terminate
cme_globex_mdp3_sbe_v1_13.terminate.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Terminate
cme_globex_mdp3_sbe_v1_13.terminate.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reason: String48
  index, reason = cme_globex_mdp3_sbe_v1_13.reason.dissect(buffer, index, packet, parent)

  -- Uuid: uInt64
  index, uuid = cme_globex_mdp3_sbe_v1_13.uuid.dissect(buffer, index, packet, parent)

  -- Request Timestamp: uInt64
  index, request_timestamp = cme_globex_mdp3_sbe_v1_13.request_timestamp.dissect(buffer, index, packet, parent)

  -- Error Codes: ErrorCodes
  index, error_codes = cme_globex_mdp3_sbe_v1_13.error_codes.dissect(buffer, index, packet, parent)

  -- Padding 5: 5 Byte
  if show.padding then
    index, padding_5 = cme_globex_mdp3_sbe_v1_13.padding_5.dissect(buffer, index, packet, parent)
  else
    index = index + cme_globex_mdp3_sbe_v1_13.padding_5.size
  end

  return index
end

-- Dissect: Terminate
cme_globex_mdp3_sbe_v1_13.terminate.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.terminate, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.terminate.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.terminate.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.terminate.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Negotiation Response

cme_globex_mdp3_sbe_v1_13.negotiation_response = {}

-- Size: Negotiation Response
cme_globex_mdp3_sbe_v1_13.negotiation_response.size =
  cme_globex_mdp3_sbe_v1_13.uuid.size + 
  cme_globex_mdp3_sbe_v1_13.request_timestamp.size + 
  cme_globex_mdp3_sbe_v1_13.secret_key_secure_id_expiration.size + 
  cme_globex_mdp3_sbe_v1_13.padding_4.size

-- Display: Negotiation Response
cme_globex_mdp3_sbe_v1_13.negotiation_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Negotiation Response
cme_globex_mdp3_sbe_v1_13.negotiation_response.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Uuid: uInt64
  index, uuid = cme_globex_mdp3_sbe_v1_13.uuid.dissect(buffer, index, packet, parent)

  -- Request Timestamp: uInt64
  index, request_timestamp = cme_globex_mdp3_sbe_v1_13.request_timestamp.dissect(buffer, index, packet, parent)

  -- Secret Key Secure Id Expiration: uInt16NULL
  index, secret_key_secure_id_expiration = cme_globex_mdp3_sbe_v1_13.secret_key_secure_id_expiration.dissect(buffer, index, packet, parent)

  -- Padding 4: 4 Byte
  if show.padding then
    index, padding_4 = cme_globex_mdp3_sbe_v1_13.padding_4.dissect(buffer, index, packet, parent)
  else
    index = index + cme_globex_mdp3_sbe_v1_13.padding_4.size
  end

  return index
end

-- Dissect: Negotiation Response
cme_globex_mdp3_sbe_v1_13.negotiation_response.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.negotiation_response, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.negotiation_response.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.negotiation_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.negotiation_response.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Negotiation Reject

cme_globex_mdp3_sbe_v1_13.negotiation_reject = {}

-- Size: Negotiation Reject
cme_globex_mdp3_sbe_v1_13.negotiation_reject.size =
  cme_globex_mdp3_sbe_v1_13.reason.size + 
  cme_globex_mdp3_sbe_v1_13.uuid.size + 
  cme_globex_mdp3_sbe_v1_13.request_timestamp.size + 
  cme_globex_mdp3_sbe_v1_13.error_codes.size + 
  cme_globex_mdp3_sbe_v1_13.padding_5.size

-- Display: Negotiation Reject
cme_globex_mdp3_sbe_v1_13.negotiation_reject.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Negotiation Reject
cme_globex_mdp3_sbe_v1_13.negotiation_reject.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reason: String48
  index, reason = cme_globex_mdp3_sbe_v1_13.reason.dissect(buffer, index, packet, parent)

  -- Uuid: uInt64
  index, uuid = cme_globex_mdp3_sbe_v1_13.uuid.dissect(buffer, index, packet, parent)

  -- Request Timestamp: uInt64
  index, request_timestamp = cme_globex_mdp3_sbe_v1_13.request_timestamp.dissect(buffer, index, packet, parent)

  -- Error Codes: ErrorCodes
  index, error_codes = cme_globex_mdp3_sbe_v1_13.error_codes.dissect(buffer, index, packet, parent)

  -- Padding 5: 5 Byte
  if show.padding then
    index, padding_5 = cme_globex_mdp3_sbe_v1_13.padding_5.dissect(buffer, index, packet, parent)
  else
    index = index + cme_globex_mdp3_sbe_v1_13.padding_5.size
  end

  return index
end

-- Dissect: Negotiation Reject
cme_globex_mdp3_sbe_v1_13.negotiation_reject.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.negotiation_reject, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.negotiation_reject.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.negotiation_reject.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.negotiation_reject.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Snapshot Full Refresh Long Group: Number of entries in Market Data message

cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_long_group = {}

-- Size: Snapshot Full Refresh Long Group
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_long_group.size =
  cme_globex_mdp3_sbe_v1_13.md_entry_px_optional_ex.size + 
  cme_globex_mdp3_sbe_v1_13.md_entry_size_optional.size + 
  cme_globex_mdp3_sbe_v1_13.number_of_orders_optional.size + 
  cme_globex_mdp3_sbe_v1_13.md_price_level_unsigned_optional.size + 
  cme_globex_mdp3_sbe_v1_13.open_close_settl_flag.size + 
  cme_globex_mdp3_sbe_v1_13.md_entry_type.size

-- Display: Snapshot Full Refresh Long Group
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_long_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Full Refresh Long Group
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_long_group.fields = function(buffer, offset, packet, parent, snapshot_full_refresh_long_group_index)
  local index = offset

  -- Implicit Snapshot Full Refresh Long Group Index
  if snapshot_full_refresh_long_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_full_refresh_long_group_index, snapshot_full_refresh_long_group_index)
    tree.set_generated(iteration)
  end

  -- Md Entry Px Optional Ex: PRICENULL9
  index, md_entry_px_optional_ex = cme_globex_mdp3_sbe_v1_13.md_entry_px_optional_ex.dissect(buffer, index, packet, parent)

  -- Md Entry Size Optional: uInt64NULL
  index, md_entry_size_optional = cme_globex_mdp3_sbe_v1_13.md_entry_size_optional.dissect(buffer, index, packet, parent)

  -- Number Of Orders Optional: Int32NULL
  index, number_of_orders_optional = cme_globex_mdp3_sbe_v1_13.number_of_orders_optional.dissect(buffer, index, packet, parent)

  -- Md Price Level Unsigned Optional: uInt8NULL
  index, md_price_level_unsigned_optional = cme_globex_mdp3_sbe_v1_13.md_price_level_unsigned_optional.dissect(buffer, index, packet, parent)

  -- Open Close Settl Flag: OpenCloseSettlFlag
  index, open_close_settl_flag = cme_globex_mdp3_sbe_v1_13.open_close_settl_flag.dissect(buffer, index, packet, parent)

  -- Md Entry Type: MDEntryType
  index, md_entry_type = cme_globex_mdp3_sbe_v1_13.md_entry_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Snapshot Full Refresh Long Group
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_long_group.dissect = function(buffer, offset, packet, parent, snapshot_full_refresh_long_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_full_refresh_long_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_long_group.fields(buffer, offset, packet, parent, snapshot_full_refresh_long_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_long_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_long_group.fields(buffer, offset, packet, parent, snapshot_full_refresh_long_group_index)
  end
end

-- ***********************************************************************
-- Snapshot Full Refresh Long Groups: NoMDEntries Block

cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_long_groups = {}

-- Calculate size of: Snapshot Full Refresh Long Groups
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_long_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local snapshot_full_refresh_long_group_count = buffer(offset + index - 1, 1):uint()
  index = index + snapshot_full_refresh_long_group_count * 23

  return index
end

-- Display: Snapshot Full Refresh Long Groups
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_long_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Full Refresh Long Groups
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_long_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Snapshot Full Refresh Long Group
  for snapshot_full_refresh_long_group_index = 1, num_in_group do
    index, snapshot_full_refresh_long_group = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_long_group.dissect(buffer, index, packet, parent, snapshot_full_refresh_long_group_index)
  end

  return index
end

-- Dissect: Snapshot Full Refresh Long Groups
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_long_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_full_refresh_long_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_long_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_long_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_long_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Snapshot Full Refresh Long Qty

cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_long_qty = {}

-- Calculate size of: Snapshot Full Refresh Long Qty
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_long_qty.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.last_msg_seq_num_processed.size

  index = index + cme_globex_mdp3_sbe_v1_13.tot_num_reports.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_id.size

  index = index + cme_globex_mdp3_sbe_v1_13.rpt_seq.size

  index = index + cme_globex_mdp3_sbe_v1_13.transact_time.size

  index = index + cme_globex_mdp3_sbe_v1_13.last_update_time.size

  index = index + cme_globex_mdp3_sbe_v1_13.trade_date.size

  index = index + cme_globex_mdp3_sbe_v1_13.md_security_trading_status.size

  index = index + cme_globex_mdp3_sbe_v1_13.high_limit_price.size

  index = index + cme_globex_mdp3_sbe_v1_13.low_limit_price.size

  index = index + cme_globex_mdp3_sbe_v1_13.max_price_variation.size

  index = index + cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_long_groups.size(buffer, offset + index)

  return index
end

-- Display: Snapshot Full Refresh Long Qty
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_long_qty.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Full Refresh Long Qty
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_long_qty.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Last Msg Seq Num Processed: uInt32
  index, last_msg_seq_num_processed = cme_globex_mdp3_sbe_v1_13.last_msg_seq_num_processed.dissect(buffer, index, packet, parent)

  -- Tot Num Reports: uInt32
  index, tot_num_reports = cme_globex_mdp3_sbe_v1_13.tot_num_reports.dissect(buffer, index, packet, parent)

  -- Security Id: Int32
  index, security_id = cme_globex_mdp3_sbe_v1_13.security_id.dissect(buffer, index, packet, parent)

  -- Rpt Seq: uInt32
  index, rpt_seq = cme_globex_mdp3_sbe_v1_13.rpt_seq.dissect(buffer, index, packet, parent)

  -- Transact Time: uInt64
  index, transact_time = cme_globex_mdp3_sbe_v1_13.transact_time.dissect(buffer, index, packet, parent)

  -- Last Update Time: uInt64
  index, last_update_time = cme_globex_mdp3_sbe_v1_13.last_update_time.dissect(buffer, index, packet, parent)

  -- Trade Date: LocalMktDate
  index, trade_date = cme_globex_mdp3_sbe_v1_13.trade_date.dissect(buffer, index, packet, parent)

  -- Md Security Trading Status: SecurityTradingStatus
  index, md_security_trading_status = cme_globex_mdp3_sbe_v1_13.md_security_trading_status.dissect(buffer, index, packet, parent)

  -- High Limit Price: PRICENULL9
  index, high_limit_price = cme_globex_mdp3_sbe_v1_13.high_limit_price.dissect(buffer, index, packet, parent)

  -- Low Limit Price: PRICENULL9
  index, low_limit_price = cme_globex_mdp3_sbe_v1_13.low_limit_price.dissect(buffer, index, packet, parent)

  -- Max Price Variation: PRICENULL9
  index, max_price_variation = cme_globex_mdp3_sbe_v1_13.max_price_variation.dissect(buffer, index, packet, parent)

  -- Snapshot Full Refresh Long Groups: Struct of 2 fields
  index, snapshot_full_refresh_long_groups = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_long_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Snapshot Full Refresh Long Qty
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_long_qty.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_full_refresh_long_qty, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_long_qty.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_long_qty.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_long_qty.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Snapshotfull Refresh Tcp Long Group: Number of entries in Market Data message

cme_globex_mdp3_sbe_v1_13.snapshotfull_refresh_tcp_long_group = {}

-- Size: Snapshotfull Refresh Tcp Long Group
cme_globex_mdp3_sbe_v1_13.snapshotfull_refresh_tcp_long_group.size =
  cme_globex_mdp3_sbe_v1_13.md_entry_px_optional_ex.size + 
  cme_globex_mdp3_sbe_v1_13.md_entry_size_optional.size + 
  cme_globex_mdp3_sbe_v1_13.number_of_orders_optional.size + 
  cme_globex_mdp3_sbe_v1_13.md_price_level_unsigned_optional.size + 
  cme_globex_mdp3_sbe_v1_13.open_close_settl_flag.size + 
  cme_globex_mdp3_sbe_v1_13.md_entry_type.size

-- Display: Snapshotfull Refresh Tcp Long Group
cme_globex_mdp3_sbe_v1_13.snapshotfull_refresh_tcp_long_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshotfull Refresh Tcp Long Group
cme_globex_mdp3_sbe_v1_13.snapshotfull_refresh_tcp_long_group.fields = function(buffer, offset, packet, parent, snapshotfull_refresh_tcp_long_group_index)
  local index = offset

  -- Implicit Snapshotfull Refresh Tcp Long Group Index
  if snapshotfull_refresh_tcp_long_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.snapshotfull_refresh_tcp_long_group_index, snapshotfull_refresh_tcp_long_group_index)
    tree.set_generated(iteration)
  end

  -- Md Entry Px Optional Ex: PRICENULL9
  index, md_entry_px_optional_ex = cme_globex_mdp3_sbe_v1_13.md_entry_px_optional_ex.dissect(buffer, index, packet, parent)

  -- Md Entry Size Optional: uInt64NULL
  index, md_entry_size_optional = cme_globex_mdp3_sbe_v1_13.md_entry_size_optional.dissect(buffer, index, packet, parent)

  -- Number Of Orders Optional: Int32NULL
  index, number_of_orders_optional = cme_globex_mdp3_sbe_v1_13.number_of_orders_optional.dissect(buffer, index, packet, parent)

  -- Md Price Level Unsigned Optional: uInt8NULL
  index, md_price_level_unsigned_optional = cme_globex_mdp3_sbe_v1_13.md_price_level_unsigned_optional.dissect(buffer, index, packet, parent)

  -- Open Close Settl Flag: OpenCloseSettlFlag
  index, open_close_settl_flag = cme_globex_mdp3_sbe_v1_13.open_close_settl_flag.dissect(buffer, index, packet, parent)

  -- Md Entry Type: MDEntryType
  index, md_entry_type = cme_globex_mdp3_sbe_v1_13.md_entry_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Snapshotfull Refresh Tcp Long Group
cme_globex_mdp3_sbe_v1_13.snapshotfull_refresh_tcp_long_group.dissect = function(buffer, offset, packet, parent, snapshotfull_refresh_tcp_long_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.snapshotfull_refresh_tcp_long_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.snapshotfull_refresh_tcp_long_group.fields(buffer, offset, packet, parent, snapshotfull_refresh_tcp_long_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.snapshotfull_refresh_tcp_long_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.snapshotfull_refresh_tcp_long_group.fields(buffer, offset, packet, parent, snapshotfull_refresh_tcp_long_group_index)
  end
end

-- ***********************************************************************
-- Snapshotfull Refresh Tcp Long Groups: NoMDEntries Block

cme_globex_mdp3_sbe_v1_13.snapshotfull_refresh_tcp_long_groups = {}

-- Calculate size of: Snapshotfull Refresh Tcp Long Groups
cme_globex_mdp3_sbe_v1_13.snapshotfull_refresh_tcp_long_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local snapshotfull_refresh_tcp_long_group_count = buffer(offset + index - 1, 1):uint()
  index = index + snapshotfull_refresh_tcp_long_group_count * 23

  return index
end

-- Display: Snapshotfull Refresh Tcp Long Groups
cme_globex_mdp3_sbe_v1_13.snapshotfull_refresh_tcp_long_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshotfull Refresh Tcp Long Groups
cme_globex_mdp3_sbe_v1_13.snapshotfull_refresh_tcp_long_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Snapshotfull Refresh Tcp Long Group
  for snapshotfull_refresh_tcp_long_group_index = 1, num_in_group do
    index, snapshotfull_refresh_tcp_long_group = cme_globex_mdp3_sbe_v1_13.snapshotfull_refresh_tcp_long_group.dissect(buffer, index, packet, parent, snapshotfull_refresh_tcp_long_group_index)
  end

  return index
end

-- Dissect: Snapshotfull Refresh Tcp Long Groups
cme_globex_mdp3_sbe_v1_13.snapshotfull_refresh_tcp_long_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.snapshotfull_refresh_tcp_long_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.snapshotfull_refresh_tcp_long_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.snapshotfull_refresh_tcp_long_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.snapshotfull_refresh_tcp_long_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Match Event Indicator: MatchEventIndicator bit set

cme_globex_mdp3_sbe_v1_13.match_event_indicator = {}

-- Size: Match Event Indicator
cme_globex_mdp3_sbe_v1_13.match_event_indicator.size = 1

-- Parse: Match Event Indicator
cme_globex_mdp3_sbe_v1_13.match_event_indicator.parse = TvbRange.le_uint

-- Display: Match Event Indicator
cme_globex_mdp3_sbe_v1_13.match_event_indicator.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Last Trade Msg flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Last Trade Msg"
  end
  -- Is Last Volume Msg flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Last Volume Msg"
  end
  -- Is Last Quote Msg flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Last Quote Msg"
  end
  -- Is Last Stats Msg flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Last Stats Msg"
  end
  -- Is Last Implied Msg flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Last Implied Msg"
  end
  -- Is Recovery Msg flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Recovery Msg"
  end
  -- Is End Of Event flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "End Of Event"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Match Event Indicator
cme_globex_mdp3_sbe_v1_13.match_event_indicator.bits = function(range, value, packet, parent)

  -- Last Trade Msg: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.last_trade_msg, range, value)

  -- Last Volume Msg: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.last_volume_msg, range, value)

  -- Last Quote Msg: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.last_quote_msg, range, value)

  -- Last Stats Msg: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.last_stats_msg, range, value)

  -- Last Implied Msg: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.last_implied_msg, range, value)

  -- Recovery Msg: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.recovery_msg, range, value)

  -- Reserved 7: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.reserved_7, range, value)

  -- End Of Event: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.end_of_event, range, value)
end

-- Dissect: Match Event Indicator
cme_globex_mdp3_sbe_v1_13.match_event_indicator.dissect = function(buffer, offset, packet, parent)
  local size = cme_globex_mdp3_sbe_v1_13.match_event_indicator.size
  local range = buffer(offset, size)
  local value = cme_globex_mdp3_sbe_v1_13.match_event_indicator.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.match_event_indicator.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.match_event_indicator, range, display)

  if show.structs then
    cme_globex_mdp3_sbe_v1_13.match_event_indicator.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Snapshot Full Refresh Tcp Long Qty

cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_tcp_long_qty = {}

-- Calculate size of: Snapshot Full Refresh Tcp Long Qty
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_tcp_long_qty.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.transact_time.size

  index = index + cme_globex_mdp3_sbe_v1_13.match_event_indicator.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_id.size

  index = index + cme_globex_mdp3_sbe_v1_13.high_limit_price.size

  index = index + cme_globex_mdp3_sbe_v1_13.low_limit_price.size

  index = index + cme_globex_mdp3_sbe_v1_13.max_price_variation.size

  index = index + cme_globex_mdp3_sbe_v1_13.snapshotfull_refresh_tcp_long_groups.size(buffer, offset + index)

  return index
end

-- Display: Snapshot Full Refresh Tcp Long Qty
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_tcp_long_qty.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Full Refresh Tcp Long Qty
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_tcp_long_qty.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: uInt64
  index, transact_time = cme_globex_mdp3_sbe_v1_13.transact_time.dissect(buffer, index, packet, parent)

  -- Match Event Indicator: Struct of 8 fields
  index, match_event_indicator = cme_globex_mdp3_sbe_v1_13.match_event_indicator.dissect(buffer, index, packet, parent)

  -- Security Id: Int32
  index, security_id = cme_globex_mdp3_sbe_v1_13.security_id.dissect(buffer, index, packet, parent)

  -- High Limit Price: PRICENULL9
  index, high_limit_price = cme_globex_mdp3_sbe_v1_13.high_limit_price.dissect(buffer, index, packet, parent)

  -- Low Limit Price: PRICENULL9
  index, low_limit_price = cme_globex_mdp3_sbe_v1_13.low_limit_price.dissect(buffer, index, packet, parent)

  -- Max Price Variation: PRICENULL9
  index, max_price_variation = cme_globex_mdp3_sbe_v1_13.max_price_variation.dissect(buffer, index, packet, parent)

  -- Snapshotfull Refresh Tcp Long Groups: Struct of 2 fields
  index, snapshotfull_refresh_tcp_long_groups = cme_globex_mdp3_sbe_v1_13.snapshotfull_refresh_tcp_long_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Snapshot Full Refresh Tcp Long Qty
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_tcp_long_qty.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_full_refresh_tcp_long_qty, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_tcp_long_qty.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_tcp_long_qty.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_tcp_long_qty.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Incremental Refresh Session Statistics Long Group: Number of entries in Market Data message

cme_globex_mdp3_sbe_v1_13.incremental_refresh_session_statistics_long_group = {}

-- Size: Incremental Refresh Session Statistics Long Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_session_statistics_long_group.size =
  cme_globex_mdp3_sbe_v1_13.md_entry_px_ex.size + 
  cme_globex_mdp3_sbe_v1_13.md_entry_size_optional.size + 
  cme_globex_mdp3_sbe_v1_13.security_id.size + 
  cme_globex_mdp3_sbe_v1_13.rpt_seq.size + 
  cme_globex_mdp3_sbe_v1_13.open_close_settl_flag.size + 
  cme_globex_mdp3_sbe_v1_13.md_update_action.size + 
  cme_globex_mdp3_sbe_v1_13.md_entry_type_statistics.size + 
  cme_globex_mdp3_sbe_v1_13.padding_5.size

-- Display: Incremental Refresh Session Statistics Long Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_session_statistics_long_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Session Statistics Long Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_session_statistics_long_group.fields = function(buffer, offset, packet, parent, incremental_refresh_session_statistics_long_group_index)
  local index = offset

  -- Implicit Incremental Refresh Session Statistics Long Group Index
  if incremental_refresh_session_statistics_long_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_session_statistics_long_group_index, incremental_refresh_session_statistics_long_group_index)
    tree.set_generated(iteration)
  end

  -- Md Entry Px Ex: PRICE9
  index, md_entry_px_ex = cme_globex_mdp3_sbe_v1_13.md_entry_px_ex.dissect(buffer, index, packet, parent)

  -- Md Entry Size Optional: uInt64NULL
  index, md_entry_size_optional = cme_globex_mdp3_sbe_v1_13.md_entry_size_optional.dissect(buffer, index, packet, parent)

  -- Security Id: Int32
  index, security_id = cme_globex_mdp3_sbe_v1_13.security_id.dissect(buffer, index, packet, parent)

  -- Rpt Seq: uInt32
  index, rpt_seq = cme_globex_mdp3_sbe_v1_13.rpt_seq.dissect(buffer, index, packet, parent)

  -- Open Close Settl Flag: OpenCloseSettlFlag
  index, open_close_settl_flag = cme_globex_mdp3_sbe_v1_13.open_close_settl_flag.dissect(buffer, index, packet, parent)

  -- Md Update Action: MDUpdateAction
  index, md_update_action = cme_globex_mdp3_sbe_v1_13.md_update_action.dissect(buffer, index, packet, parent)

  -- Md Entry Type Statistics: MDEntryTypeStatistics
  index, md_entry_type_statistics = cme_globex_mdp3_sbe_v1_13.md_entry_type_statistics.dissect(buffer, index, packet, parent)

  -- Padding 5: 5 Byte
  if show.padding then
    index, padding_5 = cme_globex_mdp3_sbe_v1_13.padding_5.dissect(buffer, index, packet, parent)
  else
    index = index + cme_globex_mdp3_sbe_v1_13.padding_5.size
  end

  return index
end

-- Dissect: Incremental Refresh Session Statistics Long Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_session_statistics_long_group.dissect = function(buffer, offset, packet, parent, incremental_refresh_session_statistics_long_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_session_statistics_long_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.incremental_refresh_session_statistics_long_group.fields(buffer, offset, packet, parent, incremental_refresh_session_statistics_long_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.incremental_refresh_session_statistics_long_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.incremental_refresh_session_statistics_long_group.fields(buffer, offset, packet, parent, incremental_refresh_session_statistics_long_group_index)
  end
end

-- ***********************************************************************
-- Incremental Refresh Session Statistics Long Groups: NoMDEntries Block

cme_globex_mdp3_sbe_v1_13.incremental_refresh_session_statistics_long_groups = {}

-- Calculate size of: Incremental Refresh Session Statistics Long Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_session_statistics_long_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local incremental_refresh_session_statistics_long_group_count = buffer(offset + index - 1, 1):uint()
  index = index + incremental_refresh_session_statistics_long_group_count * 32

  return index
end

-- Display: Incremental Refresh Session Statistics Long Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_session_statistics_long_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Session Statistics Long Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_session_statistics_long_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Incremental Refresh Session Statistics Long Group
  for incremental_refresh_session_statistics_long_group_index = 1, num_in_group do
    index, incremental_refresh_session_statistics_long_group = cme_globex_mdp3_sbe_v1_13.incremental_refresh_session_statistics_long_group.dissect(buffer, index, packet, parent, incremental_refresh_session_statistics_long_group_index)
  end

  return index
end

-- Dissect: Incremental Refresh Session Statistics Long Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_session_statistics_long_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_session_statistics_long_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.incremental_refresh_session_statistics_long_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.incremental_refresh_session_statistics_long_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.incremental_refresh_session_statistics_long_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Incremental Refresh Session Statistics Long Qty

cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_session_statistics_long_qty = {}

-- Calculate size of: Md Incremental Refresh Session Statistics Long Qty
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_session_statistics_long_qty.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.transact_time.size

  index = index + cme_globex_mdp3_sbe_v1_13.match_event_indicator.size

  index = index + cme_globex_mdp3_sbe_v1_13.padding_2.size

  index = index + cme_globex_mdp3_sbe_v1_13.incremental_refresh_session_statistics_long_groups.size(buffer, offset + index)

  return index
end

-- Display: Md Incremental Refresh Session Statistics Long Qty
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_session_statistics_long_qty.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Incremental Refresh Session Statistics Long Qty
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_session_statistics_long_qty.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: uInt64
  index, transact_time = cme_globex_mdp3_sbe_v1_13.transact_time.dissect(buffer, index, packet, parent)

  -- Match Event Indicator: Struct of 8 fields
  index, match_event_indicator = cme_globex_mdp3_sbe_v1_13.match_event_indicator.dissect(buffer, index, packet, parent)

  -- Padding 2: 2 Byte
  if show.padding then
    index, padding_2 = cme_globex_mdp3_sbe_v1_13.padding_2.dissect(buffer, index, packet, parent)
  else
    index = index + cme_globex_mdp3_sbe_v1_13.padding_2.size
  end

  -- Incremental Refresh Session Statistics Long Groups: Struct of 2 fields
  index, incremental_refresh_session_statistics_long_groups = cme_globex_mdp3_sbe_v1_13.incremental_refresh_session_statistics_long_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Incremental Refresh Session Statistics Long Qty
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_session_statistics_long_qty.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_incremental_refresh_session_statistics_long_qty, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_session_statistics_long_qty.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_session_statistics_long_qty.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_session_statistics_long_qty.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Incremental Refresh Volume Long Group: Number of entries in Market Data message

cme_globex_mdp3_sbe_v1_13.incremental_refresh_volume_long_group = {}

-- Size: Incremental Refresh Volume Long Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_volume_long_group.size =
  cme_globex_mdp3_sbe_v1_13.md_entry_size.size + 
  cme_globex_mdp3_sbe_v1_13.security_id.size + 
  cme_globex_mdp3_sbe_v1_13.rpt_seq.size + 
  cme_globex_mdp3_sbe_v1_13.md_update_action.size + 
  cme_globex_mdp3_sbe_v1_13.padding_7.size

-- Display: Incremental Refresh Volume Long Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_volume_long_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Volume Long Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_volume_long_group.fields = function(buffer, offset, packet, parent, incremental_refresh_volume_long_group_index)
  local index = offset

  -- Implicit Incremental Refresh Volume Long Group Index
  if incremental_refresh_volume_long_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_volume_long_group_index, incremental_refresh_volume_long_group_index)
    tree.set_generated(iteration)
  end

  -- Md Entry Size: uInt64
  index, md_entry_size = cme_globex_mdp3_sbe_v1_13.md_entry_size.dissect(buffer, index, packet, parent)

  -- Security Id: Int32
  index, security_id = cme_globex_mdp3_sbe_v1_13.security_id.dissect(buffer, index, packet, parent)

  -- Rpt Seq: uInt32
  index, rpt_seq = cme_globex_mdp3_sbe_v1_13.rpt_seq.dissect(buffer, index, packet, parent)

  -- Md Update Action: MDUpdateAction
  index, md_update_action = cme_globex_mdp3_sbe_v1_13.md_update_action.dissect(buffer, index, packet, parent)

  -- Padding 7: 7 Byte
  if show.padding then
    index, padding_7 = cme_globex_mdp3_sbe_v1_13.padding_7.dissect(buffer, index, packet, parent)
  else
    index = index + cme_globex_mdp3_sbe_v1_13.padding_7.size
  end

  return index
end

-- Dissect: Incremental Refresh Volume Long Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_volume_long_group.dissect = function(buffer, offset, packet, parent, incremental_refresh_volume_long_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_volume_long_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.incremental_refresh_volume_long_group.fields(buffer, offset, packet, parent, incremental_refresh_volume_long_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.incremental_refresh_volume_long_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.incremental_refresh_volume_long_group.fields(buffer, offset, packet, parent, incremental_refresh_volume_long_group_index)
  end
end

-- ***********************************************************************
-- Incremental Refresh Volume Long Groups: NoMDEntries Block

cme_globex_mdp3_sbe_v1_13.incremental_refresh_volume_long_groups = {}

-- Calculate size of: Incremental Refresh Volume Long Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_volume_long_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local incremental_refresh_volume_long_group_count = buffer(offset + index - 1, 1):uint()
  index = index + incremental_refresh_volume_long_group_count * 24

  return index
end

-- Display: Incremental Refresh Volume Long Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_volume_long_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Volume Long Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_volume_long_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Incremental Refresh Volume Long Group
  for incremental_refresh_volume_long_group_index = 1, num_in_group do
    index, incremental_refresh_volume_long_group = cme_globex_mdp3_sbe_v1_13.incremental_refresh_volume_long_group.dissect(buffer, index, packet, parent, incremental_refresh_volume_long_group_index)
  end

  return index
end

-- Dissect: Incremental Refresh Volume Long Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_volume_long_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_volume_long_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.incremental_refresh_volume_long_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.incremental_refresh_volume_long_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.incremental_refresh_volume_long_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Incremental Refresh Volume Long Qty

cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_volume_long_qty = {}

-- Calculate size of: Md Incremental Refresh Volume Long Qty
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_volume_long_qty.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.transact_time.size

  index = index + cme_globex_mdp3_sbe_v1_13.match_event_indicator.size

  index = index + cme_globex_mdp3_sbe_v1_13.padding_2.size

  index = index + cme_globex_mdp3_sbe_v1_13.incremental_refresh_volume_long_groups.size(buffer, offset + index)

  return index
end

-- Display: Md Incremental Refresh Volume Long Qty
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_volume_long_qty.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Incremental Refresh Volume Long Qty
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_volume_long_qty.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: uInt64
  index, transact_time = cme_globex_mdp3_sbe_v1_13.transact_time.dissect(buffer, index, packet, parent)

  -- Match Event Indicator: Struct of 8 fields
  index, match_event_indicator = cme_globex_mdp3_sbe_v1_13.match_event_indicator.dissect(buffer, index, packet, parent)

  -- Padding 2: 2 Byte
  if show.padding then
    index, padding_2 = cme_globex_mdp3_sbe_v1_13.padding_2.dissect(buffer, index, packet, parent)
  else
    index = index + cme_globex_mdp3_sbe_v1_13.padding_2.size
  end

  -- Incremental Refresh Volume Long Groups: Struct of 2 fields
  index, incremental_refresh_volume_long_groups = cme_globex_mdp3_sbe_v1_13.incremental_refresh_volume_long_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Incremental Refresh Volume Long Qty
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_volume_long_qty.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_incremental_refresh_volume_long_qty, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_volume_long_qty.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_volume_long_qty.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_volume_long_qty.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Incremental Refresh Trade Summary Long Order Id Group: Number of OrderID and LastQty entries in
-- Trade Summary message

cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_long_order_id_group = {}

-- Size: Incremental Refresh Trade Summary Long Order Id Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_long_order_id_group.size =
  cme_globex_mdp3_sbe_v1_13.order_id.size + 
  cme_globex_mdp3_sbe_v1_13.last_qty.size + 
  cme_globex_mdp3_sbe_v1_13.padding_4.size

-- Display: Incremental Refresh Trade Summary Long Order Id Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_long_order_id_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Trade Summary Long Order Id Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_long_order_id_group.fields = function(buffer, offset, packet, parent, incremental_refresh_trade_summary_long_order_id_group_index)
  local index = offset

  -- Implicit Incremental Refresh Trade Summary Long Order Id Group Index
  if incremental_refresh_trade_summary_long_order_id_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_trade_summary_long_order_id_group_index, incremental_refresh_trade_summary_long_order_id_group_index)
    tree.set_generated(iteration)
  end

  -- Order Id: uInt64
  index, order_id = cme_globex_mdp3_sbe_v1_13.order_id.dissect(buffer, index, packet, parent)

  -- Last Qty: Int32
  index, last_qty = cme_globex_mdp3_sbe_v1_13.last_qty.dissect(buffer, index, packet, parent)

  -- Padding 4: 4 Byte
  if show.padding then
    index, padding_4 = cme_globex_mdp3_sbe_v1_13.padding_4.dissect(buffer, index, packet, parent)
  else
    index = index + cme_globex_mdp3_sbe_v1_13.padding_4.size
  end

  return index
end

-- Dissect: Incremental Refresh Trade Summary Long Order Id Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_long_order_id_group.dissect = function(buffer, offset, packet, parent, incremental_refresh_trade_summary_long_order_id_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_trade_summary_long_order_id_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_long_order_id_group.fields(buffer, offset, packet, parent, incremental_refresh_trade_summary_long_order_id_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_long_order_id_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_long_order_id_group.fields(buffer, offset, packet, parent, incremental_refresh_trade_summary_long_order_id_group_index)
  end
end

-- ***********************************************************************
-- Group Size 8 Byte: 8 Byte aligned repeating group dimensions

cme_globex_mdp3_sbe_v1_13.group_size_8_byte = {}

-- Size: Group Size 8 Byte
cme_globex_mdp3_sbe_v1_13.group_size_8_byte.size =
  cme_globex_mdp3_sbe_v1_13.block_length.size + 
  cme_globex_mdp3_sbe_v1_13.padding_5.size + 
  cme_globex_mdp3_sbe_v1_13.num_in_group.size

-- Display: Group Size 8 Byte
cme_globex_mdp3_sbe_v1_13.group_size_8_byte.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Group Size 8 Byte
cme_globex_mdp3_sbe_v1_13.group_size_8_byte.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length: uint16
  index, block_length = cme_globex_mdp3_sbe_v1_13.block_length.dissect(buffer, index, packet, parent)

  -- Padding 5: 5 Byte
  if show.padding then
    index, padding_5 = cme_globex_mdp3_sbe_v1_13.padding_5.dissect(buffer, index, packet, parent)
  else
    index = index + cme_globex_mdp3_sbe_v1_13.padding_5.size
  end

  -- Num In Group: uint8
  index, num_in_group = cme_globex_mdp3_sbe_v1_13.num_in_group.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Group Size 8 Byte
cme_globex_mdp3_sbe_v1_13.group_size_8_byte.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.group_size_8_byte, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.group_size_8_byte.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.group_size_8_byte.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.group_size_8_byte.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Incremental Refresh Trade Summary Long Order Id Groups: NoOrderIDEntries Block

cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_long_order_id_groups = {}

-- Calculate size of: Incremental Refresh Trade Summary Long Order Id Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_long_order_id_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size_8_byte.size

  -- Calculate field size from count
  local incremental_refresh_trade_summary_long_order_id_group_count = buffer(offset + index - 1, 1):uint()
  index = index + incremental_refresh_trade_summary_long_order_id_group_count * 16

  return index
end

-- Display: Incremental Refresh Trade Summary Long Order Id Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_long_order_id_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Trade Summary Long Order Id Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_long_order_id_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size 8 Byte: Struct of 3 fields
  index, group_size_8_byte = cme_globex_mdp3_sbe_v1_13.group_size_8_byte.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Incremental Refresh Trade Summary Long Order Id Group
  for incremental_refresh_trade_summary_long_order_id_group_index = 1, num_in_group do
    index, incremental_refresh_trade_summary_long_order_id_group = cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_long_order_id_group.dissect(buffer, index, packet, parent, incremental_refresh_trade_summary_long_order_id_group_index)
  end

  return index
end

-- Dissect: Incremental Refresh Trade Summary Long Order Id Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_long_order_id_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_trade_summary_long_order_id_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_long_order_id_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_long_order_id_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_long_order_id_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Incremental Refresh Trade Summary Long Group: Number of Trade Summary entries

cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_long_group = {}

-- Size: Incremental Refresh Trade Summary Long Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_long_group.size =
  cme_globex_mdp3_sbe_v1_13.md_entry_px_ex.size + 
  cme_globex_mdp3_sbe_v1_13.md_entry_size.size + 
  cme_globex_mdp3_sbe_v1_13.security_id.size + 
  cme_globex_mdp3_sbe_v1_13.rpt_seq.size + 
  cme_globex_mdp3_sbe_v1_13.number_of_orders.size + 
  cme_globex_mdp3_sbe_v1_13.md_trade_entry.size + 
  cme_globex_mdp3_sbe_v1_13.aggressor_side.size + 
  cme_globex_mdp3_sbe_v1_13.md_update_action.size + 
  cme_globex_mdp3_sbe_v1_13.padding_6.size

-- Display: Incremental Refresh Trade Summary Long Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_long_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Trade Summary Long Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_long_group.fields = function(buffer, offset, packet, parent, incremental_refresh_trade_summary_long_group_index)
  local index = offset

  -- Implicit Incremental Refresh Trade Summary Long Group Index
  if incremental_refresh_trade_summary_long_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_trade_summary_long_group_index, incremental_refresh_trade_summary_long_group_index)
    tree.set_generated(iteration)
  end

  -- Md Entry Px Ex: PRICE9
  index, md_entry_px_ex = cme_globex_mdp3_sbe_v1_13.md_entry_px_ex.dissect(buffer, index, packet, parent)

  -- Md Entry Size: uInt64
  index, md_entry_size = cme_globex_mdp3_sbe_v1_13.md_entry_size.dissect(buffer, index, packet, parent)

  -- Security Id: Int32
  index, security_id = cme_globex_mdp3_sbe_v1_13.security_id.dissect(buffer, index, packet, parent)

  -- Rpt Seq: uInt32
  index, rpt_seq = cme_globex_mdp3_sbe_v1_13.rpt_seq.dissect(buffer, index, packet, parent)

  -- Number Of Orders: Int32
  index, number_of_orders = cme_globex_mdp3_sbe_v1_13.number_of_orders.dissect(buffer, index, packet, parent)

  -- Md Trade Entry: uInt32
  index, md_trade_entry = cme_globex_mdp3_sbe_v1_13.md_trade_entry.dissect(buffer, index, packet, parent)

  -- Aggressor Side: AggressorSide
  index, aggressor_side = cme_globex_mdp3_sbe_v1_13.aggressor_side.dissect(buffer, index, packet, parent)

  -- Md Update Action: MDUpdateAction
  index, md_update_action = cme_globex_mdp3_sbe_v1_13.md_update_action.dissect(buffer, index, packet, parent)

  -- Padding 6: 6 Byte
  if show.padding then
    index, padding_6 = cme_globex_mdp3_sbe_v1_13.padding_6.dissect(buffer, index, packet, parent)
  else
    index = index + cme_globex_mdp3_sbe_v1_13.padding_6.size
  end

  return index
end

-- Dissect: Incremental Refresh Trade Summary Long Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_long_group.dissect = function(buffer, offset, packet, parent, incremental_refresh_trade_summary_long_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_trade_summary_long_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_long_group.fields(buffer, offset, packet, parent, incremental_refresh_trade_summary_long_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_long_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_long_group.fields(buffer, offset, packet, parent, incremental_refresh_trade_summary_long_group_index)
  end
end

-- ***********************************************************************
-- Incremental Refresh Trade Summary Long Groups: NoMDEntries Block

cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_long_groups = {}

-- Calculate size of: Incremental Refresh Trade Summary Long Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_long_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local incremental_refresh_trade_summary_long_group_count = buffer(offset + index - 1, 1):uint()
  index = index + incremental_refresh_trade_summary_long_group_count * 40

  return index
end

-- Display: Incremental Refresh Trade Summary Long Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_long_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Trade Summary Long Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_long_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Incremental Refresh Trade Summary Long Group
  for incremental_refresh_trade_summary_long_group_index = 1, num_in_group do
    index, incremental_refresh_trade_summary_long_group = cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_long_group.dissect(buffer, index, packet, parent, incremental_refresh_trade_summary_long_group_index)
  end

  return index
end

-- Dissect: Incremental Refresh Trade Summary Long Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_long_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_trade_summary_long_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_long_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_long_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_long_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Incremental Refresh Trade Summary Long Qty

cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_trade_summary_long_qty = {}

-- Calculate size of: Md Incremental Refresh Trade Summary Long Qty
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_trade_summary_long_qty.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.transact_time.size

  index = index + cme_globex_mdp3_sbe_v1_13.match_event_indicator.size

  index = index + cme_globex_mdp3_sbe_v1_13.padding_2.size

  index = index + cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_long_groups.size(buffer, offset + index)

  index = index + cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_long_order_id_groups.size(buffer, offset + index)

  return index
end

-- Display: Md Incremental Refresh Trade Summary Long Qty
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_trade_summary_long_qty.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Incremental Refresh Trade Summary Long Qty
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_trade_summary_long_qty.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: uInt64
  index, transact_time = cme_globex_mdp3_sbe_v1_13.transact_time.dissect(buffer, index, packet, parent)

  -- Match Event Indicator: Struct of 8 fields
  index, match_event_indicator = cme_globex_mdp3_sbe_v1_13.match_event_indicator.dissect(buffer, index, packet, parent)

  -- Padding 2: 2 Byte
  if show.padding then
    index, padding_2 = cme_globex_mdp3_sbe_v1_13.padding_2.dissect(buffer, index, packet, parent)
  else
    index = index + cme_globex_mdp3_sbe_v1_13.padding_2.size
  end

  -- Incremental Refresh Trade Summary Long Groups: Struct of 2 fields
  index, incremental_refresh_trade_summary_long_groups = cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_long_groups.dissect(buffer, index, packet, parent)

  -- Incremental Refresh Trade Summary Long Order Id Groups: Struct of 2 fields
  index, incremental_refresh_trade_summary_long_order_id_groups = cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_long_order_id_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Incremental Refresh Trade Summary Long Qty
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_trade_summary_long_qty.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_incremental_refresh_trade_summary_long_qty, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_trade_summary_long_qty.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_trade_summary_long_qty.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_trade_summary_long_qty.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Incremental Refresh Book Long Order Id Group: Number of OrderID entries

cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_long_order_id_group = {}

-- Size: Incremental Refresh Book Long Order Id Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_long_order_id_group.size =
  cme_globex_mdp3_sbe_v1_13.order_id.size + 
  cme_globex_mdp3_sbe_v1_13.md_order_priority_optional.size + 
  cme_globex_mdp3_sbe_v1_13.md_display_qty_optional.size + 
  cme_globex_mdp3_sbe_v1_13.reference_id.size + 
  cme_globex_mdp3_sbe_v1_13.order_update_action.size + 
  cme_globex_mdp3_sbe_v1_13.padding_2.size

-- Display: Incremental Refresh Book Long Order Id Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_long_order_id_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Book Long Order Id Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_long_order_id_group.fields = function(buffer, offset, packet, parent, incremental_refresh_book_long_order_id_group_index)
  local index = offset

  -- Implicit Incremental Refresh Book Long Order Id Group Index
  if incremental_refresh_book_long_order_id_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_book_long_order_id_group_index, incremental_refresh_book_long_order_id_group_index)
    tree.set_generated(iteration)
  end

  -- Order Id: uInt64
  index, order_id = cme_globex_mdp3_sbe_v1_13.order_id.dissect(buffer, index, packet, parent)

  -- Md Order Priority Optional: uInt64NULL
  index, md_order_priority_optional = cme_globex_mdp3_sbe_v1_13.md_order_priority_optional.dissect(buffer, index, packet, parent)

  -- Md Display Qty Optional: Int32NULL
  index, md_display_qty_optional = cme_globex_mdp3_sbe_v1_13.md_display_qty_optional.dissect(buffer, index, packet, parent)

  -- Reference Id: uInt8NULL
  index, reference_id = cme_globex_mdp3_sbe_v1_13.reference_id.dissect(buffer, index, packet, parent)

  -- Order Update Action: OrderUpdateAction
  index, order_update_action = cme_globex_mdp3_sbe_v1_13.order_update_action.dissect(buffer, index, packet, parent)

  -- Padding 2: 2 Byte
  if show.padding then
    index, padding_2 = cme_globex_mdp3_sbe_v1_13.padding_2.dissect(buffer, index, packet, parent)
  else
    index = index + cme_globex_mdp3_sbe_v1_13.padding_2.size
  end

  return index
end

-- Dissect: Incremental Refresh Book Long Order Id Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_long_order_id_group.dissect = function(buffer, offset, packet, parent, incremental_refresh_book_long_order_id_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_book_long_order_id_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_long_order_id_group.fields(buffer, offset, packet, parent, incremental_refresh_book_long_order_id_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_long_order_id_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_long_order_id_group.fields(buffer, offset, packet, parent, incremental_refresh_book_long_order_id_group_index)
  end
end

-- ***********************************************************************
-- Incremental Refresh Book Long Order Id Groups: NoOrderIDEntries Block

cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_long_order_id_groups = {}

-- Calculate size of: Incremental Refresh Book Long Order Id Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_long_order_id_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size_8_byte.size

  -- Calculate field size from count
  local incremental_refresh_book_long_order_id_group_count = buffer(offset + index - 1, 1):uint()
  index = index + incremental_refresh_book_long_order_id_group_count * 24

  return index
end

-- Display: Incremental Refresh Book Long Order Id Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_long_order_id_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Book Long Order Id Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_long_order_id_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size 8 Byte: Struct of 3 fields
  index, group_size_8_byte = cme_globex_mdp3_sbe_v1_13.group_size_8_byte.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Incremental Refresh Book Long Order Id Group
  for incremental_refresh_book_long_order_id_group_index = 1, num_in_group do
    index, incremental_refresh_book_long_order_id_group = cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_long_order_id_group.dissect(buffer, index, packet, parent, incremental_refresh_book_long_order_id_group_index)
  end

  return index
end

-- Dissect: Incremental Refresh Book Long Order Id Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_long_order_id_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_book_long_order_id_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_long_order_id_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_long_order_id_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_long_order_id_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Incremental Refresh Book Long Group: Number of entries in Market Data message.

cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_long_group = {}

-- Size: Incremental Refresh Book Long Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_long_group.size =
  cme_globex_mdp3_sbe_v1_13.md_entry_px_optional_ex.size + 
  cme_globex_mdp3_sbe_v1_13.md_entry_size_optional.size + 
  cme_globex_mdp3_sbe_v1_13.security_id.size + 
  cme_globex_mdp3_sbe_v1_13.rpt_seq.size + 
  cme_globex_mdp3_sbe_v1_13.number_of_orders_optional.size + 
  cme_globex_mdp3_sbe_v1_13.md_price_level.size + 
  cme_globex_mdp3_sbe_v1_13.md_update_action.size + 
  cme_globex_mdp3_sbe_v1_13.md_entry_type_book.size + 
  cme_globex_mdp3_sbe_v1_13.padding_1.size

-- Display: Incremental Refresh Book Long Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_long_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Book Long Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_long_group.fields = function(buffer, offset, packet, parent, incremental_refresh_book_long_group_index)
  local index = offset

  -- Implicit Incremental Refresh Book Long Group Index
  if incremental_refresh_book_long_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_book_long_group_index, incremental_refresh_book_long_group_index)
    tree.set_generated(iteration)
  end

  -- Md Entry Px Optional Ex: PRICENULL9
  index, md_entry_px_optional_ex = cme_globex_mdp3_sbe_v1_13.md_entry_px_optional_ex.dissect(buffer, index, packet, parent)

  -- Md Entry Size Optional: uInt64NULL
  index, md_entry_size_optional = cme_globex_mdp3_sbe_v1_13.md_entry_size_optional.dissect(buffer, index, packet, parent)

  -- Security Id: Int32
  index, security_id = cme_globex_mdp3_sbe_v1_13.security_id.dissect(buffer, index, packet, parent)

  -- Rpt Seq: uInt32
  index, rpt_seq = cme_globex_mdp3_sbe_v1_13.rpt_seq.dissect(buffer, index, packet, parent)

  -- Number Of Orders Optional: Int32NULL
  index, number_of_orders_optional = cme_globex_mdp3_sbe_v1_13.number_of_orders_optional.dissect(buffer, index, packet, parent)

  -- Md Price Level: uInt8
  index, md_price_level = cme_globex_mdp3_sbe_v1_13.md_price_level.dissect(buffer, index, packet, parent)

  -- Md Update Action: MDUpdateAction
  index, md_update_action = cme_globex_mdp3_sbe_v1_13.md_update_action.dissect(buffer, index, packet, parent)

  -- Md Entry Type Book: MDEntryTypeBook
  index, md_entry_type_book = cme_globex_mdp3_sbe_v1_13.md_entry_type_book.dissect(buffer, index, packet, parent)

  -- Padding 1: 1 Byte
  if show.padding then
    index, padding_1 = cme_globex_mdp3_sbe_v1_13.padding_1.dissect(buffer, index, packet, parent)
  else
    index = index + cme_globex_mdp3_sbe_v1_13.padding_1.size
  end

  return index
end

-- Dissect: Incremental Refresh Book Long Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_long_group.dissect = function(buffer, offset, packet, parent, incremental_refresh_book_long_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_book_long_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_long_group.fields(buffer, offset, packet, parent, incremental_refresh_book_long_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_long_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_long_group.fields(buffer, offset, packet, parent, incremental_refresh_book_long_group_index)
  end
end

-- ***********************************************************************
-- Incremental Refresh Book Long Groups: NoMDEntries Block

cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_long_groups = {}

-- Calculate size of: Incremental Refresh Book Long Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_long_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local incremental_refresh_book_long_group_count = buffer(offset + index - 1, 1):uint()
  index = index + incremental_refresh_book_long_group_count * 32

  return index
end

-- Display: Incremental Refresh Book Long Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_long_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Book Long Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_long_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Incremental Refresh Book Long Group
  for incremental_refresh_book_long_group_index = 1, num_in_group do
    index, incremental_refresh_book_long_group = cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_long_group.dissect(buffer, index, packet, parent, incremental_refresh_book_long_group_index)
  end

  return index
end

-- Dissect: Incremental Refresh Book Long Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_long_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_book_long_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_long_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_long_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_long_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Incremental Refresh Book Long Qty

cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_book_long_qty = {}

-- Calculate size of: Md Incremental Refresh Book Long Qty
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_book_long_qty.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.transact_time.size

  index = index + cme_globex_mdp3_sbe_v1_13.match_event_indicator.size

  index = index + cme_globex_mdp3_sbe_v1_13.padding_2.size

  index = index + cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_long_groups.size(buffer, offset + index)

  index = index + cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_long_order_id_groups.size(buffer, offset + index)

  return index
end

-- Display: Md Incremental Refresh Book Long Qty
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_book_long_qty.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Incremental Refresh Book Long Qty
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_book_long_qty.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: uInt64
  index, transact_time = cme_globex_mdp3_sbe_v1_13.transact_time.dissect(buffer, index, packet, parent)

  -- Match Event Indicator: Struct of 8 fields
  index, match_event_indicator = cme_globex_mdp3_sbe_v1_13.match_event_indicator.dissect(buffer, index, packet, parent)

  -- Padding 2: 2 Byte
  if show.padding then
    index, padding_2 = cme_globex_mdp3_sbe_v1_13.padding_2.dissect(buffer, index, packet, parent)
  else
    index = index + cme_globex_mdp3_sbe_v1_13.padding_2.size
  end

  -- Incremental Refresh Book Long Groups: Struct of 2 fields
  index, incremental_refresh_book_long_groups = cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_long_groups.dissect(buffer, index, packet, parent)

  -- Incremental Refresh Book Long Order Id Groups: Struct of 2 fields
  index, incremental_refresh_book_long_order_id_groups = cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_long_order_id_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Incremental Refresh Book Long Qty
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_book_long_qty.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_incremental_refresh_book_long_qty, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_book_long_qty.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_book_long_qty.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_book_long_qty.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading Sessions Group: Number of scheduled Trading Dates

cme_globex_mdp3_sbe_v1_13.trading_sessions_group = {}

-- Size: Trading Sessions Group
cme_globex_mdp3_sbe_v1_13.trading_sessions_group.size =
  cme_globex_mdp3_sbe_v1_13.trade_date.size + 
  cme_globex_mdp3_sbe_v1_13.settl_date.size + 
  cme_globex_mdp3_sbe_v1_13.maturity_date.size + 
  cme_globex_mdp3_sbe_v1_13.security_alt_id.size

-- Display: Trading Sessions Group
cme_globex_mdp3_sbe_v1_13.trading_sessions_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Sessions Group
cme_globex_mdp3_sbe_v1_13.trading_sessions_group.fields = function(buffer, offset, packet, parent, trading_sessions_group_index)
  local index = offset

  -- Implicit Trading Sessions Group Index
  if trading_sessions_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.trading_sessions_group_index, trading_sessions_group_index)
    tree.set_generated(iteration)
  end

  -- Trade Date: LocalMktDate
  index, trade_date = cme_globex_mdp3_sbe_v1_13.trade_date.dissect(buffer, index, packet, parent)

  -- Settl Date: LocalMktDate
  index, settl_date = cme_globex_mdp3_sbe_v1_13.settl_date.dissect(buffer, index, packet, parent)

  -- Maturity Date: LocalMktDate
  index, maturity_date = cme_globex_mdp3_sbe_v1_13.maturity_date.dissect(buffer, index, packet, parent)

  -- Security Alt Id: String12
  index, security_alt_id = cme_globex_mdp3_sbe_v1_13.security_alt_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading Sessions Group
cme_globex_mdp3_sbe_v1_13.trading_sessions_group.dissect = function(buffer, offset, packet, parent, trading_sessions_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.trading_sessions_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.trading_sessions_group.fields(buffer, offset, packet, parent, trading_sessions_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.trading_sessions_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.trading_sessions_group.fields(buffer, offset, packet, parent, trading_sessions_group_index)
  end
end

-- ***********************************************************************
-- Trading Sessions Groups: NoTradingSessions Block

cme_globex_mdp3_sbe_v1_13.trading_sessions_groups = {}

-- Calculate size of: Trading Sessions Groups
cme_globex_mdp3_sbe_v1_13.trading_sessions_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local trading_sessions_group_count = buffer(offset + index - 1, 1):uint()
  index = index + trading_sessions_group_count * 18

  return index
end

-- Display: Trading Sessions Groups
cme_globex_mdp3_sbe_v1_13.trading_sessions_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Sessions Groups
cme_globex_mdp3_sbe_v1_13.trading_sessions_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Trading Sessions Group
  for trading_sessions_group_index = 1, num_in_group do
    index, trading_sessions_group = cme_globex_mdp3_sbe_v1_13.trading_sessions_group.dissect(buffer, index, packet, parent, trading_sessions_group_index)
  end

  return index
end

-- Dissect: Trading Sessions Groups
cme_globex_mdp3_sbe_v1_13.trading_sessions_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.trading_sessions_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.trading_sessions_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.trading_sessions_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.trading_sessions_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fx Lot Type Rules Group: Number of LotTypeRules entries

cme_globex_mdp3_sbe_v1_13.fx_lot_type_rules_group = {}

-- Size: Fx Lot Type Rules Group
cme_globex_mdp3_sbe_v1_13.fx_lot_type_rules_group.size =
  cme_globex_mdp3_sbe_v1_13.lot_type.size + 
  cme_globex_mdp3_sbe_v1_13.fx_min_lot_size.size

-- Display: Fx Lot Type Rules Group
cme_globex_mdp3_sbe_v1_13.fx_lot_type_rules_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fx Lot Type Rules Group
cme_globex_mdp3_sbe_v1_13.fx_lot_type_rules_group.fields = function(buffer, offset, packet, parent, fx_lot_type_rules_group_index)
  local index = offset

  -- Implicit Fx Lot Type Rules Group Index
  if fx_lot_type_rules_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.fx_lot_type_rules_group_index, fx_lot_type_rules_group_index)
    tree.set_generated(iteration)
  end

  -- Lot Type: Int8
  index, lot_type = cme_globex_mdp3_sbe_v1_13.lot_type.dissect(buffer, index, packet, parent)

  -- Fx Min Lot Size: uInt64
  index, fx_min_lot_size = cme_globex_mdp3_sbe_v1_13.fx_min_lot_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fx Lot Type Rules Group
cme_globex_mdp3_sbe_v1_13.fx_lot_type_rules_group.dissect = function(buffer, offset, packet, parent, fx_lot_type_rules_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.fx_lot_type_rules_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.fx_lot_type_rules_group.fields(buffer, offset, packet, parent, fx_lot_type_rules_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.fx_lot_type_rules_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.fx_lot_type_rules_group.fields(buffer, offset, packet, parent, fx_lot_type_rules_group_index)
  end
end

-- ***********************************************************************
-- Fx Lot Type Rules Groups: NoLotTypeRules Block

cme_globex_mdp3_sbe_v1_13.fx_lot_type_rules_groups = {}

-- Calculate size of: Fx Lot Type Rules Groups
cme_globex_mdp3_sbe_v1_13.fx_lot_type_rules_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local fx_lot_type_rules_group_count = buffer(offset + index - 1, 1):uint()
  index = index + fx_lot_type_rules_group_count * 9

  return index
end

-- Display: Fx Lot Type Rules Groups
cme_globex_mdp3_sbe_v1_13.fx_lot_type_rules_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fx Lot Type Rules Groups
cme_globex_mdp3_sbe_v1_13.fx_lot_type_rules_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Fx Lot Type Rules Group
  for fx_lot_type_rules_group_index = 1, num_in_group do
    index, fx_lot_type_rules_group = cme_globex_mdp3_sbe_v1_13.fx_lot_type_rules_group.dissect(buffer, index, packet, parent, fx_lot_type_rules_group_index)
  end

  return index
end

-- Dissect: Fx Lot Type Rules Groups
cme_globex_mdp3_sbe_v1_13.fx_lot_type_rules_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.fx_lot_type_rules_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.fx_lot_type_rules_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.fx_lot_type_rules_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.fx_lot_type_rules_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Inst Attrib Value: InstAttribValue bit set

cme_globex_mdp3_sbe_v1_13.inst_attrib_value = {}

-- Size: Inst Attrib Value
cme_globex_mdp3_sbe_v1_13.inst_attrib_value.size = 4

-- Parse: Inst Attrib Value
cme_globex_mdp3_sbe_v1_13.inst_attrib_value.parse = TvbRange.le_uint

-- Display: Inst Attrib Value
cme_globex_mdp3_sbe_v1_13.inst_attrib_value.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Electronic Match Eligible flag set?
  if bit.band(value, 0x00000001) ~= 0 then
    flags[#flags + 1] = "Electronic Match Eligible"
  end
  -- Is Order Cross Eligible flag set?
  if bit.band(value, 0x00000002) ~= 0 then
    flags[#flags + 1] = "Order Cross Eligible"
  end
  -- Is Block Trade Eligible flag set?
  if bit.band(value, 0x00000004) ~= 0 then
    flags[#flags + 1] = "Block Trade Eligible"
  end
  -- Is Efp Eligible flag set?
  if bit.band(value, 0x00000008) ~= 0 then
    flags[#flags + 1] = "Efp Eligible"
  end
  -- Is Ebf Eligible flag set?
  if bit.band(value, 0x00000010) ~= 0 then
    flags[#flags + 1] = "Ebf Eligible"
  end
  -- Is Efs Eligible flag set?
  if bit.band(value, 0x00000020) ~= 0 then
    flags[#flags + 1] = "Efs Eligible"
  end
  -- Is Efr Eligible flag set?
  if bit.band(value, 0x00000040) ~= 0 then
    flags[#flags + 1] = "Efr Eligible"
  end
  -- Is Otc Eligible flag set?
  if bit.band(value, 0x00000080) ~= 0 then
    flags[#flags + 1] = "Otc Eligible"
  end
  -- Is ILink Indicative Mass Quoting Eligible flag set?
  if bit.band(value, 0x00000100) ~= 0 then
    flags[#flags + 1] = "ILink Indicative Mass Quoting Eligible"
  end
  -- Is Negative Strike Eligible flag set?
  if bit.band(value, 0x00000200) ~= 0 then
    flags[#flags + 1] = "Negative Strike Eligible"
  end
  -- Is Negative Price Outright Eligible flag set?
  if bit.band(value, 0x00000400) ~= 0 then
    flags[#flags + 1] = "Negative Price Outright Eligible"
  end
  -- Is Is Fractional flag set?
  if bit.band(value, 0x00000800) ~= 0 then
    flags[#flags + 1] = "Is Fractional"
  end
  -- Is Volatility Quoted Option flag set?
  if bit.band(value, 0x00001000) ~= 0 then
    flags[#flags + 1] = "Volatility Quoted Option"
  end
  -- Is Rfq Cross Eligible flag set?
  if bit.band(value, 0x00002000) ~= 0 then
    flags[#flags + 1] = "Rfq Cross Eligible"
  end
  -- Is Zero Price Outright Eligible flag set?
  if bit.band(value, 0x00004000) ~= 0 then
    flags[#flags + 1] = "Zero Price Outright Eligible"
  end
  -- Is Decaying Product Eligibility flag set?
  if bit.band(value, 0x00008000) ~= 0 then
    flags[#flags + 1] = "Decaying Product Eligibility"
  end
  -- Is Variable Product Eligibility flag set?
  if bit.band(value, 0x00010000) ~= 0 then
    flags[#flags + 1] = "Variable Product Eligibility"
  end
  -- Is Daily Product Eligibility flag set?
  if bit.band(value, 0x00020000) ~= 0 then
    flags[#flags + 1] = "Daily Product Eligibility"
  end
  -- Is Gt Orders Eligibility flag set?
  if bit.band(value, 0x00040000) ~= 0 then
    flags[#flags + 1] = "Gt Orders Eligibility"
  end
  -- Is Implied Matching Eligibility flag set?
  if bit.band(value, 0x00080000) ~= 0 then
    flags[#flags + 1] = "Implied Matching Eligibility"
  end
  -- Is Triangulation Eligible flag set?
  if bit.band(value, 0x00100000) ~= 0 then
    flags[#flags + 1] = "Triangulation Eligible"
  end
  -- Is Variable Cab Eligible flag set?
  if bit.band(value, 0x00200000) ~= 0 then
    flags[#flags + 1] = "Variable Cab Eligible"
  end
  -- Is Inverted Book flag set?
  if bit.band(value, 0x00400000) ~= 0 then
    flags[#flags + 1] = "Inverted Book"
  end
  -- Is Is Aon Instrument flag set?
  if bit.band(value, 0x00800000) ~= 0 then
    flags[#flags + 1] = "Is Aon Instrument"
  end
  -- Is Sef Regulated flag set?
  if bit.band(value, 0x01000000) ~= 0 then
    flags[#flags + 1] = "Sef Regulated"
  end
  -- Is Mtf Regulated flag set?
  if bit.band(value, 0x02000000) ~= 0 then
    flags[#flags + 1] = "Mtf Regulated"
  end
  -- Is Efix Instrument flag set?
  if bit.band(value, 0x04000000) ~= 0 then
    flags[#flags + 1] = "Efix Instrument"
  end
  -- Is Hedge Instrument flag set?
  if bit.band(value, 0x08000000) ~= 0 then
    flags[#flags + 1] = "Hedge Instrument"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Inst Attrib Value
cme_globex_mdp3_sbe_v1_13.inst_attrib_value.bits = function(range, value, packet, parent)

  -- Electronic Match Eligible: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.electronic_match_eligible, range, value)

  -- Order Cross Eligible: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.order_cross_eligible, range, value)

  -- Block Trade Eligible: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.block_trade_eligible, range, value)

  -- Efp Eligible: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.efp_eligible, range, value)

  -- Ebf Eligible: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.ebf_eligible, range, value)

  -- Efs Eligible: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.efs_eligible, range, value)

  -- Efr Eligible: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.efr_eligible, range, value)

  -- Otc Eligible: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.otc_eligible, range, value)

  -- ILink Indicative Mass Quoting Eligible: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.ilink_indicative_mass_quoting_eligible, range, value)

  -- Negative Strike Eligible: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.negative_strike_eligible, range, value)

  -- Negative Price Outright Eligible: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.negative_price_outright_eligible, range, value)

  -- Is Fractional: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.is_fractional, range, value)

  -- Volatility Quoted Option: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.volatility_quoted_option, range, value)

  -- Rfq Cross Eligible: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.rfq_cross_eligible, range, value)

  -- Zero Price Outright Eligible: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.zero_price_outright_eligible, range, value)

  -- Decaying Product Eligibility: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.decaying_product_eligibility, range, value)

  -- Variable Product Eligibility: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.variable_product_eligibility, range, value)

  -- Daily Product Eligibility: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.daily_product_eligibility, range, value)

  -- Gt Orders Eligibility: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.gt_orders_eligibility, range, value)

  -- Implied Matching Eligibility: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.implied_matching_eligibility, range, value)

  -- Triangulation Eligible: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.triangulation_eligible, range, value)

  -- Variable Cab Eligible: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.variable_cab_eligible, range, value)

  -- Inverted Book: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.inverted_book, range, value)

  -- Is Aon Instrument: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.is_aon_instrument, range, value)

  -- Sef Regulated: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.sef_regulated, range, value)

  -- Mtf Regulated: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.mtf_regulated, range, value)

  -- Efix Instrument: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.efix_instrument, range, value)

  -- Hedge Instrument: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.hedge_instrument, range, value)

  -- Reserved 29 To 32: 4 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.reserved_29_to_32, range, value)
end

-- Dissect: Inst Attrib Value
cme_globex_mdp3_sbe_v1_13.inst_attrib_value.dissect = function(buffer, offset, packet, parent)
  local size = cme_globex_mdp3_sbe_v1_13.inst_attrib_value.size
  local range = buffer(offset, size)
  local value = cme_globex_mdp3_sbe_v1_13.inst_attrib_value.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.inst_attrib_value.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.inst_attrib_value, range, display)

  if show.structs then
    cme_globex_mdp3_sbe_v1_13.inst_attrib_value.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Inst Attrib Group: Number of repeating InstrAttribType entries

cme_globex_mdp3_sbe_v1_13.inst_attrib_group = {}

-- Size: Inst Attrib Group
cme_globex_mdp3_sbe_v1_13.inst_attrib_group.size =
  cme_globex_mdp3_sbe_v1_13.inst_attrib_value.size

-- Display: Inst Attrib Group
cme_globex_mdp3_sbe_v1_13.inst_attrib_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Inst Attrib Group
cme_globex_mdp3_sbe_v1_13.inst_attrib_group.fields = function(buffer, offset, packet, parent, inst_attrib_group_index)
  local index = offset

  -- Implicit Inst Attrib Group Index
  if inst_attrib_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.inst_attrib_group_index, inst_attrib_group_index)
    tree.set_generated(iteration)
  end

  -- Inst Attrib Value: Struct of 29 fields
  index, inst_attrib_value = cme_globex_mdp3_sbe_v1_13.inst_attrib_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Inst Attrib Group
cme_globex_mdp3_sbe_v1_13.inst_attrib_group.dissect = function(buffer, offset, packet, parent, inst_attrib_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.inst_attrib_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.inst_attrib_group.fields(buffer, offset, packet, parent, inst_attrib_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.inst_attrib_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.inst_attrib_group.fields(buffer, offset, packet, parent, inst_attrib_group_index)
  end
end

-- ***********************************************************************
-- Inst Attrib Groups: NoInstAttrib Block

cme_globex_mdp3_sbe_v1_13.inst_attrib_groups = {}

-- Calculate size of: Inst Attrib Groups
cme_globex_mdp3_sbe_v1_13.inst_attrib_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local inst_attrib_group_count = buffer(offset + index - 1, 1):uint()
  index = index + inst_attrib_group_count * 4

  return index
end

-- Display: Inst Attrib Groups
cme_globex_mdp3_sbe_v1_13.inst_attrib_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Inst Attrib Groups
cme_globex_mdp3_sbe_v1_13.inst_attrib_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Inst Attrib Group
  for inst_attrib_group_index = 1, num_in_group do
    index, inst_attrib_group = cme_globex_mdp3_sbe_v1_13.inst_attrib_group.dissect(buffer, index, packet, parent, inst_attrib_group_index)
  end

  return index
end

-- Dissect: Inst Attrib Groups
cme_globex_mdp3_sbe_v1_13.inst_attrib_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.inst_attrib_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.inst_attrib_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.inst_attrib_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.inst_attrib_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Feed Types Group: Number of repeating FeedType entries

cme_globex_mdp3_sbe_v1_13.feed_types_group = {}

-- Size: Feed Types Group
cme_globex_mdp3_sbe_v1_13.feed_types_group.size =
  cme_globex_mdp3_sbe_v1_13.md_feed_type.size + 
  cme_globex_mdp3_sbe_v1_13.market_depth.size

-- Display: Feed Types Group
cme_globex_mdp3_sbe_v1_13.feed_types_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Feed Types Group
cme_globex_mdp3_sbe_v1_13.feed_types_group.fields = function(buffer, offset, packet, parent, feed_types_group_index)
  local index = offset

  -- Implicit Feed Types Group Index
  if feed_types_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.feed_types_group_index, feed_types_group_index)
    tree.set_generated(iteration)
  end

  -- Md Feed Type: MDFeedType
  index, md_feed_type = cme_globex_mdp3_sbe_v1_13.md_feed_type.dissect(buffer, index, packet, parent)

  -- Market Depth: Int8
  index, market_depth = cme_globex_mdp3_sbe_v1_13.market_depth.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Feed Types Group
cme_globex_mdp3_sbe_v1_13.feed_types_group.dissect = function(buffer, offset, packet, parent, feed_types_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.feed_types_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.feed_types_group.fields(buffer, offset, packet, parent, feed_types_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.feed_types_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.feed_types_group.fields(buffer, offset, packet, parent, feed_types_group_index)
  end
end

-- ***********************************************************************
-- Feed Types Groups: NoMDFeedTypes Block

cme_globex_mdp3_sbe_v1_13.feed_types_groups = {}

-- Calculate size of: Feed Types Groups
cme_globex_mdp3_sbe_v1_13.feed_types_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local feed_types_group_count = buffer(offset + index - 1, 1):uint()
  index = index + feed_types_group_count * 4

  return index
end

-- Display: Feed Types Groups
cme_globex_mdp3_sbe_v1_13.feed_types_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Feed Types Groups
cme_globex_mdp3_sbe_v1_13.feed_types_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Feed Types Group
  for feed_types_group_index = 1, num_in_group do
    index, feed_types_group = cme_globex_mdp3_sbe_v1_13.feed_types_group.dissect(buffer, index, packet, parent, feed_types_group_index)
  end

  return index
end

-- Dissect: Feed Types Groups
cme_globex_mdp3_sbe_v1_13.feed_types_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.feed_types_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.feed_types_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.feed_types_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.feed_types_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Events Group: Number of repeating EventType entries

cme_globex_mdp3_sbe_v1_13.events_group = {}

-- Size: Events Group
cme_globex_mdp3_sbe_v1_13.events_group.size =
  cme_globex_mdp3_sbe_v1_13.event_type.size + 
  cme_globex_mdp3_sbe_v1_13.event_time.size

-- Display: Events Group
cme_globex_mdp3_sbe_v1_13.events_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Events Group
cme_globex_mdp3_sbe_v1_13.events_group.fields = function(buffer, offset, packet, parent, events_group_index)
  local index = offset

  -- Implicit Events Group Index
  if events_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.events_group_index, events_group_index)
    tree.set_generated(iteration)
  end

  -- Event Type: EventType
  index, event_type = cme_globex_mdp3_sbe_v1_13.event_type.dissect(buffer, index, packet, parent)

  -- Event Time: uInt64
  index, event_time = cme_globex_mdp3_sbe_v1_13.event_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Events Group
cme_globex_mdp3_sbe_v1_13.events_group.dissect = function(buffer, offset, packet, parent, events_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.events_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.events_group.fields(buffer, offset, packet, parent, events_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.events_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.events_group.fields(buffer, offset, packet, parent, events_group_index)
  end
end

-- ***********************************************************************
-- Events Groups: NoEvents Block

cme_globex_mdp3_sbe_v1_13.events_groups = {}

-- Calculate size of: Events Groups
cme_globex_mdp3_sbe_v1_13.events_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local events_group_count = buffer(offset + index - 1, 1):uint()
  index = index + events_group_count * 9

  return index
end

-- Display: Events Groups
cme_globex_mdp3_sbe_v1_13.events_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Events Groups
cme_globex_mdp3_sbe_v1_13.events_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Events Group
  for events_group_index = 1, num_in_group do
    index, events_group = cme_globex_mdp3_sbe_v1_13.events_group.dissect(buffer, index, packet, parent, events_group_index)
  end

  return index
end

-- Dissect: Events Groups
cme_globex_mdp3_sbe_v1_13.events_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.events_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.events_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.events_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.events_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Maturity Month Year: MDInstrumentDefinitionFuture

cme_globex_mdp3_sbe_v1_13.maturity_month_year = {}

-- Size: Maturity Month Year
cme_globex_mdp3_sbe_v1_13.maturity_month_year.size =
  cme_globex_mdp3_sbe_v1_13.year.size + 
  cme_globex_mdp3_sbe_v1_13.month.size + 
  cme_globex_mdp3_sbe_v1_13.day.size + 
  cme_globex_mdp3_sbe_v1_13.week.size

-- Display: Maturity Month Year
cme_globex_mdp3_sbe_v1_13.maturity_month_year.display = function(packet, parent, year, month, day, week)
  if year == 65535 then
    return "No Value"
  end

  local text = string.format("%04d", year)
  if month ~= 255 then text = text..string.format("-%02d", month) end
  if day ~= 255 then text = text..string.format("-%02d", day) end
  if week ~= 255 then text = text.." week "..week end

  return text
end

-- Dissect Fields: Maturity Month Year
cme_globex_mdp3_sbe_v1_13.maturity_month_year.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Year: uint16
  index, year = cme_globex_mdp3_sbe_v1_13.year.dissect(buffer, index, packet, parent)

  -- Month: uint8
  index, month = cme_globex_mdp3_sbe_v1_13.month.dissect(buffer, index, packet, parent)

  -- Day: uint8
  index, day = cme_globex_mdp3_sbe_v1_13.day.dissect(buffer, index, packet, parent)

  -- Week: uint8
  index, week = cme_globex_mdp3_sbe_v1_13.week.dissect(buffer, index, packet, parent)

  return index, year, month, day, week
end

-- Dissect: Maturity Month Year
cme_globex_mdp3_sbe_v1_13.maturity_month_year.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.maturity_month_year, buffer(offset, 0))
    local index, year, month, day, week = cme_globex_mdp3_sbe_v1_13.maturity_month_year.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.maturity_month_year.display(packet, parent, year, month, day, week)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.maturity_month_year.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Instrument Definition Fx

cme_globex_mdp3_sbe_v1_13.md_instrument_definition_fx = {}

-- Calculate size of: Md Instrument Definition Fx
cme_globex_mdp3_sbe_v1_13.md_instrument_definition_fx.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.match_event_indicator.size

  index = index + cme_globex_mdp3_sbe_v1_13.tot_num_reports_optional.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_update_action.size

  index = index + cme_globex_mdp3_sbe_v1_13.last_update_time.size

  index = index + cme_globex_mdp3_sbe_v1_13.md_security_trading_status.size

  index = index + cme_globex_mdp3_sbe_v1_13.appl_id.size

  index = index + cme_globex_mdp3_sbe_v1_13.market_segment_id.size

  index = index + cme_globex_mdp3_sbe_v1_13.underlying_product.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_exchange.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_group.size

  index = index + cme_globex_mdp3_sbe_v1_13.asset.size

  index = index + cme_globex_mdp3_sbe_v1_13.symbol.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_id.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_type.size

  index = index + cme_globex_mdp3_sbe_v1_13.cfi_code.size

  index = index + cme_globex_mdp3_sbe_v1_13.currency.size

  index = index + cme_globex_mdp3_sbe_v1_13.settl_currency.size

  index = index + cme_globex_mdp3_sbe_v1_13.price_quote_currency.size

  index = index + cme_globex_mdp3_sbe_v1_13.match_algorithm.size

  index = index + cme_globex_mdp3_sbe_v1_13.min_trade_vol.size

  index = index + cme_globex_mdp3_sbe_v1_13.max_trade_vol.size

  index = index + cme_globex_mdp3_sbe_v1_13.min_price_increment_ex.size

  index = index + cme_globex_mdp3_sbe_v1_13.display_factor.size

  index = index + cme_globex_mdp3_sbe_v1_13.price_precision.size

  index = index + cme_globex_mdp3_sbe_v1_13.unit_of_measure.size

  index = index + cme_globex_mdp3_sbe_v1_13.unit_of_measure_qty.size

  index = index + cme_globex_mdp3_sbe_v1_13.high_limit_price.size

  index = index + cme_globex_mdp3_sbe_v1_13.low_limit_price.size

  index = index + cme_globex_mdp3_sbe_v1_13.max_price_variation.size

  index = index + cme_globex_mdp3_sbe_v1_13.user_defined_instrument.size

  index = index + cme_globex_mdp3_sbe_v1_13.financial_instrument_full_name.size

  index = index + cme_globex_mdp3_sbe_v1_13.fx_currency_symbol.size

  index = index + cme_globex_mdp3_sbe_v1_13.settl_type.size

  index = index + cme_globex_mdp3_sbe_v1_13.intervening_days.size

  index = index + cme_globex_mdp3_sbe_v1_13.fx_benchmark_rate_fix.size

  index = index + cme_globex_mdp3_sbe_v1_13.rate_source.size

  index = index + cme_globex_mdp3_sbe_v1_13.fix_rate_local_time.size

  index = index + cme_globex_mdp3_sbe_v1_13.fix_rate_local_time_zone.size

  index = index + cme_globex_mdp3_sbe_v1_13.min_quote_life.size

  index = index + cme_globex_mdp3_sbe_v1_13.max_price_discretion_offset.size

  index = index + cme_globex_mdp3_sbe_v1_13.instrument_guid.size

  index = index + cme_globex_mdp3_sbe_v1_13.maturity_month_year.size

  index = index + cme_globex_mdp3_sbe_v1_13.settlement_locale.size

  index = index + cme_globex_mdp3_sbe_v1_13.alt_min_price_increment.size

  index = index + cme_globex_mdp3_sbe_v1_13.alt_min_quote_life.size

  index = index + cme_globex_mdp3_sbe_v1_13.alt_price_increment_constraint.size

  index = index + cme_globex_mdp3_sbe_v1_13.max_bid_ask_constraint.size

  index = index + cme_globex_mdp3_sbe_v1_13.events_groups.size(buffer, offset + index)

  index = index + cme_globex_mdp3_sbe_v1_13.feed_types_groups.size(buffer, offset + index)

  index = index + cme_globex_mdp3_sbe_v1_13.inst_attrib_groups.size(buffer, offset + index)

  index = index + cme_globex_mdp3_sbe_v1_13.fx_lot_type_rules_groups.size(buffer, offset + index)

  index = index + cme_globex_mdp3_sbe_v1_13.trading_sessions_groups.size(buffer, offset + index)

  return index
end

-- Display: Md Instrument Definition Fx
cme_globex_mdp3_sbe_v1_13.md_instrument_definition_fx.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Instrument Definition Fx
cme_globex_mdp3_sbe_v1_13.md_instrument_definition_fx.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Match Event Indicator: Struct of 8 fields
  index, match_event_indicator = cme_globex_mdp3_sbe_v1_13.match_event_indicator.dissect(buffer, index, packet, parent)

  -- Tot Num Reports Optional: uInt32NULL
  index, tot_num_reports_optional = cme_globex_mdp3_sbe_v1_13.tot_num_reports_optional.dissect(buffer, index, packet, parent)

  -- Security Update Action: SecurityUpdateAction
  index, security_update_action = cme_globex_mdp3_sbe_v1_13.security_update_action.dissect(buffer, index, packet, parent)

  -- Last Update Time: uInt64
  index, last_update_time = cme_globex_mdp3_sbe_v1_13.last_update_time.dissect(buffer, index, packet, parent)

  -- Md Security Trading Status: SecurityTradingStatus
  index, md_security_trading_status = cme_globex_mdp3_sbe_v1_13.md_security_trading_status.dissect(buffer, index, packet, parent)

  -- Appl Id: Int16
  index, appl_id = cme_globex_mdp3_sbe_v1_13.appl_id.dissect(buffer, index, packet, parent)

  -- Market Segment Id: uInt8
  index, market_segment_id = cme_globex_mdp3_sbe_v1_13.market_segment_id.dissect(buffer, index, packet, parent)

  -- Underlying Product: uInt8
  index, underlying_product = cme_globex_mdp3_sbe_v1_13.underlying_product.dissect(buffer, index, packet, parent)

  -- Security Exchange: SecurityExchange
  index, security_exchange = cme_globex_mdp3_sbe_v1_13.security_exchange.dissect(buffer, index, packet, parent)

  -- Security Group: SecurityGroup
  index, security_group = cme_globex_mdp3_sbe_v1_13.security_group.dissect(buffer, index, packet, parent)

  -- Asset: Asset
  index, asset = cme_globex_mdp3_sbe_v1_13.asset.dissect(buffer, index, packet, parent)

  -- Symbol: Symbol
  index, symbol = cme_globex_mdp3_sbe_v1_13.symbol.dissect(buffer, index, packet, parent)

  -- Security Id: Int32
  index, security_id = cme_globex_mdp3_sbe_v1_13.security_id.dissect(buffer, index, packet, parent)

  -- Security Type: SecurityType
  index, security_type = cme_globex_mdp3_sbe_v1_13.security_type.dissect(buffer, index, packet, parent)

  -- Cfi Code: CFICode
  index, cfi_code = cme_globex_mdp3_sbe_v1_13.cfi_code.dissect(buffer, index, packet, parent)

  -- Currency: Currency
  index, currency = cme_globex_mdp3_sbe_v1_13.currency.dissect(buffer, index, packet, parent)

  -- Settl Currency: Currency
  index, settl_currency = cme_globex_mdp3_sbe_v1_13.settl_currency.dissect(buffer, index, packet, parent)

  -- Price Quote Currency: Currency
  index, price_quote_currency = cme_globex_mdp3_sbe_v1_13.price_quote_currency.dissect(buffer, index, packet, parent)

  -- Match Algorithm: CHAR
  index, match_algorithm = cme_globex_mdp3_sbe_v1_13.match_algorithm.dissect(buffer, index, packet, parent)

  -- Min Trade Vol: uInt32
  index, min_trade_vol = cme_globex_mdp3_sbe_v1_13.min_trade_vol.dissect(buffer, index, packet, parent)

  -- Max Trade Vol: uInt32
  index, max_trade_vol = cme_globex_mdp3_sbe_v1_13.max_trade_vol.dissect(buffer, index, packet, parent)

  -- Min Price Increment Ex: PRICE9
  index, min_price_increment_ex = cme_globex_mdp3_sbe_v1_13.min_price_increment_ex.dissect(buffer, index, packet, parent)

  -- Display Factor: Decimal9
  index, display_factor = cme_globex_mdp3_sbe_v1_13.display_factor.dissect(buffer, index, packet, parent)

  -- Price Precision: uInt8
  index, price_precision = cme_globex_mdp3_sbe_v1_13.price_precision.dissect(buffer, index, packet, parent)

  -- Unit Of Measure: UnitOfMeasure
  index, unit_of_measure = cme_globex_mdp3_sbe_v1_13.unit_of_measure.dissect(buffer, index, packet, parent)

  -- Unit Of Measure Qty: Decimal9NULL
  index, unit_of_measure_qty = cme_globex_mdp3_sbe_v1_13.unit_of_measure_qty.dissect(buffer, index, packet, parent)

  -- High Limit Price: PRICENULL9
  index, high_limit_price = cme_globex_mdp3_sbe_v1_13.high_limit_price.dissect(buffer, index, packet, parent)

  -- Low Limit Price: PRICENULL9
  index, low_limit_price = cme_globex_mdp3_sbe_v1_13.low_limit_price.dissect(buffer, index, packet, parent)

  -- Max Price Variation: PRICENULL9
  index, max_price_variation = cme_globex_mdp3_sbe_v1_13.max_price_variation.dissect(buffer, index, packet, parent)

  -- User Defined Instrument: UserDefinedInstrument
  index, user_defined_instrument = cme_globex_mdp3_sbe_v1_13.user_defined_instrument.dissect(buffer, index, packet, parent)

  -- Financial Instrument Full Name: LongName
  index, financial_instrument_full_name = cme_globex_mdp3_sbe_v1_13.financial_instrument_full_name.dissect(buffer, index, packet, parent)

  -- Fx Currency Symbol: String7
  index, fx_currency_symbol = cme_globex_mdp3_sbe_v1_13.fx_currency_symbol.dissect(buffer, index, packet, parent)

  -- Settl Type: String3
  index, settl_type = cme_globex_mdp3_sbe_v1_13.settl_type.dissect(buffer, index, packet, parent)

  -- Intervening Days: uInt16
  index, intervening_days = cme_globex_mdp3_sbe_v1_13.intervening_days.dissect(buffer, index, packet, parent)

  -- Fx Benchmark Rate Fix: String20
  index, fx_benchmark_rate_fix = cme_globex_mdp3_sbe_v1_13.fx_benchmark_rate_fix.dissect(buffer, index, packet, parent)

  -- Rate Source: String12
  index, rate_source = cme_globex_mdp3_sbe_v1_13.rate_source.dissect(buffer, index, packet, parent)

  -- Fix Rate Local Time: String8
  index, fix_rate_local_time = cme_globex_mdp3_sbe_v1_13.fix_rate_local_time.dissect(buffer, index, packet, parent)

  -- Fix Rate Local Time Zone: String20
  index, fix_rate_local_time_zone = cme_globex_mdp3_sbe_v1_13.fix_rate_local_time_zone.dissect(buffer, index, packet, parent)

  -- Min Quote Life: uInt32
  index, min_quote_life = cme_globex_mdp3_sbe_v1_13.min_quote_life.dissect(buffer, index, packet, parent)

  -- Max Price Discretion Offset: PRICE9
  index, max_price_discretion_offset = cme_globex_mdp3_sbe_v1_13.max_price_discretion_offset.dissect(buffer, index, packet, parent)

  -- Instrument Guid: uInt64NULL
  index, instrument_guid = cme_globex_mdp3_sbe_v1_13.instrument_guid.dissect(buffer, index, packet, parent)

  -- Maturity Month Year: Struct of 4 fields
  index, maturity_month_year = cme_globex_mdp3_sbe_v1_13.maturity_month_year.dissect(buffer, index, packet, parent)

  -- Settlement Locale: String8
  index, settlement_locale = cme_globex_mdp3_sbe_v1_13.settlement_locale.dissect(buffer, index, packet, parent)

  -- Alt Min Price Increment: PRICENULL9
  index, alt_min_price_increment = cme_globex_mdp3_sbe_v1_13.alt_min_price_increment.dissect(buffer, index, packet, parent)

  -- Alt Min Quote Life: uInt32NULL
  index, alt_min_quote_life = cme_globex_mdp3_sbe_v1_13.alt_min_quote_life.dissect(buffer, index, packet, parent)

  -- Alt Price Increment Constraint: PRICENULL9
  index, alt_price_increment_constraint = cme_globex_mdp3_sbe_v1_13.alt_price_increment_constraint.dissect(buffer, index, packet, parent)

  -- Max Bid Ask Constraint: PRICENULL9
  index, max_bid_ask_constraint = cme_globex_mdp3_sbe_v1_13.max_bid_ask_constraint.dissect(buffer, index, packet, parent)

  -- Events Groups: Struct of 2 fields
  index, events_groups = cme_globex_mdp3_sbe_v1_13.events_groups.dissect(buffer, index, packet, parent)

  -- Feed Types Groups: Struct of 2 fields
  index, feed_types_groups = cme_globex_mdp3_sbe_v1_13.feed_types_groups.dissect(buffer, index, packet, parent)

  -- Inst Attrib Groups: Struct of 2 fields
  index, inst_attrib_groups = cme_globex_mdp3_sbe_v1_13.inst_attrib_groups.dissect(buffer, index, packet, parent)

  -- Fx Lot Type Rules Groups: Struct of 2 fields
  index, fx_lot_type_rules_groups = cme_globex_mdp3_sbe_v1_13.fx_lot_type_rules_groups.dissect(buffer, index, packet, parent)

  -- Trading Sessions Groups: Struct of 2 fields
  index, trading_sessions_groups = cme_globex_mdp3_sbe_v1_13.trading_sessions_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Instrument Definition Fx
cme_globex_mdp3_sbe_v1_13.md_instrument_definition_fx.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_instrument_definition_fx, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.md_instrument_definition_fx.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.md_instrument_definition_fx.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.md_instrument_definition_fx.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Collateral Market Value Group: Number of data blocks listed in the Incremental message

cme_globex_mdp3_sbe_v1_13.collateral_market_value_group = {}

-- Size: Collateral Market Value Group
cme_globex_mdp3_sbe_v1_13.collateral_market_value_group.size =
  cme_globex_mdp3_sbe_v1_13.underlying_security_alt_id.size + 
  cme_globex_mdp3_sbe_v1_13.underlying_security_alt_id_source.size + 
  cme_globex_mdp3_sbe_v1_13.collateral_market_price.size + 
  cme_globex_mdp3_sbe_v1_13.dirty_price.size + 
  cme_globex_mdp3_sbe_v1_13.underlying_instrument_guid.size + 
  cme_globex_mdp3_sbe_v1_13.md_stream_id.size + 
  cme_globex_mdp3_sbe_v1_13.padding_2.size

-- Display: Collateral Market Value Group
cme_globex_mdp3_sbe_v1_13.collateral_market_value_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Collateral Market Value Group
cme_globex_mdp3_sbe_v1_13.collateral_market_value_group.fields = function(buffer, offset, packet, parent, collateral_market_value_group_index)
  local index = offset

  -- Implicit Collateral Market Value Group Index
  if collateral_market_value_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.collateral_market_value_group_index, collateral_market_value_group_index)
    tree.set_generated(iteration)
  end

  -- Underlying Security Alt Id: String12
  index, underlying_security_alt_id = cme_globex_mdp3_sbe_v1_13.underlying_security_alt_id.dissect(buffer, index, packet, parent)

  -- Underlying Security Alt Id Source: SecurityAltIDSource
  index, underlying_security_alt_id_source = cme_globex_mdp3_sbe_v1_13.underlying_security_alt_id_source.dissect(buffer, index, packet, parent)

  -- Collateral Market Price: PRICE9
  index, collateral_market_price = cme_globex_mdp3_sbe_v1_13.collateral_market_price.dissect(buffer, index, packet, parent)

  -- Dirty Price: PRICE9
  index, dirty_price = cme_globex_mdp3_sbe_v1_13.dirty_price.dissect(buffer, index, packet, parent)

  -- Underlying Instrument Guid: uInt64
  index, underlying_instrument_guid = cme_globex_mdp3_sbe_v1_13.underlying_instrument_guid.dissect(buffer, index, packet, parent)

  -- Md Stream Id: PriceSource
  index, md_stream_id = cme_globex_mdp3_sbe_v1_13.md_stream_id.dissect(buffer, index, packet, parent)

  -- Padding 2: 2 Byte
  if show.padding then
    index, padding_2 = cme_globex_mdp3_sbe_v1_13.padding_2.dissect(buffer, index, packet, parent)
  else
    index = index + cme_globex_mdp3_sbe_v1_13.padding_2.size
  end

  return index
end

-- Dissect: Collateral Market Value Group
cme_globex_mdp3_sbe_v1_13.collateral_market_value_group.dissect = function(buffer, offset, packet, parent, collateral_market_value_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.collateral_market_value_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.collateral_market_value_group.fields(buffer, offset, packet, parent, collateral_market_value_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.collateral_market_value_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.collateral_market_value_group.fields(buffer, offset, packet, parent, collateral_market_value_group_index)
  end
end

-- ***********************************************************************
-- Collateral Market Value Groups: NoMDEntries Block

cme_globex_mdp3_sbe_v1_13.collateral_market_value_groups = {}

-- Calculate size of: Collateral Market Value Groups
cme_globex_mdp3_sbe_v1_13.collateral_market_value_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local collateral_market_value_group_count = buffer(offset + index - 1, 1):uint()
  index = index + collateral_market_value_group_count * 40

  return index
end

-- Display: Collateral Market Value Groups
cme_globex_mdp3_sbe_v1_13.collateral_market_value_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Collateral Market Value Groups
cme_globex_mdp3_sbe_v1_13.collateral_market_value_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Collateral Market Value Group
  for collateral_market_value_group_index = 1, num_in_group do
    index, collateral_market_value_group = cme_globex_mdp3_sbe_v1_13.collateral_market_value_group.dissect(buffer, index, packet, parent, collateral_market_value_group_index)
  end

  return index
end

-- Dissect: Collateral Market Value Groups
cme_globex_mdp3_sbe_v1_13.collateral_market_value_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.collateral_market_value_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.collateral_market_value_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.collateral_market_value_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.collateral_market_value_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Collateral Market Value

cme_globex_mdp3_sbe_v1_13.collateral_market_value = {}

-- Calculate size of: Collateral Market Value
cme_globex_mdp3_sbe_v1_13.collateral_market_value.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.transact_time.size

  index = index + cme_globex_mdp3_sbe_v1_13.match_event_indicator.size

  index = index + cme_globex_mdp3_sbe_v1_13.padding_2.size

  index = index + cme_globex_mdp3_sbe_v1_13.collateral_market_value_groups.size(buffer, offset + index)

  return index
end

-- Display: Collateral Market Value
cme_globex_mdp3_sbe_v1_13.collateral_market_value.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Collateral Market Value
cme_globex_mdp3_sbe_v1_13.collateral_market_value.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: uInt64
  index, transact_time = cme_globex_mdp3_sbe_v1_13.transact_time.dissect(buffer, index, packet, parent)

  -- Match Event Indicator: Struct of 8 fields
  index, match_event_indicator = cme_globex_mdp3_sbe_v1_13.match_event_indicator.dissect(buffer, index, packet, parent)

  -- Padding 2: 2 Byte
  if show.padding then
    index, padding_2 = cme_globex_mdp3_sbe_v1_13.padding_2.dissect(buffer, index, packet, parent)
  else
    index = index + cme_globex_mdp3_sbe_v1_13.padding_2.size
  end

  -- Collateral Market Value Groups: Struct of 2 fields
  index, collateral_market_value_groups = cme_globex_mdp3_sbe_v1_13.collateral_market_value_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Collateral Market Value
cme_globex_mdp3_sbe_v1_13.collateral_market_value.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.collateral_market_value, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.collateral_market_value.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.collateral_market_value.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.collateral_market_value.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Settl Price Type: SettlPriceType bit set

cme_globex_mdp3_sbe_v1_13.settl_price_type = {}

-- Size: Settl Price Type
cme_globex_mdp3_sbe_v1_13.settl_price_type.size = 1

-- Parse: Settl Price Type
cme_globex_mdp3_sbe_v1_13.settl_price_type.parse = TvbRange.le_uint

-- Display: Settl Price Type
cme_globex_mdp3_sbe_v1_13.settl_price_type.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Final Daily flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Final Daily"
  end
  -- Is Actual flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Actual"
  end
  -- Is Rounded flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Rounded"
  end
  -- Is Intraday flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Intraday"
  end
  -- Is Null Value flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Null Value"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Settl Price Type
cme_globex_mdp3_sbe_v1_13.settl_price_type.bits = function(range, value, packet, parent)

  -- Final Daily: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.final_daily, range, value)

  -- Actual: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.actual, range, value)

  -- Rounded: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.rounded, range, value)

  -- Intraday: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.intraday, range, value)

  -- Reserved 5 To 7: 3 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.reserved_5_to_7, range, value)

  -- Null Value: 1 Bit
  tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.null_value, range, value)
end

-- Dissect: Settl Price Type
cme_globex_mdp3_sbe_v1_13.settl_price_type.dissect = function(buffer, offset, packet, parent)
  local size = cme_globex_mdp3_sbe_v1_13.settl_price_type.size
  local range = buffer(offset, size)
  local value = cme_globex_mdp3_sbe_v1_13.settl_price_type.parse(range)
  local display = cme_globex_mdp3_sbe_v1_13.settl_price_type.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.settl_price_type, range, display)

  if show.structs then
    cme_globex_mdp3_sbe_v1_13.settl_price_type.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Snapshot Full Refresh Tcp Group: Number of data blocks listed in the Incremental message

cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_tcp_group = {}

-- Size: Snapshot Full Refresh Tcp Group
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_tcp_group.size =
  cme_globex_mdp3_sbe_v1_13.md_entry_px_optional_ex.size + 
  cme_globex_mdp3_sbe_v1_13.md_entry_size_short_optional.size + 
  cme_globex_mdp3_sbe_v1_13.tradeable_size.size + 
  cme_globex_mdp3_sbe_v1_13.number_of_orders_optional.size + 
  cme_globex_mdp3_sbe_v1_13.md_price_level_optional.size + 
  cme_globex_mdp3_sbe_v1_13.open_close_settl_flag.size + 
  cme_globex_mdp3_sbe_v1_13.md_entry_type.size + 
  cme_globex_mdp3_sbe_v1_13.trading_reference_date.size + 
  cme_globex_mdp3_sbe_v1_13.settl_price_type.size

-- Display: Snapshot Full Refresh Tcp Group
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_tcp_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Full Refresh Tcp Group
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_tcp_group.fields = function(buffer, offset, packet, parent, snapshot_full_refresh_tcp_group_index)
  local index = offset

  -- Implicit Snapshot Full Refresh Tcp Group Index
  if snapshot_full_refresh_tcp_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_full_refresh_tcp_group_index, snapshot_full_refresh_tcp_group_index)
    tree.set_generated(iteration)
  end

  -- Md Entry Px Optional Ex: PRICENULL9
  index, md_entry_px_optional_ex = cme_globex_mdp3_sbe_v1_13.md_entry_px_optional_ex.dissect(buffer, index, packet, parent)

  -- Md Entry Size Short Optional: Int32NULL
  index, md_entry_size_short_optional = cme_globex_mdp3_sbe_v1_13.md_entry_size_short_optional.dissect(buffer, index, packet, parent)

  -- Tradeable Size: Int32NULL
  index, tradeable_size = cme_globex_mdp3_sbe_v1_13.tradeable_size.dissect(buffer, index, packet, parent)

  -- Number Of Orders Optional: Int32NULL
  index, number_of_orders_optional = cme_globex_mdp3_sbe_v1_13.number_of_orders_optional.dissect(buffer, index, packet, parent)

  -- Md Price Level Optional: Int8NULL
  index, md_price_level_optional = cme_globex_mdp3_sbe_v1_13.md_price_level_optional.dissect(buffer, index, packet, parent)

  -- Open Close Settl Flag: OpenCloseSettlFlag
  index, open_close_settl_flag = cme_globex_mdp3_sbe_v1_13.open_close_settl_flag.dissect(buffer, index, packet, parent)

  -- Md Entry Type: MDEntryType
  index, md_entry_type = cme_globex_mdp3_sbe_v1_13.md_entry_type.dissect(buffer, index, packet, parent)

  -- Trading Reference Date: LocalMktDate
  index, trading_reference_date = cme_globex_mdp3_sbe_v1_13.trading_reference_date.dissect(buffer, index, packet, parent)

  -- Settl Price Type: Struct of 6 fields
  index, settl_price_type = cme_globex_mdp3_sbe_v1_13.settl_price_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Snapshot Full Refresh Tcp Group
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_tcp_group.dissect = function(buffer, offset, packet, parent, snapshot_full_refresh_tcp_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_full_refresh_tcp_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_tcp_group.fields(buffer, offset, packet, parent, snapshot_full_refresh_tcp_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_tcp_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_tcp_group.fields(buffer, offset, packet, parent, snapshot_full_refresh_tcp_group_index)
  end
end

-- ***********************************************************************
-- Snapshot Full Refresh Tcp Groups: NoMDEntries Block

cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_tcp_groups = {}

-- Calculate size of: Snapshot Full Refresh Tcp Groups
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_tcp_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local snapshot_full_refresh_tcp_group_count = buffer(offset + index - 1, 1):uint()
  index = index + snapshot_full_refresh_tcp_group_count * 26

  return index
end

-- Display: Snapshot Full Refresh Tcp Groups
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_tcp_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Full Refresh Tcp Groups
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_tcp_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Snapshot Full Refresh Tcp Group
  for snapshot_full_refresh_tcp_group_index = 1, num_in_group do
    index, snapshot_full_refresh_tcp_group = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_tcp_group.dissect(buffer, index, packet, parent, snapshot_full_refresh_tcp_group_index)
  end

  return index
end

-- Dissect: Snapshot Full Refresh Tcp Groups
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_tcp_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_full_refresh_tcp_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_tcp_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_tcp_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_tcp_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Snapshot Full Refresh Tcp

cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_tcp = {}

-- Calculate size of: Snapshot Full Refresh Tcp
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_tcp.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.transact_time.size

  index = index + cme_globex_mdp3_sbe_v1_13.match_event_indicator.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_id.size

  index = index + cme_globex_mdp3_sbe_v1_13.high_limit_price.size

  index = index + cme_globex_mdp3_sbe_v1_13.low_limit_price.size

  index = index + cme_globex_mdp3_sbe_v1_13.max_price_variation.size

  index = index + cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_tcp_groups.size(buffer, offset + index)

  return index
end

-- Display: Snapshot Full Refresh Tcp
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_tcp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Full Refresh Tcp
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_tcp.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: uInt64
  index, transact_time = cme_globex_mdp3_sbe_v1_13.transact_time.dissect(buffer, index, packet, parent)

  -- Match Event Indicator: Struct of 8 fields
  index, match_event_indicator = cme_globex_mdp3_sbe_v1_13.match_event_indicator.dissect(buffer, index, packet, parent)

  -- Security Id: Int32
  index, security_id = cme_globex_mdp3_sbe_v1_13.security_id.dissect(buffer, index, packet, parent)

  -- High Limit Price: PRICENULL9
  index, high_limit_price = cme_globex_mdp3_sbe_v1_13.high_limit_price.dissect(buffer, index, packet, parent)

  -- Low Limit Price: PRICENULL9
  index, low_limit_price = cme_globex_mdp3_sbe_v1_13.low_limit_price.dissect(buffer, index, packet, parent)

  -- Max Price Variation: PRICENULL9
  index, max_price_variation = cme_globex_mdp3_sbe_v1_13.max_price_variation.dissect(buffer, index, packet, parent)

  -- Snapshot Full Refresh Tcp Groups: Struct of 2 fields
  index, snapshot_full_refresh_tcp_groups = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_tcp_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Snapshot Full Refresh Tcp
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_tcp.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_full_refresh_tcp, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_tcp.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_tcp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_tcp.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Status Workup Group: Number of OrderID entries

cme_globex_mdp3_sbe_v1_13.security_status_workup_group = {}

-- Size: Security Status Workup Group
cme_globex_mdp3_sbe_v1_13.security_status_workup_group.size =
  cme_globex_mdp3_sbe_v1_13.order_id.size + 
  cme_globex_mdp3_sbe_v1_13.side.size + 
  cme_globex_mdp3_sbe_v1_13.aggressor_indicator.size

-- Display: Security Status Workup Group
cme_globex_mdp3_sbe_v1_13.security_status_workup_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Status Workup Group
cme_globex_mdp3_sbe_v1_13.security_status_workup_group.fields = function(buffer, offset, packet, parent, security_status_workup_group_index)
  local index = offset

  -- Implicit Security Status Workup Group Index
  if security_status_workup_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.security_status_workup_group_index, security_status_workup_group_index)
    tree.set_generated(iteration)
  end

  -- Order Id: uInt64
  index, order_id = cme_globex_mdp3_sbe_v1_13.order_id.dissect(buffer, index, packet, parent)

  -- Side: Side
  index, side = cme_globex_mdp3_sbe_v1_13.side.dissect(buffer, index, packet, parent)

  -- Aggressor Indicator: AggressorFlag
  index, aggressor_indicator = cme_globex_mdp3_sbe_v1_13.aggressor_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Status Workup Group
cme_globex_mdp3_sbe_v1_13.security_status_workup_group.dissect = function(buffer, offset, packet, parent, security_status_workup_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.security_status_workup_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.security_status_workup_group.fields(buffer, offset, packet, parent, security_status_workup_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.security_status_workup_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.security_status_workup_group.fields(buffer, offset, packet, parent, security_status_workup_group_index)
  end
end

-- ***********************************************************************
-- Security Status Workup Groups: NoOrderIDEntries Block

cme_globex_mdp3_sbe_v1_13.security_status_workup_groups = {}

-- Calculate size of: Security Status Workup Groups
cme_globex_mdp3_sbe_v1_13.security_status_workup_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local security_status_workup_group_count = buffer(offset + index - 1, 1):uint()
  index = index + security_status_workup_group_count * 10

  return index
end

-- Display: Security Status Workup Groups
cme_globex_mdp3_sbe_v1_13.security_status_workup_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Status Workup Groups
cme_globex_mdp3_sbe_v1_13.security_status_workup_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Security Status Workup Group
  for security_status_workup_group_index = 1, num_in_group do
    index, security_status_workup_group = cme_globex_mdp3_sbe_v1_13.security_status_workup_group.dissect(buffer, index, packet, parent, security_status_workup_group_index)
  end

  return index
end

-- Dissect: Security Status Workup Groups
cme_globex_mdp3_sbe_v1_13.security_status_workup_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.security_status_workup_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.security_status_workup_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.security_status_workup_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.security_status_workup_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Status Workup

cme_globex_mdp3_sbe_v1_13.security_status_workup = {}

-- Calculate size of: Security Status Workup
cme_globex_mdp3_sbe_v1_13.security_status_workup.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.transact_time.size

  index = index + cme_globex_mdp3_sbe_v1_13.md_entry_px_optional_ex.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_id.size

  index = index + cme_globex_mdp3_sbe_v1_13.match_event_indicator.size

  index = index + cme_globex_mdp3_sbe_v1_13.trade_date.size

  index = index + cme_globex_mdp3_sbe_v1_13.trade_link_id.size

  index = index + cme_globex_mdp3_sbe_v1_13.workup_trading_status.size

  index = index + cme_globex_mdp3_sbe_v1_13.halt_reason.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_trading_event.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_status_workup_groups.size(buffer, offset + index)

  return index
end

-- Display: Security Status Workup
cme_globex_mdp3_sbe_v1_13.security_status_workup.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Status Workup
cme_globex_mdp3_sbe_v1_13.security_status_workup.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: uInt64
  index, transact_time = cme_globex_mdp3_sbe_v1_13.transact_time.dissect(buffer, index, packet, parent)

  -- Md Entry Px Optional Ex: PRICENULL9
  index, md_entry_px_optional_ex = cme_globex_mdp3_sbe_v1_13.md_entry_px_optional_ex.dissect(buffer, index, packet, parent)

  -- Security Id: Int32
  index, security_id = cme_globex_mdp3_sbe_v1_13.security_id.dissect(buffer, index, packet, parent)

  -- Match Event Indicator: Struct of 8 fields
  index, match_event_indicator = cme_globex_mdp3_sbe_v1_13.match_event_indicator.dissect(buffer, index, packet, parent)

  -- Trade Date: LocalMktDate
  index, trade_date = cme_globex_mdp3_sbe_v1_13.trade_date.dissect(buffer, index, packet, parent)

  -- Trade Link Id: uInt32
  index, trade_link_id = cme_globex_mdp3_sbe_v1_13.trade_link_id.dissect(buffer, index, packet, parent)

  -- Workup Trading Status: WorkupTradingStatus
  index, workup_trading_status = cme_globex_mdp3_sbe_v1_13.workup_trading_status.dissect(buffer, index, packet, parent)

  -- Halt Reason: HaltReason
  index, halt_reason = cme_globex_mdp3_sbe_v1_13.halt_reason.dissect(buffer, index, packet, parent)

  -- Security Trading Event: SecurityTradingEvent
  index, security_trading_event = cme_globex_mdp3_sbe_v1_13.security_trading_event.dissect(buffer, index, packet, parent)

  -- Security Status Workup Groups: Struct of 2 fields
  index, security_status_workup_groups = cme_globex_mdp3_sbe_v1_13.security_status_workup_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Status Workup
cme_globex_mdp3_sbe_v1_13.security_status_workup.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.security_status_workup, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.security_status_workup.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.security_status_workup.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.security_status_workup.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Snapshot Refresh Top Orders Group: Number of data blocks following

cme_globex_mdp3_sbe_v1_13.snapshot_refresh_top_orders_group = {}

-- Size: Snapshot Refresh Top Orders Group
cme_globex_mdp3_sbe_v1_13.snapshot_refresh_top_orders_group.size =
  cme_globex_mdp3_sbe_v1_13.order_id.size + 
  cme_globex_mdp3_sbe_v1_13.md_order_priority.size + 
  cme_globex_mdp3_sbe_v1_13.md_entry_px_ex.size + 
  cme_globex_mdp3_sbe_v1_13.md_display_qty.size + 
  cme_globex_mdp3_sbe_v1_13.md_entry_type_book.size

-- Display: Snapshot Refresh Top Orders Group
cme_globex_mdp3_sbe_v1_13.snapshot_refresh_top_orders_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Refresh Top Orders Group
cme_globex_mdp3_sbe_v1_13.snapshot_refresh_top_orders_group.fields = function(buffer, offset, packet, parent, snapshot_refresh_top_orders_group_index)
  local index = offset

  -- Implicit Snapshot Refresh Top Orders Group Index
  if snapshot_refresh_top_orders_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_refresh_top_orders_group_index, snapshot_refresh_top_orders_group_index)
    tree.set_generated(iteration)
  end

  -- Order Id: uInt64
  index, order_id = cme_globex_mdp3_sbe_v1_13.order_id.dissect(buffer, index, packet, parent)

  -- Md Order Priority: uInt64
  index, md_order_priority = cme_globex_mdp3_sbe_v1_13.md_order_priority.dissect(buffer, index, packet, parent)

  -- Md Entry Px Ex: PRICE9
  index, md_entry_px_ex = cme_globex_mdp3_sbe_v1_13.md_entry_px_ex.dissect(buffer, index, packet, parent)

  -- Md Display Qty: Int32
  index, md_display_qty = cme_globex_mdp3_sbe_v1_13.md_display_qty.dissect(buffer, index, packet, parent)

  -- Md Entry Type Book: MDEntryTypeBook
  index, md_entry_type_book = cme_globex_mdp3_sbe_v1_13.md_entry_type_book.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Snapshot Refresh Top Orders Group
cme_globex_mdp3_sbe_v1_13.snapshot_refresh_top_orders_group.dissect = function(buffer, offset, packet, parent, snapshot_refresh_top_orders_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_refresh_top_orders_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.snapshot_refresh_top_orders_group.fields(buffer, offset, packet, parent, snapshot_refresh_top_orders_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.snapshot_refresh_top_orders_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.snapshot_refresh_top_orders_group.fields(buffer, offset, packet, parent, snapshot_refresh_top_orders_group_index)
  end
end

-- ***********************************************************************
-- Snapshot Refresh Top Orders Groups: NoMDEntries Block

cme_globex_mdp3_sbe_v1_13.snapshot_refresh_top_orders_groups = {}

-- Calculate size of: Snapshot Refresh Top Orders Groups
cme_globex_mdp3_sbe_v1_13.snapshot_refresh_top_orders_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local snapshot_refresh_top_orders_group_count = buffer(offset + index - 1, 1):uint()
  index = index + snapshot_refresh_top_orders_group_count * 29

  return index
end

-- Display: Snapshot Refresh Top Orders Groups
cme_globex_mdp3_sbe_v1_13.snapshot_refresh_top_orders_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Refresh Top Orders Groups
cme_globex_mdp3_sbe_v1_13.snapshot_refresh_top_orders_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Snapshot Refresh Top Orders Group
  for snapshot_refresh_top_orders_group_index = 1, num_in_group do
    index, snapshot_refresh_top_orders_group = cme_globex_mdp3_sbe_v1_13.snapshot_refresh_top_orders_group.dissect(buffer, index, packet, parent, snapshot_refresh_top_orders_group_index)
  end

  return index
end

-- Dissect: Snapshot Refresh Top Orders Groups
cme_globex_mdp3_sbe_v1_13.snapshot_refresh_top_orders_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_refresh_top_orders_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.snapshot_refresh_top_orders_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.snapshot_refresh_top_orders_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.snapshot_refresh_top_orders_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Snapshot Refresh Top Orders

cme_globex_mdp3_sbe_v1_13.snapshot_refresh_top_orders = {}

-- Calculate size of: Snapshot Refresh Top Orders
cme_globex_mdp3_sbe_v1_13.snapshot_refresh_top_orders.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.transact_time.size

  index = index + cme_globex_mdp3_sbe_v1_13.match_event_indicator.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_id.size

  index = index + cme_globex_mdp3_sbe_v1_13.snapshot_refresh_top_orders_groups.size(buffer, offset + index)

  return index
end

-- Display: Snapshot Refresh Top Orders
cme_globex_mdp3_sbe_v1_13.snapshot_refresh_top_orders.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Refresh Top Orders
cme_globex_mdp3_sbe_v1_13.snapshot_refresh_top_orders.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: uInt64
  index, transact_time = cme_globex_mdp3_sbe_v1_13.transact_time.dissect(buffer, index, packet, parent)

  -- Match Event Indicator: Struct of 8 fields
  index, match_event_indicator = cme_globex_mdp3_sbe_v1_13.match_event_indicator.dissect(buffer, index, packet, parent)

  -- Security Id: Int32
  index, security_id = cme_globex_mdp3_sbe_v1_13.security_id.dissect(buffer, index, packet, parent)

  -- Snapshot Refresh Top Orders Groups: Struct of 2 fields
  index, snapshot_refresh_top_orders_groups = cme_globex_mdp3_sbe_v1_13.snapshot_refresh_top_orders_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Snapshot Refresh Top Orders
cme_globex_mdp3_sbe_v1_13.snapshot_refresh_top_orders.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_refresh_top_orders, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.snapshot_refresh_top_orders.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.snapshot_refresh_top_orders.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.snapshot_refresh_top_orders.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Broken Dates Group: This group indicates the number of broken dates and references individual
-- broken contracts in user defined tailor made repo. Applicable only to tailor made repos requested
-- by traders with broken dates

cme_globex_mdp3_sbe_v1_13.broken_dates_group = {}

-- Size: Broken Dates Group
cme_globex_mdp3_sbe_v1_13.broken_dates_group.size =
  cme_globex_mdp3_sbe_v1_13.broken_date_guid.size + 
  cme_globex_mdp3_sbe_v1_13.broken_date_security_id.size + 
  cme_globex_mdp3_sbe_v1_13.broken_date_start.size + 
  cme_globex_mdp3_sbe_v1_13.broken_date_end.size

-- Display: Broken Dates Group
cme_globex_mdp3_sbe_v1_13.broken_dates_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Broken Dates Group
cme_globex_mdp3_sbe_v1_13.broken_dates_group.fields = function(buffer, offset, packet, parent, broken_dates_group_index)
  local index = offset

  -- Implicit Broken Dates Group Index
  if broken_dates_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.broken_dates_group_index, broken_dates_group_index)
    tree.set_generated(iteration)
  end

  -- Broken Date Guid: uInt64
  index, broken_date_guid = cme_globex_mdp3_sbe_v1_13.broken_date_guid.dissect(buffer, index, packet, parent)

  -- Broken Date Security Id: Int32
  index, broken_date_security_id = cme_globex_mdp3_sbe_v1_13.broken_date_security_id.dissect(buffer, index, packet, parent)

  -- Broken Date Start: LocalMktDate
  index, broken_date_start = cme_globex_mdp3_sbe_v1_13.broken_date_start.dissect(buffer, index, packet, parent)

  -- Broken Date End: LocalMktDate
  index, broken_date_end = cme_globex_mdp3_sbe_v1_13.broken_date_end.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Broken Dates Group
cme_globex_mdp3_sbe_v1_13.broken_dates_group.dissect = function(buffer, offset, packet, parent, broken_dates_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.broken_dates_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.broken_dates_group.fields(buffer, offset, packet, parent, broken_dates_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.broken_dates_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.broken_dates_group.fields(buffer, offset, packet, parent, broken_dates_group_index)
  end
end

-- ***********************************************************************
-- Broken Dates Groups: NoBrokenDates Block

cme_globex_mdp3_sbe_v1_13.broken_dates_groups = {}

-- Calculate size of: Broken Dates Groups
cme_globex_mdp3_sbe_v1_13.broken_dates_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local broken_dates_group_count = buffer(offset + index - 1, 1):uint()
  index = index + broken_dates_group_count * 16

  return index
end

-- Display: Broken Dates Groups
cme_globex_mdp3_sbe_v1_13.broken_dates_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Broken Dates Groups
cme_globex_mdp3_sbe_v1_13.broken_dates_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Broken Dates Group
  for broken_dates_group_index = 1, num_in_group do
    index, broken_dates_group = cme_globex_mdp3_sbe_v1_13.broken_dates_group.dissect(buffer, index, packet, parent, broken_dates_group_index)
  end

  return index
end

-- Dissect: Broken Dates Groups
cme_globex_mdp3_sbe_v1_13.broken_dates_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.broken_dates_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.broken_dates_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.broken_dates_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.broken_dates_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Repo Related Instruments Group: Number of related instruments group

cme_globex_mdp3_sbe_v1_13.repo_related_instruments_group = {}

-- Size: Repo Related Instruments Group
cme_globex_mdp3_sbe_v1_13.repo_related_instruments_group.size =
  cme_globex_mdp3_sbe_v1_13.related_security_id.size + 
  cme_globex_mdp3_sbe_v1_13.related_symbol.size + 
  cme_globex_mdp3_sbe_v1_13.related_instrument_guid.size

-- Display: Repo Related Instruments Group
cme_globex_mdp3_sbe_v1_13.repo_related_instruments_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Repo Related Instruments Group
cme_globex_mdp3_sbe_v1_13.repo_related_instruments_group.fields = function(buffer, offset, packet, parent, repo_related_instruments_group_index)
  local index = offset

  -- Implicit Repo Related Instruments Group Index
  if repo_related_instruments_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.repo_related_instruments_group_index, repo_related_instruments_group_index)
    tree.set_generated(iteration)
  end

  -- Related Security Id: Int32
  index, related_security_id = cme_globex_mdp3_sbe_v1_13.related_security_id.dissect(buffer, index, packet, parent)

  -- Related Symbol: Symbol
  index, related_symbol = cme_globex_mdp3_sbe_v1_13.related_symbol.dissect(buffer, index, packet, parent)

  -- Related Instrument Guid: uInt64NULL
  index, related_instrument_guid = cme_globex_mdp3_sbe_v1_13.related_instrument_guid.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Repo Related Instruments Group
cme_globex_mdp3_sbe_v1_13.repo_related_instruments_group.dissect = function(buffer, offset, packet, parent, repo_related_instruments_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.repo_related_instruments_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.repo_related_instruments_group.fields(buffer, offset, packet, parent, repo_related_instruments_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.repo_related_instruments_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.repo_related_instruments_group.fields(buffer, offset, packet, parent, repo_related_instruments_group_index)
  end
end

-- ***********************************************************************
-- Repo Related Instruments Groups: NoRelatedInstruments Block

cme_globex_mdp3_sbe_v1_13.repo_related_instruments_groups = {}

-- Calculate size of: Repo Related Instruments Groups
cme_globex_mdp3_sbe_v1_13.repo_related_instruments_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local repo_related_instruments_group_count = buffer(offset + index - 1, 1):uint()
  index = index + repo_related_instruments_group_count * 32

  return index
end

-- Display: Repo Related Instruments Groups
cme_globex_mdp3_sbe_v1_13.repo_related_instruments_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Repo Related Instruments Groups
cme_globex_mdp3_sbe_v1_13.repo_related_instruments_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Repo Related Instruments Group
  for repo_related_instruments_group_index = 1, num_in_group do
    index, repo_related_instruments_group = cme_globex_mdp3_sbe_v1_13.repo_related_instruments_group.dissect(buffer, index, packet, parent, repo_related_instruments_group_index)
  end

  return index
end

-- Dissect: Repo Related Instruments Groups
cme_globex_mdp3_sbe_v1_13.repo_related_instruments_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.repo_related_instruments_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.repo_related_instruments_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.repo_related_instruments_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.repo_related_instruments_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Repo Underlyings Group: Number of underlying entries

cme_globex_mdp3_sbe_v1_13.repo_underlyings_group = {}

-- Size: Repo Underlyings Group
cme_globex_mdp3_sbe_v1_13.repo_underlyings_group.size =
  cme_globex_mdp3_sbe_v1_13.underlying_symbol.size + 
  cme_globex_mdp3_sbe_v1_13.underlying_security_id_optional.size + 
  cme_globex_mdp3_sbe_v1_13.underlying_security_alt_id.size + 
  cme_globex_mdp3_sbe_v1_13.underlying_security_alt_id_source.size + 
  cme_globex_mdp3_sbe_v1_13.underlying_financial_instrument_full_name.size + 
  cme_globex_mdp3_sbe_v1_13.underlying_security_type.size + 
  cme_globex_mdp3_sbe_v1_13.underlying_country_of_issue.size + 
  cme_globex_mdp3_sbe_v1_13.underlying_issuer.size + 
  cme_globex_mdp3_sbe_v1_13.underlying_max_life_time.size + 
  cme_globex_mdp3_sbe_v1_13.underlying_min_days_to_maturity.size + 
  cme_globex_mdp3_sbe_v1_13.underlying_instrument_guid_optional.size + 
  cme_globex_mdp3_sbe_v1_13.underlying_maturity_date.size

-- Display: Repo Underlyings Group
cme_globex_mdp3_sbe_v1_13.repo_underlyings_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Repo Underlyings Group
cme_globex_mdp3_sbe_v1_13.repo_underlyings_group.fields = function(buffer, offset, packet, parent, repo_underlyings_group_index)
  local index = offset

  -- Implicit Repo Underlyings Group Index
  if repo_underlyings_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.repo_underlyings_group_index, repo_underlyings_group_index)
    tree.set_generated(iteration)
  end

  -- Underlying Symbol: UnderlyingSymbol
  index, underlying_symbol = cme_globex_mdp3_sbe_v1_13.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Underlying Security Id Optional: Int32NULL
  index, underlying_security_id_optional = cme_globex_mdp3_sbe_v1_13.underlying_security_id_optional.dissect(buffer, index, packet, parent)

  -- Underlying Security Alt Id: String12
  index, underlying_security_alt_id = cme_globex_mdp3_sbe_v1_13.underlying_security_alt_id.dissect(buffer, index, packet, parent)

  -- Underlying Security Alt Id Source: SecurityAltIDSource
  index, underlying_security_alt_id_source = cme_globex_mdp3_sbe_v1_13.underlying_security_alt_id_source.dissect(buffer, index, packet, parent)

  -- Underlying Financial Instrument Full Name: LongName
  index, underlying_financial_instrument_full_name = cme_globex_mdp3_sbe_v1_13.underlying_financial_instrument_full_name.dissect(buffer, index, packet, parent)

  -- Underlying Security Type: SecurityType
  index, underlying_security_type = cme_globex_mdp3_sbe_v1_13.underlying_security_type.dissect(buffer, index, packet, parent)

  -- Underlying Country Of Issue: CountryCode
  index, underlying_country_of_issue = cme_globex_mdp3_sbe_v1_13.underlying_country_of_issue.dissect(buffer, index, packet, parent)

  -- Underlying Issuer: String25
  index, underlying_issuer = cme_globex_mdp3_sbe_v1_13.underlying_issuer.dissect(buffer, index, packet, parent)

  -- Underlying Max Life Time: uInt8NULL
  index, underlying_max_life_time = cme_globex_mdp3_sbe_v1_13.underlying_max_life_time.dissect(buffer, index, packet, parent)

  -- Underlying Min Days To Maturity: uInt16NULL
  index, underlying_min_days_to_maturity = cme_globex_mdp3_sbe_v1_13.underlying_min_days_to_maturity.dissect(buffer, index, packet, parent)

  -- Underlying Instrument Guid Optional: uInt64NULL
  index, underlying_instrument_guid_optional = cme_globex_mdp3_sbe_v1_13.underlying_instrument_guid_optional.dissect(buffer, index, packet, parent)

  -- Underlying Maturity Date: LocalMktDate
  index, underlying_maturity_date = cme_globex_mdp3_sbe_v1_13.underlying_maturity_date.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Repo Underlyings Group
cme_globex_mdp3_sbe_v1_13.repo_underlyings_group.dissect = function(buffer, offset, packet, parent, repo_underlyings_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.repo_underlyings_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.repo_underlyings_group.fields(buffer, offset, packet, parent, repo_underlyings_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.repo_underlyings_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.repo_underlyings_group.fields(buffer, offset, packet, parent, repo_underlyings_group_index)
  end
end

-- ***********************************************************************
-- Repo Underlyings Groups: NoUnderlyings Block

cme_globex_mdp3_sbe_v1_13.repo_underlyings_groups = {}

-- Calculate size of: Repo Underlyings Groups
cme_globex_mdp3_sbe_v1_13.repo_underlyings_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local repo_underlyings_group_count = buffer(offset + index - 1, 1):uint()
  index = index + repo_underlyings_group_count * 118

  return index
end

-- Display: Repo Underlyings Groups
cme_globex_mdp3_sbe_v1_13.repo_underlyings_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Repo Underlyings Groups
cme_globex_mdp3_sbe_v1_13.repo_underlyings_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Repo Underlyings Group
  for repo_underlyings_group_index = 1, num_in_group do
    index, repo_underlyings_group = cme_globex_mdp3_sbe_v1_13.repo_underlyings_group.dissect(buffer, index, packet, parent, repo_underlyings_group_index)
  end

  return index
end

-- Dissect: Repo Underlyings Groups
cme_globex_mdp3_sbe_v1_13.repo_underlyings_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.repo_underlyings_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.repo_underlyings_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.repo_underlyings_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.repo_underlyings_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Lot Type Rules Group: Number of entries

cme_globex_mdp3_sbe_v1_13.lot_type_rules_group = {}

-- Size: Lot Type Rules Group
cme_globex_mdp3_sbe_v1_13.lot_type_rules_group.size =
  cme_globex_mdp3_sbe_v1_13.lot_type.size + 
  cme_globex_mdp3_sbe_v1_13.min_lot_size.size

-- Display: Lot Type Rules Group
cme_globex_mdp3_sbe_v1_13.lot_type_rules_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Lot Type Rules Group
cme_globex_mdp3_sbe_v1_13.lot_type_rules_group.fields = function(buffer, offset, packet, parent, lot_type_rules_group_index)
  local index = offset

  -- Implicit Lot Type Rules Group Index
  if lot_type_rules_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.lot_type_rules_group_index, lot_type_rules_group_index)
    tree.set_generated(iteration)
  end

  -- Lot Type: Int8
  index, lot_type = cme_globex_mdp3_sbe_v1_13.lot_type.dissect(buffer, index, packet, parent)

  -- Min Lot Size: DecimalQty
  index, min_lot_size = cme_globex_mdp3_sbe_v1_13.min_lot_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Lot Type Rules Group
cme_globex_mdp3_sbe_v1_13.lot_type_rules_group.dissect = function(buffer, offset, packet, parent, lot_type_rules_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.lot_type_rules_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.lot_type_rules_group.fields(buffer, offset, packet, parent, lot_type_rules_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.lot_type_rules_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.lot_type_rules_group.fields(buffer, offset, packet, parent, lot_type_rules_group_index)
  end
end

-- ***********************************************************************
-- Lot Type Rules Groups: NoLotTypeRules Block

cme_globex_mdp3_sbe_v1_13.lot_type_rules_groups = {}

-- Calculate size of: Lot Type Rules Groups
cme_globex_mdp3_sbe_v1_13.lot_type_rules_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local lot_type_rules_group_count = buffer(offset + index - 1, 1):uint()
  index = index + lot_type_rules_group_count * 5

  return index
end

-- Display: Lot Type Rules Groups
cme_globex_mdp3_sbe_v1_13.lot_type_rules_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Lot Type Rules Groups
cme_globex_mdp3_sbe_v1_13.lot_type_rules_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Lot Type Rules Group
  for lot_type_rules_group_index = 1, num_in_group do
    index, lot_type_rules_group = cme_globex_mdp3_sbe_v1_13.lot_type_rules_group.dissect(buffer, index, packet, parent, lot_type_rules_group_index)
  end

  return index
end

-- Dissect: Lot Type Rules Groups
cme_globex_mdp3_sbe_v1_13.lot_type_rules_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.lot_type_rules_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.lot_type_rules_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.lot_type_rules_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.lot_type_rules_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Instrument Definition Repo

cme_globex_mdp3_sbe_v1_13.md_instrument_definition_repo = {}

-- Calculate size of: Md Instrument Definition Repo
cme_globex_mdp3_sbe_v1_13.md_instrument_definition_repo.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.match_event_indicator.size

  index = index + cme_globex_mdp3_sbe_v1_13.tot_num_reports_optional.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_update_action.size

  index = index + cme_globex_mdp3_sbe_v1_13.last_update_time.size

  index = index + cme_globex_mdp3_sbe_v1_13.md_security_trading_status.size

  index = index + cme_globex_mdp3_sbe_v1_13.appl_id.size

  index = index + cme_globex_mdp3_sbe_v1_13.market_segment_id.size

  index = index + cme_globex_mdp3_sbe_v1_13.underlying_product.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_exchange.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_group.size

  index = index + cme_globex_mdp3_sbe_v1_13.asset.size

  index = index + cme_globex_mdp3_sbe_v1_13.symbol.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_id.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_type.size

  index = index + cme_globex_mdp3_sbe_v1_13.cfi_code.size

  index = index + cme_globex_mdp3_sbe_v1_13.currency.size

  index = index + cme_globex_mdp3_sbe_v1_13.settl_currency.size

  index = index + cme_globex_mdp3_sbe_v1_13.match_algorithm.size

  index = index + cme_globex_mdp3_sbe_v1_13.min_trade_vol.size

  index = index + cme_globex_mdp3_sbe_v1_13.max_trade_vol.size

  index = index + cme_globex_mdp3_sbe_v1_13.min_price_increment_ex.size

  index = index + cme_globex_mdp3_sbe_v1_13.display_factor.size

  index = index + cme_globex_mdp3_sbe_v1_13.unit_of_measure.size

  index = index + cme_globex_mdp3_sbe_v1_13.unit_of_measure_qty.size

  index = index + cme_globex_mdp3_sbe_v1_13.trading_reference_price.size

  index = index + cme_globex_mdp3_sbe_v1_13.trading_reference_date.size

  index = index + cme_globex_mdp3_sbe_v1_13.high_limit_price.size

  index = index + cme_globex_mdp3_sbe_v1_13.low_limit_price.size

  index = index + cme_globex_mdp3_sbe_v1_13.max_price_variation.size

  index = index + cme_globex_mdp3_sbe_v1_13.financial_instrument_full_name.size

  index = index + cme_globex_mdp3_sbe_v1_13.party_role_clearing_org.size

  index = index + cme_globex_mdp3_sbe_v1_13.start_date.size

  index = index + cme_globex_mdp3_sbe_v1_13.end_date.size

  index = index + cme_globex_mdp3_sbe_v1_13.termination_type.size

  index = index + cme_globex_mdp3_sbe_v1_13.repo_sub_type.size

  index = index + cme_globex_mdp3_sbe_v1_13.money_or_par.size

  index = index + cme_globex_mdp3_sbe_v1_13.max_no_of_substitutions.size

  index = index + cme_globex_mdp3_sbe_v1_13.price_quote_method.size

  index = index + cme_globex_mdp3_sbe_v1_13.user_defined_instrument.size

  index = index + cme_globex_mdp3_sbe_v1_13.risk_set.size

  index = index + cme_globex_mdp3_sbe_v1_13.market_set.size

  index = index + cme_globex_mdp3_sbe_v1_13.instrument_guid.size

  index = index + cme_globex_mdp3_sbe_v1_13.term_code.size

  index = index + cme_globex_mdp3_sbe_v1_13.broken_date_term_type.size

  index = index + cme_globex_mdp3_sbe_v1_13.events_groups.size(buffer, offset + index)

  index = index + cme_globex_mdp3_sbe_v1_13.feed_types_groups.size(buffer, offset + index)

  index = index + cme_globex_mdp3_sbe_v1_13.inst_attrib_groups.size(buffer, offset + index)

  index = index + cme_globex_mdp3_sbe_v1_13.lot_type_rules_groups.size(buffer, offset + index)

  index = index + cme_globex_mdp3_sbe_v1_13.repo_underlyings_groups.size(buffer, offset + index)

  index = index + cme_globex_mdp3_sbe_v1_13.repo_related_instruments_groups.size(buffer, offset + index)

  index = index + cme_globex_mdp3_sbe_v1_13.broken_dates_groups.size(buffer, offset + index)

  return index
end

-- Display: Md Instrument Definition Repo
cme_globex_mdp3_sbe_v1_13.md_instrument_definition_repo.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Instrument Definition Repo
cme_globex_mdp3_sbe_v1_13.md_instrument_definition_repo.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Match Event Indicator: Struct of 8 fields
  index, match_event_indicator = cme_globex_mdp3_sbe_v1_13.match_event_indicator.dissect(buffer, index, packet, parent)

  -- Tot Num Reports Optional: uInt32NULL
  index, tot_num_reports_optional = cme_globex_mdp3_sbe_v1_13.tot_num_reports_optional.dissect(buffer, index, packet, parent)

  -- Security Update Action: SecurityUpdateAction
  index, security_update_action = cme_globex_mdp3_sbe_v1_13.security_update_action.dissect(buffer, index, packet, parent)

  -- Last Update Time: uInt64
  index, last_update_time = cme_globex_mdp3_sbe_v1_13.last_update_time.dissect(buffer, index, packet, parent)

  -- Md Security Trading Status: SecurityTradingStatus
  index, md_security_trading_status = cme_globex_mdp3_sbe_v1_13.md_security_trading_status.dissect(buffer, index, packet, parent)

  -- Appl Id: Int16
  index, appl_id = cme_globex_mdp3_sbe_v1_13.appl_id.dissect(buffer, index, packet, parent)

  -- Market Segment Id: uInt8
  index, market_segment_id = cme_globex_mdp3_sbe_v1_13.market_segment_id.dissect(buffer, index, packet, parent)

  -- Underlying Product: uInt8
  index, underlying_product = cme_globex_mdp3_sbe_v1_13.underlying_product.dissect(buffer, index, packet, parent)

  -- Security Exchange: SecurityExchange
  index, security_exchange = cme_globex_mdp3_sbe_v1_13.security_exchange.dissect(buffer, index, packet, parent)

  -- Security Group: SecurityGroup
  index, security_group = cme_globex_mdp3_sbe_v1_13.security_group.dissect(buffer, index, packet, parent)

  -- Asset: Asset
  index, asset = cme_globex_mdp3_sbe_v1_13.asset.dissect(buffer, index, packet, parent)

  -- Symbol: Symbol
  index, symbol = cme_globex_mdp3_sbe_v1_13.symbol.dissect(buffer, index, packet, parent)

  -- Security Id: Int32
  index, security_id = cme_globex_mdp3_sbe_v1_13.security_id.dissect(buffer, index, packet, parent)

  -- Security Type: SecurityType
  index, security_type = cme_globex_mdp3_sbe_v1_13.security_type.dissect(buffer, index, packet, parent)

  -- Cfi Code: CFICode
  index, cfi_code = cme_globex_mdp3_sbe_v1_13.cfi_code.dissect(buffer, index, packet, parent)

  -- Currency: Currency
  index, currency = cme_globex_mdp3_sbe_v1_13.currency.dissect(buffer, index, packet, parent)

  -- Settl Currency: Currency
  index, settl_currency = cme_globex_mdp3_sbe_v1_13.settl_currency.dissect(buffer, index, packet, parent)

  -- Match Algorithm: CHAR
  index, match_algorithm = cme_globex_mdp3_sbe_v1_13.match_algorithm.dissect(buffer, index, packet, parent)

  -- Min Trade Vol: uInt32
  index, min_trade_vol = cme_globex_mdp3_sbe_v1_13.min_trade_vol.dissect(buffer, index, packet, parent)

  -- Max Trade Vol: uInt32
  index, max_trade_vol = cme_globex_mdp3_sbe_v1_13.max_trade_vol.dissect(buffer, index, packet, parent)

  -- Min Price Increment Ex: PRICE9
  index, min_price_increment_ex = cme_globex_mdp3_sbe_v1_13.min_price_increment_ex.dissect(buffer, index, packet, parent)

  -- Display Factor: Decimal9
  index, display_factor = cme_globex_mdp3_sbe_v1_13.display_factor.dissect(buffer, index, packet, parent)

  -- Unit Of Measure: UnitOfMeasure
  index, unit_of_measure = cme_globex_mdp3_sbe_v1_13.unit_of_measure.dissect(buffer, index, packet, parent)

  -- Unit Of Measure Qty: Decimal9NULL
  index, unit_of_measure_qty = cme_globex_mdp3_sbe_v1_13.unit_of_measure_qty.dissect(buffer, index, packet, parent)

  -- Trading Reference Price: PRICENULL9
  index, trading_reference_price = cme_globex_mdp3_sbe_v1_13.trading_reference_price.dissect(buffer, index, packet, parent)

  -- Trading Reference Date: LocalMktDate
  index, trading_reference_date = cme_globex_mdp3_sbe_v1_13.trading_reference_date.dissect(buffer, index, packet, parent)

  -- High Limit Price: PRICENULL9
  index, high_limit_price = cme_globex_mdp3_sbe_v1_13.high_limit_price.dissect(buffer, index, packet, parent)

  -- Low Limit Price: PRICENULL9
  index, low_limit_price = cme_globex_mdp3_sbe_v1_13.low_limit_price.dissect(buffer, index, packet, parent)

  -- Max Price Variation: PRICENULL9
  index, max_price_variation = cme_globex_mdp3_sbe_v1_13.max_price_variation.dissect(buffer, index, packet, parent)

  -- Financial Instrument Full Name: LongName
  index, financial_instrument_full_name = cme_globex_mdp3_sbe_v1_13.financial_instrument_full_name.dissect(buffer, index, packet, parent)

  -- Party Role Clearing Org: String5
  index, party_role_clearing_org = cme_globex_mdp3_sbe_v1_13.party_role_clearing_org.dissect(buffer, index, packet, parent)

  -- Start Date: LocalMktDate
  index, start_date = cme_globex_mdp3_sbe_v1_13.start_date.dissect(buffer, index, packet, parent)

  -- End Date: LocalMktDate
  index, end_date = cme_globex_mdp3_sbe_v1_13.end_date.dissect(buffer, index, packet, parent)

  -- Termination Type: String8
  index, termination_type = cme_globex_mdp3_sbe_v1_13.termination_type.dissect(buffer, index, packet, parent)

  -- Repo Sub Type: RepoSubType
  index, repo_sub_type = cme_globex_mdp3_sbe_v1_13.repo_sub_type.dissect(buffer, index, packet, parent)

  -- Money Or Par: MoneyOrPar
  index, money_or_par = cme_globex_mdp3_sbe_v1_13.money_or_par.dissect(buffer, index, packet, parent)

  -- Max No Of Substitutions: uInt8
  index, max_no_of_substitutions = cme_globex_mdp3_sbe_v1_13.max_no_of_substitutions.dissect(buffer, index, packet, parent)

  -- Price Quote Method: String5
  index, price_quote_method = cme_globex_mdp3_sbe_v1_13.price_quote_method.dissect(buffer, index, packet, parent)

  -- User Defined Instrument: UserDefinedInstrument
  index, user_defined_instrument = cme_globex_mdp3_sbe_v1_13.user_defined_instrument.dissect(buffer, index, packet, parent)

  -- Risk Set: String6
  index, risk_set = cme_globex_mdp3_sbe_v1_13.risk_set.dissect(buffer, index, packet, parent)

  -- Market Set: String6
  index, market_set = cme_globex_mdp3_sbe_v1_13.market_set.dissect(buffer, index, packet, parent)

  -- Instrument Guid: uInt64NULL
  index, instrument_guid = cme_globex_mdp3_sbe_v1_13.instrument_guid.dissect(buffer, index, packet, parent)

  -- Term Code: String20
  index, term_code = cme_globex_mdp3_sbe_v1_13.term_code.dissect(buffer, index, packet, parent)

  -- Broken Date Term Type: uInt8NULL
  index, broken_date_term_type = cme_globex_mdp3_sbe_v1_13.broken_date_term_type.dissect(buffer, index, packet, parent)

  -- Events Groups: Struct of 2 fields
  index, events_groups = cme_globex_mdp3_sbe_v1_13.events_groups.dissect(buffer, index, packet, parent)

  -- Feed Types Groups: Struct of 2 fields
  index, feed_types_groups = cme_globex_mdp3_sbe_v1_13.feed_types_groups.dissect(buffer, index, packet, parent)

  -- Inst Attrib Groups: Struct of 2 fields
  index, inst_attrib_groups = cme_globex_mdp3_sbe_v1_13.inst_attrib_groups.dissect(buffer, index, packet, parent)

  -- Lot Type Rules Groups: Struct of 2 fields
  index, lot_type_rules_groups = cme_globex_mdp3_sbe_v1_13.lot_type_rules_groups.dissect(buffer, index, packet, parent)

  -- Repo Underlyings Groups: Struct of 2 fields
  index, repo_underlyings_groups = cme_globex_mdp3_sbe_v1_13.repo_underlyings_groups.dissect(buffer, index, packet, parent)

  -- Repo Related Instruments Groups: Struct of 2 fields
  index, repo_related_instruments_groups = cme_globex_mdp3_sbe_v1_13.repo_related_instruments_groups.dissect(buffer, index, packet, parent)

  -- Broken Dates Groups: Struct of 2 fields
  index, broken_dates_groups = cme_globex_mdp3_sbe_v1_13.broken_dates_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Instrument Definition Repo
cme_globex_mdp3_sbe_v1_13.md_instrument_definition_repo.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_instrument_definition_repo, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.md_instrument_definition_repo.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.md_instrument_definition_repo.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.md_instrument_definition_repo.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Instrument Definition Fixed Income

cme_globex_mdp3_sbe_v1_13.md_instrument_definition_fixed_income = {}

-- Calculate size of: Md Instrument Definition Fixed Income
cme_globex_mdp3_sbe_v1_13.md_instrument_definition_fixed_income.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.match_event_indicator.size

  index = index + cme_globex_mdp3_sbe_v1_13.tot_num_reports_optional.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_update_action.size

  index = index + cme_globex_mdp3_sbe_v1_13.last_update_time.size

  index = index + cme_globex_mdp3_sbe_v1_13.md_security_trading_status.size

  index = index + cme_globex_mdp3_sbe_v1_13.appl_id.size

  index = index + cme_globex_mdp3_sbe_v1_13.market_segment_id.size

  index = index + cme_globex_mdp3_sbe_v1_13.underlying_product.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_exchange.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_group.size

  index = index + cme_globex_mdp3_sbe_v1_13.asset.size

  index = index + cme_globex_mdp3_sbe_v1_13.symbol.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_id.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_type.size

  index = index + cme_globex_mdp3_sbe_v1_13.cfi_code.size

  index = index + cme_globex_mdp3_sbe_v1_13.currency.size

  index = index + cme_globex_mdp3_sbe_v1_13.settl_currency.size

  index = index + cme_globex_mdp3_sbe_v1_13.match_algorithm.size

  index = index + cme_globex_mdp3_sbe_v1_13.min_trade_vol.size

  index = index + cme_globex_mdp3_sbe_v1_13.max_trade_vol.size

  index = index + cme_globex_mdp3_sbe_v1_13.min_price_increment_optional_ex.size

  index = index + cme_globex_mdp3_sbe_v1_13.display_factor.size

  index = index + cme_globex_mdp3_sbe_v1_13.main_fraction.size

  index = index + cme_globex_mdp3_sbe_v1_13.sub_fraction.size

  index = index + cme_globex_mdp3_sbe_v1_13.price_display_format.size

  index = index + cme_globex_mdp3_sbe_v1_13.unit_of_measure.size

  index = index + cme_globex_mdp3_sbe_v1_13.unit_of_measure_qty.size

  index = index + cme_globex_mdp3_sbe_v1_13.trading_reference_price.size

  index = index + cme_globex_mdp3_sbe_v1_13.trading_reference_date.size

  index = index + cme_globex_mdp3_sbe_v1_13.high_limit_price.size

  index = index + cme_globex_mdp3_sbe_v1_13.low_limit_price.size

  index = index + cme_globex_mdp3_sbe_v1_13.max_price_variation.size

  index = index + cme_globex_mdp3_sbe_v1_13.min_price_increment_amount.size

  index = index + cme_globex_mdp3_sbe_v1_13.issue_date.size

  index = index + cme_globex_mdp3_sbe_v1_13.dated_date.size

  index = index + cme_globex_mdp3_sbe_v1_13.maturity_date.size

  index = index + cme_globex_mdp3_sbe_v1_13.coupon_rate.size

  index = index + cme_globex_mdp3_sbe_v1_13.par_value.size

  index = index + cme_globex_mdp3_sbe_v1_13.coupon_frequency_unit.size

  index = index + cme_globex_mdp3_sbe_v1_13.coupon_frequency_period.size

  index = index + cme_globex_mdp3_sbe_v1_13.coupon_day_count.size

  index = index + cme_globex_mdp3_sbe_v1_13.country_of_issue.size

  index = index + cme_globex_mdp3_sbe_v1_13.issuer.size

  index = index + cme_globex_mdp3_sbe_v1_13.financial_instrument_full_name.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_alt_id.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_alt_id_source.size

  index = index + cme_globex_mdp3_sbe_v1_13.price_quote_method.size

  index = index + cme_globex_mdp3_sbe_v1_13.party_role_clearing_org.size

  index = index + cme_globex_mdp3_sbe_v1_13.user_defined_instrument.size

  index = index + cme_globex_mdp3_sbe_v1_13.risk_set.size

  index = index + cme_globex_mdp3_sbe_v1_13.market_set.size

  index = index + cme_globex_mdp3_sbe_v1_13.instrument_guid.size

  index = index + cme_globex_mdp3_sbe_v1_13.events_groups.size(buffer, offset + index)

  index = index + cme_globex_mdp3_sbe_v1_13.feed_types_groups.size(buffer, offset + index)

  index = index + cme_globex_mdp3_sbe_v1_13.inst_attrib_groups.size(buffer, offset + index)

  index = index + cme_globex_mdp3_sbe_v1_13.lot_type_rules_groups.size(buffer, offset + index)

  return index
end

-- Display: Md Instrument Definition Fixed Income
cme_globex_mdp3_sbe_v1_13.md_instrument_definition_fixed_income.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Instrument Definition Fixed Income
cme_globex_mdp3_sbe_v1_13.md_instrument_definition_fixed_income.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Match Event Indicator: Struct of 8 fields
  index, match_event_indicator = cme_globex_mdp3_sbe_v1_13.match_event_indicator.dissect(buffer, index, packet, parent)

  -- Tot Num Reports Optional: uInt32NULL
  index, tot_num_reports_optional = cme_globex_mdp3_sbe_v1_13.tot_num_reports_optional.dissect(buffer, index, packet, parent)

  -- Security Update Action: SecurityUpdateAction
  index, security_update_action = cme_globex_mdp3_sbe_v1_13.security_update_action.dissect(buffer, index, packet, parent)

  -- Last Update Time: uInt64
  index, last_update_time = cme_globex_mdp3_sbe_v1_13.last_update_time.dissect(buffer, index, packet, parent)

  -- Md Security Trading Status: SecurityTradingStatus
  index, md_security_trading_status = cme_globex_mdp3_sbe_v1_13.md_security_trading_status.dissect(buffer, index, packet, parent)

  -- Appl Id: Int16
  index, appl_id = cme_globex_mdp3_sbe_v1_13.appl_id.dissect(buffer, index, packet, parent)

  -- Market Segment Id: uInt8
  index, market_segment_id = cme_globex_mdp3_sbe_v1_13.market_segment_id.dissect(buffer, index, packet, parent)

  -- Underlying Product: uInt8
  index, underlying_product = cme_globex_mdp3_sbe_v1_13.underlying_product.dissect(buffer, index, packet, parent)

  -- Security Exchange: SecurityExchange
  index, security_exchange = cme_globex_mdp3_sbe_v1_13.security_exchange.dissect(buffer, index, packet, parent)

  -- Security Group: SecurityGroup
  index, security_group = cme_globex_mdp3_sbe_v1_13.security_group.dissect(buffer, index, packet, parent)

  -- Asset: Asset
  index, asset = cme_globex_mdp3_sbe_v1_13.asset.dissect(buffer, index, packet, parent)

  -- Symbol: Symbol
  index, symbol = cme_globex_mdp3_sbe_v1_13.symbol.dissect(buffer, index, packet, parent)

  -- Security Id: Int32
  index, security_id = cme_globex_mdp3_sbe_v1_13.security_id.dissect(buffer, index, packet, parent)

  -- Security Type: SecurityType
  index, security_type = cme_globex_mdp3_sbe_v1_13.security_type.dissect(buffer, index, packet, parent)

  -- Cfi Code: CFICode
  index, cfi_code = cme_globex_mdp3_sbe_v1_13.cfi_code.dissect(buffer, index, packet, parent)

  -- Currency: Currency
  index, currency = cme_globex_mdp3_sbe_v1_13.currency.dissect(buffer, index, packet, parent)

  -- Settl Currency: Currency
  index, settl_currency = cme_globex_mdp3_sbe_v1_13.settl_currency.dissect(buffer, index, packet, parent)

  -- Match Algorithm: CHAR
  index, match_algorithm = cme_globex_mdp3_sbe_v1_13.match_algorithm.dissect(buffer, index, packet, parent)

  -- Min Trade Vol: uInt32
  index, min_trade_vol = cme_globex_mdp3_sbe_v1_13.min_trade_vol.dissect(buffer, index, packet, parent)

  -- Max Trade Vol: uInt32
  index, max_trade_vol = cme_globex_mdp3_sbe_v1_13.max_trade_vol.dissect(buffer, index, packet, parent)

  -- Min Price Increment Optional Ex: PRICENULL9
  index, min_price_increment_optional_ex = cme_globex_mdp3_sbe_v1_13.min_price_increment_optional_ex.dissect(buffer, index, packet, parent)

  -- Display Factor: Decimal9
  index, display_factor = cme_globex_mdp3_sbe_v1_13.display_factor.dissect(buffer, index, packet, parent)

  -- Main Fraction: uInt8NULL
  index, main_fraction = cme_globex_mdp3_sbe_v1_13.main_fraction.dissect(buffer, index, packet, parent)

  -- Sub Fraction: uInt8NULL
  index, sub_fraction = cme_globex_mdp3_sbe_v1_13.sub_fraction.dissect(buffer, index, packet, parent)

  -- Price Display Format: uInt8NULL
  index, price_display_format = cme_globex_mdp3_sbe_v1_13.price_display_format.dissect(buffer, index, packet, parent)

  -- Unit Of Measure: UnitOfMeasure
  index, unit_of_measure = cme_globex_mdp3_sbe_v1_13.unit_of_measure.dissect(buffer, index, packet, parent)

  -- Unit Of Measure Qty: Decimal9NULL
  index, unit_of_measure_qty = cme_globex_mdp3_sbe_v1_13.unit_of_measure_qty.dissect(buffer, index, packet, parent)

  -- Trading Reference Price: PRICENULL9
  index, trading_reference_price = cme_globex_mdp3_sbe_v1_13.trading_reference_price.dissect(buffer, index, packet, parent)

  -- Trading Reference Date: LocalMktDate
  index, trading_reference_date = cme_globex_mdp3_sbe_v1_13.trading_reference_date.dissect(buffer, index, packet, parent)

  -- High Limit Price: PRICENULL9
  index, high_limit_price = cme_globex_mdp3_sbe_v1_13.high_limit_price.dissect(buffer, index, packet, parent)

  -- Low Limit Price: PRICENULL9
  index, low_limit_price = cme_globex_mdp3_sbe_v1_13.low_limit_price.dissect(buffer, index, packet, parent)

  -- Max Price Variation: PRICENULL9
  index, max_price_variation = cme_globex_mdp3_sbe_v1_13.max_price_variation.dissect(buffer, index, packet, parent)

  -- Min Price Increment Amount: PRICENULL9
  index, min_price_increment_amount = cme_globex_mdp3_sbe_v1_13.min_price_increment_amount.dissect(buffer, index, packet, parent)

  -- Issue Date: LocalMktDate
  index, issue_date = cme_globex_mdp3_sbe_v1_13.issue_date.dissect(buffer, index, packet, parent)

  -- Dated Date: LocalMktDate
  index, dated_date = cme_globex_mdp3_sbe_v1_13.dated_date.dissect(buffer, index, packet, parent)

  -- Maturity Date: LocalMktDate
  index, maturity_date = cme_globex_mdp3_sbe_v1_13.maturity_date.dissect(buffer, index, packet, parent)

  -- Coupon Rate: Decimal9NULL
  index, coupon_rate = cme_globex_mdp3_sbe_v1_13.coupon_rate.dissect(buffer, index, packet, parent)

  -- Par Value: PRICENULL9
  index, par_value = cme_globex_mdp3_sbe_v1_13.par_value.dissect(buffer, index, packet, parent)

  -- Coupon Frequency Unit: String3
  index, coupon_frequency_unit = cme_globex_mdp3_sbe_v1_13.coupon_frequency_unit.dissect(buffer, index, packet, parent)

  -- Coupon Frequency Period: uInt16NULL
  index, coupon_frequency_period = cme_globex_mdp3_sbe_v1_13.coupon_frequency_period.dissect(buffer, index, packet, parent)

  -- Coupon Day Count: String20
  index, coupon_day_count = cme_globex_mdp3_sbe_v1_13.coupon_day_count.dissect(buffer, index, packet, parent)

  -- Country Of Issue: CountryCode
  index, country_of_issue = cme_globex_mdp3_sbe_v1_13.country_of_issue.dissect(buffer, index, packet, parent)

  -- Issuer: String25
  index, issuer = cme_globex_mdp3_sbe_v1_13.issuer.dissect(buffer, index, packet, parent)

  -- Financial Instrument Full Name: LongName
  index, financial_instrument_full_name = cme_globex_mdp3_sbe_v1_13.financial_instrument_full_name.dissect(buffer, index, packet, parent)

  -- Security Alt Id: String12
  index, security_alt_id = cme_globex_mdp3_sbe_v1_13.security_alt_id.dissect(buffer, index, packet, parent)

  -- Security Alt Id Source: SecurityAltIDSource
  index, security_alt_id_source = cme_globex_mdp3_sbe_v1_13.security_alt_id_source.dissect(buffer, index, packet, parent)

  -- Price Quote Method: String5
  index, price_quote_method = cme_globex_mdp3_sbe_v1_13.price_quote_method.dissect(buffer, index, packet, parent)

  -- Party Role Clearing Org: String5
  index, party_role_clearing_org = cme_globex_mdp3_sbe_v1_13.party_role_clearing_org.dissect(buffer, index, packet, parent)

  -- User Defined Instrument: UserDefinedInstrument
  index, user_defined_instrument = cme_globex_mdp3_sbe_v1_13.user_defined_instrument.dissect(buffer, index, packet, parent)

  -- Risk Set: String6
  index, risk_set = cme_globex_mdp3_sbe_v1_13.risk_set.dissect(buffer, index, packet, parent)

  -- Market Set: String6
  index, market_set = cme_globex_mdp3_sbe_v1_13.market_set.dissect(buffer, index, packet, parent)

  -- Instrument Guid: uInt64NULL
  index, instrument_guid = cme_globex_mdp3_sbe_v1_13.instrument_guid.dissect(buffer, index, packet, parent)

  -- Events Groups: Struct of 2 fields
  index, events_groups = cme_globex_mdp3_sbe_v1_13.events_groups.dissect(buffer, index, packet, parent)

  -- Feed Types Groups: Struct of 2 fields
  index, feed_types_groups = cme_globex_mdp3_sbe_v1_13.feed_types_groups.dissect(buffer, index, packet, parent)

  -- Inst Attrib Groups: Struct of 2 fields
  index, inst_attrib_groups = cme_globex_mdp3_sbe_v1_13.inst_attrib_groups.dissect(buffer, index, packet, parent)

  -- Lot Type Rules Groups: Struct of 2 fields
  index, lot_type_rules_groups = cme_globex_mdp3_sbe_v1_13.lot_type_rules_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Instrument Definition Fixed Income
cme_globex_mdp3_sbe_v1_13.md_instrument_definition_fixed_income.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_instrument_definition_fixed_income, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.md_instrument_definition_fixed_income.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.md_instrument_definition_fixed_income.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.md_instrument_definition_fixed_income.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Legs Group: Number of Leg entries

cme_globex_mdp3_sbe_v1_13.legs_group = {}

-- Size: Legs Group
cme_globex_mdp3_sbe_v1_13.legs_group.size =
  cme_globex_mdp3_sbe_v1_13.leg_security_id.size + 
  cme_globex_mdp3_sbe_v1_13.leg_side.size + 
  cme_globex_mdp3_sbe_v1_13.leg_ratio_qty.size + 
  cme_globex_mdp3_sbe_v1_13.leg_price.size + 
  cme_globex_mdp3_sbe_v1_13.leg_option_delta.size

-- Display: Legs Group
cme_globex_mdp3_sbe_v1_13.legs_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Legs Group
cme_globex_mdp3_sbe_v1_13.legs_group.fields = function(buffer, offset, packet, parent, legs_group_index)
  local index = offset

  -- Implicit Legs Group Index
  if legs_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.legs_group_index, legs_group_index)
    tree.set_generated(iteration)
  end

  -- Leg Security Id: Int32
  index, leg_security_id = cme_globex_mdp3_sbe_v1_13.leg_security_id.dissect(buffer, index, packet, parent)

  -- Leg Side: LegSide
  index, leg_side = cme_globex_mdp3_sbe_v1_13.leg_side.dissect(buffer, index, packet, parent)

  -- Leg Ratio Qty: Int8
  index, leg_ratio_qty = cme_globex_mdp3_sbe_v1_13.leg_ratio_qty.dissect(buffer, index, packet, parent)

  -- Leg Price: PRICENULL9
  index, leg_price = cme_globex_mdp3_sbe_v1_13.leg_price.dissect(buffer, index, packet, parent)

  -- Leg Option Delta: DecimalQty
  index, leg_option_delta = cme_globex_mdp3_sbe_v1_13.leg_option_delta.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Legs Group
cme_globex_mdp3_sbe_v1_13.legs_group.dissect = function(buffer, offset, packet, parent, legs_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.legs_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.legs_group.fields(buffer, offset, packet, parent, legs_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.legs_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.legs_group.fields(buffer, offset, packet, parent, legs_group_index)
  end
end

-- ***********************************************************************
-- Legs Groups: NoLegs Block

cme_globex_mdp3_sbe_v1_13.legs_groups = {}

-- Calculate size of: Legs Groups
cme_globex_mdp3_sbe_v1_13.legs_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local legs_group_count = buffer(offset + index - 1, 1):uint()
  index = index + legs_group_count * 18

  return index
end

-- Display: Legs Groups
cme_globex_mdp3_sbe_v1_13.legs_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Legs Groups
cme_globex_mdp3_sbe_v1_13.legs_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Legs Group
  for legs_group_index = 1, num_in_group do
    index, legs_group = cme_globex_mdp3_sbe_v1_13.legs_group.dissect(buffer, index, packet, parent, legs_group_index)
  end

  return index
end

-- Dissect: Legs Groups
cme_globex_mdp3_sbe_v1_13.legs_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.legs_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.legs_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.legs_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.legs_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Instrument Definition Spread

cme_globex_mdp3_sbe_v1_13.md_instrument_definition_spread = {}

-- Calculate size of: Md Instrument Definition Spread
cme_globex_mdp3_sbe_v1_13.md_instrument_definition_spread.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.match_event_indicator.size

  index = index + cme_globex_mdp3_sbe_v1_13.tot_num_reports_optional.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_update_action.size

  index = index + cme_globex_mdp3_sbe_v1_13.last_update_time.size

  index = index + cme_globex_mdp3_sbe_v1_13.md_security_trading_status.size

  index = index + cme_globex_mdp3_sbe_v1_13.appl_id.size

  index = index + cme_globex_mdp3_sbe_v1_13.market_segment_id.size

  index = index + cme_globex_mdp3_sbe_v1_13.underlying_product_optional.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_exchange.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_group.size

  index = index + cme_globex_mdp3_sbe_v1_13.asset.size

  index = index + cme_globex_mdp3_sbe_v1_13.symbol.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_id.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_type.size

  index = index + cme_globex_mdp3_sbe_v1_13.cfi_code.size

  index = index + cme_globex_mdp3_sbe_v1_13.maturity_month_year.size

  index = index + cme_globex_mdp3_sbe_v1_13.currency.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_sub_type.size

  index = index + cme_globex_mdp3_sbe_v1_13.user_defined_instrument.size

  index = index + cme_globex_mdp3_sbe_v1_13.match_algorithm.size

  index = index + cme_globex_mdp3_sbe_v1_13.min_trade_vol.size

  index = index + cme_globex_mdp3_sbe_v1_13.max_trade_vol.size

  index = index + cme_globex_mdp3_sbe_v1_13.min_price_increment_optional_ex.size

  index = index + cme_globex_mdp3_sbe_v1_13.display_factor.size

  index = index + cme_globex_mdp3_sbe_v1_13.price_display_format.size

  index = index + cme_globex_mdp3_sbe_v1_13.price_ratio.size

  index = index + cme_globex_mdp3_sbe_v1_13.tick_rule.size

  index = index + cme_globex_mdp3_sbe_v1_13.unit_of_measure.size

  index = index + cme_globex_mdp3_sbe_v1_13.trading_reference_price.size

  index = index + cme_globex_mdp3_sbe_v1_13.settl_price_type.size

  index = index + cme_globex_mdp3_sbe_v1_13.open_interest_qty.size

  index = index + cme_globex_mdp3_sbe_v1_13.cleared_volume.size

  index = index + cme_globex_mdp3_sbe_v1_13.high_limit_price.size

  index = index + cme_globex_mdp3_sbe_v1_13.low_limit_price.size

  index = index + cme_globex_mdp3_sbe_v1_13.max_price_variation.size

  index = index + cme_globex_mdp3_sbe_v1_13.main_fraction.size

  index = index + cme_globex_mdp3_sbe_v1_13.sub_fraction.size

  index = index + cme_globex_mdp3_sbe_v1_13.trading_reference_date.size

  index = index + cme_globex_mdp3_sbe_v1_13.price_quote_method.size

  index = index + cme_globex_mdp3_sbe_v1_13.risk_set.size

  index = index + cme_globex_mdp3_sbe_v1_13.market_set.size

  index = index + cme_globex_mdp3_sbe_v1_13.instrument_guid.size

  index = index + cme_globex_mdp3_sbe_v1_13.financial_instrument_full_name.size

  index = index + cme_globex_mdp3_sbe_v1_13.events_groups.size(buffer, offset + index)

  index = index + cme_globex_mdp3_sbe_v1_13.feed_types_groups.size(buffer, offset + index)

  index = index + cme_globex_mdp3_sbe_v1_13.inst_attrib_groups.size(buffer, offset + index)

  index = index + cme_globex_mdp3_sbe_v1_13.lot_type_rules_groups.size(buffer, offset + index)

  index = index + cme_globex_mdp3_sbe_v1_13.legs_groups.size(buffer, offset + index)

  return index
end

-- Display: Md Instrument Definition Spread
cme_globex_mdp3_sbe_v1_13.md_instrument_definition_spread.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Instrument Definition Spread
cme_globex_mdp3_sbe_v1_13.md_instrument_definition_spread.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Match Event Indicator: Struct of 8 fields
  index, match_event_indicator = cme_globex_mdp3_sbe_v1_13.match_event_indicator.dissect(buffer, index, packet, parent)

  -- Tot Num Reports Optional: uInt32NULL
  index, tot_num_reports_optional = cme_globex_mdp3_sbe_v1_13.tot_num_reports_optional.dissect(buffer, index, packet, parent)

  -- Security Update Action: SecurityUpdateAction
  index, security_update_action = cme_globex_mdp3_sbe_v1_13.security_update_action.dissect(buffer, index, packet, parent)

  -- Last Update Time: uInt64
  index, last_update_time = cme_globex_mdp3_sbe_v1_13.last_update_time.dissect(buffer, index, packet, parent)

  -- Md Security Trading Status: SecurityTradingStatus
  index, md_security_trading_status = cme_globex_mdp3_sbe_v1_13.md_security_trading_status.dissect(buffer, index, packet, parent)

  -- Appl Id: Int16
  index, appl_id = cme_globex_mdp3_sbe_v1_13.appl_id.dissect(buffer, index, packet, parent)

  -- Market Segment Id: uInt8
  index, market_segment_id = cme_globex_mdp3_sbe_v1_13.market_segment_id.dissect(buffer, index, packet, parent)

  -- Underlying Product Optional: uInt8NULL
  index, underlying_product_optional = cme_globex_mdp3_sbe_v1_13.underlying_product_optional.dissect(buffer, index, packet, parent)

  -- Security Exchange: SecurityExchange
  index, security_exchange = cme_globex_mdp3_sbe_v1_13.security_exchange.dissect(buffer, index, packet, parent)

  -- Security Group: SecurityGroup
  index, security_group = cme_globex_mdp3_sbe_v1_13.security_group.dissect(buffer, index, packet, parent)

  -- Asset: Asset
  index, asset = cme_globex_mdp3_sbe_v1_13.asset.dissect(buffer, index, packet, parent)

  -- Symbol: Symbol
  index, symbol = cme_globex_mdp3_sbe_v1_13.symbol.dissect(buffer, index, packet, parent)

  -- Security Id: Int32
  index, security_id = cme_globex_mdp3_sbe_v1_13.security_id.dissect(buffer, index, packet, parent)

  -- Security Type: SecurityType
  index, security_type = cme_globex_mdp3_sbe_v1_13.security_type.dissect(buffer, index, packet, parent)

  -- Cfi Code: CFICode
  index, cfi_code = cme_globex_mdp3_sbe_v1_13.cfi_code.dissect(buffer, index, packet, parent)

  -- Maturity Month Year: Struct of 4 fields
  index, maturity_month_year = cme_globex_mdp3_sbe_v1_13.maturity_month_year.dissect(buffer, index, packet, parent)

  -- Currency: Currency
  index, currency = cme_globex_mdp3_sbe_v1_13.currency.dissect(buffer, index, packet, parent)

  -- Security Sub Type: SecuritySubType
  index, security_sub_type = cme_globex_mdp3_sbe_v1_13.security_sub_type.dissect(buffer, index, packet, parent)

  -- User Defined Instrument: UserDefinedInstrument
  index, user_defined_instrument = cme_globex_mdp3_sbe_v1_13.user_defined_instrument.dissect(buffer, index, packet, parent)

  -- Match Algorithm: CHAR
  index, match_algorithm = cme_globex_mdp3_sbe_v1_13.match_algorithm.dissect(buffer, index, packet, parent)

  -- Min Trade Vol: uInt32
  index, min_trade_vol = cme_globex_mdp3_sbe_v1_13.min_trade_vol.dissect(buffer, index, packet, parent)

  -- Max Trade Vol: uInt32
  index, max_trade_vol = cme_globex_mdp3_sbe_v1_13.max_trade_vol.dissect(buffer, index, packet, parent)

  -- Min Price Increment Optional Ex: PRICENULL9
  index, min_price_increment_optional_ex = cme_globex_mdp3_sbe_v1_13.min_price_increment_optional_ex.dissect(buffer, index, packet, parent)

  -- Display Factor: Decimal9
  index, display_factor = cme_globex_mdp3_sbe_v1_13.display_factor.dissect(buffer, index, packet, parent)

  -- Price Display Format: uInt8NULL
  index, price_display_format = cme_globex_mdp3_sbe_v1_13.price_display_format.dissect(buffer, index, packet, parent)

  -- Price Ratio: PRICENULL9
  index, price_ratio = cme_globex_mdp3_sbe_v1_13.price_ratio.dissect(buffer, index, packet, parent)

  -- Tick Rule: Int8NULL
  index, tick_rule = cme_globex_mdp3_sbe_v1_13.tick_rule.dissect(buffer, index, packet, parent)

  -- Unit Of Measure: UnitOfMeasure
  index, unit_of_measure = cme_globex_mdp3_sbe_v1_13.unit_of_measure.dissect(buffer, index, packet, parent)

  -- Trading Reference Price: PRICENULL9
  index, trading_reference_price = cme_globex_mdp3_sbe_v1_13.trading_reference_price.dissect(buffer, index, packet, parent)

  -- Settl Price Type: Struct of 6 fields
  index, settl_price_type = cme_globex_mdp3_sbe_v1_13.settl_price_type.dissect(buffer, index, packet, parent)

  -- Open Interest Qty: Int32NULL
  index, open_interest_qty = cme_globex_mdp3_sbe_v1_13.open_interest_qty.dissect(buffer, index, packet, parent)

  -- Cleared Volume: Int32NULL
  index, cleared_volume = cme_globex_mdp3_sbe_v1_13.cleared_volume.dissect(buffer, index, packet, parent)

  -- High Limit Price: PRICENULL9
  index, high_limit_price = cme_globex_mdp3_sbe_v1_13.high_limit_price.dissect(buffer, index, packet, parent)

  -- Low Limit Price: PRICENULL9
  index, low_limit_price = cme_globex_mdp3_sbe_v1_13.low_limit_price.dissect(buffer, index, packet, parent)

  -- Max Price Variation: PRICENULL9
  index, max_price_variation = cme_globex_mdp3_sbe_v1_13.max_price_variation.dissect(buffer, index, packet, parent)

  -- Main Fraction: uInt8NULL
  index, main_fraction = cme_globex_mdp3_sbe_v1_13.main_fraction.dissect(buffer, index, packet, parent)

  -- Sub Fraction: uInt8NULL
  index, sub_fraction = cme_globex_mdp3_sbe_v1_13.sub_fraction.dissect(buffer, index, packet, parent)

  -- Trading Reference Date: LocalMktDate
  index, trading_reference_date = cme_globex_mdp3_sbe_v1_13.trading_reference_date.dissect(buffer, index, packet, parent)

  -- Price Quote Method: String5
  index, price_quote_method = cme_globex_mdp3_sbe_v1_13.price_quote_method.dissect(buffer, index, packet, parent)

  -- Risk Set: String6
  index, risk_set = cme_globex_mdp3_sbe_v1_13.risk_set.dissect(buffer, index, packet, parent)

  -- Market Set: String6
  index, market_set = cme_globex_mdp3_sbe_v1_13.market_set.dissect(buffer, index, packet, parent)

  -- Instrument Guid: uInt64NULL
  index, instrument_guid = cme_globex_mdp3_sbe_v1_13.instrument_guid.dissect(buffer, index, packet, parent)

  -- Financial Instrument Full Name: LongName
  index, financial_instrument_full_name = cme_globex_mdp3_sbe_v1_13.financial_instrument_full_name.dissect(buffer, index, packet, parent)

  -- Events Groups: Struct of 2 fields
  index, events_groups = cme_globex_mdp3_sbe_v1_13.events_groups.dissect(buffer, index, packet, parent)

  -- Feed Types Groups: Struct of 2 fields
  index, feed_types_groups = cme_globex_mdp3_sbe_v1_13.feed_types_groups.dissect(buffer, index, packet, parent)

  -- Inst Attrib Groups: Struct of 2 fields
  index, inst_attrib_groups = cme_globex_mdp3_sbe_v1_13.inst_attrib_groups.dissect(buffer, index, packet, parent)

  -- Lot Type Rules Groups: Struct of 2 fields
  index, lot_type_rules_groups = cme_globex_mdp3_sbe_v1_13.lot_type_rules_groups.dissect(buffer, index, packet, parent)

  -- Legs Groups: Struct of 2 fields
  index, legs_groups = cme_globex_mdp3_sbe_v1_13.legs_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Instrument Definition Spread
cme_globex_mdp3_sbe_v1_13.md_instrument_definition_spread.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_instrument_definition_spread, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.md_instrument_definition_spread.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.md_instrument_definition_spread.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.md_instrument_definition_spread.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Option Related Instruments Group: Number of related instruments group

cme_globex_mdp3_sbe_v1_13.option_related_instruments_group = {}

-- Size: Option Related Instruments Group
cme_globex_mdp3_sbe_v1_13.option_related_instruments_group.size =
  cme_globex_mdp3_sbe_v1_13.related_security_id.size + 
  cme_globex_mdp3_sbe_v1_13.related_symbol.size

-- Display: Option Related Instruments Group
cme_globex_mdp3_sbe_v1_13.option_related_instruments_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Option Related Instruments Group
cme_globex_mdp3_sbe_v1_13.option_related_instruments_group.fields = function(buffer, offset, packet, parent, option_related_instruments_group_index)
  local index = offset

  -- Implicit Option Related Instruments Group Index
  if option_related_instruments_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.option_related_instruments_group_index, option_related_instruments_group_index)
    tree.set_generated(iteration)
  end

  -- Related Security Id: Int32
  index, related_security_id = cme_globex_mdp3_sbe_v1_13.related_security_id.dissect(buffer, index, packet, parent)

  -- Related Symbol: Symbol
  index, related_symbol = cme_globex_mdp3_sbe_v1_13.related_symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Option Related Instruments Group
cme_globex_mdp3_sbe_v1_13.option_related_instruments_group.dissect = function(buffer, offset, packet, parent, option_related_instruments_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.option_related_instruments_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.option_related_instruments_group.fields(buffer, offset, packet, parent, option_related_instruments_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.option_related_instruments_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.option_related_instruments_group.fields(buffer, offset, packet, parent, option_related_instruments_group_index)
  end
end

-- ***********************************************************************
-- Option Related Instruments Groups: NoRelatedInstruments Block

cme_globex_mdp3_sbe_v1_13.option_related_instruments_groups = {}

-- Calculate size of: Option Related Instruments Groups
cme_globex_mdp3_sbe_v1_13.option_related_instruments_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local option_related_instruments_group_count = buffer(offset + index - 1, 1):uint()
  index = index + option_related_instruments_group_count * 24

  return index
end

-- Display: Option Related Instruments Groups
cme_globex_mdp3_sbe_v1_13.option_related_instruments_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Option Related Instruments Groups
cme_globex_mdp3_sbe_v1_13.option_related_instruments_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Option Related Instruments Group
  for option_related_instruments_group_index = 1, num_in_group do
    index, option_related_instruments_group = cme_globex_mdp3_sbe_v1_13.option_related_instruments_group.dissect(buffer, index, packet, parent, option_related_instruments_group_index)
  end

  return index
end

-- Dissect: Option Related Instruments Groups
cme_globex_mdp3_sbe_v1_13.option_related_instruments_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.option_related_instruments_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.option_related_instruments_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.option_related_instruments_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.option_related_instruments_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Option Underlyings Group: Number of underlying instruments

cme_globex_mdp3_sbe_v1_13.option_underlyings_group = {}

-- Size: Option Underlyings Group
cme_globex_mdp3_sbe_v1_13.option_underlyings_group.size =
  cme_globex_mdp3_sbe_v1_13.underlying_security_id.size + 
  cme_globex_mdp3_sbe_v1_13.underlying_symbol.size

-- Display: Option Underlyings Group
cme_globex_mdp3_sbe_v1_13.option_underlyings_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Option Underlyings Group
cme_globex_mdp3_sbe_v1_13.option_underlyings_group.fields = function(buffer, offset, packet, parent, option_underlyings_group_index)
  local index = offset

  -- Implicit Option Underlyings Group Index
  if option_underlyings_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.option_underlyings_group_index, option_underlyings_group_index)
    tree.set_generated(iteration)
  end

  -- Underlying Security Id: Int32
  index, underlying_security_id = cme_globex_mdp3_sbe_v1_13.underlying_security_id.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: UnderlyingSymbol
  index, underlying_symbol = cme_globex_mdp3_sbe_v1_13.underlying_symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Option Underlyings Group
cme_globex_mdp3_sbe_v1_13.option_underlyings_group.dissect = function(buffer, offset, packet, parent, option_underlyings_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.option_underlyings_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.option_underlyings_group.fields(buffer, offset, packet, parent, option_underlyings_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.option_underlyings_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.option_underlyings_group.fields(buffer, offset, packet, parent, option_underlyings_group_index)
  end
end

-- ***********************************************************************
-- Option Underlyings Groups: NoUnderlyings Block

cme_globex_mdp3_sbe_v1_13.option_underlyings_groups = {}

-- Calculate size of: Option Underlyings Groups
cme_globex_mdp3_sbe_v1_13.option_underlyings_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local option_underlyings_group_count = buffer(offset + index - 1, 1):uint()
  index = index + option_underlyings_group_count * 24

  return index
end

-- Display: Option Underlyings Groups
cme_globex_mdp3_sbe_v1_13.option_underlyings_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Option Underlyings Groups
cme_globex_mdp3_sbe_v1_13.option_underlyings_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Option Underlyings Group
  for option_underlyings_group_index = 1, num_in_group do
    index, option_underlyings_group = cme_globex_mdp3_sbe_v1_13.option_underlyings_group.dissect(buffer, index, packet, parent, option_underlyings_group_index)
  end

  return index
end

-- Dissect: Option Underlyings Groups
cme_globex_mdp3_sbe_v1_13.option_underlyings_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.option_underlyings_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.option_underlyings_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.option_underlyings_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.option_underlyings_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Instrument Definition Option

cme_globex_mdp3_sbe_v1_13.md_instrument_definition_option = {}

-- Calculate size of: Md Instrument Definition Option
cme_globex_mdp3_sbe_v1_13.md_instrument_definition_option.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.match_event_indicator.size

  index = index + cme_globex_mdp3_sbe_v1_13.tot_num_reports_optional.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_update_action.size

  index = index + cme_globex_mdp3_sbe_v1_13.last_update_time.size

  index = index + cme_globex_mdp3_sbe_v1_13.md_security_trading_status.size

  index = index + cme_globex_mdp3_sbe_v1_13.appl_id.size

  index = index + cme_globex_mdp3_sbe_v1_13.market_segment_id.size

  index = index + cme_globex_mdp3_sbe_v1_13.underlying_product.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_exchange.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_group.size

  index = index + cme_globex_mdp3_sbe_v1_13.asset.size

  index = index + cme_globex_mdp3_sbe_v1_13.symbol.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_id.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_type.size

  index = index + cme_globex_mdp3_sbe_v1_13.cfi_code.size

  index = index + cme_globex_mdp3_sbe_v1_13.put_or_call.size

  index = index + cme_globex_mdp3_sbe_v1_13.maturity_month_year.size

  index = index + cme_globex_mdp3_sbe_v1_13.currency.size

  index = index + cme_globex_mdp3_sbe_v1_13.strike_price.size

  index = index + cme_globex_mdp3_sbe_v1_13.strike_currency.size

  index = index + cme_globex_mdp3_sbe_v1_13.settl_currency.size

  index = index + cme_globex_mdp3_sbe_v1_13.min_cab_price.size

  index = index + cme_globex_mdp3_sbe_v1_13.match_algorithm.size

  index = index + cme_globex_mdp3_sbe_v1_13.min_trade_vol.size

  index = index + cme_globex_mdp3_sbe_v1_13.max_trade_vol.size

  index = index + cme_globex_mdp3_sbe_v1_13.min_price_increment_optional_ex.size

  index = index + cme_globex_mdp3_sbe_v1_13.min_price_increment_amount.size

  index = index + cme_globex_mdp3_sbe_v1_13.display_factor.size

  index = index + cme_globex_mdp3_sbe_v1_13.tick_rule.size

  index = index + cme_globex_mdp3_sbe_v1_13.main_fraction.size

  index = index + cme_globex_mdp3_sbe_v1_13.sub_fraction.size

  index = index + cme_globex_mdp3_sbe_v1_13.price_display_format.size

  index = index + cme_globex_mdp3_sbe_v1_13.unit_of_measure.size

  index = index + cme_globex_mdp3_sbe_v1_13.unit_of_measure_qty.size

  index = index + cme_globex_mdp3_sbe_v1_13.trading_reference_price.size

  index = index + cme_globex_mdp3_sbe_v1_13.settl_price_type.size

  index = index + cme_globex_mdp3_sbe_v1_13.cleared_volume.size

  index = index + cme_globex_mdp3_sbe_v1_13.open_interest_qty.size

  index = index + cme_globex_mdp3_sbe_v1_13.low_limit_price.size

  index = index + cme_globex_mdp3_sbe_v1_13.high_limit_price.size

  index = index + cme_globex_mdp3_sbe_v1_13.user_defined_instrument.size

  index = index + cme_globex_mdp3_sbe_v1_13.trading_reference_date.size

  index = index + cme_globex_mdp3_sbe_v1_13.instrument_guid.size

  index = index + cme_globex_mdp3_sbe_v1_13.events_groups.size(buffer, offset + index)

  index = index + cme_globex_mdp3_sbe_v1_13.feed_types_groups.size(buffer, offset + index)

  index = index + cme_globex_mdp3_sbe_v1_13.inst_attrib_groups.size(buffer, offset + index)

  index = index + cme_globex_mdp3_sbe_v1_13.lot_type_rules_groups.size(buffer, offset + index)

  index = index + cme_globex_mdp3_sbe_v1_13.option_underlyings_groups.size(buffer, offset + index)

  index = index + cme_globex_mdp3_sbe_v1_13.option_related_instruments_groups.size(buffer, offset + index)

  return index
end

-- Display: Md Instrument Definition Option
cme_globex_mdp3_sbe_v1_13.md_instrument_definition_option.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Instrument Definition Option
cme_globex_mdp3_sbe_v1_13.md_instrument_definition_option.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Match Event Indicator: Struct of 8 fields
  index, match_event_indicator = cme_globex_mdp3_sbe_v1_13.match_event_indicator.dissect(buffer, index, packet, parent)

  -- Tot Num Reports Optional: uInt32NULL
  index, tot_num_reports_optional = cme_globex_mdp3_sbe_v1_13.tot_num_reports_optional.dissect(buffer, index, packet, parent)

  -- Security Update Action: SecurityUpdateAction
  index, security_update_action = cme_globex_mdp3_sbe_v1_13.security_update_action.dissect(buffer, index, packet, parent)

  -- Last Update Time: uInt64
  index, last_update_time = cme_globex_mdp3_sbe_v1_13.last_update_time.dissect(buffer, index, packet, parent)

  -- Md Security Trading Status: SecurityTradingStatus
  index, md_security_trading_status = cme_globex_mdp3_sbe_v1_13.md_security_trading_status.dissect(buffer, index, packet, parent)

  -- Appl Id: Int16
  index, appl_id = cme_globex_mdp3_sbe_v1_13.appl_id.dissect(buffer, index, packet, parent)

  -- Market Segment Id: uInt8
  index, market_segment_id = cme_globex_mdp3_sbe_v1_13.market_segment_id.dissect(buffer, index, packet, parent)

  -- Underlying Product: uInt8
  index, underlying_product = cme_globex_mdp3_sbe_v1_13.underlying_product.dissect(buffer, index, packet, parent)

  -- Security Exchange: SecurityExchange
  index, security_exchange = cme_globex_mdp3_sbe_v1_13.security_exchange.dissect(buffer, index, packet, parent)

  -- Security Group: SecurityGroup
  index, security_group = cme_globex_mdp3_sbe_v1_13.security_group.dissect(buffer, index, packet, parent)

  -- Asset: Asset
  index, asset = cme_globex_mdp3_sbe_v1_13.asset.dissect(buffer, index, packet, parent)

  -- Symbol: Symbol
  index, symbol = cme_globex_mdp3_sbe_v1_13.symbol.dissect(buffer, index, packet, parent)

  -- Security Id: Int32
  index, security_id = cme_globex_mdp3_sbe_v1_13.security_id.dissect(buffer, index, packet, parent)

  -- Security Type: SecurityType
  index, security_type = cme_globex_mdp3_sbe_v1_13.security_type.dissect(buffer, index, packet, parent)

  -- Cfi Code: CFICode
  index, cfi_code = cme_globex_mdp3_sbe_v1_13.cfi_code.dissect(buffer, index, packet, parent)

  -- Put Or Call: PutOrCall
  index, put_or_call = cme_globex_mdp3_sbe_v1_13.put_or_call.dissect(buffer, index, packet, parent)

  -- Maturity Month Year: Struct of 4 fields
  index, maturity_month_year = cme_globex_mdp3_sbe_v1_13.maturity_month_year.dissect(buffer, index, packet, parent)

  -- Currency: Currency
  index, currency = cme_globex_mdp3_sbe_v1_13.currency.dissect(buffer, index, packet, parent)

  -- Strike Price: PRICENULL9
  index, strike_price = cme_globex_mdp3_sbe_v1_13.strike_price.dissect(buffer, index, packet, parent)

  -- Strike Currency: Currency
  index, strike_currency = cme_globex_mdp3_sbe_v1_13.strike_currency.dissect(buffer, index, packet, parent)

  -- Settl Currency: Currency
  index, settl_currency = cme_globex_mdp3_sbe_v1_13.settl_currency.dissect(buffer, index, packet, parent)

  -- Min Cab Price: PRICENULL9
  index, min_cab_price = cme_globex_mdp3_sbe_v1_13.min_cab_price.dissect(buffer, index, packet, parent)

  -- Match Algorithm: CHAR
  index, match_algorithm = cme_globex_mdp3_sbe_v1_13.match_algorithm.dissect(buffer, index, packet, parent)

  -- Min Trade Vol: uInt32
  index, min_trade_vol = cme_globex_mdp3_sbe_v1_13.min_trade_vol.dissect(buffer, index, packet, parent)

  -- Max Trade Vol: uInt32
  index, max_trade_vol = cme_globex_mdp3_sbe_v1_13.max_trade_vol.dissect(buffer, index, packet, parent)

  -- Min Price Increment Optional Ex: PRICENULL9
  index, min_price_increment_optional_ex = cme_globex_mdp3_sbe_v1_13.min_price_increment_optional_ex.dissect(buffer, index, packet, parent)

  -- Min Price Increment Amount: PRICENULL9
  index, min_price_increment_amount = cme_globex_mdp3_sbe_v1_13.min_price_increment_amount.dissect(buffer, index, packet, parent)

  -- Display Factor: Decimal9
  index, display_factor = cme_globex_mdp3_sbe_v1_13.display_factor.dissect(buffer, index, packet, parent)

  -- Tick Rule: Int8NULL
  index, tick_rule = cme_globex_mdp3_sbe_v1_13.tick_rule.dissect(buffer, index, packet, parent)

  -- Main Fraction: uInt8NULL
  index, main_fraction = cme_globex_mdp3_sbe_v1_13.main_fraction.dissect(buffer, index, packet, parent)

  -- Sub Fraction: uInt8NULL
  index, sub_fraction = cme_globex_mdp3_sbe_v1_13.sub_fraction.dissect(buffer, index, packet, parent)

  -- Price Display Format: uInt8NULL
  index, price_display_format = cme_globex_mdp3_sbe_v1_13.price_display_format.dissect(buffer, index, packet, parent)

  -- Unit Of Measure: UnitOfMeasure
  index, unit_of_measure = cme_globex_mdp3_sbe_v1_13.unit_of_measure.dissect(buffer, index, packet, parent)

  -- Unit Of Measure Qty: Decimal9NULL
  index, unit_of_measure_qty = cme_globex_mdp3_sbe_v1_13.unit_of_measure_qty.dissect(buffer, index, packet, parent)

  -- Trading Reference Price: PRICENULL9
  index, trading_reference_price = cme_globex_mdp3_sbe_v1_13.trading_reference_price.dissect(buffer, index, packet, parent)

  -- Settl Price Type: Struct of 6 fields
  index, settl_price_type = cme_globex_mdp3_sbe_v1_13.settl_price_type.dissect(buffer, index, packet, parent)

  -- Cleared Volume: Int32NULL
  index, cleared_volume = cme_globex_mdp3_sbe_v1_13.cleared_volume.dissect(buffer, index, packet, parent)

  -- Open Interest Qty: Int32NULL
  index, open_interest_qty = cme_globex_mdp3_sbe_v1_13.open_interest_qty.dissect(buffer, index, packet, parent)

  -- Low Limit Price: PRICENULL9
  index, low_limit_price = cme_globex_mdp3_sbe_v1_13.low_limit_price.dissect(buffer, index, packet, parent)

  -- High Limit Price: PRICENULL9
  index, high_limit_price = cme_globex_mdp3_sbe_v1_13.high_limit_price.dissect(buffer, index, packet, parent)

  -- User Defined Instrument: UserDefinedInstrument
  index, user_defined_instrument = cme_globex_mdp3_sbe_v1_13.user_defined_instrument.dissect(buffer, index, packet, parent)

  -- Trading Reference Date: LocalMktDate
  index, trading_reference_date = cme_globex_mdp3_sbe_v1_13.trading_reference_date.dissect(buffer, index, packet, parent)

  -- Instrument Guid: uInt64NULL
  index, instrument_guid = cme_globex_mdp3_sbe_v1_13.instrument_guid.dissect(buffer, index, packet, parent)

  -- Events Groups: Struct of 2 fields
  index, events_groups = cme_globex_mdp3_sbe_v1_13.events_groups.dissect(buffer, index, packet, parent)

  -- Feed Types Groups: Struct of 2 fields
  index, feed_types_groups = cme_globex_mdp3_sbe_v1_13.feed_types_groups.dissect(buffer, index, packet, parent)

  -- Inst Attrib Groups: Struct of 2 fields
  index, inst_attrib_groups = cme_globex_mdp3_sbe_v1_13.inst_attrib_groups.dissect(buffer, index, packet, parent)

  -- Lot Type Rules Groups: Struct of 2 fields
  index, lot_type_rules_groups = cme_globex_mdp3_sbe_v1_13.lot_type_rules_groups.dissect(buffer, index, packet, parent)

  -- Option Underlyings Groups: Struct of 2 fields
  index, option_underlyings_groups = cme_globex_mdp3_sbe_v1_13.option_underlyings_groups.dissect(buffer, index, packet, parent)

  -- Option Related Instruments Groups: Struct of 2 fields
  index, option_related_instruments_groups = cme_globex_mdp3_sbe_v1_13.option_related_instruments_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Instrument Definition Option
cme_globex_mdp3_sbe_v1_13.md_instrument_definition_option.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_instrument_definition_option, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.md_instrument_definition_option.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.md_instrument_definition_option.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.md_instrument_definition_option.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Instrument Definition Future

cme_globex_mdp3_sbe_v1_13.md_instrument_definition_future = {}

-- Calculate size of: Md Instrument Definition Future
cme_globex_mdp3_sbe_v1_13.md_instrument_definition_future.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.match_event_indicator.size

  index = index + cme_globex_mdp3_sbe_v1_13.tot_num_reports_optional.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_update_action.size

  index = index + cme_globex_mdp3_sbe_v1_13.last_update_time.size

  index = index + cme_globex_mdp3_sbe_v1_13.md_security_trading_status.size

  index = index + cme_globex_mdp3_sbe_v1_13.appl_id.size

  index = index + cme_globex_mdp3_sbe_v1_13.market_segment_id.size

  index = index + cme_globex_mdp3_sbe_v1_13.underlying_product.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_exchange.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_group.size

  index = index + cme_globex_mdp3_sbe_v1_13.asset.size

  index = index + cme_globex_mdp3_sbe_v1_13.symbol.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_id.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_type.size

  index = index + cme_globex_mdp3_sbe_v1_13.cfi_code.size

  index = index + cme_globex_mdp3_sbe_v1_13.maturity_month_year.size

  index = index + cme_globex_mdp3_sbe_v1_13.currency.size

  index = index + cme_globex_mdp3_sbe_v1_13.settl_currency.size

  index = index + cme_globex_mdp3_sbe_v1_13.match_algorithm.size

  index = index + cme_globex_mdp3_sbe_v1_13.min_trade_vol.size

  index = index + cme_globex_mdp3_sbe_v1_13.max_trade_vol.size

  index = index + cme_globex_mdp3_sbe_v1_13.min_price_increment_ex.size

  index = index + cme_globex_mdp3_sbe_v1_13.display_factor.size

  index = index + cme_globex_mdp3_sbe_v1_13.main_fraction.size

  index = index + cme_globex_mdp3_sbe_v1_13.sub_fraction.size

  index = index + cme_globex_mdp3_sbe_v1_13.price_display_format.size

  index = index + cme_globex_mdp3_sbe_v1_13.unit_of_measure.size

  index = index + cme_globex_mdp3_sbe_v1_13.unit_of_measure_qty.size

  index = index + cme_globex_mdp3_sbe_v1_13.trading_reference_price.size

  index = index + cme_globex_mdp3_sbe_v1_13.settl_price_type.size

  index = index + cme_globex_mdp3_sbe_v1_13.open_interest_qty.size

  index = index + cme_globex_mdp3_sbe_v1_13.cleared_volume.size

  index = index + cme_globex_mdp3_sbe_v1_13.high_limit_price.size

  index = index + cme_globex_mdp3_sbe_v1_13.low_limit_price.size

  index = index + cme_globex_mdp3_sbe_v1_13.max_price_variation.size

  index = index + cme_globex_mdp3_sbe_v1_13.decay_quantity.size

  index = index + cme_globex_mdp3_sbe_v1_13.decay_start_date.size

  index = index + cme_globex_mdp3_sbe_v1_13.original_contract_size.size

  index = index + cme_globex_mdp3_sbe_v1_13.contract_multiplier.size

  index = index + cme_globex_mdp3_sbe_v1_13.contract_multiplier_unit.size

  index = index + cme_globex_mdp3_sbe_v1_13.flow_schedule_type.size

  index = index + cme_globex_mdp3_sbe_v1_13.min_price_increment_amount.size

  index = index + cme_globex_mdp3_sbe_v1_13.user_defined_instrument.size

  index = index + cme_globex_mdp3_sbe_v1_13.trading_reference_date.size

  index = index + cme_globex_mdp3_sbe_v1_13.instrument_guid.size

  index = index + cme_globex_mdp3_sbe_v1_13.events_groups.size(buffer, offset + index)

  index = index + cme_globex_mdp3_sbe_v1_13.feed_types_groups.size(buffer, offset + index)

  index = index + cme_globex_mdp3_sbe_v1_13.inst_attrib_groups.size(buffer, offset + index)

  index = index + cme_globex_mdp3_sbe_v1_13.lot_type_rules_groups.size(buffer, offset + index)

  return index
end

-- Display: Md Instrument Definition Future
cme_globex_mdp3_sbe_v1_13.md_instrument_definition_future.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Instrument Definition Future
cme_globex_mdp3_sbe_v1_13.md_instrument_definition_future.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Match Event Indicator: Struct of 8 fields
  index, match_event_indicator = cme_globex_mdp3_sbe_v1_13.match_event_indicator.dissect(buffer, index, packet, parent)

  -- Tot Num Reports Optional: uInt32NULL
  index, tot_num_reports_optional = cme_globex_mdp3_sbe_v1_13.tot_num_reports_optional.dissect(buffer, index, packet, parent)

  -- Security Update Action: SecurityUpdateAction
  index, security_update_action = cme_globex_mdp3_sbe_v1_13.security_update_action.dissect(buffer, index, packet, parent)

  -- Last Update Time: uInt64
  index, last_update_time = cme_globex_mdp3_sbe_v1_13.last_update_time.dissect(buffer, index, packet, parent)

  -- Md Security Trading Status: SecurityTradingStatus
  index, md_security_trading_status = cme_globex_mdp3_sbe_v1_13.md_security_trading_status.dissect(buffer, index, packet, parent)

  -- Appl Id: Int16
  index, appl_id = cme_globex_mdp3_sbe_v1_13.appl_id.dissect(buffer, index, packet, parent)

  -- Market Segment Id: uInt8
  index, market_segment_id = cme_globex_mdp3_sbe_v1_13.market_segment_id.dissect(buffer, index, packet, parent)

  -- Underlying Product: uInt8
  index, underlying_product = cme_globex_mdp3_sbe_v1_13.underlying_product.dissect(buffer, index, packet, parent)

  -- Security Exchange: SecurityExchange
  index, security_exchange = cme_globex_mdp3_sbe_v1_13.security_exchange.dissect(buffer, index, packet, parent)

  -- Security Group: SecurityGroup
  index, security_group = cme_globex_mdp3_sbe_v1_13.security_group.dissect(buffer, index, packet, parent)

  -- Asset: Asset
  index, asset = cme_globex_mdp3_sbe_v1_13.asset.dissect(buffer, index, packet, parent)

  -- Symbol: Symbol
  index, symbol = cme_globex_mdp3_sbe_v1_13.symbol.dissect(buffer, index, packet, parent)

  -- Security Id: Int32
  index, security_id = cme_globex_mdp3_sbe_v1_13.security_id.dissect(buffer, index, packet, parent)

  -- Security Type: SecurityType
  index, security_type = cme_globex_mdp3_sbe_v1_13.security_type.dissect(buffer, index, packet, parent)

  -- Cfi Code: CFICode
  index, cfi_code = cme_globex_mdp3_sbe_v1_13.cfi_code.dissect(buffer, index, packet, parent)

  -- Maturity Month Year: Struct of 4 fields
  index, maturity_month_year = cme_globex_mdp3_sbe_v1_13.maturity_month_year.dissect(buffer, index, packet, parent)

  -- Currency: Currency
  index, currency = cme_globex_mdp3_sbe_v1_13.currency.dissect(buffer, index, packet, parent)

  -- Settl Currency: Currency
  index, settl_currency = cme_globex_mdp3_sbe_v1_13.settl_currency.dissect(buffer, index, packet, parent)

  -- Match Algorithm: CHAR
  index, match_algorithm = cme_globex_mdp3_sbe_v1_13.match_algorithm.dissect(buffer, index, packet, parent)

  -- Min Trade Vol: uInt32
  index, min_trade_vol = cme_globex_mdp3_sbe_v1_13.min_trade_vol.dissect(buffer, index, packet, parent)

  -- Max Trade Vol: uInt32
  index, max_trade_vol = cme_globex_mdp3_sbe_v1_13.max_trade_vol.dissect(buffer, index, packet, parent)

  -- Min Price Increment Ex: PRICE9
  index, min_price_increment_ex = cme_globex_mdp3_sbe_v1_13.min_price_increment_ex.dissect(buffer, index, packet, parent)

  -- Display Factor: Decimal9
  index, display_factor = cme_globex_mdp3_sbe_v1_13.display_factor.dissect(buffer, index, packet, parent)

  -- Main Fraction: uInt8NULL
  index, main_fraction = cme_globex_mdp3_sbe_v1_13.main_fraction.dissect(buffer, index, packet, parent)

  -- Sub Fraction: uInt8NULL
  index, sub_fraction = cme_globex_mdp3_sbe_v1_13.sub_fraction.dissect(buffer, index, packet, parent)

  -- Price Display Format: uInt8NULL
  index, price_display_format = cme_globex_mdp3_sbe_v1_13.price_display_format.dissect(buffer, index, packet, parent)

  -- Unit Of Measure: UnitOfMeasure
  index, unit_of_measure = cme_globex_mdp3_sbe_v1_13.unit_of_measure.dissect(buffer, index, packet, parent)

  -- Unit Of Measure Qty: Decimal9NULL
  index, unit_of_measure_qty = cme_globex_mdp3_sbe_v1_13.unit_of_measure_qty.dissect(buffer, index, packet, parent)

  -- Trading Reference Price: PRICENULL9
  index, trading_reference_price = cme_globex_mdp3_sbe_v1_13.trading_reference_price.dissect(buffer, index, packet, parent)

  -- Settl Price Type: Struct of 6 fields
  index, settl_price_type = cme_globex_mdp3_sbe_v1_13.settl_price_type.dissect(buffer, index, packet, parent)

  -- Open Interest Qty: Int32NULL
  index, open_interest_qty = cme_globex_mdp3_sbe_v1_13.open_interest_qty.dissect(buffer, index, packet, parent)

  -- Cleared Volume: Int32NULL
  index, cleared_volume = cme_globex_mdp3_sbe_v1_13.cleared_volume.dissect(buffer, index, packet, parent)

  -- High Limit Price: PRICENULL9
  index, high_limit_price = cme_globex_mdp3_sbe_v1_13.high_limit_price.dissect(buffer, index, packet, parent)

  -- Low Limit Price: PRICENULL9
  index, low_limit_price = cme_globex_mdp3_sbe_v1_13.low_limit_price.dissect(buffer, index, packet, parent)

  -- Max Price Variation: PRICENULL9
  index, max_price_variation = cme_globex_mdp3_sbe_v1_13.max_price_variation.dissect(buffer, index, packet, parent)

  -- Decay Quantity: Int32NULL
  index, decay_quantity = cme_globex_mdp3_sbe_v1_13.decay_quantity.dissect(buffer, index, packet, parent)

  -- Decay Start Date: LocalMktDate
  index, decay_start_date = cme_globex_mdp3_sbe_v1_13.decay_start_date.dissect(buffer, index, packet, parent)

  -- Original Contract Size: Int32NULL
  index, original_contract_size = cme_globex_mdp3_sbe_v1_13.original_contract_size.dissect(buffer, index, packet, parent)

  -- Contract Multiplier: Int32NULL
  index, contract_multiplier = cme_globex_mdp3_sbe_v1_13.contract_multiplier.dissect(buffer, index, packet, parent)

  -- Contract Multiplier Unit: Int8NULL
  index, contract_multiplier_unit = cme_globex_mdp3_sbe_v1_13.contract_multiplier_unit.dissect(buffer, index, packet, parent)

  -- Flow Schedule Type: Int8NULL
  index, flow_schedule_type = cme_globex_mdp3_sbe_v1_13.flow_schedule_type.dissect(buffer, index, packet, parent)

  -- Min Price Increment Amount: PRICENULL9
  index, min_price_increment_amount = cme_globex_mdp3_sbe_v1_13.min_price_increment_amount.dissect(buffer, index, packet, parent)

  -- User Defined Instrument: UserDefinedInstrument
  index, user_defined_instrument = cme_globex_mdp3_sbe_v1_13.user_defined_instrument.dissect(buffer, index, packet, parent)

  -- Trading Reference Date: LocalMktDate
  index, trading_reference_date = cme_globex_mdp3_sbe_v1_13.trading_reference_date.dissect(buffer, index, packet, parent)

  -- Instrument Guid: uInt64NULL
  index, instrument_guid = cme_globex_mdp3_sbe_v1_13.instrument_guid.dissect(buffer, index, packet, parent)

  -- Events Groups: Struct of 2 fields
  index, events_groups = cme_globex_mdp3_sbe_v1_13.events_groups.dissect(buffer, index, packet, parent)

  -- Feed Types Groups: Struct of 2 fields
  index, feed_types_groups = cme_globex_mdp3_sbe_v1_13.feed_types_groups.dissect(buffer, index, packet, parent)

  -- Inst Attrib Groups: Struct of 2 fields
  index, inst_attrib_groups = cme_globex_mdp3_sbe_v1_13.inst_attrib_groups.dissect(buffer, index, packet, parent)

  -- Lot Type Rules Groups: Struct of 2 fields
  index, lot_type_rules_groups = cme_globex_mdp3_sbe_v1_13.lot_type_rules_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Instrument Definition Future
cme_globex_mdp3_sbe_v1_13.md_instrument_definition_future.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_instrument_definition_future, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.md_instrument_definition_future.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.md_instrument_definition_future.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.md_instrument_definition_future.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Snapshot Full Refresh Order Book Group: Number of entries in Market Data message

cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_order_book_group = {}

-- Size: Snapshot Full Refresh Order Book Group
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_order_book_group.size =
  cme_globex_mdp3_sbe_v1_13.order_id.size + 
  cme_globex_mdp3_sbe_v1_13.md_order_priority_optional.size + 
  cme_globex_mdp3_sbe_v1_13.md_entry_px_ex.size + 
  cme_globex_mdp3_sbe_v1_13.md_display_qty.size + 
  cme_globex_mdp3_sbe_v1_13.md_entry_type_book.size

-- Display: Snapshot Full Refresh Order Book Group
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_order_book_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Full Refresh Order Book Group
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_order_book_group.fields = function(buffer, offset, packet, parent, snapshot_full_refresh_order_book_group_index)
  local index = offset

  -- Implicit Snapshot Full Refresh Order Book Group Index
  if snapshot_full_refresh_order_book_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_full_refresh_order_book_group_index, snapshot_full_refresh_order_book_group_index)
    tree.set_generated(iteration)
  end

  -- Order Id: uInt64
  index, order_id = cme_globex_mdp3_sbe_v1_13.order_id.dissect(buffer, index, packet, parent)

  -- Md Order Priority Optional: uInt64NULL
  index, md_order_priority_optional = cme_globex_mdp3_sbe_v1_13.md_order_priority_optional.dissect(buffer, index, packet, parent)

  -- Md Entry Px Ex: PRICE9
  index, md_entry_px_ex = cme_globex_mdp3_sbe_v1_13.md_entry_px_ex.dissect(buffer, index, packet, parent)

  -- Md Display Qty: Int32
  index, md_display_qty = cme_globex_mdp3_sbe_v1_13.md_display_qty.dissect(buffer, index, packet, parent)

  -- Md Entry Type Book: MDEntryTypeBook
  index, md_entry_type_book = cme_globex_mdp3_sbe_v1_13.md_entry_type_book.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Snapshot Full Refresh Order Book Group
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_order_book_group.dissect = function(buffer, offset, packet, parent, snapshot_full_refresh_order_book_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_full_refresh_order_book_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_order_book_group.fields(buffer, offset, packet, parent, snapshot_full_refresh_order_book_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_order_book_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_order_book_group.fields(buffer, offset, packet, parent, snapshot_full_refresh_order_book_group_index)
  end
end

-- ***********************************************************************
-- Snapshot Full Refresh Order Book Groups: NoMDEntries Block

cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_order_book_groups = {}

-- Calculate size of: Snapshot Full Refresh Order Book Groups
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_order_book_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local snapshot_full_refresh_order_book_group_count = buffer(offset + index - 1, 1):uint()
  index = index + snapshot_full_refresh_order_book_group_count * 29

  return index
end

-- Display: Snapshot Full Refresh Order Book Groups
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_order_book_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Full Refresh Order Book Groups
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_order_book_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Snapshot Full Refresh Order Book Group
  for snapshot_full_refresh_order_book_group_index = 1, num_in_group do
    index, snapshot_full_refresh_order_book_group = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_order_book_group.dissect(buffer, index, packet, parent, snapshot_full_refresh_order_book_group_index)
  end

  return index
end

-- Dissect: Snapshot Full Refresh Order Book Groups
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_order_book_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_full_refresh_order_book_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_order_book_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_order_book_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_order_book_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Snapshot Full Refresh Order Book

cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_order_book = {}

-- Calculate size of: Snapshot Full Refresh Order Book
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_order_book.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.last_msg_seq_num_processed.size

  index = index + cme_globex_mdp3_sbe_v1_13.tot_num_reports.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_id.size

  index = index + cme_globex_mdp3_sbe_v1_13.no_chunks.size

  index = index + cme_globex_mdp3_sbe_v1_13.current_chunk.size

  index = index + cme_globex_mdp3_sbe_v1_13.transact_time.size

  index = index + cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_order_book_groups.size(buffer, offset + index)

  return index
end

-- Display: Snapshot Full Refresh Order Book
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_order_book.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Full Refresh Order Book
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_order_book.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Last Msg Seq Num Processed: uInt32
  index, last_msg_seq_num_processed = cme_globex_mdp3_sbe_v1_13.last_msg_seq_num_processed.dissect(buffer, index, packet, parent)

  -- Tot Num Reports: uInt32
  index, tot_num_reports = cme_globex_mdp3_sbe_v1_13.tot_num_reports.dissect(buffer, index, packet, parent)

  -- Security Id: Int32
  index, security_id = cme_globex_mdp3_sbe_v1_13.security_id.dissect(buffer, index, packet, parent)

  -- No Chunks: uInt32
  index, no_chunks = cme_globex_mdp3_sbe_v1_13.no_chunks.dissect(buffer, index, packet, parent)

  -- Current Chunk: uInt32
  index, current_chunk = cme_globex_mdp3_sbe_v1_13.current_chunk.dissect(buffer, index, packet, parent)

  -- Transact Time: uInt64
  index, transact_time = cme_globex_mdp3_sbe_v1_13.transact_time.dissect(buffer, index, packet, parent)

  -- Snapshot Full Refresh Order Book Groups: Struct of 2 fields
  index, snapshot_full_refresh_order_book_groups = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_order_book_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Snapshot Full Refresh Order Book
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_order_book.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_full_refresh_order_book, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_order_book.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_order_book.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_order_book.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Snapshot Full Refresh Group: Number of entries in Market Data message

cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_group = {}

-- Size: Snapshot Full Refresh Group
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_group.size =
  cme_globex_mdp3_sbe_v1_13.md_entry_px_optional_ex.size + 
  cme_globex_mdp3_sbe_v1_13.md_entry_size_short_optional.size + 
  cme_globex_mdp3_sbe_v1_13.number_of_orders_optional.size + 
  cme_globex_mdp3_sbe_v1_13.md_price_level_optional.size + 
  cme_globex_mdp3_sbe_v1_13.trading_reference_date.size + 
  cme_globex_mdp3_sbe_v1_13.open_close_settl_flag.size + 
  cme_globex_mdp3_sbe_v1_13.settl_price_type.size + 
  cme_globex_mdp3_sbe_v1_13.md_entry_type.size

-- Display: Snapshot Full Refresh Group
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Full Refresh Group
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_group.fields = function(buffer, offset, packet, parent, snapshot_full_refresh_group_index)
  local index = offset

  -- Implicit Snapshot Full Refresh Group Index
  if snapshot_full_refresh_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_full_refresh_group_index, snapshot_full_refresh_group_index)
    tree.set_generated(iteration)
  end

  -- Md Entry Px Optional Ex: PRICENULL9
  index, md_entry_px_optional_ex = cme_globex_mdp3_sbe_v1_13.md_entry_px_optional_ex.dissect(buffer, index, packet, parent)

  -- Md Entry Size Short Optional: Int32NULL
  index, md_entry_size_short_optional = cme_globex_mdp3_sbe_v1_13.md_entry_size_short_optional.dissect(buffer, index, packet, parent)

  -- Number Of Orders Optional: Int32NULL
  index, number_of_orders_optional = cme_globex_mdp3_sbe_v1_13.number_of_orders_optional.dissect(buffer, index, packet, parent)

  -- Md Price Level Optional: Int8NULL
  index, md_price_level_optional = cme_globex_mdp3_sbe_v1_13.md_price_level_optional.dissect(buffer, index, packet, parent)

  -- Trading Reference Date: LocalMktDate
  index, trading_reference_date = cme_globex_mdp3_sbe_v1_13.trading_reference_date.dissect(buffer, index, packet, parent)

  -- Open Close Settl Flag: OpenCloseSettlFlag
  index, open_close_settl_flag = cme_globex_mdp3_sbe_v1_13.open_close_settl_flag.dissect(buffer, index, packet, parent)

  -- Settl Price Type: Struct of 6 fields
  index, settl_price_type = cme_globex_mdp3_sbe_v1_13.settl_price_type.dissect(buffer, index, packet, parent)

  -- Md Entry Type: MDEntryType
  index, md_entry_type = cme_globex_mdp3_sbe_v1_13.md_entry_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Snapshot Full Refresh Group
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_group.dissect = function(buffer, offset, packet, parent, snapshot_full_refresh_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_full_refresh_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_group.fields(buffer, offset, packet, parent, snapshot_full_refresh_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_group.fields(buffer, offset, packet, parent, snapshot_full_refresh_group_index)
  end
end

-- ***********************************************************************
-- Snapshot Full Refresh Groups: NoMDEntries Block

cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_groups = {}

-- Calculate size of: Snapshot Full Refresh Groups
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local snapshot_full_refresh_group_count = buffer(offset + index - 1, 1):uint()
  index = index + snapshot_full_refresh_group_count * 22

  return index
end

-- Display: Snapshot Full Refresh Groups
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Full Refresh Groups
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Snapshot Full Refresh Group
  for snapshot_full_refresh_group_index = 1, num_in_group do
    index, snapshot_full_refresh_group = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_group.dissect(buffer, index, packet, parent, snapshot_full_refresh_group_index)
  end

  return index
end

-- Dissect: Snapshot Full Refresh Groups
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_full_refresh_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Snapshot Full Refresh

cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh = {}

-- Calculate size of: Snapshot Full Refresh
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.last_msg_seq_num_processed.size

  index = index + cme_globex_mdp3_sbe_v1_13.tot_num_reports.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_id.size

  index = index + cme_globex_mdp3_sbe_v1_13.rpt_seq.size

  index = index + cme_globex_mdp3_sbe_v1_13.transact_time.size

  index = index + cme_globex_mdp3_sbe_v1_13.last_update_time.size

  index = index + cme_globex_mdp3_sbe_v1_13.trade_date.size

  index = index + cme_globex_mdp3_sbe_v1_13.md_security_trading_status.size

  index = index + cme_globex_mdp3_sbe_v1_13.high_limit_price.size

  index = index + cme_globex_mdp3_sbe_v1_13.low_limit_price.size

  index = index + cme_globex_mdp3_sbe_v1_13.max_price_variation.size

  index = index + cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_groups.size(buffer, offset + index)

  return index
end

-- Display: Snapshot Full Refresh
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Full Refresh
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Last Msg Seq Num Processed: uInt32
  index, last_msg_seq_num_processed = cme_globex_mdp3_sbe_v1_13.last_msg_seq_num_processed.dissect(buffer, index, packet, parent)

  -- Tot Num Reports: uInt32
  index, tot_num_reports = cme_globex_mdp3_sbe_v1_13.tot_num_reports.dissect(buffer, index, packet, parent)

  -- Security Id: Int32
  index, security_id = cme_globex_mdp3_sbe_v1_13.security_id.dissect(buffer, index, packet, parent)

  -- Rpt Seq: uInt32
  index, rpt_seq = cme_globex_mdp3_sbe_v1_13.rpt_seq.dissect(buffer, index, packet, parent)

  -- Transact Time: uInt64
  index, transact_time = cme_globex_mdp3_sbe_v1_13.transact_time.dissect(buffer, index, packet, parent)

  -- Last Update Time: uInt64
  index, last_update_time = cme_globex_mdp3_sbe_v1_13.last_update_time.dissect(buffer, index, packet, parent)

  -- Trade Date: LocalMktDate
  index, trade_date = cme_globex_mdp3_sbe_v1_13.trade_date.dissect(buffer, index, packet, parent)

  -- Md Security Trading Status: SecurityTradingStatus
  index, md_security_trading_status = cme_globex_mdp3_sbe_v1_13.md_security_trading_status.dissect(buffer, index, packet, parent)

  -- High Limit Price: PRICENULL9
  index, high_limit_price = cme_globex_mdp3_sbe_v1_13.high_limit_price.dissect(buffer, index, packet, parent)

  -- Low Limit Price: PRICENULL9
  index, low_limit_price = cme_globex_mdp3_sbe_v1_13.low_limit_price.dissect(buffer, index, packet, parent)

  -- Max Price Variation: PRICENULL9
  index, max_price_variation = cme_globex_mdp3_sbe_v1_13.max_price_variation.dissect(buffer, index, packet, parent)

  -- Snapshot Full Refresh Groups: Struct of 2 fields
  index, snapshot_full_refresh_groups = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Snapshot Full Refresh
cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.snapshot_full_refresh, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Incremental Refresh Session Statistics Group: Number of entries in Market Data message

cme_globex_mdp3_sbe_v1_13.incremental_refresh_session_statistics_group = {}

-- Size: Incremental Refresh Session Statistics Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_session_statistics_group.size =
  cme_globex_mdp3_sbe_v1_13.md_entry_px_ex.size + 
  cme_globex_mdp3_sbe_v1_13.security_id.size + 
  cme_globex_mdp3_sbe_v1_13.rpt_seq.size + 
  cme_globex_mdp3_sbe_v1_13.open_close_settl_flag.size + 
  cme_globex_mdp3_sbe_v1_13.md_update_action.size + 
  cme_globex_mdp3_sbe_v1_13.md_entry_type_statistics.size + 
  cme_globex_mdp3_sbe_v1_13.md_entry_size_short_optional.size + 
  cme_globex_mdp3_sbe_v1_13.padding_1.size

-- Display: Incremental Refresh Session Statistics Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_session_statistics_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Session Statistics Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_session_statistics_group.fields = function(buffer, offset, packet, parent, incremental_refresh_session_statistics_group_index)
  local index = offset

  -- Implicit Incremental Refresh Session Statistics Group Index
  if incremental_refresh_session_statistics_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_session_statistics_group_index, incremental_refresh_session_statistics_group_index)
    tree.set_generated(iteration)
  end

  -- Md Entry Px Ex: PRICE9
  index, md_entry_px_ex = cme_globex_mdp3_sbe_v1_13.md_entry_px_ex.dissect(buffer, index, packet, parent)

  -- Security Id: Int32
  index, security_id = cme_globex_mdp3_sbe_v1_13.security_id.dissect(buffer, index, packet, parent)

  -- Rpt Seq: uInt32
  index, rpt_seq = cme_globex_mdp3_sbe_v1_13.rpt_seq.dissect(buffer, index, packet, parent)

  -- Open Close Settl Flag: OpenCloseSettlFlag
  index, open_close_settl_flag = cme_globex_mdp3_sbe_v1_13.open_close_settl_flag.dissect(buffer, index, packet, parent)

  -- Md Update Action: MDUpdateAction
  index, md_update_action = cme_globex_mdp3_sbe_v1_13.md_update_action.dissect(buffer, index, packet, parent)

  -- Md Entry Type Statistics: MDEntryTypeStatistics
  index, md_entry_type_statistics = cme_globex_mdp3_sbe_v1_13.md_entry_type_statistics.dissect(buffer, index, packet, parent)

  -- Md Entry Size Short Optional: Int32NULL
  index, md_entry_size_short_optional = cme_globex_mdp3_sbe_v1_13.md_entry_size_short_optional.dissect(buffer, index, packet, parent)

  -- Padding 1: 1 Byte
  if show.padding then
    index, padding_1 = cme_globex_mdp3_sbe_v1_13.padding_1.dissect(buffer, index, packet, parent)
  else
    index = index + cme_globex_mdp3_sbe_v1_13.padding_1.size
  end

  return index
end

-- Dissect: Incremental Refresh Session Statistics Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_session_statistics_group.dissect = function(buffer, offset, packet, parent, incremental_refresh_session_statistics_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_session_statistics_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.incremental_refresh_session_statistics_group.fields(buffer, offset, packet, parent, incremental_refresh_session_statistics_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.incremental_refresh_session_statistics_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.incremental_refresh_session_statistics_group.fields(buffer, offset, packet, parent, incremental_refresh_session_statistics_group_index)
  end
end

-- ***********************************************************************
-- Incremental Refresh Session Statistics Groups: NoMDEntries Block

cme_globex_mdp3_sbe_v1_13.incremental_refresh_session_statistics_groups = {}

-- Calculate size of: Incremental Refresh Session Statistics Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_session_statistics_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local incremental_refresh_session_statistics_group_count = buffer(offset + index - 1, 1):uint()
  index = index + incremental_refresh_session_statistics_group_count * 24

  return index
end

-- Display: Incremental Refresh Session Statistics Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_session_statistics_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Session Statistics Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_session_statistics_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Incremental Refresh Session Statistics Group
  for incremental_refresh_session_statistics_group_index = 1, num_in_group do
    index, incremental_refresh_session_statistics_group = cme_globex_mdp3_sbe_v1_13.incremental_refresh_session_statistics_group.dissect(buffer, index, packet, parent, incremental_refresh_session_statistics_group_index)
  end

  return index
end

-- Dissect: Incremental Refresh Session Statistics Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_session_statistics_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_session_statistics_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.incremental_refresh_session_statistics_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.incremental_refresh_session_statistics_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.incremental_refresh_session_statistics_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Incremental Refresh Session Statistics

cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_session_statistics = {}

-- Calculate size of: Md Incremental Refresh Session Statistics
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_session_statistics.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.transact_time.size

  index = index + cme_globex_mdp3_sbe_v1_13.match_event_indicator.size

  index = index + cme_globex_mdp3_sbe_v1_13.padding_2.size

  index = index + cme_globex_mdp3_sbe_v1_13.incremental_refresh_session_statistics_groups.size(buffer, offset + index)

  return index
end

-- Display: Md Incremental Refresh Session Statistics
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_session_statistics.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Incremental Refresh Session Statistics
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_session_statistics.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: uInt64
  index, transact_time = cme_globex_mdp3_sbe_v1_13.transact_time.dissect(buffer, index, packet, parent)

  -- Match Event Indicator: Struct of 8 fields
  index, match_event_indicator = cme_globex_mdp3_sbe_v1_13.match_event_indicator.dissect(buffer, index, packet, parent)

  -- Padding 2: 2 Byte
  if show.padding then
    index, padding_2 = cme_globex_mdp3_sbe_v1_13.padding_2.dissect(buffer, index, packet, parent)
  else
    index = index + cme_globex_mdp3_sbe_v1_13.padding_2.size
  end

  -- Incremental Refresh Session Statistics Groups: Struct of 2 fields
  index, incremental_refresh_session_statistics_groups = cme_globex_mdp3_sbe_v1_13.incremental_refresh_session_statistics_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Incremental Refresh Session Statistics
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_session_statistics.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_incremental_refresh_session_statistics, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_session_statistics.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_session_statistics.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_session_statistics.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Incremental Refresh Limits Banding Group: Number of entries in Market Data message

cme_globex_mdp3_sbe_v1_13.incremental_refresh_limits_banding_group = {}

-- Size: Incremental Refresh Limits Banding Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_limits_banding_group.size =
  cme_globex_mdp3_sbe_v1_13.high_limit_price.size + 
  cme_globex_mdp3_sbe_v1_13.low_limit_price.size + 
  cme_globex_mdp3_sbe_v1_13.max_price_variation.size + 
  cme_globex_mdp3_sbe_v1_13.security_id.size + 
  cme_globex_mdp3_sbe_v1_13.rpt_seq.size

-- Display: Incremental Refresh Limits Banding Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_limits_banding_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Limits Banding Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_limits_banding_group.fields = function(buffer, offset, packet, parent, incremental_refresh_limits_banding_group_index)
  local index = offset

  -- Implicit Incremental Refresh Limits Banding Group Index
  if incremental_refresh_limits_banding_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_limits_banding_group_index, incremental_refresh_limits_banding_group_index)
    tree.set_generated(iteration)
  end

  -- High Limit Price: PRICENULL9
  index, high_limit_price = cme_globex_mdp3_sbe_v1_13.high_limit_price.dissect(buffer, index, packet, parent)

  -- Low Limit Price: PRICENULL9
  index, low_limit_price = cme_globex_mdp3_sbe_v1_13.low_limit_price.dissect(buffer, index, packet, parent)

  -- Max Price Variation: PRICENULL9
  index, max_price_variation = cme_globex_mdp3_sbe_v1_13.max_price_variation.dissect(buffer, index, packet, parent)

  -- Security Id: Int32
  index, security_id = cme_globex_mdp3_sbe_v1_13.security_id.dissect(buffer, index, packet, parent)

  -- Rpt Seq: uInt32
  index, rpt_seq = cme_globex_mdp3_sbe_v1_13.rpt_seq.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Incremental Refresh Limits Banding Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_limits_banding_group.dissect = function(buffer, offset, packet, parent, incremental_refresh_limits_banding_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_limits_banding_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.incremental_refresh_limits_banding_group.fields(buffer, offset, packet, parent, incremental_refresh_limits_banding_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.incremental_refresh_limits_banding_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.incremental_refresh_limits_banding_group.fields(buffer, offset, packet, parent, incremental_refresh_limits_banding_group_index)
  end
end

-- ***********************************************************************
-- Incremental Refresh Limits Banding Groups: NoMDEntries Block

cme_globex_mdp3_sbe_v1_13.incremental_refresh_limits_banding_groups = {}

-- Calculate size of: Incremental Refresh Limits Banding Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_limits_banding_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local incremental_refresh_limits_banding_group_count = buffer(offset + index - 1, 1):uint()
  index = index + incremental_refresh_limits_banding_group_count * 32

  return index
end

-- Display: Incremental Refresh Limits Banding Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_limits_banding_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Limits Banding Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_limits_banding_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Incremental Refresh Limits Banding Group
  for incremental_refresh_limits_banding_group_index = 1, num_in_group do
    index, incremental_refresh_limits_banding_group = cme_globex_mdp3_sbe_v1_13.incremental_refresh_limits_banding_group.dissect(buffer, index, packet, parent, incremental_refresh_limits_banding_group_index)
  end

  return index
end

-- Dissect: Incremental Refresh Limits Banding Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_limits_banding_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_limits_banding_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.incremental_refresh_limits_banding_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.incremental_refresh_limits_banding_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.incremental_refresh_limits_banding_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Incremental Refresh Limits Banding

cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_limits_banding = {}

-- Calculate size of: Md Incremental Refresh Limits Banding
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_limits_banding.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.transact_time.size

  index = index + cme_globex_mdp3_sbe_v1_13.match_event_indicator.size

  index = index + cme_globex_mdp3_sbe_v1_13.padding_2.size

  index = index + cme_globex_mdp3_sbe_v1_13.incremental_refresh_limits_banding_groups.size(buffer, offset + index)

  return index
end

-- Display: Md Incremental Refresh Limits Banding
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_limits_banding.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Incremental Refresh Limits Banding
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_limits_banding.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: uInt64
  index, transact_time = cme_globex_mdp3_sbe_v1_13.transact_time.dissect(buffer, index, packet, parent)

  -- Match Event Indicator: Struct of 8 fields
  index, match_event_indicator = cme_globex_mdp3_sbe_v1_13.match_event_indicator.dissect(buffer, index, packet, parent)

  -- Padding 2: 2 Byte
  if show.padding then
    index, padding_2 = cme_globex_mdp3_sbe_v1_13.padding_2.dissect(buffer, index, packet, parent)
  else
    index = index + cme_globex_mdp3_sbe_v1_13.padding_2.size
  end

  -- Incremental Refresh Limits Banding Groups: Struct of 2 fields
  index, incremental_refresh_limits_banding_groups = cme_globex_mdp3_sbe_v1_13.incremental_refresh_limits_banding_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Incremental Refresh Limits Banding
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_limits_banding.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_incremental_refresh_limits_banding, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_limits_banding.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_limits_banding.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_limits_banding.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Incremental Refresh Daily Statistics Group: Number of entries in Market Data message

cme_globex_mdp3_sbe_v1_13.incremental_refresh_daily_statistics_group = {}

-- Size: Incremental Refresh Daily Statistics Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_daily_statistics_group.size =
  cme_globex_mdp3_sbe_v1_13.md_entry_px_optional_ex.size + 
  cme_globex_mdp3_sbe_v1_13.md_entry_size_short_optional.size + 
  cme_globex_mdp3_sbe_v1_13.security_id.size + 
  cme_globex_mdp3_sbe_v1_13.rpt_seq.size + 
  cme_globex_mdp3_sbe_v1_13.trading_reference_date.size + 
  cme_globex_mdp3_sbe_v1_13.settl_price_type.size + 
  cme_globex_mdp3_sbe_v1_13.md_update_action.size + 
  cme_globex_mdp3_sbe_v1_13.md_entry_type_daily_statistics.size + 
  cme_globex_mdp3_sbe_v1_13.padding_7.size

-- Display: Incremental Refresh Daily Statistics Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_daily_statistics_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Daily Statistics Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_daily_statistics_group.fields = function(buffer, offset, packet, parent, incremental_refresh_daily_statistics_group_index)
  local index = offset

  -- Implicit Incremental Refresh Daily Statistics Group Index
  if incremental_refresh_daily_statistics_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_daily_statistics_group_index, incremental_refresh_daily_statistics_group_index)
    tree.set_generated(iteration)
  end

  -- Md Entry Px Optional Ex: PRICENULL9
  index, md_entry_px_optional_ex = cme_globex_mdp3_sbe_v1_13.md_entry_px_optional_ex.dissect(buffer, index, packet, parent)

  -- Md Entry Size Short Optional: Int32NULL
  index, md_entry_size_short_optional = cme_globex_mdp3_sbe_v1_13.md_entry_size_short_optional.dissect(buffer, index, packet, parent)

  -- Security Id: Int32
  index, security_id = cme_globex_mdp3_sbe_v1_13.security_id.dissect(buffer, index, packet, parent)

  -- Rpt Seq: uInt32
  index, rpt_seq = cme_globex_mdp3_sbe_v1_13.rpt_seq.dissect(buffer, index, packet, parent)

  -- Trading Reference Date: LocalMktDate
  index, trading_reference_date = cme_globex_mdp3_sbe_v1_13.trading_reference_date.dissect(buffer, index, packet, parent)

  -- Settl Price Type: Struct of 6 fields
  index, settl_price_type = cme_globex_mdp3_sbe_v1_13.settl_price_type.dissect(buffer, index, packet, parent)

  -- Md Update Action: MDUpdateAction
  index, md_update_action = cme_globex_mdp3_sbe_v1_13.md_update_action.dissect(buffer, index, packet, parent)

  -- Md Entry Type Daily Statistics: MDEntryTypeDailyStatistics
  index, md_entry_type_daily_statistics = cme_globex_mdp3_sbe_v1_13.md_entry_type_daily_statistics.dissect(buffer, index, packet, parent)

  -- Padding 7: 7 Byte
  if show.padding then
    index, padding_7 = cme_globex_mdp3_sbe_v1_13.padding_7.dissect(buffer, index, packet, parent)
  else
    index = index + cme_globex_mdp3_sbe_v1_13.padding_7.size
  end

  return index
end

-- Dissect: Incremental Refresh Daily Statistics Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_daily_statistics_group.dissect = function(buffer, offset, packet, parent, incremental_refresh_daily_statistics_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_daily_statistics_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.incremental_refresh_daily_statistics_group.fields(buffer, offset, packet, parent, incremental_refresh_daily_statistics_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.incremental_refresh_daily_statistics_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.incremental_refresh_daily_statistics_group.fields(buffer, offset, packet, parent, incremental_refresh_daily_statistics_group_index)
  end
end

-- ***********************************************************************
-- Incremental Refresh Daily Statistics Groups: NoMDEntries Block

cme_globex_mdp3_sbe_v1_13.incremental_refresh_daily_statistics_groups = {}

-- Calculate size of: Incremental Refresh Daily Statistics Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_daily_statistics_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local incremental_refresh_daily_statistics_group_count = buffer(offset + index - 1, 1):uint()
  index = index + incremental_refresh_daily_statistics_group_count * 32

  return index
end

-- Display: Incremental Refresh Daily Statistics Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_daily_statistics_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Daily Statistics Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_daily_statistics_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Incremental Refresh Daily Statistics Group
  for incremental_refresh_daily_statistics_group_index = 1, num_in_group do
    index, incremental_refresh_daily_statistics_group = cme_globex_mdp3_sbe_v1_13.incremental_refresh_daily_statistics_group.dissect(buffer, index, packet, parent, incremental_refresh_daily_statistics_group_index)
  end

  return index
end

-- Dissect: Incremental Refresh Daily Statistics Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_daily_statistics_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_daily_statistics_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.incremental_refresh_daily_statistics_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.incremental_refresh_daily_statistics_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.incremental_refresh_daily_statistics_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Incremental Refresh Daily Statistics

cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_daily_statistics = {}

-- Calculate size of: Md Incremental Refresh Daily Statistics
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_daily_statistics.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.transact_time.size

  index = index + cme_globex_mdp3_sbe_v1_13.match_event_indicator.size

  index = index + cme_globex_mdp3_sbe_v1_13.padding_2.size

  index = index + cme_globex_mdp3_sbe_v1_13.incremental_refresh_daily_statistics_groups.size(buffer, offset + index)

  return index
end

-- Display: Md Incremental Refresh Daily Statistics
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_daily_statistics.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Incremental Refresh Daily Statistics
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_daily_statistics.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: uInt64
  index, transact_time = cme_globex_mdp3_sbe_v1_13.transact_time.dissect(buffer, index, packet, parent)

  -- Match Event Indicator: Struct of 8 fields
  index, match_event_indicator = cme_globex_mdp3_sbe_v1_13.match_event_indicator.dissect(buffer, index, packet, parent)

  -- Padding 2: 2 Byte
  if show.padding then
    index, padding_2 = cme_globex_mdp3_sbe_v1_13.padding_2.dissect(buffer, index, packet, parent)
  else
    index = index + cme_globex_mdp3_sbe_v1_13.padding_2.size
  end

  -- Incremental Refresh Daily Statistics Groups: Struct of 2 fields
  index, incremental_refresh_daily_statistics_groups = cme_globex_mdp3_sbe_v1_13.incremental_refresh_daily_statistics_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Incremental Refresh Daily Statistics
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_daily_statistics.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_incremental_refresh_daily_statistics, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_daily_statistics.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_daily_statistics.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_daily_statistics.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Incremental Refresh Trade Summary Order Id Group: Number of OrderID entries

cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_order_id_group = {}

-- Size: Incremental Refresh Trade Summary Order Id Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_order_id_group.size =
  cme_globex_mdp3_sbe_v1_13.order_id.size + 
  cme_globex_mdp3_sbe_v1_13.last_qty.size + 
  cme_globex_mdp3_sbe_v1_13.padding_4.size

-- Display: Incremental Refresh Trade Summary Order Id Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_order_id_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Trade Summary Order Id Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_order_id_group.fields = function(buffer, offset, packet, parent, incremental_refresh_trade_summary_order_id_group_index)
  local index = offset

  -- Implicit Incremental Refresh Trade Summary Order Id Group Index
  if incremental_refresh_trade_summary_order_id_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_trade_summary_order_id_group_index, incremental_refresh_trade_summary_order_id_group_index)
    tree.set_generated(iteration)
  end

  -- Order Id: uInt64
  index, order_id = cme_globex_mdp3_sbe_v1_13.order_id.dissect(buffer, index, packet, parent)

  -- Last Qty: Int32
  index, last_qty = cme_globex_mdp3_sbe_v1_13.last_qty.dissect(buffer, index, packet, parent)

  -- Padding 4: 4 Byte
  if show.padding then
    index, padding_4 = cme_globex_mdp3_sbe_v1_13.padding_4.dissect(buffer, index, packet, parent)
  else
    index = index + cme_globex_mdp3_sbe_v1_13.padding_4.size
  end

  return index
end

-- Dissect: Incremental Refresh Trade Summary Order Id Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_order_id_group.dissect = function(buffer, offset, packet, parent, incremental_refresh_trade_summary_order_id_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_trade_summary_order_id_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_order_id_group.fields(buffer, offset, packet, parent, incremental_refresh_trade_summary_order_id_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_order_id_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_order_id_group.fields(buffer, offset, packet, parent, incremental_refresh_trade_summary_order_id_group_index)
  end
end

-- ***********************************************************************
-- Incremental Refresh Trade Summary Order Id Groups: NoOrderIDEntries Block

cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_order_id_groups = {}

-- Calculate size of: Incremental Refresh Trade Summary Order Id Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_order_id_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size_8_byte.size

  -- Calculate field size from count
  local incremental_refresh_trade_summary_order_id_group_count = buffer(offset + index - 1, 1):uint()
  index = index + incremental_refresh_trade_summary_order_id_group_count * 16

  return index
end

-- Display: Incremental Refresh Trade Summary Order Id Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_order_id_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Trade Summary Order Id Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_order_id_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size 8 Byte: Struct of 3 fields
  index, group_size_8_byte = cme_globex_mdp3_sbe_v1_13.group_size_8_byte.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Incremental Refresh Trade Summary Order Id Group
  for incremental_refresh_trade_summary_order_id_group_index = 1, num_in_group do
    index, incremental_refresh_trade_summary_order_id_group = cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_order_id_group.dissect(buffer, index, packet, parent, incremental_refresh_trade_summary_order_id_group_index)
  end

  return index
end

-- Dissect: Incremental Refresh Trade Summary Order Id Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_order_id_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_trade_summary_order_id_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_order_id_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_order_id_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_order_id_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Incremental Refresh Trade Summary Group: Number of Trade Summary entries

cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_group = {}

-- Size: Incremental Refresh Trade Summary Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_group.size =
  cme_globex_mdp3_sbe_v1_13.md_entry_px_ex.size + 
  cme_globex_mdp3_sbe_v1_13.md_entry_size_short.size + 
  cme_globex_mdp3_sbe_v1_13.security_id.size + 
  cme_globex_mdp3_sbe_v1_13.rpt_seq.size + 
  cme_globex_mdp3_sbe_v1_13.number_of_orders.size + 
  cme_globex_mdp3_sbe_v1_13.aggressor_side.size + 
  cme_globex_mdp3_sbe_v1_13.md_update_action.size + 
  cme_globex_mdp3_sbe_v1_13.md_trade_entry_optional.size + 
  cme_globex_mdp3_sbe_v1_13.padding_2.size

-- Display: Incremental Refresh Trade Summary Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Trade Summary Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_group.fields = function(buffer, offset, packet, parent, incremental_refresh_trade_summary_group_index)
  local index = offset

  -- Implicit Incremental Refresh Trade Summary Group Index
  if incremental_refresh_trade_summary_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_trade_summary_group_index, incremental_refresh_trade_summary_group_index)
    tree.set_generated(iteration)
  end

  -- Md Entry Px Ex: PRICE9
  index, md_entry_px_ex = cme_globex_mdp3_sbe_v1_13.md_entry_px_ex.dissect(buffer, index, packet, parent)

  -- Md Entry Size Short: Int32
  index, md_entry_size_short = cme_globex_mdp3_sbe_v1_13.md_entry_size_short.dissect(buffer, index, packet, parent)

  -- Security Id: Int32
  index, security_id = cme_globex_mdp3_sbe_v1_13.security_id.dissect(buffer, index, packet, parent)

  -- Rpt Seq: uInt32
  index, rpt_seq = cme_globex_mdp3_sbe_v1_13.rpt_seq.dissect(buffer, index, packet, parent)

  -- Number Of Orders: Int32
  index, number_of_orders = cme_globex_mdp3_sbe_v1_13.number_of_orders.dissect(buffer, index, packet, parent)

  -- Aggressor Side: AggressorSide
  index, aggressor_side = cme_globex_mdp3_sbe_v1_13.aggressor_side.dissect(buffer, index, packet, parent)

  -- Md Update Action: MDUpdateAction
  index, md_update_action = cme_globex_mdp3_sbe_v1_13.md_update_action.dissect(buffer, index, packet, parent)

  -- Md Trade Entry Optional: uInt32NULL
  index, md_trade_entry_optional = cme_globex_mdp3_sbe_v1_13.md_trade_entry_optional.dissect(buffer, index, packet, parent)

  -- Padding 2: 2 Byte
  if show.padding then
    index, padding_2 = cme_globex_mdp3_sbe_v1_13.padding_2.dissect(buffer, index, packet, parent)
  else
    index = index + cme_globex_mdp3_sbe_v1_13.padding_2.size
  end

  return index
end

-- Dissect: Incremental Refresh Trade Summary Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_group.dissect = function(buffer, offset, packet, parent, incremental_refresh_trade_summary_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_trade_summary_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_group.fields(buffer, offset, packet, parent, incremental_refresh_trade_summary_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_group.fields(buffer, offset, packet, parent, incremental_refresh_trade_summary_group_index)
  end
end

-- ***********************************************************************
-- Incremental Refresh Trade Summary Groups: NoMDEntries Block

cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_groups = {}

-- Calculate size of: Incremental Refresh Trade Summary Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local incremental_refresh_trade_summary_group_count = buffer(offset + index - 1, 1):uint()
  index = index + incremental_refresh_trade_summary_group_count * 32

  return index
end

-- Display: Incremental Refresh Trade Summary Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Trade Summary Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Incremental Refresh Trade Summary Group
  for incremental_refresh_trade_summary_group_index = 1, num_in_group do
    index, incremental_refresh_trade_summary_group = cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_group.dissect(buffer, index, packet, parent, incremental_refresh_trade_summary_group_index)
  end

  return index
end

-- Dissect: Incremental Refresh Trade Summary Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_trade_summary_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Incremental Refresh Trade Summary

cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_trade_summary = {}

-- Calculate size of: Md Incremental Refresh Trade Summary
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_trade_summary.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.transact_time.size

  index = index + cme_globex_mdp3_sbe_v1_13.match_event_indicator.size

  index = index + cme_globex_mdp3_sbe_v1_13.padding_2.size

  index = index + cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_groups.size(buffer, offset + index)

  index = index + cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_order_id_groups.size(buffer, offset + index)

  return index
end

-- Display: Md Incremental Refresh Trade Summary
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_trade_summary.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Incremental Refresh Trade Summary
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_trade_summary.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: uInt64
  index, transact_time = cme_globex_mdp3_sbe_v1_13.transact_time.dissect(buffer, index, packet, parent)

  -- Match Event Indicator: Struct of 8 fields
  index, match_event_indicator = cme_globex_mdp3_sbe_v1_13.match_event_indicator.dissect(buffer, index, packet, parent)

  -- Padding 2: 2 Byte
  if show.padding then
    index, padding_2 = cme_globex_mdp3_sbe_v1_13.padding_2.dissect(buffer, index, packet, parent)
  else
    index = index + cme_globex_mdp3_sbe_v1_13.padding_2.size
  end

  -- Incremental Refresh Trade Summary Groups: Struct of 2 fields
  index, incremental_refresh_trade_summary_groups = cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_groups.dissect(buffer, index, packet, parent)

  -- Incremental Refresh Trade Summary Order Id Groups: Struct of 2 fields
  index, incremental_refresh_trade_summary_order_id_groups = cme_globex_mdp3_sbe_v1_13.incremental_refresh_trade_summary_order_id_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Incremental Refresh Trade Summary
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_trade_summary.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_incremental_refresh_trade_summary, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_trade_summary.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_trade_summary.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_trade_summary.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Incremental Refresh Order Book Group: Number of entries in Market Data message

cme_globex_mdp3_sbe_v1_13.incremental_refresh_order_book_group = {}

-- Size: Incremental Refresh Order Book Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_order_book_group.size =
  cme_globex_mdp3_sbe_v1_13.order_id_optional.size + 
  cme_globex_mdp3_sbe_v1_13.md_order_priority_optional.size + 
  cme_globex_mdp3_sbe_v1_13.md_entry_px_optional_ex.size + 
  cme_globex_mdp3_sbe_v1_13.md_display_qty_optional.size + 
  cme_globex_mdp3_sbe_v1_13.security_id.size + 
  cme_globex_mdp3_sbe_v1_13.md_update_action.size + 
  cme_globex_mdp3_sbe_v1_13.md_entry_type_book.size + 
  cme_globex_mdp3_sbe_v1_13.padding_6.size

-- Display: Incremental Refresh Order Book Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_order_book_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Order Book Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_order_book_group.fields = function(buffer, offset, packet, parent, incremental_refresh_order_book_group_index)
  local index = offset

  -- Implicit Incremental Refresh Order Book Group Index
  if incremental_refresh_order_book_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_order_book_group_index, incremental_refresh_order_book_group_index)
    tree.set_generated(iteration)
  end

  -- Order Id Optional: uInt64NULL
  index, order_id_optional = cme_globex_mdp3_sbe_v1_13.order_id_optional.dissect(buffer, index, packet, parent)

  -- Md Order Priority Optional: uInt64NULL
  index, md_order_priority_optional = cme_globex_mdp3_sbe_v1_13.md_order_priority_optional.dissect(buffer, index, packet, parent)

  -- Md Entry Px Optional Ex: PRICENULL9
  index, md_entry_px_optional_ex = cme_globex_mdp3_sbe_v1_13.md_entry_px_optional_ex.dissect(buffer, index, packet, parent)

  -- Md Display Qty Optional: Int32NULL
  index, md_display_qty_optional = cme_globex_mdp3_sbe_v1_13.md_display_qty_optional.dissect(buffer, index, packet, parent)

  -- Security Id: Int32
  index, security_id = cme_globex_mdp3_sbe_v1_13.security_id.dissect(buffer, index, packet, parent)

  -- Md Update Action: MDUpdateAction
  index, md_update_action = cme_globex_mdp3_sbe_v1_13.md_update_action.dissect(buffer, index, packet, parent)

  -- Md Entry Type Book: MDEntryTypeBook
  index, md_entry_type_book = cme_globex_mdp3_sbe_v1_13.md_entry_type_book.dissect(buffer, index, packet, parent)

  -- Padding 6: 6 Byte
  if show.padding then
    index, padding_6 = cme_globex_mdp3_sbe_v1_13.padding_6.dissect(buffer, index, packet, parent)
  else
    index = index + cme_globex_mdp3_sbe_v1_13.padding_6.size
  end

  return index
end

-- Dissect: Incremental Refresh Order Book Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_order_book_group.dissect = function(buffer, offset, packet, parent, incremental_refresh_order_book_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_order_book_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.incremental_refresh_order_book_group.fields(buffer, offset, packet, parent, incremental_refresh_order_book_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.incremental_refresh_order_book_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.incremental_refresh_order_book_group.fields(buffer, offset, packet, parent, incremental_refresh_order_book_group_index)
  end
end

-- ***********************************************************************
-- Incremental Refresh Order Book Groups: NoMDEntries Block

cme_globex_mdp3_sbe_v1_13.incremental_refresh_order_book_groups = {}

-- Calculate size of: Incremental Refresh Order Book Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_order_book_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local incremental_refresh_order_book_group_count = buffer(offset + index - 1, 1):uint()
  index = index + incremental_refresh_order_book_group_count * 40

  return index
end

-- Display: Incremental Refresh Order Book Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_order_book_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Order Book Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_order_book_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Incremental Refresh Order Book Group
  for incremental_refresh_order_book_group_index = 1, num_in_group do
    index, incremental_refresh_order_book_group = cme_globex_mdp3_sbe_v1_13.incremental_refresh_order_book_group.dissect(buffer, index, packet, parent, incremental_refresh_order_book_group_index)
  end

  return index
end

-- Dissect: Incremental Refresh Order Book Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_order_book_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_order_book_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.incremental_refresh_order_book_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.incremental_refresh_order_book_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.incremental_refresh_order_book_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Incremental Refresh Order Book

cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_order_book = {}

-- Calculate size of: Md Incremental Refresh Order Book
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_order_book.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.transact_time.size

  index = index + cme_globex_mdp3_sbe_v1_13.match_event_indicator.size

  index = index + cme_globex_mdp3_sbe_v1_13.padding_2.size

  index = index + cme_globex_mdp3_sbe_v1_13.incremental_refresh_order_book_groups.size(buffer, offset + index)

  return index
end

-- Display: Md Incremental Refresh Order Book
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_order_book.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Incremental Refresh Order Book
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_order_book.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: uInt64
  index, transact_time = cme_globex_mdp3_sbe_v1_13.transact_time.dissect(buffer, index, packet, parent)

  -- Match Event Indicator: Struct of 8 fields
  index, match_event_indicator = cme_globex_mdp3_sbe_v1_13.match_event_indicator.dissect(buffer, index, packet, parent)

  -- Padding 2: 2 Byte
  if show.padding then
    index, padding_2 = cme_globex_mdp3_sbe_v1_13.padding_2.dissect(buffer, index, packet, parent)
  else
    index = index + cme_globex_mdp3_sbe_v1_13.padding_2.size
  end

  -- Incremental Refresh Order Book Groups: Struct of 2 fields
  index, incremental_refresh_order_book_groups = cme_globex_mdp3_sbe_v1_13.incremental_refresh_order_book_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Incremental Refresh Order Book
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_order_book.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_incremental_refresh_order_book, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_order_book.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_order_book.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_order_book.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Incremental Refresh Book Order Id Group: Number of OrderID entries

cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_order_id_group = {}

-- Size: Incremental Refresh Book Order Id Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_order_id_group.size =
  cme_globex_mdp3_sbe_v1_13.order_id.size + 
  cme_globex_mdp3_sbe_v1_13.md_order_priority_optional.size + 
  cme_globex_mdp3_sbe_v1_13.md_display_qty_optional.size + 
  cme_globex_mdp3_sbe_v1_13.reference_id.size + 
  cme_globex_mdp3_sbe_v1_13.order_update_action.size + 
  cme_globex_mdp3_sbe_v1_13.padding_2.size

-- Display: Incremental Refresh Book Order Id Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_order_id_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Book Order Id Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_order_id_group.fields = function(buffer, offset, packet, parent, incremental_refresh_book_order_id_group_index)
  local index = offset

  -- Implicit Incremental Refresh Book Order Id Group Index
  if incremental_refresh_book_order_id_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_book_order_id_group_index, incremental_refresh_book_order_id_group_index)
    tree.set_generated(iteration)
  end

  -- Order Id: uInt64
  index, order_id = cme_globex_mdp3_sbe_v1_13.order_id.dissect(buffer, index, packet, parent)

  -- Md Order Priority Optional: uInt64NULL
  index, md_order_priority_optional = cme_globex_mdp3_sbe_v1_13.md_order_priority_optional.dissect(buffer, index, packet, parent)

  -- Md Display Qty Optional: Int32NULL
  index, md_display_qty_optional = cme_globex_mdp3_sbe_v1_13.md_display_qty_optional.dissect(buffer, index, packet, parent)

  -- Reference Id: uInt8NULL
  index, reference_id = cme_globex_mdp3_sbe_v1_13.reference_id.dissect(buffer, index, packet, parent)

  -- Order Update Action: OrderUpdateAction
  index, order_update_action = cme_globex_mdp3_sbe_v1_13.order_update_action.dissect(buffer, index, packet, parent)

  -- Padding 2: 2 Byte
  if show.padding then
    index, padding_2 = cme_globex_mdp3_sbe_v1_13.padding_2.dissect(buffer, index, packet, parent)
  else
    index = index + cme_globex_mdp3_sbe_v1_13.padding_2.size
  end

  return index
end

-- Dissect: Incremental Refresh Book Order Id Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_order_id_group.dissect = function(buffer, offset, packet, parent, incremental_refresh_book_order_id_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_book_order_id_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_order_id_group.fields(buffer, offset, packet, parent, incremental_refresh_book_order_id_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_order_id_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_order_id_group.fields(buffer, offset, packet, parent, incremental_refresh_book_order_id_group_index)
  end
end

-- ***********************************************************************
-- Incremental Refresh Book Order Id Groups: NoOrderIDEntries Block

cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_order_id_groups = {}

-- Calculate size of: Incremental Refresh Book Order Id Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_order_id_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size_8_byte.size

  -- Calculate field size from count
  local incremental_refresh_book_order_id_group_count = buffer(offset + index - 1, 1):uint()
  index = index + incremental_refresh_book_order_id_group_count * 24

  return index
end

-- Display: Incremental Refresh Book Order Id Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_order_id_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Book Order Id Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_order_id_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size 8 Byte: Struct of 3 fields
  index, group_size_8_byte = cme_globex_mdp3_sbe_v1_13.group_size_8_byte.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Incremental Refresh Book Order Id Group
  for incremental_refresh_book_order_id_group_index = 1, num_in_group do
    index, incremental_refresh_book_order_id_group = cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_order_id_group.dissect(buffer, index, packet, parent, incremental_refresh_book_order_id_group_index)
  end

  return index
end

-- Dissect: Incremental Refresh Book Order Id Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_order_id_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_book_order_id_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_order_id_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_order_id_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_order_id_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Incremental Refresh Book Group: Number of entries in Market Data message

cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_group = {}

-- Size: Incremental Refresh Book Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_group.size =
  cme_globex_mdp3_sbe_v1_13.md_entry_px_optional_ex.size + 
  cme_globex_mdp3_sbe_v1_13.md_entry_size_short_optional.size + 
  cme_globex_mdp3_sbe_v1_13.security_id.size + 
  cme_globex_mdp3_sbe_v1_13.rpt_seq.size + 
  cme_globex_mdp3_sbe_v1_13.number_of_orders_optional.size + 
  cme_globex_mdp3_sbe_v1_13.md_price_level.size + 
  cme_globex_mdp3_sbe_v1_13.md_update_action.size + 
  cme_globex_mdp3_sbe_v1_13.md_entry_type_book.size + 
  cme_globex_mdp3_sbe_v1_13.tradeable_size.size + 
  cme_globex_mdp3_sbe_v1_13.padding_1.size

-- Display: Incremental Refresh Book Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Book Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_group.fields = function(buffer, offset, packet, parent, incremental_refresh_book_group_index)
  local index = offset

  -- Implicit Incremental Refresh Book Group Index
  if incremental_refresh_book_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_book_group_index, incremental_refresh_book_group_index)
    tree.set_generated(iteration)
  end

  -- Md Entry Px Optional Ex: PRICENULL9
  index, md_entry_px_optional_ex = cme_globex_mdp3_sbe_v1_13.md_entry_px_optional_ex.dissect(buffer, index, packet, parent)

  -- Md Entry Size Short Optional: Int32NULL
  index, md_entry_size_short_optional = cme_globex_mdp3_sbe_v1_13.md_entry_size_short_optional.dissect(buffer, index, packet, parent)

  -- Security Id: Int32
  index, security_id = cme_globex_mdp3_sbe_v1_13.security_id.dissect(buffer, index, packet, parent)

  -- Rpt Seq: uInt32
  index, rpt_seq = cme_globex_mdp3_sbe_v1_13.rpt_seq.dissect(buffer, index, packet, parent)

  -- Number Of Orders Optional: Int32NULL
  index, number_of_orders_optional = cme_globex_mdp3_sbe_v1_13.number_of_orders_optional.dissect(buffer, index, packet, parent)

  -- Md Price Level: uInt8
  index, md_price_level = cme_globex_mdp3_sbe_v1_13.md_price_level.dissect(buffer, index, packet, parent)

  -- Md Update Action: MDUpdateAction
  index, md_update_action = cme_globex_mdp3_sbe_v1_13.md_update_action.dissect(buffer, index, packet, parent)

  -- Md Entry Type Book: MDEntryTypeBook
  index, md_entry_type_book = cme_globex_mdp3_sbe_v1_13.md_entry_type_book.dissect(buffer, index, packet, parent)

  -- Tradeable Size: Int32NULL
  index, tradeable_size = cme_globex_mdp3_sbe_v1_13.tradeable_size.dissect(buffer, index, packet, parent)

  -- Padding 1: 1 Byte
  if show.padding then
    index, padding_1 = cme_globex_mdp3_sbe_v1_13.padding_1.dissect(buffer, index, packet, parent)
  else
    index = index + cme_globex_mdp3_sbe_v1_13.padding_1.size
  end

  return index
end

-- Dissect: Incremental Refresh Book Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_group.dissect = function(buffer, offset, packet, parent, incremental_refresh_book_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_book_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_group.fields(buffer, offset, packet, parent, incremental_refresh_book_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_group.fields(buffer, offset, packet, parent, incremental_refresh_book_group_index)
  end
end

-- ***********************************************************************
-- Incremental Refresh Book Groups: NoMDEntries Block

cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_groups = {}

-- Calculate size of: Incremental Refresh Book Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local incremental_refresh_book_group_count = buffer(offset + index - 1, 1):uint()
  index = index + incremental_refresh_book_group_count * 32

  return index
end

-- Display: Incremental Refresh Book Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Book Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Incremental Refresh Book Group
  for incremental_refresh_book_group_index = 1, num_in_group do
    index, incremental_refresh_book_group = cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_group.dissect(buffer, index, packet, parent, incremental_refresh_book_group_index)
  end

  return index
end

-- Dissect: Incremental Refresh Book Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_book_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Incremental Refresh Book

cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_book = {}

-- Calculate size of: Md Incremental Refresh Book
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_book.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.transact_time.size

  index = index + cme_globex_mdp3_sbe_v1_13.match_event_indicator.size

  index = index + cme_globex_mdp3_sbe_v1_13.padding_2.size

  index = index + cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_groups.size(buffer, offset + index)

  index = index + cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_order_id_groups.size(buffer, offset + index)

  return index
end

-- Display: Md Incremental Refresh Book
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_book.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Incremental Refresh Book
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_book.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: uInt64
  index, transact_time = cme_globex_mdp3_sbe_v1_13.transact_time.dissect(buffer, index, packet, parent)

  -- Match Event Indicator: Struct of 8 fields
  index, match_event_indicator = cme_globex_mdp3_sbe_v1_13.match_event_indicator.dissect(buffer, index, packet, parent)

  -- Padding 2: 2 Byte
  if show.padding then
    index, padding_2 = cme_globex_mdp3_sbe_v1_13.padding_2.dissect(buffer, index, packet, parent)
  else
    index = index + cme_globex_mdp3_sbe_v1_13.padding_2.size
  end

  -- Incremental Refresh Book Groups: Struct of 2 fields
  index, incremental_refresh_book_groups = cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_groups.dissect(buffer, index, packet, parent)

  -- Incremental Refresh Book Order Id Groups: Struct of 2 fields
  index, incremental_refresh_book_order_id_groups = cme_globex_mdp3_sbe_v1_13.incremental_refresh_book_order_id_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Incremental Refresh Book
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_book.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_incremental_refresh_book, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_book.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_book.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_book.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Related Sym Group: Indicates the number of repeating symbols specified

cme_globex_mdp3_sbe_v1_13.related_sym_group = {}

-- Size: Related Sym Group
cme_globex_mdp3_sbe_v1_13.related_sym_group.size =
  cme_globex_mdp3_sbe_v1_13.symbol.size + 
  cme_globex_mdp3_sbe_v1_13.security_id.size + 
  cme_globex_mdp3_sbe_v1_13.order_qty.size + 
  cme_globex_mdp3_sbe_v1_13.quote_type.size + 
  cme_globex_mdp3_sbe_v1_13.side_optional.size + 
  cme_globex_mdp3_sbe_v1_13.padding_2.size

-- Display: Related Sym Group
cme_globex_mdp3_sbe_v1_13.related_sym_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Related Sym Group
cme_globex_mdp3_sbe_v1_13.related_sym_group.fields = function(buffer, offset, packet, parent, related_sym_group_index)
  local index = offset

  -- Implicit Related Sym Group Index
  if related_sym_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.related_sym_group_index, related_sym_group_index)
    tree.set_generated(iteration)
  end

  -- Symbol: Symbol
  index, symbol = cme_globex_mdp3_sbe_v1_13.symbol.dissect(buffer, index, packet, parent)

  -- Security Id: Int32
  index, security_id = cme_globex_mdp3_sbe_v1_13.security_id.dissect(buffer, index, packet, parent)

  -- Order Qty: Int32NULL
  index, order_qty = cme_globex_mdp3_sbe_v1_13.order_qty.dissect(buffer, index, packet, parent)

  -- Quote Type: Int8
  index, quote_type = cme_globex_mdp3_sbe_v1_13.quote_type.dissect(buffer, index, packet, parent)

  -- Side Optional: Int8NULL
  index, side_optional = cme_globex_mdp3_sbe_v1_13.side_optional.dissect(buffer, index, packet, parent)

  -- Padding 2: 2 Byte
  if show.padding then
    index, padding_2 = cme_globex_mdp3_sbe_v1_13.padding_2.dissect(buffer, index, packet, parent)
  else
    index = index + cme_globex_mdp3_sbe_v1_13.padding_2.size
  end

  return index
end

-- Dissect: Related Sym Group
cme_globex_mdp3_sbe_v1_13.related_sym_group.dissect = function(buffer, offset, packet, parent, related_sym_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.related_sym_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.related_sym_group.fields(buffer, offset, packet, parent, related_sym_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.related_sym_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.related_sym_group.fields(buffer, offset, packet, parent, related_sym_group_index)
  end
end

-- ***********************************************************************
-- Related Sym Groups: NoRelatedSym Block

cme_globex_mdp3_sbe_v1_13.related_sym_groups = {}

-- Calculate size of: Related Sym Groups
cme_globex_mdp3_sbe_v1_13.related_sym_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local related_sym_group_count = buffer(offset + index - 1, 1):uint()
  index = index + related_sym_group_count * 32

  return index
end

-- Display: Related Sym Groups
cme_globex_mdp3_sbe_v1_13.related_sym_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Related Sym Groups
cme_globex_mdp3_sbe_v1_13.related_sym_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Related Sym Group
  for related_sym_group_index = 1, num_in_group do
    index, related_sym_group = cme_globex_mdp3_sbe_v1_13.related_sym_group.dissect(buffer, index, packet, parent, related_sym_group_index)
  end

  return index
end

-- Dissect: Related Sym Groups
cme_globex_mdp3_sbe_v1_13.related_sym_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.related_sym_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.related_sym_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.related_sym_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.related_sym_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Quote Request

cme_globex_mdp3_sbe_v1_13.quote_request = {}

-- Calculate size of: Quote Request
cme_globex_mdp3_sbe_v1_13.quote_request.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.transact_time.size

  index = index + cme_globex_mdp3_sbe_v1_13.quote_req_id.size

  index = index + cme_globex_mdp3_sbe_v1_13.match_event_indicator.size

  index = index + cme_globex_mdp3_sbe_v1_13.padding_3.size

  index = index + cme_globex_mdp3_sbe_v1_13.related_sym_groups.size(buffer, offset + index)

  return index
end

-- Display: Quote Request
cme_globex_mdp3_sbe_v1_13.quote_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Request
cme_globex_mdp3_sbe_v1_13.quote_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: uInt64
  index, transact_time = cme_globex_mdp3_sbe_v1_13.transact_time.dissect(buffer, index, packet, parent)

  -- Quote Req Id: QuoteReqId
  index, quote_req_id = cme_globex_mdp3_sbe_v1_13.quote_req_id.dissect(buffer, index, packet, parent)

  -- Match Event Indicator: Struct of 8 fields
  index, match_event_indicator = cme_globex_mdp3_sbe_v1_13.match_event_indicator.dissect(buffer, index, packet, parent)

  -- Padding 3: 3 Byte
  if show.padding then
    index, padding_3 = cme_globex_mdp3_sbe_v1_13.padding_3.dissect(buffer, index, packet, parent)
  else
    index = index + cme_globex_mdp3_sbe_v1_13.padding_3.size
  end

  -- Related Sym Groups: Struct of 2 fields
  index, related_sym_groups = cme_globex_mdp3_sbe_v1_13.related_sym_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Request
cme_globex_mdp3_sbe_v1_13.quote_request.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.quote_request, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.quote_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.quote_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.quote_request.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Incremental Refresh Volume Group: Number of entries in Market Data message

cme_globex_mdp3_sbe_v1_13.incremental_refresh_volume_group = {}

-- Size: Incremental Refresh Volume Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_volume_group.size =
  cme_globex_mdp3_sbe_v1_13.md_entry_size_short.size + 
  cme_globex_mdp3_sbe_v1_13.security_id.size + 
  cme_globex_mdp3_sbe_v1_13.rpt_seq.size + 
  cme_globex_mdp3_sbe_v1_13.md_update_action.size + 
  cme_globex_mdp3_sbe_v1_13.padding_3.size

-- Display: Incremental Refresh Volume Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_volume_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Volume Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_volume_group.fields = function(buffer, offset, packet, parent, incremental_refresh_volume_group_index)
  local index = offset

  -- Implicit Incremental Refresh Volume Group Index
  if incremental_refresh_volume_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_volume_group_index, incremental_refresh_volume_group_index)
    tree.set_generated(iteration)
  end

  -- Md Entry Size Short: Int32
  index, md_entry_size_short = cme_globex_mdp3_sbe_v1_13.md_entry_size_short.dissect(buffer, index, packet, parent)

  -- Security Id: Int32
  index, security_id = cme_globex_mdp3_sbe_v1_13.security_id.dissect(buffer, index, packet, parent)

  -- Rpt Seq: uInt32
  index, rpt_seq = cme_globex_mdp3_sbe_v1_13.rpt_seq.dissect(buffer, index, packet, parent)

  -- Md Update Action: MDUpdateAction
  index, md_update_action = cme_globex_mdp3_sbe_v1_13.md_update_action.dissect(buffer, index, packet, parent)

  -- Padding 3: 3 Byte
  if show.padding then
    index, padding_3 = cme_globex_mdp3_sbe_v1_13.padding_3.dissect(buffer, index, packet, parent)
  else
    index = index + cme_globex_mdp3_sbe_v1_13.padding_3.size
  end

  return index
end

-- Dissect: Incremental Refresh Volume Group
cme_globex_mdp3_sbe_v1_13.incremental_refresh_volume_group.dissect = function(buffer, offset, packet, parent, incremental_refresh_volume_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_volume_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.incremental_refresh_volume_group.fields(buffer, offset, packet, parent, incremental_refresh_volume_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.incremental_refresh_volume_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.incremental_refresh_volume_group.fields(buffer, offset, packet, parent, incremental_refresh_volume_group_index)
  end
end

-- ***********************************************************************
-- Incremental Refresh Volume Groups: NoMDEntries Block

cme_globex_mdp3_sbe_v1_13.incremental_refresh_volume_groups = {}

-- Calculate size of: Incremental Refresh Volume Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_volume_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local incremental_refresh_volume_group_count = buffer(offset + index - 1, 1):uint()
  index = index + incremental_refresh_volume_group_count * 16

  return index
end

-- Display: Incremental Refresh Volume Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_volume_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Volume Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_volume_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Incremental Refresh Volume Group
  for incremental_refresh_volume_group_index = 1, num_in_group do
    index, incremental_refresh_volume_group = cme_globex_mdp3_sbe_v1_13.incremental_refresh_volume_group.dissect(buffer, index, packet, parent, incremental_refresh_volume_group_index)
  end

  return index
end

-- Dissect: Incremental Refresh Volume Groups
cme_globex_mdp3_sbe_v1_13.incremental_refresh_volume_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.incremental_refresh_volume_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.incremental_refresh_volume_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.incremental_refresh_volume_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.incremental_refresh_volume_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Incremental Refresh Volume

cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_volume = {}

-- Calculate size of: Md Incremental Refresh Volume
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_volume.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.transact_time.size

  index = index + cme_globex_mdp3_sbe_v1_13.match_event_indicator.size

  index = index + cme_globex_mdp3_sbe_v1_13.padding_2.size

  index = index + cme_globex_mdp3_sbe_v1_13.incremental_refresh_volume_groups.size(buffer, offset + index)

  return index
end

-- Display: Md Incremental Refresh Volume
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_volume.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Incremental Refresh Volume
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_volume.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: uInt64
  index, transact_time = cme_globex_mdp3_sbe_v1_13.transact_time.dissect(buffer, index, packet, parent)

  -- Match Event Indicator: Struct of 8 fields
  index, match_event_indicator = cme_globex_mdp3_sbe_v1_13.match_event_indicator.dissect(buffer, index, packet, parent)

  -- Padding 2: 2 Byte
  if show.padding then
    index, padding_2 = cme_globex_mdp3_sbe_v1_13.padding_2.dissect(buffer, index, packet, parent)
  else
    index = index + cme_globex_mdp3_sbe_v1_13.padding_2.size
  end

  -- Incremental Refresh Volume Groups: Struct of 2 fields
  index, incremental_refresh_volume_groups = cme_globex_mdp3_sbe_v1_13.incremental_refresh_volume_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Incremental Refresh Volume
cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_volume.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.md_incremental_refresh_volume, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_volume.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_volume.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_volume.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Status

cme_globex_mdp3_sbe_v1_13.security_status = {}

-- Size: Security Status
cme_globex_mdp3_sbe_v1_13.security_status.size =
  cme_globex_mdp3_sbe_v1_13.transact_time.size + 
  cme_globex_mdp3_sbe_v1_13.security_group.size + 
  cme_globex_mdp3_sbe_v1_13.asset.size + 
  cme_globex_mdp3_sbe_v1_13.security_id_optional.size + 
  cme_globex_mdp3_sbe_v1_13.trade_date.size + 
  cme_globex_mdp3_sbe_v1_13.match_event_indicator.size + 
  cme_globex_mdp3_sbe_v1_13.security_trading_status.size + 
  cme_globex_mdp3_sbe_v1_13.halt_reason.size + 
  cme_globex_mdp3_sbe_v1_13.security_trading_event.size

-- Display: Security Status
cme_globex_mdp3_sbe_v1_13.security_status.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Status
cme_globex_mdp3_sbe_v1_13.security_status.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: uInt64
  index, transact_time = cme_globex_mdp3_sbe_v1_13.transact_time.dissect(buffer, index, packet, parent)

  -- Security Group: SecurityGroup
  index, security_group = cme_globex_mdp3_sbe_v1_13.security_group.dissect(buffer, index, packet, parent)

  -- Asset: Asset
  index, asset = cme_globex_mdp3_sbe_v1_13.asset.dissect(buffer, index, packet, parent)

  -- Security Id Optional: Int32NULL
  index, security_id_optional = cme_globex_mdp3_sbe_v1_13.security_id_optional.dissect(buffer, index, packet, parent)

  -- Trade Date: LocalMktDate
  index, trade_date = cme_globex_mdp3_sbe_v1_13.trade_date.dissect(buffer, index, packet, parent)

  -- Match Event Indicator: Struct of 8 fields
  index, match_event_indicator = cme_globex_mdp3_sbe_v1_13.match_event_indicator.dissect(buffer, index, packet, parent)

  -- Security Trading Status: SecurityTradingStatus
  index, security_trading_status = cme_globex_mdp3_sbe_v1_13.security_trading_status.dissect(buffer, index, packet, parent)

  -- Halt Reason: HaltReason
  index, halt_reason = cme_globex_mdp3_sbe_v1_13.halt_reason.dissect(buffer, index, packet, parent)

  -- Security Trading Event: SecurityTradingEvent
  index, security_trading_event = cme_globex_mdp3_sbe_v1_13.security_trading_event.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Status
cme_globex_mdp3_sbe_v1_13.security_status.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.security_status, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.security_status.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.security_status.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.security_status.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Admin Logout

cme_globex_mdp3_sbe_v1_13.admin_logout = {}

-- Size: Admin Logout
cme_globex_mdp3_sbe_v1_13.admin_logout.size =
  cme_globex_mdp3_sbe_v1_13.logout_text.size

-- Display: Admin Logout
cme_globex_mdp3_sbe_v1_13.admin_logout.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Admin Logout
cme_globex_mdp3_sbe_v1_13.admin_logout.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Logout Text: Text
  index, logout_text = cme_globex_mdp3_sbe_v1_13.logout_text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Admin Logout
cme_globex_mdp3_sbe_v1_13.admin_logout.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.admin_logout, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.admin_logout.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.admin_logout.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.admin_logout.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Admin Login

cme_globex_mdp3_sbe_v1_13.admin_login = {}

-- Size: Admin Login
cme_globex_mdp3_sbe_v1_13.admin_login.size =
  cme_globex_mdp3_sbe_v1_13.heart_bt_int.size

-- Display: Admin Login
cme_globex_mdp3_sbe_v1_13.admin_login.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Admin Login
cme_globex_mdp3_sbe_v1_13.admin_login.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Heart Bt Int: Int8
  index, heart_bt_int = cme_globex_mdp3_sbe_v1_13.heart_bt_int.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Admin Login
cme_globex_mdp3_sbe_v1_13.admin_login.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.admin_login, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.admin_login.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.admin_login.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.admin_login.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Admin Heartbeat

cme_globex_mdp3_sbe_v1_13.admin_heartbeat = {}

-- Display: Admin Heartbeat
cme_globex_mdp3_sbe_v1_13.admin_heartbeat.display = function(packet, parent, length)
  return "Admin Heartbeat"
end


-- Dissect: Admin Heartbeat
cme_globex_mdp3_sbe_v1_13.admin_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = cme_globex_mdp3_sbe_v1_13.admin_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Channel Reset Group: Number of entries in Market Data message

cme_globex_mdp3_sbe_v1_13.channel_reset_group = {}

-- Size: Channel Reset Group
cme_globex_mdp3_sbe_v1_13.channel_reset_group.size =
  cme_globex_mdp3_sbe_v1_13.appl_id.size

-- Display: Channel Reset Group
cme_globex_mdp3_sbe_v1_13.channel_reset_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Channel Reset Group
cme_globex_mdp3_sbe_v1_13.channel_reset_group.fields = function(buffer, offset, packet, parent, channel_reset_group_index)
  local index = offset

  -- Implicit Channel Reset Group Index
  if channel_reset_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.channel_reset_group_index, channel_reset_group_index)
    tree.set_generated(iteration)
  end

  -- Appl Id: Int16
  index, appl_id = cme_globex_mdp3_sbe_v1_13.appl_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Channel Reset Group
cme_globex_mdp3_sbe_v1_13.channel_reset_group.dissect = function(buffer, offset, packet, parent, channel_reset_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.channel_reset_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.channel_reset_group.fields(buffer, offset, packet, parent, channel_reset_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.channel_reset_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.channel_reset_group.fields(buffer, offset, packet, parent, channel_reset_group_index)
  end
end

-- ***********************************************************************
-- Channel Reset Groups: NoMDEntries Block

cme_globex_mdp3_sbe_v1_13.channel_reset_groups = {}

-- Calculate size of: Channel Reset Groups
cme_globex_mdp3_sbe_v1_13.channel_reset_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local channel_reset_group_count = buffer(offset + index - 1, 1):uint()
  index = index + channel_reset_group_count * 2

  return index
end

-- Display: Channel Reset Groups
cme_globex_mdp3_sbe_v1_13.channel_reset_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Channel Reset Groups
cme_globex_mdp3_sbe_v1_13.channel_reset_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Channel Reset Group
  for channel_reset_group_index = 1, num_in_group do
    index, channel_reset_group = cme_globex_mdp3_sbe_v1_13.channel_reset_group.dissect(buffer, index, packet, parent, channel_reset_group_index)
  end

  return index
end

-- Dissect: Channel Reset Groups
cme_globex_mdp3_sbe_v1_13.channel_reset_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.channel_reset_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.channel_reset_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.channel_reset_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.channel_reset_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Channel Reset

cme_globex_mdp3_sbe_v1_13.channel_reset = {}

-- Calculate size of: Channel Reset
cme_globex_mdp3_sbe_v1_13.channel_reset.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.transact_time.size

  index = index + cme_globex_mdp3_sbe_v1_13.match_event_indicator.size

  index = index + cme_globex_mdp3_sbe_v1_13.channel_reset_groups.size(buffer, offset + index)

  return index
end

-- Display: Channel Reset
cme_globex_mdp3_sbe_v1_13.channel_reset.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Channel Reset
cme_globex_mdp3_sbe_v1_13.channel_reset.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: uInt64
  index, transact_time = cme_globex_mdp3_sbe_v1_13.transact_time.dissect(buffer, index, packet, parent)

  -- Match Event Indicator: Struct of 8 fields
  index, match_event_indicator = cme_globex_mdp3_sbe_v1_13.match_event_indicator.dissect(buffer, index, packet, parent)

  -- Channel Reset Groups: Struct of 2 fields
  index, channel_reset_groups = cme_globex_mdp3_sbe_v1_13.channel_reset_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Channel Reset
cme_globex_mdp3_sbe_v1_13.channel_reset.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.channel_reset, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.channel_reset.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.channel_reset.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.channel_reset.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Payload: Cme message body sent by Cme to the firm

cme_globex_mdp3_sbe_v1_13.server_payload = {}

-- Dispatch: Server Payload
cme_globex_mdp3_sbe_v1_13.server_payload.dispatch = {
  [4] = cme_globex_mdp3_sbe_v1_13.channel_reset.dissect,
  [12] = cme_globex_mdp3_sbe_v1_13.admin_heartbeat.dissect,
  [15] = cme_globex_mdp3_sbe_v1_13.admin_login.dissect,
  [16] = cme_globex_mdp3_sbe_v1_13.admin_logout.dissect,
  [30] = cme_globex_mdp3_sbe_v1_13.security_status.dissect,
  [37] = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_volume.dissect,
  [39] = cme_globex_mdp3_sbe_v1_13.quote_request.dissect,
  [46] = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_book.dissect,
  [47] = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_order_book.dissect,
  [48] = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_trade_summary.dissect,
  [49] = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_daily_statistics.dissect,
  [50] = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_limits_banding.dissect,
  [51] = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_session_statistics.dissect,
  [52] = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh.dissect,
  [53] = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_order_book.dissect,
  [54] = cme_globex_mdp3_sbe_v1_13.md_instrument_definition_future.dissect,
  [55] = cme_globex_mdp3_sbe_v1_13.md_instrument_definition_option.dissect,
  [56] = cme_globex_mdp3_sbe_v1_13.md_instrument_definition_spread.dissect,
  [57] = cme_globex_mdp3_sbe_v1_13.md_instrument_definition_fixed_income.dissect,
  [58] = cme_globex_mdp3_sbe_v1_13.md_instrument_definition_repo.dissect,
  [59] = cme_globex_mdp3_sbe_v1_13.snapshot_refresh_top_orders.dissect,
  [60] = cme_globex_mdp3_sbe_v1_13.security_status_workup.dissect,
  [61] = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_tcp.dissect,
  [62] = cme_globex_mdp3_sbe_v1_13.collateral_market_value.dissect,
  [63] = cme_globex_mdp3_sbe_v1_13.md_instrument_definition_fx.dissect,
  [64] = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_book_long_qty.dissect,
  [65] = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_trade_summary_long_qty.dissect,
  [66] = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_volume_long_qty.dissect,
  [67] = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_session_statistics_long_qty.dissect,
  [68] = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_tcp_long_qty.dissect,
  [69] = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_long_qty.dissect,
  [201] = cme_globex_mdp3_sbe_v1_13.negotiation_reject.dissect,
  [202] = cme_globex_mdp3_sbe_v1_13.negotiation_response.dissect,
  [203] = cme_globex_mdp3_sbe_v1_13.terminate.dissect,
  [206] = cme_globex_mdp3_sbe_v1_13.request_ack.dissect,
  [207] = cme_globex_mdp3_sbe_v1_13.request_reject.dissect,
}

-- Dissect: Server Payload
cme_globex_mdp3_sbe_v1_13.server_payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = cme_globex_mdp3_sbe_v1_13.server_payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Simple Binary Header: Template ID and length of message root

cme_globex_mdp3_sbe_v1_13.simple_binary_header = {}

-- Size: Simple Binary Header
cme_globex_mdp3_sbe_v1_13.simple_binary_header.size =
  cme_globex_mdp3_sbe_v1_13.block_length.size + 
  cme_globex_mdp3_sbe_v1_13.template_id.size + 
  cme_globex_mdp3_sbe_v1_13.schema_id.size + 
  cme_globex_mdp3_sbe_v1_13.version.size

-- Display: Simple Binary Header
cme_globex_mdp3_sbe_v1_13.simple_binary_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Simple Binary Header
cme_globex_mdp3_sbe_v1_13.simple_binary_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length: uint16
  index, block_length = cme_globex_mdp3_sbe_v1_13.block_length.dissect(buffer, index, packet, parent)

  -- Template Id: uint16
  index, template_id = cme_globex_mdp3_sbe_v1_13.template_id.dissect(buffer, index, packet, parent)

  -- Schema Id: uint16
  index, schema_id = cme_globex_mdp3_sbe_v1_13.schema_id.dissect(buffer, index, packet, parent)

  -- Version: uint16
  index, version = cme_globex_mdp3_sbe_v1_13.version.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Simple Binary Header
cme_globex_mdp3_sbe_v1_13.simple_binary_header.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.simple_binary_header, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.simple_binary_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.simple_binary_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.simple_binary_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message Header: Message Size followed by the Simple Binary Header

cme_globex_mdp3_sbe_v1_13.message_header = {}

-- Size: Message Header
cme_globex_mdp3_sbe_v1_13.message_header.size =
  cme_globex_mdp3_sbe_v1_13.message_size.size + 
  cme_globex_mdp3_sbe_v1_13.simple_binary_header.size

-- Display: Message Header
cme_globex_mdp3_sbe_v1_13.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
cme_globex_mdp3_sbe_v1_13.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Size: 2 Byte Unsigned Fixed Width Integer
  index, message_size = cme_globex_mdp3_sbe_v1_13.message_size.dissect(buffer, index, packet, parent)

  -- Simple Binary Header: Struct of 4 fields
  index, simple_binary_header = cme_globex_mdp3_sbe_v1_13.simple_binary_header.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
cme_globex_mdp3_sbe_v1_13.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.message_header, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Tcp Message: Cme Tcp Message sent by Cme to the firm

cme_globex_mdp3_sbe_v1_13.server_tcp_message = {}

-- Calculate size of: Server Tcp Message
cme_globex_mdp3_sbe_v1_13.server_tcp_message.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.message_header.size

  -- Calculate runtime size of Server Payload field
  local server_payload_offset = offset + index
  local server_payload_type = buffer(server_payload_offset - 6, 2):le_uint()
  index = index + cme_globex_mdp3_sbe_v1_13.server_payload.size(buffer, server_payload_offset, server_payload_type)

  return index
end

-- Display: Server Tcp Message
cme_globex_mdp3_sbe_v1_13.server_tcp_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Tcp Message
cme_globex_mdp3_sbe_v1_13.server_tcp_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 2 fields
  index, message_header = cme_globex_mdp3_sbe_v1_13.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Template Id
  local template_id = buffer(index - 6, 2):le_uint()

  -- Server Payload: Runtime Type with 36 branches
  index = cme_globex_mdp3_sbe_v1_13.server_payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Server Tcp Message
cme_globex_mdp3_sbe_v1_13.server_tcp_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.server_tcp_message, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.server_tcp_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.server_tcp_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.server_tcp_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Technical Header: Cme Technical Header sent by Cme to the firm

cme_globex_mdp3_sbe_v1_13.server_technical_header = {}

-- Size: Server Technical Header
cme_globex_mdp3_sbe_v1_13.server_technical_header.size =
  cme_globex_mdp3_sbe_v1_13.encoding_type.size + 
  cme_globex_mdp3_sbe_v1_13.message_sequence_number.size + 
  cme_globex_mdp3_sbe_v1_13.tcp_sending_time.size

-- Display: Server Technical Header
cme_globex_mdp3_sbe_v1_13.server_technical_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Technical Header
cme_globex_mdp3_sbe_v1_13.server_technical_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Encoding Type: 2 Byte Unsigned Fixed Width Integer Static
  index, encoding_type = cme_globex_mdp3_sbe_v1_13.encoding_type.dissect(buffer, index, packet, parent)

  -- Message Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, message_sequence_number = cme_globex_mdp3_sbe_v1_13.message_sequence_number.dissect(buffer, index, packet, parent)

  -- Tcp Sending Time: 8 Byte Unsigned Fixed Width Integer
  index, tcp_sending_time = cme_globex_mdp3_sbe_v1_13.tcp_sending_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Technical Header
cme_globex_mdp3_sbe_v1_13.server_technical_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.server_technical_header, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.server_technical_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.server_technical_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.server_technical_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Tcp Frame: One technical header and the message it carries: the unit the wire repeats

cme_globex_mdp3_sbe_v1_13.server_tcp_frame = {}

-- Display: Server Tcp Frame
cme_globex_mdp3_sbe_v1_13.server_tcp_frame.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Tcp Frame
cme_globex_mdp3_sbe_v1_13.server_tcp_frame.fields = function(buffer, offset, packet, parent, size_of_server_tcp_frame)
  local index = offset

  -- Server Technical Header: Struct of 3 fields
  index, server_technical_header = cme_globex_mdp3_sbe_v1_13.server_technical_header.dissect(buffer, index, packet, parent)

  -- Server Tcp Message: Struct of 2 fields
  index, server_tcp_message = cme_globex_mdp3_sbe_v1_13.server_tcp_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Tcp Frame
cme_globex_mdp3_sbe_v1_13.server_tcp_frame.dissect = function(buffer, offset, packet, parent, size_of_server_tcp_frame)
  local index = offset + size_of_server_tcp_frame

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.server_tcp_frame, buffer(offset, 0))
    local decoded, failure = pcall(cme_globex_mdp3_sbe_v1_13.server_tcp_frame.fields, bounded, offset, packet, parent, size_of_server_tcp_frame)
    if not decoded then
      undecoded(failure, parent, omi_cme_globex_mdp3_sbe_v1_13.experts.undecoded, "Server Tcp Frame does not decode within its "..size_of_server_tcp_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_cme_globex_mdp3_sbe_v1_13.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Tcp Frame reads "..(failure - offset).." of its "..size_of_server_tcp_frame.." bytes")
    end
    tree.set_len(parent, size_of_server_tcp_frame)
    local display = cme_globex_mdp3_sbe_v1_13.server_tcp_frame.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(cme_globex_mdp3_sbe_v1_13.server_tcp_frame.fields, bounded, offset, packet, parent, size_of_server_tcp_frame)
    if not decoded then
      undecoded(failure, parent, omi_cme_globex_mdp3_sbe_v1_13.experts.undecoded, "Server Tcp Frame does not decode within its "..size_of_server_tcp_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_cme_globex_mdp3_sbe_v1_13.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Tcp Frame reads "..(failure - offset).." of its "..size_of_server_tcp_frame.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Server Tcp Frame
local server_tcp_frame_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < 14 + cme_globex_mdp3_sbe_v1_13.message_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index + 14, 2):le_uint() + 14

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-- ***********************************************************************
-- Server Tcp Packet: Cme Sbe Tcp Packet sent by Cme to the firm

cme_globex_mdp3_sbe_v1_13.server_tcp_packet = {}

-- Verify required size of Tcp packet
cme_globex_mdp3_sbe_v1_13.server_tcp_packet.requiredsize = function(buffer)
  return buffer:len() >= cme_globex_mdp3_sbe_v1_13.server_technical_header.size + cme_globex_mdp3_sbe_v1_13.message_header.size
end

-- Dissect Server Tcp Packet
cme_globex_mdp3_sbe_v1_13.server_tcp_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Server Tcp Frame
  local end_of_payload = buffer:len()

  -- Server Tcp Frame: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_server_tcp_frame = server_tcp_frame_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_server_tcp_frame < 24 then
      parent:add_proto_expert_info(omi_cme_globex_mdp3_sbe_v1_13.experts.message_size_too_small, "Server Tcp Frame of "..size_of_server_tcp_frame.." bytes ends inside its Message Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_server_tcp_frame):tvb()
      index = cme_globex_mdp3_sbe_v1_13.server_tcp_frame.dissect(frame, index, packet, parent, size_of_server_tcp_frame)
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

-- ***********************************************************************
-- Subscriber Heartbeat

cme_globex_mdp3_sbe_v1_13.subscriber_heartbeat = {}

-- Display: Subscriber Heartbeat
cme_globex_mdp3_sbe_v1_13.subscriber_heartbeat.display = function(packet, parent, length)
  return "Subscriber Heartbeat"
end


-- Dissect: Subscriber Heartbeat
cme_globex_mdp3_sbe_v1_13.subscriber_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = cme_globex_mdp3_sbe_v1_13.subscriber_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Security Status Request Related Symbol Group: Number of instruments requested. When
-- NoSecurityGroups > 0 specified in the request, the NoRelatedSym should be equal 0

cme_globex_mdp3_sbe_v1_13.security_status_request_related_symbol_group = {}

-- Size: Security Status Request Related Symbol Group
cme_globex_mdp3_sbe_v1_13.security_status_request_related_symbol_group.size =
  cme_globex_mdp3_sbe_v1_13.security_id.size

-- Display: Security Status Request Related Symbol Group
cme_globex_mdp3_sbe_v1_13.security_status_request_related_symbol_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Status Request Related Symbol Group
cme_globex_mdp3_sbe_v1_13.security_status_request_related_symbol_group.fields = function(buffer, offset, packet, parent, security_status_request_related_symbol_group_index)
  local index = offset

  -- Implicit Security Status Request Related Symbol Group Index
  if security_status_request_related_symbol_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.security_status_request_related_symbol_group_index, security_status_request_related_symbol_group_index)
    tree.set_generated(iteration)
  end

  -- Security Id: Int32
  index, security_id = cme_globex_mdp3_sbe_v1_13.security_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Status Request Related Symbol Group
cme_globex_mdp3_sbe_v1_13.security_status_request_related_symbol_group.dissect = function(buffer, offset, packet, parent, security_status_request_related_symbol_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.security_status_request_related_symbol_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.security_status_request_related_symbol_group.fields(buffer, offset, packet, parent, security_status_request_related_symbol_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.security_status_request_related_symbol_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.security_status_request_related_symbol_group.fields(buffer, offset, packet, parent, security_status_request_related_symbol_group_index)
  end
end

-- ***********************************************************************
-- Security Status Request Related Symbol Groups: NoRelatedSym Block

cme_globex_mdp3_sbe_v1_13.security_status_request_related_symbol_groups = {}

-- Calculate size of: Security Status Request Related Symbol Groups
cme_globex_mdp3_sbe_v1_13.security_status_request_related_symbol_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local security_status_request_related_symbol_group_count = buffer(offset + index - 1, 1):uint()
  index = index + security_status_request_related_symbol_group_count * 4

  return index
end

-- Display: Security Status Request Related Symbol Groups
cme_globex_mdp3_sbe_v1_13.security_status_request_related_symbol_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Status Request Related Symbol Groups
cme_globex_mdp3_sbe_v1_13.security_status_request_related_symbol_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Security Status Request Related Symbol Group
  for security_status_request_related_symbol_group_index = 1, num_in_group do
    index, security_status_request_related_symbol_group = cme_globex_mdp3_sbe_v1_13.security_status_request_related_symbol_group.dissect(buffer, index, packet, parent, security_status_request_related_symbol_group_index)
  end

  return index
end

-- Dissect: Security Status Request Related Symbol Groups
cme_globex_mdp3_sbe_v1_13.security_status_request_related_symbol_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.security_status_request_related_symbol_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.security_status_request_related_symbol_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.security_status_request_related_symbol_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.security_status_request_related_symbol_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Status Request Security Group: Number of SecurityGroups specified in subscription
-- request. Should be equal 0, when subscription is requested for all groups on the segment or
-- individual Security IDs are listed in the criteria for subscription

cme_globex_mdp3_sbe_v1_13.security_status_request_security_group = {}

-- Size: Security Status Request Security Group
cme_globex_mdp3_sbe_v1_13.security_status_request_security_group.size =
  cme_globex_mdp3_sbe_v1_13.security_group.size

-- Display: Security Status Request Security Group
cme_globex_mdp3_sbe_v1_13.security_status_request_security_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Status Request Security Group
cme_globex_mdp3_sbe_v1_13.security_status_request_security_group.fields = function(buffer, offset, packet, parent, security_status_request_security_group_index)
  local index = offset

  -- Implicit Security Status Request Security Group Index
  if security_status_request_security_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.security_status_request_security_group_index, security_status_request_security_group_index)
    tree.set_generated(iteration)
  end

  -- Security Group: SecurityGroup
  index, security_group = cme_globex_mdp3_sbe_v1_13.security_group.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Status Request Security Group
cme_globex_mdp3_sbe_v1_13.security_status_request_security_group.dissect = function(buffer, offset, packet, parent, security_status_request_security_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.security_status_request_security_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.security_status_request_security_group.fields(buffer, offset, packet, parent, security_status_request_security_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.security_status_request_security_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.security_status_request_security_group.fields(buffer, offset, packet, parent, security_status_request_security_group_index)
  end
end

-- ***********************************************************************
-- Security Status Request Security Groups: NoSecurityGroups Block

cme_globex_mdp3_sbe_v1_13.security_status_request_security_groups = {}

-- Calculate size of: Security Status Request Security Groups
cme_globex_mdp3_sbe_v1_13.security_status_request_security_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local security_status_request_security_group_count = buffer(offset + index - 1, 1):uint()
  index = index + security_status_request_security_group_count * 6

  return index
end

-- Display: Security Status Request Security Groups
cme_globex_mdp3_sbe_v1_13.security_status_request_security_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Status Request Security Groups
cme_globex_mdp3_sbe_v1_13.security_status_request_security_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Security Status Request Security Group
  for security_status_request_security_group_index = 1, num_in_group do
    index, security_status_request_security_group = cme_globex_mdp3_sbe_v1_13.security_status_request_security_group.dissect(buffer, index, packet, parent, security_status_request_security_group_index)
  end

  return index
end

-- Dissect: Security Status Request Security Groups
cme_globex_mdp3_sbe_v1_13.security_status_request_security_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.security_status_request_security_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.security_status_request_security_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.security_status_request_security_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.security_status_request_security_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Status Request

cme_globex_mdp3_sbe_v1_13.security_status_request = {}

-- Calculate size of: Security Status Request
cme_globex_mdp3_sbe_v1_13.security_status_request.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.md_req_id.size

  index = index + cme_globex_mdp3_sbe_v1_13.subscription_req_type.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_status_request_security_groups.size(buffer, offset + index)

  index = index + cme_globex_mdp3_sbe_v1_13.security_status_request_related_symbol_groups.size(buffer, offset + index)

  return index
end

-- Display: Security Status Request
cme_globex_mdp3_sbe_v1_13.security_status_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Status Request
cme_globex_mdp3_sbe_v1_13.security_status_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Req Id: uInt32
  index, md_req_id = cme_globex_mdp3_sbe_v1_13.md_req_id.dissect(buffer, index, packet, parent)

  -- Subscription Req Type: SubscriptionReqType
  index, subscription_req_type = cme_globex_mdp3_sbe_v1_13.subscription_req_type.dissect(buffer, index, packet, parent)

  -- Security Status Request Security Groups: Struct of 2 fields
  index, security_status_request_security_groups = cme_globex_mdp3_sbe_v1_13.security_status_request_security_groups.dissect(buffer, index, packet, parent)

  -- Security Status Request Related Symbol Groups: Struct of 2 fields
  index, security_status_request_related_symbol_groups = cme_globex_mdp3_sbe_v1_13.security_status_request_related_symbol_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Status Request
cme_globex_mdp3_sbe_v1_13.security_status_request.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.security_status_request, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.security_status_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.security_status_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.security_status_request.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security List Request Related Symbol Group: Number of instruments requested. When
-- NoSecurityGroups > 0 specified in the request, the NoRelatedSym should be equal 0

cme_globex_mdp3_sbe_v1_13.security_list_request_related_symbol_group = {}

-- Size: Security List Request Related Symbol Group
cme_globex_mdp3_sbe_v1_13.security_list_request_related_symbol_group.size =
  cme_globex_mdp3_sbe_v1_13.security_id.size

-- Display: Security List Request Related Symbol Group
cme_globex_mdp3_sbe_v1_13.security_list_request_related_symbol_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security List Request Related Symbol Group
cme_globex_mdp3_sbe_v1_13.security_list_request_related_symbol_group.fields = function(buffer, offset, packet, parent, security_list_request_related_symbol_group_index)
  local index = offset

  -- Implicit Security List Request Related Symbol Group Index
  if security_list_request_related_symbol_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.security_list_request_related_symbol_group_index, security_list_request_related_symbol_group_index)
    tree.set_generated(iteration)
  end

  -- Security Id: Int32
  index, security_id = cme_globex_mdp3_sbe_v1_13.security_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security List Request Related Symbol Group
cme_globex_mdp3_sbe_v1_13.security_list_request_related_symbol_group.dissect = function(buffer, offset, packet, parent, security_list_request_related_symbol_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.security_list_request_related_symbol_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.security_list_request_related_symbol_group.fields(buffer, offset, packet, parent, security_list_request_related_symbol_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.security_list_request_related_symbol_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.security_list_request_related_symbol_group.fields(buffer, offset, packet, parent, security_list_request_related_symbol_group_index)
  end
end

-- ***********************************************************************
-- Security List Request Related Symbol Groups: NoRelatedSym Block

cme_globex_mdp3_sbe_v1_13.security_list_request_related_symbol_groups = {}

-- Calculate size of: Security List Request Related Symbol Groups
cme_globex_mdp3_sbe_v1_13.security_list_request_related_symbol_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local security_list_request_related_symbol_group_count = buffer(offset + index - 1, 1):uint()
  index = index + security_list_request_related_symbol_group_count * 4

  return index
end

-- Display: Security List Request Related Symbol Groups
cme_globex_mdp3_sbe_v1_13.security_list_request_related_symbol_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security List Request Related Symbol Groups
cme_globex_mdp3_sbe_v1_13.security_list_request_related_symbol_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Security List Request Related Symbol Group
  for security_list_request_related_symbol_group_index = 1, num_in_group do
    index, security_list_request_related_symbol_group = cme_globex_mdp3_sbe_v1_13.security_list_request_related_symbol_group.dissect(buffer, index, packet, parent, security_list_request_related_symbol_group_index)
  end

  return index
end

-- Dissect: Security List Request Related Symbol Groups
cme_globex_mdp3_sbe_v1_13.security_list_request_related_symbol_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.security_list_request_related_symbol_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.security_list_request_related_symbol_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.security_list_request_related_symbol_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.security_list_request_related_symbol_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security List Request Security Group: Number of SecurityGroups specified in subscription request.
-- Should be equal 0, when subscription is requested for all groups on the segment or individual
-- Security IDs are listed in the criteria for subscription

cme_globex_mdp3_sbe_v1_13.security_list_request_security_group = {}

-- Size: Security List Request Security Group
cme_globex_mdp3_sbe_v1_13.security_list_request_security_group.size =
  cme_globex_mdp3_sbe_v1_13.security_group.size

-- Display: Security List Request Security Group
cme_globex_mdp3_sbe_v1_13.security_list_request_security_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security List Request Security Group
cme_globex_mdp3_sbe_v1_13.security_list_request_security_group.fields = function(buffer, offset, packet, parent, security_list_request_security_group_index)
  local index = offset

  -- Implicit Security List Request Security Group Index
  if security_list_request_security_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.security_list_request_security_group_index, security_list_request_security_group_index)
    tree.set_generated(iteration)
  end

  -- Security Group: SecurityGroup
  index, security_group = cme_globex_mdp3_sbe_v1_13.security_group.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security List Request Security Group
cme_globex_mdp3_sbe_v1_13.security_list_request_security_group.dissect = function(buffer, offset, packet, parent, security_list_request_security_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.security_list_request_security_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.security_list_request_security_group.fields(buffer, offset, packet, parent, security_list_request_security_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.security_list_request_security_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.security_list_request_security_group.fields(buffer, offset, packet, parent, security_list_request_security_group_index)
  end
end

-- ***********************************************************************
-- Security List Request Security Groups: NoSecurityGroups Block

cme_globex_mdp3_sbe_v1_13.security_list_request_security_groups = {}

-- Calculate size of: Security List Request Security Groups
cme_globex_mdp3_sbe_v1_13.security_list_request_security_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local security_list_request_security_group_count = buffer(offset + index - 1, 1):uint()
  index = index + security_list_request_security_group_count * 6

  return index
end

-- Display: Security List Request Security Groups
cme_globex_mdp3_sbe_v1_13.security_list_request_security_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security List Request Security Groups
cme_globex_mdp3_sbe_v1_13.security_list_request_security_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Security List Request Security Group
  for security_list_request_security_group_index = 1, num_in_group do
    index, security_list_request_security_group = cme_globex_mdp3_sbe_v1_13.security_list_request_security_group.dissect(buffer, index, packet, parent, security_list_request_security_group_index)
  end

  return index
end

-- Dissect: Security List Request Security Groups
cme_globex_mdp3_sbe_v1_13.security_list_request_security_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.security_list_request_security_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.security_list_request_security_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.security_list_request_security_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.security_list_request_security_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security List Request

cme_globex_mdp3_sbe_v1_13.security_list_request = {}

-- Calculate size of: Security List Request
cme_globex_mdp3_sbe_v1_13.security_list_request.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.md_req_id.size

  index = index + cme_globex_mdp3_sbe_v1_13.subscription_req_type.size

  index = index + cme_globex_mdp3_sbe_v1_13.security_list_request_security_groups.size(buffer, offset + index)

  index = index + cme_globex_mdp3_sbe_v1_13.security_list_request_related_symbol_groups.size(buffer, offset + index)

  return index
end

-- Display: Security List Request
cme_globex_mdp3_sbe_v1_13.security_list_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security List Request
cme_globex_mdp3_sbe_v1_13.security_list_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Req Id: uInt32
  index, md_req_id = cme_globex_mdp3_sbe_v1_13.md_req_id.dissect(buffer, index, packet, parent)

  -- Subscription Req Type: SubscriptionReqType
  index, subscription_req_type = cme_globex_mdp3_sbe_v1_13.subscription_req_type.dissect(buffer, index, packet, parent)

  -- Security List Request Security Groups: Struct of 2 fields
  index, security_list_request_security_groups = cme_globex_mdp3_sbe_v1_13.security_list_request_security_groups.dissect(buffer, index, packet, parent)

  -- Security List Request Related Symbol Groups: Struct of 2 fields
  index, security_list_request_related_symbol_groups = cme_globex_mdp3_sbe_v1_13.security_list_request_related_symbol_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security List Request
cme_globex_mdp3_sbe_v1_13.security_list_request.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.security_list_request, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.security_list_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.security_list_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.security_list_request.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Data Request Related Symbol Group: Number of instruments requested. When NoSecurityGroups
-- > 0 specified in the request, the NoRelatedSym should be equal 0

cme_globex_mdp3_sbe_v1_13.market_data_request_related_symbol_group = {}

-- Size: Market Data Request Related Symbol Group
cme_globex_mdp3_sbe_v1_13.market_data_request_related_symbol_group.size =
  cme_globex_mdp3_sbe_v1_13.security_id.size

-- Display: Market Data Request Related Symbol Group
cme_globex_mdp3_sbe_v1_13.market_data_request_related_symbol_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Request Related Symbol Group
cme_globex_mdp3_sbe_v1_13.market_data_request_related_symbol_group.fields = function(buffer, offset, packet, parent, market_data_request_related_symbol_group_index)
  local index = offset

  -- Implicit Market Data Request Related Symbol Group Index
  if market_data_request_related_symbol_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.market_data_request_related_symbol_group_index, market_data_request_related_symbol_group_index)
    tree.set_generated(iteration)
  end

  -- Security Id: Int32
  index, security_id = cme_globex_mdp3_sbe_v1_13.security_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Data Request Related Symbol Group
cme_globex_mdp3_sbe_v1_13.market_data_request_related_symbol_group.dissect = function(buffer, offset, packet, parent, market_data_request_related_symbol_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.market_data_request_related_symbol_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.market_data_request_related_symbol_group.fields(buffer, offset, packet, parent, market_data_request_related_symbol_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.market_data_request_related_symbol_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.market_data_request_related_symbol_group.fields(buffer, offset, packet, parent, market_data_request_related_symbol_group_index)
  end
end

-- ***********************************************************************
-- Market Data Request Related Symbol Groups: NoRelatedSym Block

cme_globex_mdp3_sbe_v1_13.market_data_request_related_symbol_groups = {}

-- Calculate size of: Market Data Request Related Symbol Groups
cme_globex_mdp3_sbe_v1_13.market_data_request_related_symbol_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local market_data_request_related_symbol_group_count = buffer(offset + index - 1, 1):uint()
  index = index + market_data_request_related_symbol_group_count * 4

  return index
end

-- Display: Market Data Request Related Symbol Groups
cme_globex_mdp3_sbe_v1_13.market_data_request_related_symbol_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Request Related Symbol Groups
cme_globex_mdp3_sbe_v1_13.market_data_request_related_symbol_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Market Data Request Related Symbol Group
  for market_data_request_related_symbol_group_index = 1, num_in_group do
    index, market_data_request_related_symbol_group = cme_globex_mdp3_sbe_v1_13.market_data_request_related_symbol_group.dissect(buffer, index, packet, parent, market_data_request_related_symbol_group_index)
  end

  return index
end

-- Dissect: Market Data Request Related Symbol Groups
cme_globex_mdp3_sbe_v1_13.market_data_request_related_symbol_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.market_data_request_related_symbol_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.market_data_request_related_symbol_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.market_data_request_related_symbol_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.market_data_request_related_symbol_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Data Request Security Group: Number of SecurityGroups specified in subscription request.
-- Should be equal 0, when subscription is requested for all groups on the segment or individual
-- Security IDs are listed in the criteria for subscription

cme_globex_mdp3_sbe_v1_13.market_data_request_security_group = {}

-- Size: Market Data Request Security Group
cme_globex_mdp3_sbe_v1_13.market_data_request_security_group.size =
  cme_globex_mdp3_sbe_v1_13.security_group.size

-- Display: Market Data Request Security Group
cme_globex_mdp3_sbe_v1_13.market_data_request_security_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Request Security Group
cme_globex_mdp3_sbe_v1_13.market_data_request_security_group.fields = function(buffer, offset, packet, parent, market_data_request_security_group_index)
  local index = offset

  -- Implicit Market Data Request Security Group Index
  if market_data_request_security_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.market_data_request_security_group_index, market_data_request_security_group_index)
    tree.set_generated(iteration)
  end

  -- Security Group: SecurityGroup
  index, security_group = cme_globex_mdp3_sbe_v1_13.security_group.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Data Request Security Group
cme_globex_mdp3_sbe_v1_13.market_data_request_security_group.dissect = function(buffer, offset, packet, parent, market_data_request_security_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.market_data_request_security_group, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.market_data_request_security_group.fields(buffer, offset, packet, parent, market_data_request_security_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.market_data_request_security_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.market_data_request_security_group.fields(buffer, offset, packet, parent, market_data_request_security_group_index)
  end
end

-- ***********************************************************************
-- Market Data Request Security Groups: NoSecurityGroups Block

cme_globex_mdp3_sbe_v1_13.market_data_request_security_groups = {}

-- Calculate size of: Market Data Request Security Groups
cme_globex_mdp3_sbe_v1_13.market_data_request_security_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.group_size.size

  -- Calculate field size from count
  local market_data_request_security_group_count = buffer(offset + index - 1, 1):uint()
  index = index + market_data_request_security_group_count * 6

  return index
end

-- Display: Market Data Request Security Groups
cme_globex_mdp3_sbe_v1_13.market_data_request_security_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Request Security Groups
cme_globex_mdp3_sbe_v1_13.market_data_request_security_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_mdp3_sbe_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Market Data Request Security Group
  for market_data_request_security_group_index = 1, num_in_group do
    index, market_data_request_security_group = cme_globex_mdp3_sbe_v1_13.market_data_request_security_group.dissect(buffer, index, packet, parent, market_data_request_security_group_index)
  end

  return index
end

-- Dissect: Market Data Request Security Groups
cme_globex_mdp3_sbe_v1_13.market_data_request_security_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.market_data_request_security_groups, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.market_data_request_security_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.market_data_request_security_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.market_data_request_security_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Data Request

cme_globex_mdp3_sbe_v1_13.market_data_request = {}

-- Calculate size of: Market Data Request
cme_globex_mdp3_sbe_v1_13.market_data_request.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.md_req_id.size

  index = index + cme_globex_mdp3_sbe_v1_13.subscription_req_type.size

  index = index + cme_globex_mdp3_sbe_v1_13.market_data_request_security_groups.size(buffer, offset + index)

  index = index + cme_globex_mdp3_sbe_v1_13.market_data_request_related_symbol_groups.size(buffer, offset + index)

  return index
end

-- Display: Market Data Request
cme_globex_mdp3_sbe_v1_13.market_data_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Request
cme_globex_mdp3_sbe_v1_13.market_data_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Req Id: uInt32
  index, md_req_id = cme_globex_mdp3_sbe_v1_13.md_req_id.dissect(buffer, index, packet, parent)

  -- Subscription Req Type: SubscriptionReqType
  index, subscription_req_type = cme_globex_mdp3_sbe_v1_13.subscription_req_type.dissect(buffer, index, packet, parent)

  -- Market Data Request Security Groups: Struct of 2 fields
  index, market_data_request_security_groups = cme_globex_mdp3_sbe_v1_13.market_data_request_security_groups.dissect(buffer, index, packet, parent)

  -- Market Data Request Related Symbol Groups: Struct of 2 fields
  index, market_data_request_related_symbol_groups = cme_globex_mdp3_sbe_v1_13.market_data_request_related_symbol_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Data Request
cme_globex_mdp3_sbe_v1_13.market_data_request.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.market_data_request, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.market_data_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.market_data_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.market_data_request.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Negotiate

cme_globex_mdp3_sbe_v1_13.negotiate = {}

-- Size: Negotiate
cme_globex_mdp3_sbe_v1_13.negotiate.size =
  cme_globex_mdp3_sbe_v1_13.hmac_signature.size + 
  cme_globex_mdp3_sbe_v1_13.access_key_id.size + 
  cme_globex_mdp3_sbe_v1_13.uuid.size + 
  cme_globex_mdp3_sbe_v1_13.request_timestamp.size + 
  cme_globex_mdp3_sbe_v1_13.session.size + 
  cme_globex_mdp3_sbe_v1_13.firm.size

-- Display: Negotiate
cme_globex_mdp3_sbe_v1_13.negotiate.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Negotiate
cme_globex_mdp3_sbe_v1_13.negotiate.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Hmac Signature: String32Req
  index, hmac_signature = cme_globex_mdp3_sbe_v1_13.hmac_signature.dissect(buffer, index, packet, parent)

  -- Access Key Id: String20Req
  index, access_key_id = cme_globex_mdp3_sbe_v1_13.access_key_id.dissect(buffer, index, packet, parent)

  -- Uuid: uInt64
  index, uuid = cme_globex_mdp3_sbe_v1_13.uuid.dissect(buffer, index, packet, parent)

  -- Request Timestamp: uInt64
  index, request_timestamp = cme_globex_mdp3_sbe_v1_13.request_timestamp.dissect(buffer, index, packet, parent)

  -- Session: String5
  index, session = cme_globex_mdp3_sbe_v1_13.session.dissect(buffer, index, packet, parent)

  -- Firm: String5
  index, firm = cme_globex_mdp3_sbe_v1_13.firm.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Negotiate
cme_globex_mdp3_sbe_v1_13.negotiate.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.negotiate, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.negotiate.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.negotiate.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.negotiate.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Payload: Cme message body sent by the firm to Cme

cme_globex_mdp3_sbe_v1_13.client_payload = {}

-- Dispatch: Client Payload
cme_globex_mdp3_sbe_v1_13.client_payload.dispatch = {
  [200] = cme_globex_mdp3_sbe_v1_13.negotiate.dissect,
  [203] = cme_globex_mdp3_sbe_v1_13.terminate.dissect,
  [205] = cme_globex_mdp3_sbe_v1_13.market_data_request.dissect,
  [208] = cme_globex_mdp3_sbe_v1_13.security_list_request.dissect,
  [209] = cme_globex_mdp3_sbe_v1_13.security_status_request.dissect,
  [210] = cme_globex_mdp3_sbe_v1_13.subscriber_heartbeat.dissect,
}

-- Dissect: Client Payload
cme_globex_mdp3_sbe_v1_13.client_payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = cme_globex_mdp3_sbe_v1_13.client_payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Client Tcp Message: Cme Tcp Message sent by the firm to Cme

cme_globex_mdp3_sbe_v1_13.client_tcp_message = {}

-- Calculate size of: Client Tcp Message
cme_globex_mdp3_sbe_v1_13.client_tcp_message.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_mdp3_sbe_v1_13.message_header.size

  -- Calculate runtime size of Client Payload field
  local client_payload_offset = offset + index
  local client_payload_type = buffer(client_payload_offset - 6, 2):le_uint()
  index = index + cme_globex_mdp3_sbe_v1_13.client_payload.size(buffer, client_payload_offset, client_payload_type)

  return index
end

-- Display: Client Tcp Message
cme_globex_mdp3_sbe_v1_13.client_tcp_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Tcp Message
cme_globex_mdp3_sbe_v1_13.client_tcp_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 2 fields
  index, message_header = cme_globex_mdp3_sbe_v1_13.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Template Id
  local template_id = buffer(index - 6, 2):le_uint()

  -- Client Payload: Runtime Type with 6 branches
  index = cme_globex_mdp3_sbe_v1_13.client_payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Client Tcp Message
cme_globex_mdp3_sbe_v1_13.client_tcp_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.client_tcp_message, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.client_tcp_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.client_tcp_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.client_tcp_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Technical Header: Cme Technical Header sent by the firm to Cme

cme_globex_mdp3_sbe_v1_13.client_technical_header = {}

-- Size: Client Technical Header
cme_globex_mdp3_sbe_v1_13.client_technical_header.size =
  cme_globex_mdp3_sbe_v1_13.encoding_type.size + 
  cme_globex_mdp3_sbe_v1_13.message_sequence_number.size + 
  cme_globex_mdp3_sbe_v1_13.tcp_sending_time.size

-- Display: Client Technical Header
cme_globex_mdp3_sbe_v1_13.client_technical_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Technical Header
cme_globex_mdp3_sbe_v1_13.client_technical_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Encoding Type: 2 Byte Unsigned Fixed Width Integer Static
  index, encoding_type = cme_globex_mdp3_sbe_v1_13.encoding_type.dissect(buffer, index, packet, parent)

  -- Message Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, message_sequence_number = cme_globex_mdp3_sbe_v1_13.message_sequence_number.dissect(buffer, index, packet, parent)

  -- Tcp Sending Time: 8 Byte Unsigned Fixed Width Integer
  index, tcp_sending_time = cme_globex_mdp3_sbe_v1_13.tcp_sending_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Technical Header
cme_globex_mdp3_sbe_v1_13.client_technical_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.client_technical_header, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.client_technical_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.client_technical_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.client_technical_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Tcp Frame: One technical header and the message it carries: the unit the wire repeats

cme_globex_mdp3_sbe_v1_13.client_tcp_frame = {}

-- Display: Client Tcp Frame
cme_globex_mdp3_sbe_v1_13.client_tcp_frame.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Tcp Frame
cme_globex_mdp3_sbe_v1_13.client_tcp_frame.fields = function(buffer, offset, packet, parent, size_of_client_tcp_frame)
  local index = offset

  -- Client Technical Header: Struct of 3 fields
  index, client_technical_header = cme_globex_mdp3_sbe_v1_13.client_technical_header.dissect(buffer, index, packet, parent)

  -- Client Tcp Message: Struct of 2 fields
  index, client_tcp_message = cme_globex_mdp3_sbe_v1_13.client_tcp_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Tcp Frame
cme_globex_mdp3_sbe_v1_13.client_tcp_frame.dissect = function(buffer, offset, packet, parent, size_of_client_tcp_frame)
  local index = offset + size_of_client_tcp_frame

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.client_tcp_frame, buffer(offset, 0))
    local decoded, failure = pcall(cme_globex_mdp3_sbe_v1_13.client_tcp_frame.fields, bounded, offset, packet, parent, size_of_client_tcp_frame)
    if not decoded then
      undecoded(failure, parent, omi_cme_globex_mdp3_sbe_v1_13.experts.undecoded, "Client Tcp Frame does not decode within its "..size_of_client_tcp_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_cme_globex_mdp3_sbe_v1_13.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Tcp Frame reads "..(failure - offset).." of its "..size_of_client_tcp_frame.." bytes")
    end
    tree.set_len(parent, size_of_client_tcp_frame)
    local display = cme_globex_mdp3_sbe_v1_13.client_tcp_frame.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(cme_globex_mdp3_sbe_v1_13.client_tcp_frame.fields, bounded, offset, packet, parent, size_of_client_tcp_frame)
    if not decoded then
      undecoded(failure, parent, omi_cme_globex_mdp3_sbe_v1_13.experts.undecoded, "Client Tcp Frame does not decode within its "..size_of_client_tcp_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_cme_globex_mdp3_sbe_v1_13.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Tcp Frame reads "..(failure - offset).." of its "..size_of_client_tcp_frame.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Client Tcp Frame
local client_tcp_frame_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < 14 + cme_globex_mdp3_sbe_v1_13.message_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index + 14, 2):le_uint() + 14

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-- ***********************************************************************
-- Client Tcp Packet: Cme Sbe Tcp Packet sent by the firm to Cme

cme_globex_mdp3_sbe_v1_13.client_tcp_packet = {}

-- Verify required size of Tcp packet
cme_globex_mdp3_sbe_v1_13.client_tcp_packet.requiredsize = function(buffer)
  return buffer:len() >= cme_globex_mdp3_sbe_v1_13.client_technical_header.size + cme_globex_mdp3_sbe_v1_13.message_header.size
end

-- Dissect Client Tcp Packet
cme_globex_mdp3_sbe_v1_13.client_tcp_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Tcp Frame
  local end_of_payload = buffer:len()

  -- Client Tcp Frame: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_client_tcp_frame = client_tcp_frame_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_client_tcp_frame < 24 then
      parent:add_proto_expert_info(omi_cme_globex_mdp3_sbe_v1_13.experts.message_size_too_small, "Client Tcp Frame of "..size_of_client_tcp_frame.." bytes ends inside its Message Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_client_tcp_frame):tvb()
      index = cme_globex_mdp3_sbe_v1_13.client_tcp_frame.dissect(frame, index, packet, parent, size_of_client_tcp_frame)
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

-- ***********************************************************************
-- Mdpsessionmgmt Payload: Branch

cme_globex_mdp3_sbe_v1_13.mdpsessionmgmt_payload = {}

-- Dispatch: Mdpsessionmgmt Payload
cme_globex_mdp3_sbe_v1_13.mdpsessionmgmt_payload.dispatch = {
  [200] = cme_globex_mdp3_sbe_v1_13.negotiate.dissect,
  [201] = cme_globex_mdp3_sbe_v1_13.negotiation_reject.dissect,
  [202] = cme_globex_mdp3_sbe_v1_13.negotiation_response.dissect,
  [203] = cme_globex_mdp3_sbe_v1_13.terminate.dissect,
  [205] = cme_globex_mdp3_sbe_v1_13.market_data_request.dissect,
  [206] = cme_globex_mdp3_sbe_v1_13.request_ack.dissect,
  [207] = cme_globex_mdp3_sbe_v1_13.request_reject.dissect,
  [208] = cme_globex_mdp3_sbe_v1_13.security_list_request.dissect,
  [209] = cme_globex_mdp3_sbe_v1_13.security_status_request.dissect,
  [210] = cme_globex_mdp3_sbe_v1_13.subscriber_heartbeat.dissect,
}

-- Dissect: Mdpsessionmgmt Payload
cme_globex_mdp3_sbe_v1_13.mdpsessionmgmt_payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = cme_globex_mdp3_sbe_v1_13.mdpsessionmgmt_payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Mdpsessionmgmt Message: Message of sbe schema mdpsessionmgmt (schema id 2)

cme_globex_mdp3_sbe_v1_13.mdpsessionmgmt_message = {}

-- Calculate size of: Mdpsessionmgmt Message
cme_globex_mdp3_sbe_v1_13.mdpsessionmgmt_message.size = function(buffer, offset)
  local index = 0

  -- Calculate runtime size of Mdpsessionmgmt Payload field
  local mdpsessionmgmt_payload_offset = offset + index
  local mdpsessionmgmt_payload_type = buffer(mdpsessionmgmt_payload_offset - 6, 2):le_uint()
  index = index + cme_globex_mdp3_sbe_v1_13.mdpsessionmgmt_payload.size(buffer, mdpsessionmgmt_payload_offset, mdpsessionmgmt_payload_type)

  return index
end

-- Display: Mdpsessionmgmt Message
cme_globex_mdp3_sbe_v1_13.mdpsessionmgmt_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mdpsessionmgmt Message
cme_globex_mdp3_sbe_v1_13.mdpsessionmgmt_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Template Id
  local template_id = buffer(offset - 6, 2):le_uint()

  -- Mdpsessionmgmt Payload: Runtime Type with 10 branches
  index = cme_globex_mdp3_sbe_v1_13.mdpsessionmgmt_payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Mdpsessionmgmt Message
cme_globex_mdp3_sbe_v1_13.mdpsessionmgmt_message.dissect = function(buffer, offset, packet, parent)
  if show.schema_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.mdpsessionmgmt_message, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.mdpsessionmgmt_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    if length == 0 then
      parent:set_hidden(true)
    end
    local display = cme_globex_mdp3_sbe_v1_13.mdpsessionmgmt_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.mdpsessionmgmt_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mktdata Payload: Branch

cme_globex_mdp3_sbe_v1_13.mktdata_payload = {}

-- Dispatch: Mktdata Payload
cme_globex_mdp3_sbe_v1_13.mktdata_payload.dispatch = {
  [4] = cme_globex_mdp3_sbe_v1_13.channel_reset.dissect,
  [12] = cme_globex_mdp3_sbe_v1_13.admin_heartbeat.dissect,
  [15] = cme_globex_mdp3_sbe_v1_13.admin_login.dissect,
  [16] = cme_globex_mdp3_sbe_v1_13.admin_logout.dissect,
  [30] = cme_globex_mdp3_sbe_v1_13.security_status.dissect,
  [37] = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_volume.dissect,
  [39] = cme_globex_mdp3_sbe_v1_13.quote_request.dissect,
  [46] = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_book.dissect,
  [47] = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_order_book.dissect,
  [48] = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_trade_summary.dissect,
  [49] = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_daily_statistics.dissect,
  [50] = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_limits_banding.dissect,
  [51] = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_session_statistics.dissect,
  [52] = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh.dissect,
  [53] = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_order_book.dissect,
  [54] = cme_globex_mdp3_sbe_v1_13.md_instrument_definition_future.dissect,
  [55] = cme_globex_mdp3_sbe_v1_13.md_instrument_definition_option.dissect,
  [56] = cme_globex_mdp3_sbe_v1_13.md_instrument_definition_spread.dissect,
  [57] = cme_globex_mdp3_sbe_v1_13.md_instrument_definition_fixed_income.dissect,
  [58] = cme_globex_mdp3_sbe_v1_13.md_instrument_definition_repo.dissect,
  [59] = cme_globex_mdp3_sbe_v1_13.snapshot_refresh_top_orders.dissect,
  [60] = cme_globex_mdp3_sbe_v1_13.security_status_workup.dissect,
  [61] = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_tcp.dissect,
  [62] = cme_globex_mdp3_sbe_v1_13.collateral_market_value.dissect,
  [63] = cme_globex_mdp3_sbe_v1_13.md_instrument_definition_fx.dissect,
  [64] = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_book_long_qty.dissect,
  [65] = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_trade_summary_long_qty.dissect,
  [66] = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_volume_long_qty.dissect,
  [67] = cme_globex_mdp3_sbe_v1_13.md_incremental_refresh_session_statistics_long_qty.dissect,
  [68] = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_tcp_long_qty.dissect,
  [69] = cme_globex_mdp3_sbe_v1_13.snapshot_full_refresh_long_qty.dissect,
}

-- Dissect: Mktdata Payload
cme_globex_mdp3_sbe_v1_13.mktdata_payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = cme_globex_mdp3_sbe_v1_13.mktdata_payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Mktdata Message: Message of sbe schema mktdata (schema id 1)

cme_globex_mdp3_sbe_v1_13.mktdata_message = {}

-- Calculate size of: Mktdata Message
cme_globex_mdp3_sbe_v1_13.mktdata_message.size = function(buffer, offset)
  local index = 0

  -- Calculate runtime size of Mktdata Payload field
  local mktdata_payload_offset = offset + index
  local mktdata_payload_type = buffer(mktdata_payload_offset - 6, 2):le_uint()
  index = index + cme_globex_mdp3_sbe_v1_13.mktdata_payload.size(buffer, mktdata_payload_offset, mktdata_payload_type)

  return index
end

-- Display: Mktdata Message
cme_globex_mdp3_sbe_v1_13.mktdata_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mktdata Message
cme_globex_mdp3_sbe_v1_13.mktdata_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Template Id
  local template_id = buffer(offset - 6, 2):le_uint()

  -- Mktdata Payload: Runtime Type with 31 branches
  index = cme_globex_mdp3_sbe_v1_13.mktdata_payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Mktdata Message
cme_globex_mdp3_sbe_v1_13.mktdata_message.dissect = function(buffer, offset, packet, parent)
  if show.schema_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.mktdata_message, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.mktdata_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    if length == 0 then
      parent:set_hidden(true)
    end
    local display = cme_globex_mdp3_sbe_v1_13.mktdata_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.mktdata_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

cme_globex_mdp3_sbe_v1_13.payload = {}

-- Dispatch: Payload
cme_globex_mdp3_sbe_v1_13.payload.dispatch = {
  [1] = cme_globex_mdp3_sbe_v1_13.mktdata_message.dissect,
  [2] = cme_globex_mdp3_sbe_v1_13.mdpsessionmgmt_message.dissect,
}

-- Dissect: Payload
cme_globex_mdp3_sbe_v1_13.payload.dissect = function(buffer, offset, packet, parent, schema_id)
  local dissect = cme_globex_mdp3_sbe_v1_13.payload.dispatch[schema_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Mdp3 Message: Cme Market Data Message

cme_globex_mdp3_sbe_v1_13.mdp3_message = {}

-- Display: Mdp3 Message
cme_globex_mdp3_sbe_v1_13.mdp3_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mdp3 Message
cme_globex_mdp3_sbe_v1_13.mdp3_message.fields = function(buffer, offset, packet, parent, size_of_mdp3_message)
  local index = offset

  -- Message Header: Struct of 2 fields
  index, message_header = cme_globex_mdp3_sbe_v1_13.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Schema Id
  local schema_id = buffer(index - 4, 2):le_uint()

  -- Payload: Runtime Type with 2 branches
  index = cme_globex_mdp3_sbe_v1_13.payload.dissect(buffer, index, packet, parent, schema_id)

  return index
end

-- Dissect: Mdp3 Message
cme_globex_mdp3_sbe_v1_13.mdp3_message.dissect = function(buffer, offset, packet, parent, size_of_mdp3_message)
  local index = offset + size_of_mdp3_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.mdp3_message, buffer(offset, 0))
    local decoded, failure = pcall(cme_globex_mdp3_sbe_v1_13.mdp3_message.fields, bounded, offset, packet, parent, size_of_mdp3_message)
    if not decoded then
      undecoded(failure, parent, omi_cme_globex_mdp3_sbe_v1_13.experts.undecoded, "Mdp3 Message does not decode within its "..size_of_mdp3_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_cme_globex_mdp3_sbe_v1_13.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Mdp3 Message reads "..(failure - offset).." of its "..size_of_mdp3_message.." bytes")
    end
    tree.set_len(parent, size_of_mdp3_message)
    local display = cme_globex_mdp3_sbe_v1_13.mdp3_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(cme_globex_mdp3_sbe_v1_13.mdp3_message.fields, bounded, offset, packet, parent, size_of_mdp3_message)
    if not decoded then
      undecoded(failure, parent, omi_cme_globex_mdp3_sbe_v1_13.experts.undecoded, "Mdp3 Message does not decode within its "..size_of_mdp3_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_cme_globex_mdp3_sbe_v1_13.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Mdp3 Message reads "..(failure - offset).." of its "..size_of_mdp3_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Binary Packet Header: Cme Mdp Packet Header

cme_globex_mdp3_sbe_v1_13.binary_packet_header = {}

-- Size: Binary Packet Header
cme_globex_mdp3_sbe_v1_13.binary_packet_header.size =
  cme_globex_mdp3_sbe_v1_13.packet_sequence_number.size + 
  cme_globex_mdp3_sbe_v1_13.sending_time.size

-- Display: Binary Packet Header
cme_globex_mdp3_sbe_v1_13.binary_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Binary Packet Header
cme_globex_mdp3_sbe_v1_13.binary_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, packet_sequence_number = cme_globex_mdp3_sbe_v1_13.packet_sequence_number.dissect(buffer, index, packet, parent)

  -- Sending Time: 8 Byte Unsigned Fixed Width Integer
  index, sending_time = cme_globex_mdp3_sbe_v1_13.sending_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Binary Packet Header
cme_globex_mdp3_sbe_v1_13.binary_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13.fields.binary_packet_header, buffer(offset, 0))
    local index = cme_globex_mdp3_sbe_v1_13.binary_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_mdp3_sbe_v1_13.binary_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_mdp3_sbe_v1_13.binary_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Udp Packet: Cme Mdp Packet

cme_globex_mdp3_sbe_v1_13.udp_packet = {}

-- Verify required size of Udp packet
cme_globex_mdp3_sbe_v1_13.udp_packet.requiredsize = function(buffer)
  return buffer:len() >= cme_globex_mdp3_sbe_v1_13.binary_packet_header.size + cme_globex_mdp3_sbe_v1_13.message_header.size
end

-- Dissect Udp Packet
cme_globex_mdp3_sbe_v1_13.udp_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Binary Packet Header: Struct of 2 fields
  index, binary_packet_header = cme_globex_mdp3_sbe_v1_13.binary_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency for Mdp3 Message
  local end_of_payload = buffer:len()

  -- Mdp3 Message: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 2 > end_of_payload then
      parent:add_proto_expert_info(omi_cme_globex_mdp3_sbe_v1_13.experts.undecoded, "Message Size runs past the end of the payload")
      break
    end

    -- Dependency element: Message Size
    local message_size = buffer(index, 2):le_uint()

    -- Stop where the size cannot hold what it is read from
    if message_size < 10 then
      parent:add_proto_expert_info(omi_cme_globex_mdp3_sbe_v1_13.experts.message_size_too_small, "Mdp3 Message of "..message_size.." bytes ends inside its Message Header")
      break
    end

    -- Runtime Size Of: Mdp3 Message
    index, mdp3_message = cme_globex_mdp3_sbe_v1_13.mdp3_message.dissect(buffer, index, packet, parent, message_size)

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
function omi_cme_globex_mdp3_sbe_v1_13.init()
end

-- Connection roles for Cme Globex Mdp3 Sbe 1.13: Client is the initiator, Server is the acceptor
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
cme_globex_mdp3_sbe_v1_13.role = function(packet, buffer)
  if omi_cme_globex_mdp3_sbe_v1_13.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_cme_globex_mdp3_sbe_v1_13.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_cme_globex_mdp3_sbe_v1_13.prefs.acceptor_port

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

    -- A first frame only the acceptor's messages match: the acceptor spoke first
    if buffer ~= nil and not cme_globex_mdp3_sbe_v1_13.client_tcp_packet.fingerprint(buffer) and cme_globex_mdp3_sbe_v1_13.server_tcp_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_cme_globex_mdp3_sbe_v1_13.prefs.swap_sides then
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
cme_globex_mdp3_sbe_v1_13.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Cme Globex Mdp3 Sbe 1.13
function omi_cme_globex_mdp3_sbe_v1_13.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_cme_globex_mdp3_sbe_v1_13.name

  if packet.port_type == 3 then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13, buffer(), omi_cme_globex_mdp3_sbe_v1_13.description, "("..buffer:len().." Bytes)")
    return cme_globex_mdp3_sbe_v1_13.udp_packet.dissect(buffer, packet, protocol)
  end

  if packet.port_type == 2 then
    local role = cme_globex_mdp3_sbe_v1_13.role(packet, buffer)

    if role == "initiator" then
      -- Dissect protocol
      local protocol = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13, buffer(), omi_cme_globex_mdp3_sbe_v1_13.description, "("..buffer:len().." Bytes)")
      return cme_globex_mdp3_sbe_v1_13.client_tcp_packet.dissect(buffer, packet, protocol)
    end

    -- Dissect protocol
    local protocol = tree.add(parent, omi_cme_globex_mdp3_sbe_v1_13, buffer(), omi_cme_globex_mdp3_sbe_v1_13.description, "("..buffer:len().." Bytes)")
    return cme_globex_mdp3_sbe_v1_13.server_tcp_packet.dissect(buffer, packet, protocol)
  end
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Udp Packet: would its message dispatch accept this frame?
cme_globex_mdp3_sbe_v1_13.udp_packet.fingerprint = function(buffer)
  if buffer:len() < 20 then
    return false
  end

  local schema_id = buffer(18, 2):le_uint()

  -- Mktdata Message
  if schema_id == 1 then
    return true
  end

  -- Mdpsessionmgmt Message
  if schema_id == 2 then
    return true
  end

  return false
end

-- Fingerprint of Client Tcp Packet: would its message dispatch accept this frame?
cme_globex_mdp3_sbe_v1_13.client_tcp_packet.fingerprint = function(buffer)
  if buffer:len() < 20 then
    return false
  end

  local template_id = buffer(18, 2):le_uint()

  -- Negotiate
  if template_id == 200 then
    return true
  end

  -- Terminate
  if template_id == 203 then
    return true
  end

  -- Market Data Request
  if template_id == 205 then
    return true
  end

  -- Security List Request
  if template_id == 208 then
    return true
  end

  -- Security Status Request
  if template_id == 209 then
    return true
  end

  -- Subscriber Heartbeat
  if template_id == 210 then
    return true
  end

  return false
end

-- Fingerprint of Server Tcp Packet: would its message dispatch accept this frame?
cme_globex_mdp3_sbe_v1_13.server_tcp_packet.fingerprint = function(buffer)
  if buffer:len() < 20 then
    return false
  end

  local template_id = buffer(18, 2):le_uint()

  -- Channel Reset
  if template_id == 4 then
    return true
  end

  -- Admin Heartbeat
  if template_id == 12 then
    return true
  end

  -- Admin Login
  if template_id == 15 then
    return true
  end

  -- Admin Logout
  if template_id == 16 then
    return true
  end

  -- Security Status
  if template_id == 30 then
    return true
  end

  -- Md Incremental Refresh Volume
  if template_id == 37 then
    return true
  end

  -- Quote Request
  if template_id == 39 then
    return true
  end

  -- Md Incremental Refresh Book
  if template_id == 46 then
    return true
  end

  -- Md Incremental Refresh Order Book
  if template_id == 47 then
    return true
  end

  -- Md Incremental Refresh Trade Summary
  if template_id == 48 then
    return true
  end

  -- Md Incremental Refresh Daily Statistics
  if template_id == 49 then
    return true
  end

  -- Md Incremental Refresh Limits Banding
  if template_id == 50 then
    return true
  end

  -- Md Incremental Refresh Session Statistics
  if template_id == 51 then
    return true
  end

  -- Snapshot Full Refresh
  if template_id == 52 then
    return true
  end

  -- Snapshot Full Refresh Order Book
  if template_id == 53 then
    return true
  end

  -- Md Instrument Definition Future
  if template_id == 54 then
    return true
  end

  -- Md Instrument Definition Option
  if template_id == 55 then
    return true
  end

  -- Md Instrument Definition Spread
  if template_id == 56 then
    return true
  end

  -- Md Instrument Definition Fixed Income
  if template_id == 57 then
    return true
  end

  -- Md Instrument Definition Repo
  if template_id == 58 then
    return true
  end

  -- Snapshot Refresh Top Orders
  if template_id == 59 then
    return true
  end

  -- Security Status Workup
  if template_id == 60 then
    return true
  end

  -- Snapshot Full Refresh Tcp
  if template_id == 61 then
    return true
  end

  -- Collateral Market Value
  if template_id == 62 then
    return true
  end

  -- Md Instrument Definition Fx
  if template_id == 63 then
    return true
  end

  -- Md Incremental Refresh Book Long Qty
  if template_id == 64 then
    return true
  end

  -- Md Incremental Refresh Trade Summary Long Qty
  if template_id == 65 then
    return true
  end

  -- Md Incremental Refresh Volume Long Qty
  if template_id == 66 then
    return true
  end

  -- Md Incremental Refresh Session Statistics Long Qty
  if template_id == 67 then
    return true
  end

  -- Snapshot Full Refresh Tcp Long Qty
  if template_id == 68 then
    return true
  end

  -- Snapshot Full Refresh Long Qty
  if template_id == 69 then
    return true
  end

  -- Negotiation Reject
  if template_id == 201 then
    return true
  end

  -- Negotiation Response
  if template_id == 202 then
    return true
  end

  -- Terminate
  if template_id == 203 then
    return true
  end

  -- Request Ack
  if template_id == 206 then
    return true
  end

  -- Request Reject
  if template_id == 207 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Verify Version Field
cme_globex_mdp3_sbe_v1_13.version.udp_packet_verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 20 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(20, 2):le_uint()

  if value == 13 then
    return true
  end

  if value == 0 then
    return true
  end

  return false
end

-- Verify Encoding Type Field
cme_globex_mdp3_sbe_v1_13.encoding_type.client_tcp_packet_verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 0 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(0, 2):le_uint()

  if value == 51966 then
    return true
  end

  return false
end

-- Verify Version Field
cme_globex_mdp3_sbe_v1_13.version.client_tcp_packet_verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 22 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(22, 2):le_uint()

  if value == 13 then
    return true
  end

  if value == 0 then
    return true
  end

  return false
end

-- Verify Encoding Type Field
cme_globex_mdp3_sbe_v1_13.encoding_type.server_tcp_packet_verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 0 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(0, 2):le_uint()

  if value == 51966 then
    return true
  end

  return false
end

-- Verify Version Field
cme_globex_mdp3_sbe_v1_13.version.server_tcp_packet_verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 22 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(22, 2):le_uint()

  if value == 13 then
    return true
  end

  if value == 0 then
    return true
  end

  return false
end

-- Dissector Heuristic for Cme Globex Mdp3 Sbe 1.13 (Udp)
local function omi_cme_globex_mdp3_sbe_v1_13_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cme_globex_mdp3_sbe_v1_13.udp_packet.requiredsize(buffer) then return false end

  -- Verify Version
  if not cme_globex_mdp3_sbe_v1_13.version.udp_packet_verify(buffer) then return false end

  -- Verify the frame matches this udp udp packet message dispatch
  if not cme_globex_mdp3_sbe_v1_13.udp_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cme_globex_mdp3_sbe_v1_13
  omi_cme_globex_mdp3_sbe_v1_13.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Cme Globex Mdp3 Sbe 1.13 (Tcp)
local function omi_cme_globex_mdp3_sbe_v1_13_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cme_globex_mdp3_sbe_v1_13.client_tcp_packet.requiredsize(buffer) then return false end

  -- Verify Encoding Type
  if not cme_globex_mdp3_sbe_v1_13.encoding_type.client_tcp_packet_verify(buffer) then return false end

  -- Verify Version
  if not cme_globex_mdp3_sbe_v1_13.version.client_tcp_packet_verify(buffer) then return false end

  -- Verify the frame matches this tcp client tcp packet message dispatch
  if not cme_globex_mdp3_sbe_v1_13.client_tcp_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cme_globex_mdp3_sbe_v1_13
  omi_cme_globex_mdp3_sbe_v1_13.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Cme Globex Mdp3 Sbe 1.13 (Tcp)
local function omi_cme_globex_mdp3_sbe_v1_13_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cme_globex_mdp3_sbe_v1_13.server_tcp_packet.requiredsize(buffer) then return false end

  -- Verify Encoding Type
  if not cme_globex_mdp3_sbe_v1_13.encoding_type.server_tcp_packet_verify(buffer) then return false end

  -- Verify Version
  if not cme_globex_mdp3_sbe_v1_13.version.server_tcp_packet_verify(buffer) then return false end

  -- Verify the frame matches this tcp server tcp packet message dispatch
  if not cme_globex_mdp3_sbe_v1_13.server_tcp_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cme_globex_mdp3_sbe_v1_13
  omi_cme_globex_mdp3_sbe_v1_13.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Cme Globex Mdp3 Sbe 1.13 (Tcp): apply the heuristic of the sender's connection role
local function omi_cme_globex_mdp3_sbe_v1_13_tcp_heuristic(buffer, packet, parent)
  local role = cme_globex_mdp3_sbe_v1_13.role(packet)
  local initiator = omi_cme_globex_mdp3_sbe_v1_13_tcp_initiator_heuristic
  local acceptor = omi_cme_globex_mdp3_sbe_v1_13_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  cme_globex_mdp3_sbe_v1_13.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  cme_globex_mdp3_sbe_v1_13.swap(packet)

  return false
end

-- Register Heuristics for Cme Globex Mdp3 Sbe 1.13
omi_cme_globex_mdp3_sbe_v1_13:register_heuristic("udp", omi_cme_globex_mdp3_sbe_v1_13_udp_heuristic)
omi_cme_globex_mdp3_sbe_v1_13:register_heuristic("tcp", omi_cme_globex_mdp3_sbe_v1_13_tcp_heuristic)

-- Register Cme Globex Mdp3 Sbe 1.13 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_cme_globex_mdp3_sbe_v1_13)

-- Register Cme Globex Mdp3 Sbe 1.13 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_cme_globex_mdp3_sbe_v1_13)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: CME Group
--   Version: 1.13
--   Date: Tuesday, April 11, 2023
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
